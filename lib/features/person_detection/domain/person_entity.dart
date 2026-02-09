import 'dart:io';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:ski_app/features/person_detection/domain/detection_result.dart';

part 'person_entity.freezed.dart';
part 'person_entity.g.dart';

@freezed
abstract class RegisteredPerson with _$RegisteredPerson {
  const factory RegisteredPerson({
    required String id,
    required String name,
    required List<String> imagePaths, // stored locally
    required List<List<double>> features,
    DateTime? createdAt,
  }) = _RegisteredPerson;

  factory RegisteredPerson.fromJson(Map<String, dynamic> json) =>
      _$RegisteredPersonFromJson(json);
}

@freezed
abstract class AnalysisResultEntity with _$AnalysisResultEntity {
  const factory AnalysisResultEntity({
    required String id,
    required String personId,
    required String videoPath,
    required int timestampMs,
    required double similarity,
    required DetectionResult detection,
    String? thumbnailPath,
  }) = _AnalysisResultEntity;

  factory AnalysisResultEntity.fromJson(Map<String, dynamic> json) =>
      _$AnalysisResultEntityFromJson(json);
}
