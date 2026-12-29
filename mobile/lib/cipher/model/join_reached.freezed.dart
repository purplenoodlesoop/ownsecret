// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'join_reached.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JoinReached {

 Bytes get transcript; Bytes get answer; Bytes get agreed; String get code;
/// Create a copy of JoinReached
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinReachedCopyWith<JoinReached> get copyWith => _$JoinReachedCopyWithImpl<JoinReached>(this as JoinReached, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JoinReached;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinReached&&(identical(other.transcript, _this.transcript) || other.transcript == _this.transcript)&&(identical(other.answer, _this.answer) || other.answer == _this.answer)&&(identical(other.agreed, _this.agreed) || other.agreed == _this.agreed)&&(identical(other.code, _this.code) || other.code == _this.code));
}


@override
int get hashCode {
  final _this = this as JoinReached;
  return Object.hash(runtimeType,_this.transcript,_this.answer,_this.agreed,_this.code);
}

@override
String toString() {
  final _this = this as JoinReached;
  return 'JoinReached(transcript: ${_this.transcript}, answer: ${_this.answer}, agreed: ${_this.agreed}, code: ${_this.code})';
}


}

/// @nodoc
abstract mixin class $JoinReachedCopyWith<$Res>  {
  factory $JoinReachedCopyWith(JoinReached value, $Res Function(JoinReached) _then) = _$JoinReachedCopyWithImpl;
@useResult
$Res call({
 Bytes transcript, Bytes answer, Bytes agreed, String code
});




}
/// @nodoc
class _$JoinReachedCopyWithImpl<$Res>
    implements $JoinReachedCopyWith<$Res> {
  _$JoinReachedCopyWithImpl(this._self, this._then);

  final JoinReached _self;
  final $Res Function(JoinReached) _then;

/// Create a copy of JoinReached
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transcript = null,Object? answer = null,Object? agreed = null,Object? code = null,}) {
  return _then(JoinReached(
transcript: null == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as Bytes,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as Bytes,agreed: null == agreed ? _self.agreed : agreed // ignore: cast_nullable_to_non_nullable
as Bytes,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [JoinReached].
extension JoinReachedPatterns on JoinReached {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JoinReached value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JoinReached() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JoinReached value)  $default,){
final _that = this;
switch (_that) {
case _JoinReached():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JoinReached value)?  $default,){
final _that = this;
switch (_that) {
case _JoinReached() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Bytes transcript,  Bytes answer,  Bytes agreed,  String code)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JoinReached() when $default != null:
return $default(_that.transcript,_that.answer,_that.agreed,_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Bytes transcript,  Bytes answer,  Bytes agreed,  String code)  $default,) {final _that = this;
switch (_that) {
case _JoinReached():
return $default(_that.transcript,_that.answer,_that.agreed,_that.code);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Bytes transcript,  Bytes answer,  Bytes agreed,  String code)?  $default,) {final _that = this;
switch (_that) {
case _JoinReached() when $default != null:
return $default(_that.transcript,_that.answer,_that.agreed,_that.code);case _:
  return null;

}
}

}

/// @nodoc


class _JoinReached implements JoinReached {
  const _JoinReached({required this.transcript, required this.answer, required this.agreed, required this.code});
  

@override final  Bytes transcript;
@override final  Bytes answer;
@override final  Bytes agreed;
@override final  String code;

/// Create a copy of JoinReached
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JoinReachedCopyWith<_JoinReached> get copyWith => __$JoinReachedCopyWithImpl<_JoinReached>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JoinReached&&(identical(other.transcript, transcript) || other.transcript == transcript)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.agreed, agreed) || other.agreed == agreed)&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,transcript,answer,agreed,code);
}

@override
String toString() {
    return 'JoinReached(transcript: $transcript, answer: $answer, agreed: $agreed, code: $code)';
}


}

/// @nodoc
abstract mixin class _$JoinReachedCopyWith<$Res> implements $JoinReachedCopyWith<$Res> {
  factory _$JoinReachedCopyWith(_JoinReached value, $Res Function(_JoinReached) _then) = __$JoinReachedCopyWithImpl;
@override @useResult
$Res call({
 Bytes transcript, Bytes answer, Bytes agreed, String code
});




}
/// @nodoc
class __$JoinReachedCopyWithImpl<$Res>
    implements _$JoinReachedCopyWith<$Res> {
  __$JoinReachedCopyWithImpl(this._self, this._then);

  final _JoinReached _self;
  final $Res Function(_JoinReached) _then;

/// Create a copy of JoinReached
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transcript = null,Object? answer = null,Object? agreed = null,Object? code = null,}) {
  return _then(_JoinReached(
transcript: null == transcript ? _self.transcript : transcript // ignore: cast_nullable_to_non_nullable
as Bytes,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as Bytes,agreed: null == agreed ? _self.agreed : agreed // ignore: cast_nullable_to_non_nullable
as Bytes,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
