// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detection_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DetectionResult {

 double get x; double get y; double get width; double get height; double get confidence; String get label;// "person" usually
 List<double>? get embedding;
/// Create a copy of DetectionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetectionResultCopyWith<DetectionResult> get copyWith => _$DetectionResultCopyWithImpl<DetectionResult>(this as DetectionResult, _$identity);

  /// Serializes this DetectionResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DetectionResult&&(identical(other.x, x) || other.x == x)&&(identical(other.y, y) || other.y == y)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.confidence, confidence) || other.confidence == confidence)&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other.embedding, embedding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,x,y,width,height,confidence,label,const DeepCollectionEquality().hash(embedding));

@override
String toString() {
  return 'DetectionResult(x: $x, y: $y, width: $width, height: $height, confidence: $confidence, label: $label, embedding: $embedding)';
}


}

/// @nodoc
abstract mixin class $DetectionResultCopyWith<$Res>  {
  factory $DetectionResultCopyWith(DetectionResult value, $Res Function(DetectionResult) _then) = _$DetectionResultCopyWithImpl;
@useResult
$Res call({
 double x, double y, double width, double height, double confidence, String label, List<double>? embedding
});




}
/// @nodoc
class _$DetectionResultCopyWithImpl<$Res>
    implements $DetectionResultCopyWith<$Res> {
  _$DetectionResultCopyWithImpl(this._self, this._then);

  final DetectionResult _self;
  final $Res Function(DetectionResult) _then;

/// Create a copy of DetectionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? x = null,Object? y = null,Object? width = null,Object? height = null,Object? confidence = null,Object? label = null,Object? embedding = freezed,}) {
  return _then(_self.copyWith(
x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as double,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,embedding: freezed == embedding ? _self.embedding : embedding // ignore: cast_nullable_to_non_nullable
as List<double>?,
  ));
}

}


/// Adds pattern-matching-related methods to [DetectionResult].
extension DetectionResultPatterns on DetectionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DetectionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DetectionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DetectionResult value)  $default,){
final _that = this;
switch (_that) {
case _DetectionResult():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DetectionResult value)?  $default,){
final _that = this;
switch (_that) {
case _DetectionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double x,  double y,  double width,  double height,  double confidence,  String label,  List<double>? embedding)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DetectionResult() when $default != null:
return $default(_that.x,_that.y,_that.width,_that.height,_that.confidence,_that.label,_that.embedding);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double x,  double y,  double width,  double height,  double confidence,  String label,  List<double>? embedding)  $default,) {final _that = this;
switch (_that) {
case _DetectionResult():
return $default(_that.x,_that.y,_that.width,_that.height,_that.confidence,_that.label,_that.embedding);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double x,  double y,  double width,  double height,  double confidence,  String label,  List<double>? embedding)?  $default,) {final _that = this;
switch (_that) {
case _DetectionResult() when $default != null:
return $default(_that.x,_that.y,_that.width,_that.height,_that.confidence,_that.label,_that.embedding);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DetectionResult implements DetectionResult {
  const _DetectionResult({required this.x, required this.y, required this.width, required this.height, required this.confidence, required this.label, final  List<double>? embedding}): _embedding = embedding;
  factory _DetectionResult.fromJson(Map<String, dynamic> json) => _$DetectionResultFromJson(json);

@override final  double x;
@override final  double y;
@override final  double width;
@override final  double height;
@override final  double confidence;
@override final  String label;
// "person" usually
 final  List<double>? _embedding;
// "person" usually
@override List<double>? get embedding {
  final value = _embedding;
  if (value == null) return null;
  if (_embedding is EqualUnmodifiableListView) return _embedding;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of DetectionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DetectionResultCopyWith<_DetectionResult> get copyWith => __$DetectionResultCopyWithImpl<_DetectionResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DetectionResultToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DetectionResult&&(identical(other.x, x) || other.x == x)&&(identical(other.y, y) || other.y == y)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.confidence, confidence) || other.confidence == confidence)&&(identical(other.label, label) || other.label == label)&&const DeepCollectionEquality().equals(other._embedding, _embedding));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,x,y,width,height,confidence,label,const DeepCollectionEquality().hash(_embedding));

@override
String toString() {
  return 'DetectionResult(x: $x, y: $y, width: $width, height: $height, confidence: $confidence, label: $label, embedding: $embedding)';
}


}

/// @nodoc
abstract mixin class _$DetectionResultCopyWith<$Res> implements $DetectionResultCopyWith<$Res> {
  factory _$DetectionResultCopyWith(_DetectionResult value, $Res Function(_DetectionResult) _then) = __$DetectionResultCopyWithImpl;
@override @useResult
$Res call({
 double x, double y, double width, double height, double confidence, String label, List<double>? embedding
});




}
/// @nodoc
class __$DetectionResultCopyWithImpl<$Res>
    implements _$DetectionResultCopyWith<$Res> {
  __$DetectionResultCopyWithImpl(this._self, this._then);

  final _DetectionResult _self;
  final $Res Function(_DetectionResult) _then;

/// Create a copy of DetectionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? x = null,Object? y = null,Object? width = null,Object? height = null,Object? confidence = null,Object? label = null,Object? embedding = freezed,}) {
  return _then(_DetectionResult(
x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as double,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as double,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as double,confidence: null == confidence ? _self.confidence : confidence // ignore: cast_nullable_to_non_nullable
as double,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,embedding: freezed == embedding ? _self._embedding : embedding // ignore: cast_nullable_to_non_nullable
as List<double>?,
  ));
}


}

// dart format on
