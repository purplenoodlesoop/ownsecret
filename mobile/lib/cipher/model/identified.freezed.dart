// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'identified.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Identified {

 Bytes get classical; Bytes? get fingerprint;
/// Create a copy of Identified
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IdentifiedCopyWith<Identified> get copyWith => _$IdentifiedCopyWithImpl<Identified>(this as Identified, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Identified;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Identified&&(identical(other.classical, _this.classical) || other.classical == _this.classical)&&(identical(other.fingerprint, _this.fingerprint) || other.fingerprint == _this.fingerprint));
}


@override
int get hashCode {
  final _this = this as Identified;
  return Object.hash(runtimeType,_this.classical,_this.fingerprint);
}

@override
String toString() {
  final _this = this as Identified;
  return 'Identified(classical: ${_this.classical}, fingerprint: ${_this.fingerprint})';
}


}

/// @nodoc
abstract mixin class $IdentifiedCopyWith<$Res>  {
  factory $IdentifiedCopyWith(Identified value, $Res Function(Identified) _then) = _$IdentifiedCopyWithImpl;
@useResult
$Res call({
 Bytes classical, Bytes? fingerprint
});




}
/// @nodoc
class _$IdentifiedCopyWithImpl<$Res>
    implements $IdentifiedCopyWith<$Res> {
  _$IdentifiedCopyWithImpl(this._self, this._then);

  final Identified _self;
  final $Res Function(Identified) _then;

/// Create a copy of Identified
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? classical = null,Object? fingerprint = freezed,}) {
  return _then(Identified(
classical: null == classical ? _self.classical : classical // ignore: cast_nullable_to_non_nullable
as Bytes,fingerprint: freezed == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as Bytes?,
  ));
}

}


/// Adds pattern-matching-related methods to [Identified].
extension IdentifiedPatterns on Identified {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Identified value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Identified() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Identified value)  $default,){
final _that = this;
switch (_that) {
case _Identified():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Identified value)?  $default,){
final _that = this;
switch (_that) {
case _Identified() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Bytes classical,  Bytes? fingerprint)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Identified() when $default != null:
return $default(_that.classical,_that.fingerprint);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Bytes classical,  Bytes? fingerprint)  $default,) {final _that = this;
switch (_that) {
case _Identified():
return $default(_that.classical,_that.fingerprint);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Bytes classical,  Bytes? fingerprint)?  $default,) {final _that = this;
switch (_that) {
case _Identified() when $default != null:
return $default(_that.classical,_that.fingerprint);case _:
  return null;

}
}

}

/// @nodoc


class _Identified extends Identified {
  const _Identified({required this.classical, this.fingerprint}): super._();
  

@override final  Bytes classical;
@override final  Bytes? fingerprint;

/// Create a copy of Identified
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IdentifiedCopyWith<_Identified> get copyWith => __$IdentifiedCopyWithImpl<_Identified>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Identified&&(identical(other.classical, classical) || other.classical == classical)&&(identical(other.fingerprint, fingerprint) || other.fingerprint == fingerprint));
}


@override
int get hashCode {
    return Object.hash(runtimeType,classical,fingerprint);
}

@override
String toString() {
    return 'Identified(classical: $classical, fingerprint: $fingerprint)';
}


}

/// @nodoc
abstract mixin class _$IdentifiedCopyWith<$Res> implements $IdentifiedCopyWith<$Res> {
  factory _$IdentifiedCopyWith(_Identified value, $Res Function(_Identified) _then) = __$IdentifiedCopyWithImpl;
@override @useResult
$Res call({
 Bytes classical, Bytes? fingerprint
});




}
/// @nodoc
class __$IdentifiedCopyWithImpl<$Res>
    implements _$IdentifiedCopyWith<$Res> {
  __$IdentifiedCopyWithImpl(this._self, this._then);

  final _Identified _self;
  final $Res Function(_Identified) _then;

/// Create a copy of Identified
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? classical = null,Object? fingerprint = freezed,}) {
  return _then(_Identified(
classical: null == classical ? _self.classical : classical // ignore: cast_nullable_to_non_nullable
as Bytes,fingerprint: freezed == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as Bytes?,
  ));
}


}

// dart format on
