import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'model_downloader_service.g.dart';

/// モデルファイルのダウンロード・キャッシュ管理サービス
@Riverpod(keepAlive: true)
ModelDownloaderService modelDownloaderService(Ref ref) {
  return ModelDownloaderService();
}

class ModelDownloaderService {
  /// Supabase Storageのバケット名
  static const String _bucketName = 'ml-models';

  /// ダウンロード対象のモデルファイル一覧
  static const List<String> requiredModels = ['yolo.tflite', 'osnet.tflite'];

  /// モデルファイルのキャッシュディレクトリを取得
  Future<Directory> _getCacheDirectory() async {
    final appDir = await getApplicationDocumentsDirectory();
    final modelDir = Directory('${appDir.path}/models');
    if (!await modelDir.exists()) {
      await modelDir.create(recursive: true);
    }
    return modelDir;
  }

  /// モデルファイルのローカルパスを取得
  Future<String> getModelPath(String modelName) async {
    final cacheDir = await _getCacheDirectory();
    return '${cacheDir.path}/$modelName';
  }

  /// モデルがローカルにキャッシュされているか確認
  Future<bool> isModelCached(String modelName) async {
    final path = await getModelPath(modelName);
    return File(path).exists();
  }

  /// 必要なモデルがすべてキャッシュされているか確認
  Future<bool> areAllModelsCached() async {
    for (final model in requiredModels) {
      if (!await isModelCached(model)) {
        return false;
      }
    }
    return true;
  }

  /// Supabase Storageからモデルをダウンロード
  Future<File> downloadModel(
    String modelName, {
    void Function(double progress)? onProgress,
  }) async {
    final path = await getModelPath(modelName);
    final file = File(path);

    // すでにキャッシュされている場合はスキップ
    if (await file.exists()) {
      debugPrint('Model $modelName already cached at $path');
      return file;
    }

    try {
      debugPrint('Downloading model: $modelName');

      // Supabase Storageからダウンロード
      final supabase = Supabase.instance.client;
      final bytes = await supabase.storage
          .from(_bucketName)
          .download(modelName);

      // ローカルに保存
      await file.writeAsBytes(bytes);
      debugPrint('Model $modelName downloaded to $path');

      onProgress?.call(1.0);
      return file;
    } catch (e) {
      debugPrint('Error downloading model $modelName: $e');
      rethrow;
    }
  }

  /// すべての必要なモデルをダウンロード
  Future<void> downloadAllModels({
    void Function(String modelName, double progress)? onProgress,
  }) async {
    for (int i = 0; i < requiredModels.length; i++) {
      final modelName = requiredModels[i];
      final overallProgress = i / requiredModels.length;

      onProgress?.call(modelName, overallProgress);

      await downloadModel(
        modelName,
        onProgress: (p) {
          final itemProgress = (i + p) / requiredModels.length;
          onProgress?.call(modelName, itemProgress);
        },
      );
    }
    onProgress?.call('完了', 1.0);
  }

  /// キャッシュをクリア
  Future<void> clearCache() async {
    final cacheDir = await _getCacheDirectory();
    if (await cacheDir.exists()) {
      await cacheDir.delete(recursive: true);
      debugPrint('Model cache cleared');
    }
  }
}
