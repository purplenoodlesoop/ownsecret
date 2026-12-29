// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recognition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Recognition {

 String get words; Answer? get answer;
/// Create a copy of Recognition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecognitionCopyWith<Recognition> get copyWith => _$RecognitionCopyWithImpl<Recognition>(this as Recognition, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Recognition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Recognition&&(identical(other.words, _this.words) || other.words == _this.words)&&(identical(other.answer, _this.answer) || other.answer == _this.answer));
}


@override
int get hashCode {
  final _this = this as Recognition;
  return Object.hash(runtimeType,_this.words,_this.answer);
}

@override
String toString() {
  final _this = this as Recognition;
  return 'Recognition(words: ${_this.words}, answer: ${_this.answer})';
}


}

/// @nodoc
abstract mixin class $RecognitionCopyWith<$Res>  {
  factory $RecognitionCopyWith(Recognition value, $Res Function(Recognition) _then) = _$RecognitionCopyWithImpl;
@useResult
$Res call({
 String words, Answer? answer
});




}
/// @nodoc
class _$RecognitionCopyWithImpl<$Res>
    implements $RecognitionCopyWith<$Res> {
  _$RecognitionCopyWithImpl(this._self, this._then);

  final Recognition _self;
  final $Res Function(Recognition) _then;

/// Create a copy of Recognition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? words = null,Object? answer = freezed,}) {
  return _then(Recognition(
words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as String,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as Answer?,
  ));
}

}


/// Adds pattern-matching-related methods to [Recognition].
extension RecognitionPatterns on Recognition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Recognition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Recognition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Recognition value)  $default,){
final _that = this;
switch (_that) {
case _Recognition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Recognition value)?  $default,){
final _that = this;
switch (_that) {
case _Recognition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String words,  Answer? answer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Recognition() when $default != null:
return $default(_that.words,_that.answer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String words,  Answer? answer)  $default,) {final _that = this;
switch (_that) {
case _Recognition():
return $default(_that.words,_that.answer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String words,  Answer? answer)?  $default,) {final _that = this;
switch (_that) {
case _Recognition() when $default != null:
return $default(_that.words,_that.answer);case _:
  return null;

}
}

}

/// @nodoc


class _Recognition extends Recognition {
  const _Recognition({this.words = "", this.answer}): super._();
  

@override@JsonKey() final  String words;
@override final  Answer? answer;

/// Create a copy of Recognition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecognitionCopyWith<_Recognition> get copyWith => __$RecognitionCopyWithImpl<_Recognition>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Recognition&&(identical(other.words, words) || other.words == words)&&(identical(other.answer, answer) || other.answer == answer));
}


@override
int get hashCode {
    return Object.hash(runtimeType,words,answer);
}

@override
String toString() {
    return 'Recognition(words: $words, answer: $answer)';
}


}

/// @nodoc
abstract mixin class _$RecognitionCopyWith<$Res> implements $RecognitionCopyWith<$Res> {
  factory _$RecognitionCopyWith(_Recognition value, $Res Function(_Recognition) _then) = __$RecognitionCopyWithImpl;
@override @useResult
$Res call({
 String words, Answer? answer
});




}
/// @nodoc
class __$RecognitionCopyWithImpl<$Res>
    implements _$RecognitionCopyWith<$Res> {
  __$RecognitionCopyWithImpl(this._self, this._then);

  final _Recognition _self;
  final $Res Function(_Recognition) _then;

/// Create a copy of Recognition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? words = null,Object? answer = freezed,}) {
  return _then(_Recognition(
words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as String,answer: freezed == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as Answer?,
  ));
}


}

// dart format on
