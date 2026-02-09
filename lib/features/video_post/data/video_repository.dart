import 'dart:io';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ski_app/features/video_post/domain/video_model.dart';

part 'video_repository.g.dart';

@Riverpod(keepAlive: true)
VideoRepository videoRepository(Ref ref) {
  throw UnimplementedError(
    'videoRepositoryProvider must be overridden in main.dart',
  );
}

abstract class VideoRepository {
  Future<void> uploadVideo({
    required File videoFile,
    required String userId,
    required String title,
    required String description,
  });

  Stream<List<VideoModel>> getVideos();
}
