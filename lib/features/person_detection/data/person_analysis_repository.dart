import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ski_app/features/person_detection/data/person_detection_service.dart'; // import detection result from here or domain? service uses domain.
import 'package:ski_app/features/person_detection/domain/person_entity.dart';
import 'package:uuid/uuid.dart';
import 'package:video_compress/video_compress.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

part 'person_analysis_repository.g.dart';

/// 人物分析状態
class PersonAnalysisState {
  const PersonAnalysisState({
    this.isInitialized = false,
    this.isProcessing = false,
    this.persons = const [],
    this.results = const [],
    this.progress = 0.0,
    this.error,
  });

  final bool isInitialized;
  final bool isProcessing;
  final List<RegisteredPerson> persons;
  final List<AnalysisResultEntity> results;
  final double progress; // 0.0 to 1.0
  final String? error;

  PersonAnalysisState copyWith({
    bool? isInitialized,
    bool? isProcessing,
    List<RegisteredPerson>? persons,
    List<AnalysisResultEntity>? results,
    double? progress,
    String? error,
  }) {
    return PersonAnalysisState(
      isInitialized: isInitialized ?? this.isInitialized,
      isProcessing: isProcessing ?? this.isProcessing,
      persons: persons ?? this.persons,
      results: results ?? this.results,
      progress: progress ?? this.progress,
      error: error,
    );
  }
}

@riverpod
class PersonAnalysisRepository extends _$PersonAnalysisRepository {
  PersonDetectionService? _detectionService;
  static const String _dataFileName = 'person_analysis_data_v2.json';
  final _uuid = const Uuid();

  @override
  PersonAnalysisState build() {
    ref.onDispose(() {
      _detectionService?.dispose();
    });
    return const PersonAnalysisState();
  }

  /// サービスを初期化し、保存されたデータを読み込む
  Future<void> initialize() async {
    if (state.isInitialized) return;

    try {
      _detectionService = ref.read(personDetectionServiceProvider);
      await _detectionService!.loadModels();

      await _loadData();

      state = state.copyWith(isInitialized: true);
    } catch (e) {
      state = state.copyWith(error: '初期化エラー: $e');
    }
  }

  /// データをローカルストレージから読み込む
  Future<void> _loadData() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$_dataFileName');

      if (!await file.exists()) return;

      final jsonString = await file.readAsString();
      final data = jsonDecode(jsonString) as Map<String, dynamic>;

      final persons =
          (data['persons'] as List<dynamic>?)
              ?.map((e) => RegisteredPerson.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [];

      final results =
          (data['results'] as List<dynamic>?)
              ?.map(
                (e) => AnalysisResultEntity.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          [];

      state = state.copyWith(persons: persons, results: results);
    } catch (e) {
      print('データの読み込みに失敗しました: $e');
    }
  }

  /// データを保存
  Future<void> _saveData() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$_dataFileName');

      final data = {
        'persons': state.persons.map((e) => e.toJson()).toList(),
        'results': state.results.map((e) => e.toJson()).toList(),
      };

