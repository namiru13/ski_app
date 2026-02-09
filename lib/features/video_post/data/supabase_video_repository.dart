import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:video_compress/video_compress.dart';
import 'package:ski_app/features/video_post/data/video_repository.dart';
import 'package:ski_app/features/video_post/domain/video_model.dart';

class SupabaseVideoRepository implements VideoRepository {
  SupabaseVideoRepository(this._client);
  final SupabaseClient _client;

  @override
  Future<void> uploadVideo({
    required File videoFile,
    required String userId,
    required String title,
    required String description,
  }) async {
    // 1. Compress Video
    final MediaInfo? mediaInfo = await VideoCompress.compressVideo(
      videoFile.path,
      quality: VideoQuality.DefaultQuality,
      deleteOrigin: false,
    );

    if (mediaInfo == null || mediaInfo.file == null) {
      throw Exception('Video compression failed');
    }

    final compressedFile = mediaInfo.file!;
    final videoId = const Uuid().v4();
    final timestamp = DateTime.now().millisecondsSinceEpoch;

    // 2. Upload Video to Storage
    final videoPath = '$userId/$timestamp.mp4';
    await _client.storage
        .from('videos')
        .upload(
          videoPath,
          compressedFile,
          fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
        );

    // Get Public URL
    final videoUrl = _client.storage.from('videos').getPublicUrl(videoPath);

    // 3. Generate and Upload Thumbnail
    final thumbnailFile = await VideoCompress.getFileThumbnail(
      videoFile.path,
      quality: 50,
    );
    final thumbnailPath = '$userId/$timestamp.jpg';
    await _client.storage
        .from('thumbnails')
        .upload(
          thumbnailPath,
          thumbnailFile,
          fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
        );
    final thumbnailUrl = _client.storage
        .from('thumbnails')
        .getPublicUrl(thumbnailPath);

    // 4. Save Metadata to Supabase DB
    final video = VideoModel(
      id: videoId,
      userId: userId,
      videoUrl: videoUrl,
      thumbnailUrl: thumbnailUrl,
      title: title,
      description: description,
      createdAt: DateTime.now(),
    );

    await _client.from('videos').insert(video.toJson());
  }

  @override
  Stream<List<VideoModel>> getVideos() {
    return _client
        .from('videos')
        .select()
        // Supabaseはスネークケースのカラム名を使用するため、created_atを指定
        .order('created_at', ascending: false)
        .asStream()
        .map((data) => data.map(VideoModel.fromJson).toList());
  }
}
