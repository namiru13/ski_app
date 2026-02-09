import 'package:freezed_annotation/freezed_annotation.dart';

part 'detection_result.freezed.dart';
part 'detection_result.g.dart';

@freezed
sealed class DetectionResult with _$DetectionResult {
  const factory DetectionResult({
    required double x,
    required double y,
    required double width,
    required double height,
    required double confidence,
    required String label, // "person" usually
    List<double>? embedding, // OSNet output (512 dim)
  }) = _DetectionResult;

  factory DetectionResult.fromJson(Map<String, dynamic> json) =>
      _$DetectionResultFromJson(json);
}
