// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cut_off_parts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CutOffParts {

 IList<pb.StageCutOffRequest> get staged; pb.CutOffDeviceRequest get last;
/// Create a copy of CutOffParts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CutOffPartsCopyWith<CutOffParts> get copyWith => _$CutOffPartsCopyWithImpl<CutOffParts>(this as CutOffParts, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CutOffParts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CutOffParts&&const DeepCollectionEquality().equals(other.staged, _this.staged)&&(identical(other.last, _this.last) || other.last == _this.last));
}


@override
int get hashCode {
  final _this = this as CutOffParts;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.staged),_this.last);
}

@override
String toString() {
  final _this = this as CutOffParts;
  return 'CutOffParts(staged: ${_this.staged}, last: ${_this.last})';
}


}

/// @nodoc
abstract mixin class $CutOffPartsCopyWith<$Res>  {
  factory $CutOffPartsCopyWith(CutOffParts value, $Res Function(CutOffParts) _then) = _$CutOffPartsCopyWithImpl;
@useResult
$Res call({
 IList<pb.StageCutOffRequest> staged, pb.CutOffDeviceRequest last
});




}
/// @nodoc
class _$CutOffPartsCopyWithImpl<$Res>
    implements $CutOffPartsCopyWith<$Res> {
  _$CutOffPartsCopyWithImpl(this._self, this._then);

  final CutOffParts _self;
  final $Res Function(CutOffParts) _then;

/// Create a copy of CutOffParts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? staged = null,Object? last = null,}) {
  return _then(CutOffParts(
staged: null == staged ? _self.staged : staged // ignore: cast_nullable_to_non_nullable
as IList<pb.StageCutOffRequest>,last: null == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as pb.CutOffDeviceRequest,
  ));
}

}


/// Adds pattern-matching-related methods to [CutOffParts].
extension CutOffPartsPatterns on CutOffParts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CutOffParts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CutOffParts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CutOffParts value)  $default,){
final _that = this;
switch (_that) {
case _CutOffParts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CutOffParts value)?  $default,){
final _that = this;
switch (_that) {
case _CutOffParts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IList<pb.StageCutOffRequest> staged,  pb.CutOffDeviceRequest last)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CutOffParts() when $default != null:
return $default(_that.staged,_that.last);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IList<pb.StageCutOffRequest> staged,  pb.CutOffDeviceRequest last)  $default,) {final _that = this;
switch (_that) {
case _CutOffParts():
return $default(_that.staged,_that.last);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IList<pb.StageCutOffRequest> staged,  pb.CutOffDeviceRequest last)?  $default,) {final _that = this;
switch (_that) {
case _CutOffParts() when $default != null:
return $default(_that.staged,_that.last);case _:
  return null;

}
}

}

/// @nodoc


class _CutOffParts implements CutOffParts {
  const _CutOffParts({required this.staged, required this.last});
  

@override final  IList<pb.StageCutOffRequest> staged;
@override final  pb.CutOffDeviceRequest last;

/// Create a copy of CutOffParts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CutOffPartsCopyWith<_CutOffParts> get copyWith => __$CutOffPartsCopyWithImpl<_CutOffParts>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CutOffParts&&const DeepCollectionEquality().equals(other.staged, staged)&&(identical(other.last, last) || other.last == last));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(staged),last);
}

@override
String toString() {
    return 'CutOffParts(staged: $staged, last: $last)';
}


}

/// @nodoc
abstract mixin class _$CutOffPartsCopyWith<$Res> implements $CutOffPartsCopyWith<$Res> {
  factory _$CutOffPartsCopyWith(_CutOffParts value, $Res Function(_CutOffParts) _then) = __$CutOffPartsCopyWithImpl;
@override @useResult
$Res call({
 IList<pb.StageCutOffRequest> staged, pb.CutOffDeviceRequest last
});




}
/// @nodoc
class __$CutOffPartsCopyWithImpl<$Res>
    implements _$CutOffPartsCopyWith<$Res> {
  __$CutOffPartsCopyWithImpl(this._self, this._then);

  final _CutOffParts _self;
  final $Res Function(_CutOffParts) _then;

/// Create a copy of CutOffParts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? staged = null,Object? last = null,}) {
  return _then(_CutOffParts(
staged: null == staged ? _self.staged : staged // ignore: cast_nullable_to_non_nullable
as IList<pb.StageCutOffRequest>,last: null == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as pb.CutOffDeviceRequest,
  ));
}


}

// dart format on
