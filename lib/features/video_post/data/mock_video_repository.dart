import 'dart:io';

import 'package:ski_app/features/video_post/data/video_repository.dart';
import 'package:ski_app/features/video_post/domain/video_model.dart';

class MockVideoRepository implements VideoRepository {
  @override
  Stream<List<VideoModel>> getVideos() {
    return Stream.value([]);
  }

  @override
  Future<void> uploadVideo({
    required File videoFile,
    required String userId,
    required String title,
    required String description,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
  }
}
