// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'person_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RegisteredPerson {

 String get id; String get name; List<String> get imagePaths;// stored locally
 List<List<double>> get features; DateTime? get createdAt;
/// Create a copy of RegisteredPerson
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RegisteredPersonCopyWith<RegisteredPerson> get copyWith => _$RegisteredPersonCopyWithImpl<RegisteredPerson>(this as RegisteredPerson, _$identity);

  /// Serializes this RegisteredPerson to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisteredPerson&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.imagePaths, imagePaths)&&const DeepCollectionEquality().equals(other.features, features)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(imagePaths),const DeepCollectionEquality().hash(features),createdAt);

@override
String toString() {
  return 'RegisteredPerson(id: $id, name: $name, imagePaths: $imagePaths, features: $features, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $RegisteredPersonCopyWith<$Res>  {
  factory $RegisteredPersonCopyWith(RegisteredPerson value, $Res Function(RegisteredPerson) _then) = _$RegisteredPersonCopyWithImpl;
@useResult
$Res call({
 String id, String name, List<String> imagePaths, List<List<double>> features, DateTime? createdAt
});




}
/// @nodoc
class _$RegisteredPersonCopyWithImpl<$Res>
    implements $RegisteredPersonCopyWith<$Res> {
  _$RegisteredPersonCopyWithImpl(this._self, this._then);

  final RegisteredPerson _self;
  final $Res Function(RegisteredPerson) _then;

/// Create a copy of RegisteredPerson
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? imagePaths = null,Object? features = null,Object? createdAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,imagePaths: null == imagePaths ? _self.imagePaths : imagePaths // ignore: cast_nullable_to_non_nullable
as List<String>,features: null == features ? _self.features : features // ignore: cast_nullable_to_non_nullable
as List<List<double>>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [RegisteredPerson].
extension RegisteredPersonPatterns on RegisteredPerson {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RegisteredPerson value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisteredPerson() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RegisteredPerson value)  $default,){
final _that = this;
switch (_that) {
case _RegisteredPerson():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RegisteredPerson value)?  $default,){
final _that = this;
switch (_that) {
case _RegisteredPerson() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  List<String> imagePaths,  List<List<double>> features,  DateTime? createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RegisteredPerson() when $default != null:
return $default(_that.id,_that.name,_that.imagePaths,_that.features,_that.createdAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  List<String> imagePaths,  List<List<double>> features,  DateTime? createdAt)  $default,) {final _that = this;
switch (_that) {
case _RegisteredPerson():
return $default(_that.id,_that.name,_that.imagePaths,_that.features,_that.createdAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  List<String> imagePaths,  List<List<double>> features,  DateTime? createdAt)?  $default,) {final _that = this;
switch (_that) {
case _RegisteredPerson() when $default != null:
return $default(_that.id,_that.name,_that.imagePaths,_that.features,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RegisteredPerson implements RegisteredPerson {
  const _RegisteredPerson({required this.id, required this.name, required final  List<String> imagePaths, required final  List<List<double>> features, this.createdAt}): _imagePaths = imagePaths,_features = features;
  factory _RegisteredPerson.fromJson(Map<String, dynamic> json) => _$RegisteredPersonFromJson(json);

@override final  String id;
@override final  String name;
 final  List<String> _imagePaths;
@override List<String> get imagePaths {
  if (_imagePaths is EqualUnmodifiableListView) return _imagePaths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_imagePaths);
}

// stored locally
 final  List<List<double>> _features;
// stored locally
@override List<List<double>> get features {
  if (_features is EqualUnmodifiableListView) return _features;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_features);
}

@override final  DateTime? createdAt;

/// Create a copy of RegisteredPerson
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisteredPersonCopyWith<_RegisteredPerson> get copyWith => __$RegisteredPersonCopyWithImpl<_RegisteredPerson>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RegisteredPersonToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisteredPerson&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._imagePaths, _imagePaths)&&const DeepCollectionEquality().equals(other._features, _features)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_imagePaths),const DeepCollectionEquality().hash(_features),createdAt);

@override
String toString() {
  return 'RegisteredPerson(id: $id, name: $name, imagePaths: $imagePaths, features: $features, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$RegisteredPersonCopyWith<$Res> implements $RegisteredPersonCopyWith<$Res> {
  factory _$RegisteredPersonCopyWith(_RegisteredPerson value, $Res Function(_RegisteredPerson) _then) = __$RegisteredPersonCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, List<String> imagePaths, List<List<double>> features, DateTime? createdAt
});




}
/// @nodoc
class __$RegisteredPersonCopyWithImpl<$Res>
    implements _$RegisteredPersonCopyWith<$Res> {
  __$RegisteredPersonCopyWithImpl(this._self, this._then);

  final _RegisteredPerson _self;
  final $Res Function(_RegisteredPerson) _then;

/// Create a copy of RegisteredPerson
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? imagePaths = null,Object? features = null,Object? createdAt = freezed,}) {
  return _then(_RegisteredPerson(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,imagePaths: null == imagePaths ? _self._imagePaths : imagePaths // ignore: cast_nullable_to_non_nullable
as List<String>,features: null == features ? _self._features : features // ignore: cast_nullable_to_non_nullable
as List<List<double>>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$AnalysisResultEntity {

 String get id; String get personId; String get videoPath; int get timestampMs; double get similarity; DetectionResult get detection; String? get thumbnailPath;
/// Create a copy of AnalysisResultEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalysisResultEntityCopyWith<AnalysisResultEntity> get copyWith => _$AnalysisResultEntityCopyWithImpl<AnalysisResultEntity>(this as AnalysisResultEntity, _$identity);

  /// Serializes this AnalysisResultEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisResultEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.personId, personId) || other.personId == personId)&&(identical(other.videoPath, videoPath) || other.videoPath == videoPath)&&(identical(other.timestampMs, timestampMs) || other.timestampMs == timestampMs)&&(identical(other.similarity, similarity) || other.similarity == similarity)&&(identical(other.detection, detection) || other.detection == detection)&&(identical(other.thumbnailPath, thumbnailPath) || other.thumbnailPath == thumbnailPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,personId,videoPath,timestampMs,similarity,detection,thumbnailPath);

@override
String toString() {
  return 'AnalysisResultEntity(id: $id, personId: $personId, videoPath: $videoPath, timestampMs: $timestampMs, similarity: $similarity, detection: $detection, thumbnailPath: $thumbnailPath)';
}


}

/// @nodoc
abstract mixin class $AnalysisResultEntityCopyWith<$Res>  {
  factory $AnalysisResultEntityCopyWith(AnalysisResultEntity value, $Res Function(AnalysisResultEntity) _then) = _$AnalysisResultEntityCopyWithImpl;
@useResult
$Res call({
 String id, String personId, String videoPath, int timestampMs, double similarity, DetectionResult detection, String? thumbnailPath
});


$DetectionResultCopyWith<$Res> get detection;

}
/// @nodoc
class _$AnalysisResultEntityCopyWithImpl<$Res>
    implements $AnalysisResultEntityCopyWith<$Res> {
  _$AnalysisResultEntityCopyWithImpl(this._self, this._then);

  final AnalysisResultEntity _self;
  final $Res Function(AnalysisResultEntity) _then;

/// Create a copy of AnalysisResultEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? personId = null,Object? videoPath = null,Object? timestampMs = null,Object? similarity = null,Object? detection = null,Object? thumbnailPath = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,personId: null == personId ? _self.personId : personId // ignore: cast_nullable_to_non_nullable
as String,videoPath: null == videoPath ? _self.videoPath : videoPath // ignore: cast_nullable_to_non_nullable
as String,timestampMs: null == timestampMs ? _self.timestampMs : timestampMs // ignore: cast_nullable_to_non_nullable
as int,similarity: null == similarity ? _self.similarity : similarity // ignore: cast_nullable_to_non_nullable
as double,detection: null == detection ? _self.detection : detection // ignore: cast_nullable_to_non_nullable
as DetectionResult,thumbnailPath: freezed == thumbnailPath ? _self.thumbnailPath : thumbnailPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AnalysisResultEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetectionResultCopyWith<$Res> get detection {
  
  return $DetectionResultCopyWith<$Res>(_self.detection, (value) {
    return _then(_self.copyWith(detection: value));
  });
}
}


/// Adds pattern-matching-related methods to [AnalysisResultEntity].
extension AnalysisResultEntityPatterns on AnalysisResultEntity {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnalysisResultEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnalysisResultEntity() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnalysisResultEntity value)  $default,){
final _that = this;
switch (_that) {
case _AnalysisResultEntity():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnalysisResultEntity value)?  $default,){
final _that = this;
switch (_that) {
case _AnalysisResultEntity() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String personId,  String videoPath,  int timestampMs,  double similarity,  DetectionResult detection,  String? thumbnailPath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnalysisResultEntity() when $default != null:
return $default(_that.id,_that.personId,_that.videoPath,_that.timestampMs,_that.similarity,_that.detection,_that.thumbnailPath);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String personId,  String videoPath,  int timestampMs,  double similarity,  DetectionResult detection,  String? thumbnailPath)  $default,) {final _that = this;
switch (_that) {
case _AnalysisResultEntity():
return $default(_that.id,_that.personId,_that.videoPath,_that.timestampMs,_that.similarity,_that.detection,_that.thumbnailPath);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String personId,  String videoPath,  int timestampMs,  double similarity,  DetectionResult detection,  String? thumbnailPath)?  $default,) {final _that = this;
switch (_that) {
case _AnalysisResultEntity() when $default != null:
return $default(_that.id,_that.personId,_that.videoPath,_that.timestampMs,_that.similarity,_that.detection,_that.thumbnailPath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnalysisResultEntity implements AnalysisResultEntity {
  const _AnalysisResultEntity({required this.id, required this.personId, required this.videoPath, required this.timestampMs, required this.similarity, required this.detection, this.thumbnailPath});
  factory _AnalysisResultEntity.fromJson(Map<String, dynamic> json) => _$AnalysisResultEntityFromJson(json);

@override final  String id;
@override final  String personId;
@override final  String videoPath;
@override final  int timestampMs;
@override final  double similarity;
@override final  DetectionResult detection;
@override final  String? thumbnailPath;

/// Create a copy of AnalysisResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnalysisResultEntityCopyWith<_AnalysisResultEntity> get copyWith => __$AnalysisResultEntityCopyWithImpl<_AnalysisResultEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnalysisResultEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalysisResultEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.personId, personId) || other.personId == personId)&&(identical(other.videoPath, videoPath) || other.videoPath == videoPath)&&(identical(other.timestampMs, timestampMs) || other.timestampMs == timestampMs)&&(identical(other.similarity, similarity) || other.similarity == similarity)&&(identical(other.detection, detection) || other.detection == detection)&&(identical(other.thumbnailPath, thumbnailPath) || other.thumbnailPath == thumbnailPath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,personId,videoPath,timestampMs,similarity,detection,thumbnailPath);

@override
String toString() {
  return 'AnalysisResultEntity(id: $id, personId: $personId, videoPath: $videoPath, timestampMs: $timestampMs, similarity: $similarity, detection: $detection, thumbnailPath: $thumbnailPath)';
}


}

/// @nodoc
abstract mixin class _$AnalysisResultEntityCopyWith<$Res> implements $AnalysisResultEntityCopyWith<$Res> {
  factory _$AnalysisResultEntityCopyWith(_AnalysisResultEntity value, $Res Function(_AnalysisResultEntity) _then) = __$AnalysisResultEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String personId, String videoPath, int timestampMs, double similarity, DetectionResult detection, String? thumbnailPath
});


@override $DetectionResultCopyWith<$Res> get detection;

}
/// @nodoc
class __$AnalysisResultEntityCopyWithImpl<$Res>
    implements _$AnalysisResultEntityCopyWith<$Res> {
  __$AnalysisResultEntityCopyWithImpl(this._self, this._then);

  final _AnalysisResultEntity _self;
  final $Res Function(_AnalysisResultEntity) _then;

/// Create a copy of AnalysisResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? personId = null,Object? videoPath = null,Object? timestampMs = null,Object? similarity = null,Object? detection = null,Object? thumbnailPath = freezed,}) {
  return _then(_AnalysisResultEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,personId: null == personId ? _self.personId : personId // ignore: cast_nullable_to_non_nullable
as String,videoPath: null == videoPath ? _self.videoPath : videoPath // ignore: cast_nullable_to_non_nullable
as String,timestampMs: null == timestampMs ? _self.timestampMs : timestampMs // ignore: cast_nullable_to_non_nullable
as int,similarity: null == similarity ? _self.similarity : similarity // ignore: cast_nullable_to_non_nullable
as double,detection: null == detection ? _self.detection : detection // ignore: cast_nullable_to_non_nullable
as DetectionResult,thumbnailPath: freezed == thumbnailPath ? _self.thumbnailPath : thumbnailPath // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AnalysisResultEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DetectionResultCopyWith<$Res> get detection {
  
  return $DetectionResultCopyWith<$Res>(_self.detection, (value) {
    return _then(_self.copyWith(detection: value));
  });
}
}

// dart format on
