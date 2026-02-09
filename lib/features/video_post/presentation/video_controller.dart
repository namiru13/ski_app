import 'dart:io';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ski_app/features/video_post/data/video_repository.dart';
import 'package:ski_app/features/video_post/domain/video_model.dart';

part 'video_controller.g.dart';

@riverpod
class VideoFeedController extends _$VideoFeedController {
  @override
  Stream<List<VideoModel>> build() {
    return ref.read(videoRepositoryProvider).getVideos();
  }
}

@riverpod
class VideoUploadController extends _$VideoUploadController {
  @override
  FutureOr<void> build() {
    // no-op
  }

  Future<void> uploadVideo({
    required File videoFile,
    required String userId,
    required String title,
    required String description,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref
          .read(videoRepositoryProvider)
          .uploadVideo(
            videoFile: videoFile,
            userId: userId,
            title: title,
            description: description,
          ),
    );
  }
}
