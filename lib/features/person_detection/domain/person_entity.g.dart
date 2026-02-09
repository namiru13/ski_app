// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'person_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegisteredPerson _$RegisteredPersonFromJson(Map<String, dynamic> json) =>
    _RegisteredPerson(
      id: json['id'] as String,
      name: json['name'] as String,
      imagePaths: (json['imagePaths'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      features: (json['features'] as List<dynamic>)
          .map(
            (e) =>
                (e as List<dynamic>).map((e) => (e as num).toDouble()).toList(),
          )
          .toList(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$RegisteredPersonToJson(_RegisteredPerson instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'imagePaths': instance.imagePaths,
      'features': instance.features,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

_AnalysisResultEntity _$AnalysisResultEntityFromJson(
  Map<String, dynamic> json,
) => _AnalysisResultEntity(
  id: json['id'] as String,
  personId: json['personId'] as String,
  videoPath: json['videoPath'] as String,
  timestampMs: (json['timestampMs'] as num).toInt(),
  similarity: (json['similarity'] as num).toDouble(),
  detection: DetectionResult.fromJson(
    json['detection'] as Map<String, dynamic>,
  ),
  thumbnailPath: json['thumbnailPath'] as String?,
);

Map<String, dynamic> _$AnalysisResultEntityToJson(
  _AnalysisResultEntity instance,
) => <String, dynamic>{
  'id': instance.id,
  'personId': instance.personId,
  'videoPath': instance.videoPath,
  'timestampMs': instance.timestampMs,
  'similarity': instance.similarity,
  'detection': instance.detection,
  'thumbnailPath': instance.thumbnailPath,
};
