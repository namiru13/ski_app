// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'video_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VideoModel _$VideoModelFromJson(Map<String, dynamic> json) => _VideoModel(
  id: json['id'] as String,
  userId: json['user_id'] as String,
  videoUrl: json['video_url'] as String,
  thumbnailUrl: json['thumbnail_url'] as String,
  title: json['title'] as String,
  description: json['description'] as String? ?? '',
  createdAt: DateTime.parse(json['created_at'] as String),
  likes: (json['likes'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$VideoModelToJson(_VideoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'video_url': instance.videoUrl,
      'thumbnail_url': instance.thumbnailUrl,
      'title': instance.title,
      'description': instance.description,
      'created_at': instance.createdAt.toIso8601String(),
      'likes': instance.likes,
    };
