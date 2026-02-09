import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/foundation.dart'; // compute
import 'package:image/image.dart' as img;
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

import '../../../core/services/model_downloader_service.dart';
import '../domain/detection_result.dart';

part 'person_detection_service.g.dart';

@Riverpod(keepAlive: true)
PersonDetectionService personDetectionService(Ref ref) {
  final modelDownloader = ref.watch(modelDownloaderServiceProvider);
  return PersonDetectionService(modelDownloader: modelDownloader);
}

// --- Isolate Tasks ---
// Isolateで実行するためにトップレベル関数として定義

Future<Map<String, dynamic>> _decodeAndPreprocessYoloTask(
  List<dynamic> args,
) async {
  final imageBytes = args[0] as Uint8List;
  final inputSize = args[1] as int;

  final image = img.decodeImage(imageBytes);
  if (image == null) throw Exception('Failed to decode image');

  // Resize
  final resized = img.copyResize(image, width: inputSize, height: inputSize);

  // Normalize & Layout
  final input = List.generate(
    1,
    (i) => List.generate(
      inputSize,
      (y) => List.generate(inputSize, (x) {
        final pixel = resized.getPixel(x, y);
        return [pixel.r / 255.0, pixel.g / 255.0, pixel.b / 255.0];
      }),
    ),
  );

  return {'input': input, 'width': image.width, 'height': image.height};
}

Future<Map<String, dynamic>> _decodeAndCropOsnetTask(List<dynamic> args) async {
  final imageBytes = args[0] as Uint8List;
  final detection = args[1] as DetectionResult;
  final inputWidth = args[2] as int;
  final inputHeight = args[3] as int;

  final image = img.decodeImage(imageBytes);
  if (image == null) throw Exception('Failed to decode image');

  // Crop
  final cropped = img.copyCrop(
    image,
    x: detection.x.toInt(),
    y: detection.y.toInt(),
    width: detection.width.toInt(),
    height: detection.height.toInt(),
  );

  // Resize
  final resized = img.copyResize(
    cropped,
    width: inputWidth,
    height: inputHeight,
  );

  // Normalize (ImageNet Mean & Std)
  const mean = [0.485, 0.456, 0.406];
  const std = [0.229, 0.224, 0.225];

  final input = List.generate(
    1,
    (i) => List.generate(
      inputHeight,
      (y) => List.generate(inputWidth, (x) {
        final pixel = resized.getPixel(x, y);
        return [
          (pixel.r / 255.0 - mean[0]) / std[0],
          (pixel.g / 255.0 - mean[1]) / std[1],
          (pixel.b / 255.0 - mean[2]) / std[2],
        ];
      }),
    ),
  );

  return {'input': input};
}

class PersonDetectionService {
  final ModelDownloaderService _modelDownloader;

  PersonDetectionService({required ModelDownloaderService modelDownloader})
    : _modelDownloader = modelDownloader;

  Interpreter? _yoloInterpreter;
  Interpreter? _osnetInterpreter;

  static const int _yoloInputSize = 640;
  static const int _osnetInputHeight = 256;
  static const int _osnetInputWidth = 128;

  Future<void> loadModels() async {
    try {
      final options = InterpreterOptions()..threads = 4;

      // ModelDownloaderServiceからローカルパスを取得
      final yoloPath = await _modelDownloader.getModelPath('yolo.tflite');
      final osnetPath = await _modelDownloader.getModelPath('osnet.tflite');

      // ファイルの存在確認
      if (!await File(yoloPath).exists()) {
        throw Exception('YOLOモデルがダウンロードされていません。先にダウンロードしてください。');
      }
      if (!await File(osnetPath).exists()) {
        throw Exception('OSNetモデルがダウンロードされていません。先にダウンロードしてください。');
      }

      _yoloInterpreter = await Interpreter.fromFile(
        File(yoloPath),
        options: options,
      );
      print('YOLO model loaded successfully from $yoloPath');

      _osnetInterpreter = await Interpreter.fromFile(
        File(osnetPath),
        options: options,
      );
      print('OSNet model loaded successfully from $osnetPath');
    } catch (e) {
      print('Error loading models: $e');
      rethrow;
    }
  }

  Future<List<DetectionResult>> detectPeople(File imageFile) async {
    if (_yoloInterpreter == null) await loadModels();

    final imageBytes = await imageFile.readAsBytes();

    // Isolateで画像デコードと前処理を実行
    final result = await compute(_decodeAndPreprocessYoloTask, [
      imageBytes,
      _yoloInputSize,
    ]);

    final input = result['input'] as List<dynamic>;
    final imgW = result['width'] as int;
    final imgH = result['height'] as int;

    final outputTensor = _yoloInterpreter!.getOutputTensor(0);
    final outputShape = outputTensor.shape;
    final outputData = List.filled(
      outputShape.reduce((a, b) => a * b),
      0.0,
    ).reshape(outputShape);

    _yoloInterpreter!.run(input, outputData);

    final results = _postprocessYolo(outputData, imgW, imgH);
    return results;
  }

