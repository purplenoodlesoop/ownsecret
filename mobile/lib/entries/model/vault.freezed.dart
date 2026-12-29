// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vault.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VaultFailure {

 VaultProblem get problem; String get detail;
/// Create a copy of VaultFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VaultFailureCopyWith<VaultFailure> get copyWith => _$VaultFailureCopyWithImpl<VaultFailure>(this as VaultFailure, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VaultFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VaultFailure&&(identical(other.problem, _this.problem) || other.problem == _this.problem)&&(identical(other.detail, _this.detail) || other.detail == _this.detail));
}


@override
int get hashCode {
  final _this = this as VaultFailure;
  return Object.hash(runtimeType,_this.problem,_this.detail);
}

@override
String toString() {
  final _this = this as VaultFailure;
  return 'VaultFailure(problem: ${_this.problem}, detail: ${_this.detail})';
}


}

/// @nodoc
abstract mixin class $VaultFailureCopyWith<$Res>  {
  factory $VaultFailureCopyWith(VaultFailure value, $Res Function(VaultFailure) _then) = _$VaultFailureCopyWithImpl;
@useResult
$Res call({
 VaultProblem problem, String detail
});




}
/// @nodoc
class _$VaultFailureCopyWithImpl<$Res>
    implements $VaultFailureCopyWith<$Res> {
  _$VaultFailureCopyWithImpl(this._self, this._then);

  final VaultFailure _self;
  final $Res Function(VaultFailure) _then;

/// Create a copy of VaultFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? problem = null,Object? detail = null,}) {
  return _then(VaultFailure(
null == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as VaultProblem,null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [VaultFailure].
extension VaultFailurePatterns on VaultFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VaultFailure value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VaultFailure() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VaultFailure value)  $default,){
final _that = this;
switch (_that) {
case _VaultFailure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VaultFailure value)?  $default,){
final _that = this;
switch (_that) {
case _VaultFailure() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( VaultProblem problem,  String detail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VaultFailure() when $default != null:
return $default(_that.problem,_that.detail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( VaultProblem problem,  String detail)  $default,) {final _that = this;
switch (_that) {
case _VaultFailure():
return $default(_that.problem,_that.detail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( VaultProblem problem,  String detail)?  $default,) {final _that = this;
switch (_that) {
case _VaultFailure() when $default != null:
return $default(_that.problem,_that.detail);case _:
  return null;

}
}

}

/// @nodoc


class _VaultFailure extends VaultFailure {
  const _VaultFailure(this.problem, this.detail): super._();
  

@override final  VaultProblem problem;
@override final  String detail;

/// Create a copy of VaultFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VaultFailureCopyWith<_VaultFailure> get copyWith => __$VaultFailureCopyWithImpl<_VaultFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VaultFailure&&(identical(other.problem, problem) || other.problem == problem)&&(identical(other.detail, detail) || other.detail == detail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,problem,detail);
}

@override
String toString() {
    return 'VaultFailure(problem: $problem, detail: $detail)';
}


}

/// @nodoc
abstract mixin class _$VaultFailureCopyWith<$Res> implements $VaultFailureCopyWith<$Res> {
  factory _$VaultFailureCopyWith(_VaultFailure value, $Res Function(_VaultFailure) _then) = __$VaultFailureCopyWithImpl;
@override @useResult
$Res call({
 VaultProblem problem, String detail
});




}
/// @nodoc
class __$VaultFailureCopyWithImpl<$Res>
    implements _$VaultFailureCopyWith<$Res> {
  __$VaultFailureCopyWithImpl(this._self, this._then);

  final _VaultFailure _self;
  final $Res Function(_VaultFailure) _then;

/// Create a copy of VaultFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? problem = null,Object? detail = null,}) {
  return _then(_VaultFailure(
null == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as VaultProblem,null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
