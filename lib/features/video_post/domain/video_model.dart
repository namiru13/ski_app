import 'package:freezed_annotation/freezed_annotation.dart';

part 'video_model.freezed.dart';
part 'video_model.g.dart';

@freezed
sealed class VideoModel with _$VideoModel {
  // Supabaseのデータベースはスネークケース（user_id, video_url等）を使用するため、
  // @JsonKeyアノテーションでDartのキャメルケースフィールドとマッピングする
  const factory VideoModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    @JsonKey(name: 'video_url') required String videoUrl,
    @JsonKey(name: 'thumbnail_url') required String thumbnailUrl,
    required String title,
    @Default('') String description,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @Default(0) int likes,
  }) = _VideoModel;

  factory VideoModel.fromJson(Map<String, dynamic> json) =>
      _$VideoModelFromJson(json);
}
