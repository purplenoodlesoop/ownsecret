// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'one_time_code.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OneTimeCode {

 String get secret; Algorithm get algorithm; int get digits; int get period;
/// Create a copy of OneTimeCode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OneTimeCodeCopyWith<OneTimeCode> get copyWith => _$OneTimeCodeCopyWithImpl<OneTimeCode>(this as OneTimeCode, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OneTimeCode;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OneTimeCode&&(identical(other.secret, _this.secret) || other.secret == _this.secret)&&(identical(other.algorithm, _this.algorithm) || other.algorithm == _this.algorithm)&&(identical(other.digits, _this.digits) || other.digits == _this.digits)&&(identical(other.period, _this.period) || other.period == _this.period));
}


@override
int get hashCode {
  final _this = this as OneTimeCode;
  return Object.hash(runtimeType,_this.secret,_this.algorithm,_this.digits,_this.period);
}



}

/// @nodoc
abstract mixin class $OneTimeCodeCopyWith<$Res>  {
  factory $OneTimeCodeCopyWith(OneTimeCode value, $Res Function(OneTimeCode) _then) = _$OneTimeCodeCopyWithImpl;
@useResult
$Res call({
 String secret, Algorithm algorithm, int digits, int period
});




}
/// @nodoc
class _$OneTimeCodeCopyWithImpl<$Res>
    implements $OneTimeCodeCopyWith<$Res> {
  _$OneTimeCodeCopyWithImpl(this._self, this._then);

  final OneTimeCode _self;
  final $Res Function(OneTimeCode) _then;

/// Create a copy of OneTimeCode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? secret = null,Object? algorithm = null,Object? digits = null,Object? period = null,}) {
  return _then(OneTimeCode(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,algorithm: null == algorithm ? _self.algorithm : algorithm // ignore: cast_nullable_to_non_nullable
as Algorithm,digits: null == digits ? _self.digits : digits // ignore: cast_nullable_to_non_nullable
as int,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OneTimeCode].
extension OneTimeCodePatterns on OneTimeCode {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OneTimeCode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OneTimeCode() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OneTimeCode value)  $default,){
final _that = this;
switch (_that) {
case _OneTimeCode():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OneTimeCode value)?  $default,){
final _that = this;
switch (_that) {
case _OneTimeCode() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String secret,  Algorithm algorithm,  int digits,  int period)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OneTimeCode() when $default != null:
return $default(_that.secret,_that.algorithm,_that.digits,_that.period);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String secret,  Algorithm algorithm,  int digits,  int period)  $default,) {final _that = this;
switch (_that) {
case _OneTimeCode():
return $default(_that.secret,_that.algorithm,_that.digits,_that.period);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String secret,  Algorithm algorithm,  int digits,  int period)?  $default,) {final _that = this;
switch (_that) {
case _OneTimeCode() when $default != null:
return $default(_that.secret,_that.algorithm,_that.digits,_that.period);case _:
  return null;

}
}

}

/// @nodoc


class _OneTimeCode extends OneTimeCode {
  const _OneTimeCode({required this.secret, required this.algorithm, required this.digits, required this.period}): super._();
  

@override final  String secret;
@override final  Algorithm algorithm;
@override final  int digits;
@override final  int period;

/// Create a copy of OneTimeCode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OneTimeCodeCopyWith<_OneTimeCode> get copyWith => __$OneTimeCodeCopyWithImpl<_OneTimeCode>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OneTimeCode&&(identical(other.secret, secret) || other.secret == secret)&&(identical(other.algorithm, algorithm) || other.algorithm == algorithm)&&(identical(other.digits, digits) || other.digits == digits)&&(identical(other.period, period) || other.period == period));
}


@override
int get hashCode {
    return Object.hash(runtimeType,secret,algorithm,digits,period);
}



}

/// @nodoc
abstract mixin class _$OneTimeCodeCopyWith<$Res> implements $OneTimeCodeCopyWith<$Res> {
  factory _$OneTimeCodeCopyWith(_OneTimeCode value, $Res Function(_OneTimeCode) _then) = __$OneTimeCodeCopyWithImpl;
@override @useResult
$Res call({
 String secret, Algorithm algorithm, int digits, int period
});




}
/// @nodoc
class __$OneTimeCodeCopyWithImpl<$Res>
    implements _$OneTimeCodeCopyWith<$Res> {
  __$OneTimeCodeCopyWithImpl(this._self, this._then);

  final _OneTimeCode _self;
  final $Res Function(_OneTimeCode) _then;

/// Create a copy of OneTimeCode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? secret = null,Object? algorithm = null,Object? digits = null,Object? period = null,}) {
  return _then(_OneTimeCode(
secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as String,algorithm: null == algorithm ? _self.algorithm : algorithm // ignore: cast_nullable_to_non_nullable
as Algorithm,digits: null == digits ? _self.digits : digits // ignore: cast_nullable_to_non_nullable
as int,period: null == period ? _self.period : period // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