  Future<List<double>> extractEmbedding(
    File imageFile,
    DetectionResult detection,
  ) async {
    if (_osnetInterpreter == null) await loadModels();

    final imageBytes = await imageFile.readAsBytes();

    // Isolateで画像デコード、切り抜き、前処理を実行
    final result = await compute(_decodeAndCropOsnetTask, [
      imageBytes,
      detection,
      _osnetInputWidth,
      _osnetInputHeight,
    ]);

    final input = result['input'] as List<dynamic>;

    final outputTensor = _osnetInterpreter!.getOutputTensor(0);
    final outputShape = outputTensor.shape;
    final outputData = List.filled(
      outputShape.reduce((a, b) => a * b),
      0.0,
    ).reshape(outputShape);

    _osnetInterpreter!.run(input, outputData);

    return (outputData[0] as List<dynamic>)
        .map((e) => (e as num).toDouble())
        .toList();
  }

  // --- Helpers ---
  // _preprocessYolo と _preprocessOsnet は Isolate Task に移行したので削除

  List<DetectionResult> _postprocessYolo(
    List<dynamic> output,
    int imgW,
    int imgH,
  ) {
    // YOLOv8/11 Output: [Batch, Class+Box, Predictions] -> [1, 5, 8400] (for 1 class 'person')
    // or [1, 84, 8400] for COCO.
    // We assume output[0] is the matrix.

    final data =
        output[0] as List<dynamic>; // [C+4, N] (transposed?) or [N, C+4]?
    // YOLOv8 export is [Batch, 4+C, Anchors] usually.
    // Let's assume [4+C, 8400].

    // We need to parse this.
    // Rows 0,1,2,3 are xc, yc, w, h
    // Row 4 is confidence for class 0 (person)

    final predictionsCount = data[0].length; // 8400?
    final featuresCount = data.length; // 5 or 84?

    List<DetectionResult> results = [];

    for (int i = 0; i < predictionsCount; i++) {
      // Get score for person
      // If Model is COCO (80 classes), person is index 4 (0-3 are box) -> so data[4][i]
      // If Model is Custom (1 class), data[4][i]

      // Let's assume class 0 is person and it's at index 4.
      final double score = data[4][i];

      if (score > 0.5) {
        final double cx = data[0][i];
        final double cy = data[1][i];
        final double w = data[2][i];
        final double h = data[3][i];

        // Scale back to original image
        final double x = (cx - w / 2) / _yoloInputSize * imgW;
        final double y = (cy - h / 2) / _yoloInputSize * imgH;
        final double width = w / _yoloInputSize * imgW;
        final double height = h / _yoloInputSize * imgH;

        results.add(
          DetectionResult(
            x: x,
            y: y,
            width: width,
            height: height,
            confidence: score,
            label: 'person',
          ),
        );
      }
    }

    // NMS
    results = _nms(results, 0.45); // IoU threshold 0.45

    return results;
  }

  /// Non-Maximum Suppression
  List<DetectionResult> _nms(List<DetectionResult> boxes, double iouThreshold) {
    if (boxes.isEmpty) return [];

    // Sort by confidence descending
    boxes.sort((a, b) => b.confidence.compareTo(a.confidence));

    final List<DetectionResult> selected = [];
    final List<bool> active = List.filled(boxes.length, true);

    for (int i = 0; i < boxes.length; i++) {
      if (active[i]) {
        selected.add(boxes[i]);
        for (int j = i + 1; j < boxes.length; j++) {
          if (active[j]) {
            final double iou = _calculateIoU(boxes[i], boxes[j]);
            if (iou > iouThreshold) {
              active[j] = false;
            }
          }
        }
      }
    }
    return selected;
  }

  double _calculateIoU(DetectionResult a, DetectionResult b) {
    final double xA = math.max(a.x, b.x);
    final double yA = math.max(a.y, b.y);
    final double xB = math.min(a.x + a.width, b.x + b.width);
    final double yB = math.min(a.y + a.height, b.y + b.height);

    final double interArea = math.max(0, xB - xA) * math.max(0, yB - yA);
    final double boxAArea = a.width * a.height;
    final double boxBArea = b.width * b.height;

    return interArea / (boxAArea + boxBArea - interArea);
  }

  /// Calculate Cosine Similarity between two embeddings
  double calculateSimilarity(List<double> emb1, List<double> emb2) {
    if (emb1.length != emb2.length) return 0.0;

    double dotProduct = 0.0;
    double normA = 0.0;
    double normB = 0.0;

    for (int i = 0; i < emb1.length; i++) {
      dotProduct += emb1[i] * emb2[i];
      normA += emb1[i] * emb1[i];
      normB += emb2[i] * emb2[i];
    }

    if (normA == 0 || normB == 0) return 0.0;

    return dotProduct / (math.sqrt(normA) * math.sqrt(normB));
  }

  void dispose() {
    _yoloInterpreter?.close();
    _osnetInterpreter?.close();
  }
}