      await file.writeAsString(jsonEncode(data));
    } catch (e) {
      print('データの保存に失敗しました: $e');
    }
  }

  /// 人物を登録（画像保存のみ、特徴抽出は分析開始時に行う）
  ///
  /// 登録時にはUIをブロックしないよう、重い処理（特徴抽出）は行わない。
  /// 特徴抽出は analyzeVideos() 呼び出し時に実行される。
  Future<void> registerPerson(String name, List<File> imageFiles) async {
    try {
      // 処理中フラグは立てない（軽い処理なので）
      final directory = await getApplicationDocumentsDirectory();
      final savedImagePaths = <String>[];

      for (final imageFile in imageFiles) {
        // 画像を保存（特徴抽出は行わない）
        final fileName = 'ref_${_uuid.v4()}_${imageFile.uri.pathSegments.last}';
        final savedImage = await imageFile.copy('${directory.path}/$fileName');
        savedImagePaths.add(savedImage.path);
      }

      if (savedImagePaths.isEmpty) {
        throw Exception('画像が選択されていません');
      }

      // 特徴量は空のリストで登録（分析開始時に抽出）
      final newPerson = RegisteredPerson(
        id: _uuid.v4(),
        name: name,
        imagePaths: savedImagePaths,
        features: const [], // 空のまま保存
        createdAt: DateTime.now(),
      );

      final updatedPersons = [...state.persons, newPerson];
      state = state.copyWith(persons: updatedPersons);

      await _saveData();
    } catch (e) {
      state = state.copyWith(error: '登録エラー: $e');
    }
  }

  /// 人物を削除
  Future<void> deletePerson(String personId) async {
    try {
      final personIndex = state.persons.indexWhere((p) => p.id == personId);
      if (personIndex == -1) return;

      final person = state.persons[personIndex];

      // 画像ファイルを削除
      for (final path in person.imagePaths) {
        final file = File(path);
        if (await file.exists()) {
          await file.delete();
        }
      }

      // 動画フォルダを削除
      final directory = await getApplicationDocumentsDirectory();
      final personDir = Directory('${directory.path}/persons/$personId');
      if (await personDir.exists()) {
        await personDir.delete(recursive: true);
      }

      final updatedPersons = List<RegisteredPerson>.from(state.persons)
        ..removeAt(personIndex);

      // 関連する分析結果も削除
      final updatedResults = state.results
          .where((r) => r.personId != personId)
          .toList();

      state = state.copyWith(persons: updatedPersons, results: updatedResults);

      await _saveData();
    } catch (e) {
      state = state.copyWith(error: '削除エラー: $e');
    }
  }

  /// 既存の人物に写真を追加
  ///
  /// [personId] 対象の人物ID
  /// [imageFiles] 追加する画像ファイルのリスト
  ///
  /// 画像はローカルストレージにコピーして保存され、
  /// 特徴量は次回の分析時に再抽出されるようにクリアされる。
  Future<void> addPhotosToPerson(String personId, List<File> imageFiles) async {
    try {
      // 対象の人物を検索
      final personIndex = state.persons.indexWhere((p) => p.id == personId);
      if (personIndex == -1) {
        state = state.copyWith(error: '対象の人物が見つかりません');
        return;
      }

      final person = state.persons[personIndex];
      final directory = await getApplicationDocumentsDirectory();
      final newImagePaths = <String>[];

      // 新しい画像をローカルストレージに保存
      for (final imageFile in imageFiles) {
        final fileName = 'ref_${_uuid.v4()}_${imageFile.uri.pathSegments.last}';
        final savedImage = await imageFile.copy('${directory.path}/$fileName');
        newImagePaths.add(savedImage.path);
      }

      if (newImagePaths.isEmpty) {
        return; // 追加する画像がない場合は何もしない
      }

      // 既存の画像パスに新しい画像パスを追加
      final updatedImagePaths = [...person.imagePaths, ...newImagePaths];

      // 特徴量を空にして、次回の分析時に再抽出されるようにする
      final updatedPerson = person.copyWith(
        imagePaths: updatedImagePaths,
        features: const [], // 特徴量をクリアして再抽出を促す
      );

      // 人物リストを更新
      final updatedPersons = List<RegisteredPerson>.from(state.persons);
      updatedPersons[personIndex] = updatedPerson;

      state = state.copyWith(persons: updatedPersons);
      await _saveData();
    } catch (e) {
      state = state.copyWith(error: '写真追加エラー: $e');
    }
  }

  /// 人物から特定の写真を削除
  ///
  /// [personId] 対象の人物ID
  /// [imagePath] 削除する画像のパス
  Future<void> deletePhotoFromPerson(String personId, String imagePath) async {
    try {
      final personIndex = state.persons.indexWhere((p) => p.id == personId);
      if (personIndex == -1) {
        return;
      }

      final person = state.persons[personIndex];
      // パスリストから削除
      final updatedImagePaths = List<String>.from(person.imagePaths)
        ..remove(imagePath);

      // 画像ファイルを削除
      final file = File(imagePath);
      if (await file.exists()) {
        await file.delete();
      }

      // 画像がなくなった場合でも、人物自体は残す（名前などは維持）
      // 特徴量はクリアして再抽出（削除した画像の特徴が含まれている可能性があるため、全再計算が安全）
      final updatedPerson = person.copyWith(
        imagePaths: updatedImagePaths,
        features: const [],
      );

      final updatedPersons = List<RegisteredPerson>.from(state.persons);
      updatedPersons[personIndex] = updatedPerson;

      state = state.copyWith(persons: updatedPersons);
      await _saveData();
    } catch (e) {
      state = state.copyWith(error: '写真削除エラー: $e');
    }
  }

  /// 登録済み人物の特徴抽出（未抽出の場合のみ）
  ///
  /// 人物登録時には画像保存のみを行い、特徴抽出は分析開始時に行うため、
  /// このメソッドで特徴が未抽出の人物に対して特徴抽出を実行する。
  Future<void> _extractFeaturesForPersons() async {
    final updatedPersons = <RegisteredPerson>[];
    bool hasUpdates = false;

    for (final person in state.persons) {
      // すでに特徴が抽出されている場合はスキップ
      if (person.features.isNotEmpty) {
        updatedPersons.add(person);
        continue;
      }

      // 特徴抽出が必要
      final features = <List<double>>[];
      final validImagePaths = <String>[];

      for (final imagePath in person.imagePaths) {
        final imageFile = File(imagePath);
        if (!await imageFile.exists()) continue;

        try {
          // 人物検出
          final detections = await _detectionService!.detectPeople(imageFile);
          if (detections.isEmpty) continue;

          // 最も信頼度の高い検出結果を使用
          final bestDetection = detections.reduce(
            (a, b) => a.confidence > b.confidence ? a : b,
          );

          // 特徴抽出
          final feature = await _detectionService!.extractEmbedding(
            imageFile,
            bestDetection,
          );

          if (feature != null) {
            features.add(feature);
            validImagePaths.add(imagePath);
          }
        } catch (e) {
          print('特徴抽出エラー ($imagePath): $e');
        }
      }

      if (features.isNotEmpty) {
        // 特徴抽出成功：更新した人物データを追加
        updatedPersons.add(
          person.copyWith(features: features, imagePaths: validImagePaths),
        );
        hasUpdates = true;
      } else {
        // 特徴抽出失敗：元のデータを保持
        updatedPersons.add(person);
      }
    }

    // 更新があった場合のみ状態を更新
    if (hasUpdates) {
      state = state.copyWith(persons: updatedPersons);
      await _saveData();
    }
  }

  /// 動画を分析
  ///
  /// 分析開始時に登録済み人物の特徴抽出を行い、その後動画フレームと照合する。
  Future<void> analyzeVideos(
    List<File> videoFiles, {
    double threshold = 0.6,
    int intervalMs = 1000,
  }) async {
    if (!state.isInitialized) await initialize();

    if (state.persons.isEmpty) {
      state = state.copyWith(error: '先に人物を登録してください');
      return;
    }

    try {
      state = state.copyWith(isProcessing: true, error: null, progress: 0.0);

      // 登録済み人物の特徴抽出（未抽出の場合のみ）
      await _extractFeaturesForPersons();

      final newResults = <AnalysisResultEntity>[];
      int processedVideos = 0;

      final directory = await getApplicationDocumentsDirectory();

      for (final videoFile in videoFiles) {
        // save video to app directory
        final fileName =
            'analyzed_${_uuid.v4()}_${videoFile.uri.pathSegments.last}';
        final savedVideo = await videoFile.copy('${directory.path}/$fileName');

        final mediaInfo = await VideoCompress.getMediaInfo(savedVideo.path);
        final durationMs = mediaInfo.duration;

        if (durationMs == null) continue;

        // この動画に対する既存の結果をクリアする（再分析の場合）
        // とりあえず今回は追加型にするか、重複を除くか。
        // シンプルに重複は許容、あるいは呼び出し元でクリアする想定。
        // ここでは単純に追加します。

        final totalSteps = (durationMs / intervalMs).ceil();

        for (int timeMs = 0; timeMs < durationMs; timeMs += intervalMs) {
          // 全体の進捗更新
          final currentVideoProgress = timeMs / durationMs;
          final totalProgress =
              (processedVideos + currentVideoProgress) / videoFiles.length;
          state = state.copyWith(progress: totalProgress);

          // フレーム抽出
          final fileName = await VideoThumbnail.thumbnailFile(
            video: videoFile.path,
            timeMs: timeMs,
            quality: 50,
            imageFormat: ImageFormat.JPEG,
          );

          if (fileName == null) continue;
          final frameFile = File(fileName);

          try {
            final detections = await _detectionService!.detectPeople(frameFile);

            for (final detection in detections) {
              final feature = await _detectionService!.extractEmbedding(
                frameFile,
                detection,
              );

              if (feature == null) continue;

              // 登録済み人物との照合
              double bestSimilarity = -1.0;
              String? bestPersonId;

              for (final person in state.persons) {
                // その人物の登録画像全てと比較して最大値を取る
                double maxSimForPerson = -1.0;
                for (final refFeature in person.features) {
                  final sim = _detectionService!.calculateSimilarity(
                    refFeature,
                    feature,
                  );
                  if (sim > maxSimForPerson) {
                    maxSimForPerson = sim;
                  }
                }

                if (maxSimForPerson > bestSimilarity) {
                  bestSimilarity = maxSimForPerson;
                  bestPersonId = person.id;
                }
              }

              if (bestPersonId != null && bestSimilarity >= threshold) {
                // ヒット
                // サムネイルを保存する（分析結果表示用）
                // 毎回保存すると容量を食うが、結果確認には必要
                final directory = await getApplicationDocumentsDirectory();
                final thumbName = 'res_${_uuid.v4()}.jpg';
                final savedThumb = await frameFile.copy(
                  '${directory.path}/$thumbName',
                );

                newResults.add(
                  AnalysisResultEntity(
                    id: _uuid.v4(),
                    personId: bestPersonId,
                    videoPath: savedVideo.path,
                    timestampMs: timeMs,
                    similarity: bestSimilarity,
                    detection: detection,
                    thumbnailPath: savedThumb.path,
                  ),
                );
              }
            }
          } finally {
            if (await frameFile.exists()) {
              await frameFile.delete();
            }
          }
        }
        processedVideos++;
      }

      // 結果を結合して保存
      // IDが重複することはないが、既存結果に追加する形
      // 結果を結合して保存
      // IDが重複することはないが、既存結果に追加する形

      // 人物ごとに動画を保存し直す
      final updatedResults = <AnalysisResultEntity>[];

      for (final result in newResults) {
        // この結果に関連する人物ID
        final personId = result.personId;
        final personDir = Directory(
          '${directory.path}/persons/$personId/videos',
        );
        if (!await personDir.exists()) {
          await personDir.create(recursive: true);
        }

        final originalVideoFile = File(result.videoPath);
        final fileName = originalVideoFile.uri.pathSegments.last;
        final newVideoPath = '${personDir.path}/$fileName';

        // すでに存在しない場合のみコピー
        final newVideoFile = File(newVideoPath);
        if (!await newVideoFile.exists()) {
          await originalVideoFile.copy(newVideoPath);
        }

        updatedResults.add(result.copyWith(videoPath: newVideoPath));
      }

      // 既存の結果と、パスを更新した新規結果を結合
      final finalResults = [...state.results, ...updatedResults];

      state = state.copyWith(
        isProcessing: false,
        results: finalResults,
        progress: 1.0,
      );

      await _saveData();
    } catch (e) {
      state = state.copyWith(isProcessing: false, error: '分析エラー: $e');
    }
  }

  /// 結果をクリア
  Future<void> clearResults() async {
    // サムネイル画像の削除などが必要
    for (final res in state.results) {
      if (res.thumbnailPath != null) {
        final f = File(res.thumbnailPath!);
        if (await f.exists()) await f.delete();
      }
    }

    state = state.copyWith(results: []);
    await _saveData();
  }
}
