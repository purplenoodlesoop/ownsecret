// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prover.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KeyProver {

 Cipher get cipher; Bytes get signingSeed; Bytes get signingKey;
/// Create a copy of KeyProver
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeyProverCopyWith<KeyProver> get copyWith => _$KeyProverCopyWithImpl<KeyProver>(this as KeyProver, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KeyProver;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KeyProver&&(identical(other.cipher, _this.cipher) || other.cipher == _this.cipher)&&(identical(other.signingSeed, _this.signingSeed) || other.signingSeed == _this.signingSeed)&&(identical(other.signingKey, _this.signingKey) || other.signingKey == _this.signingKey));
}


@override
int get hashCode {
  final _this = this as KeyProver;
  return Object.hash(runtimeType,_this.cipher,_this.signingSeed,_this.signingKey);
}

@override
String toString() {
  final _this = this as KeyProver;
  return 'KeyProver(cipher: ${_this.cipher}, signingSeed: ${_this.signingSeed}, signingKey: ${_this.signingKey})';
}


}

/// @nodoc
abstract mixin class $KeyProverCopyWith<$Res>  {
  factory $KeyProverCopyWith(KeyProver value, $Res Function(KeyProver) _then) = _$KeyProverCopyWithImpl;
@useResult
$Res call({
 Cipher cipher, Bytes signingSeed, Bytes signingKey
});




}
/// @nodoc
class _$KeyProverCopyWithImpl<$Res>
    implements $KeyProverCopyWith<$Res> {
  _$KeyProverCopyWithImpl(this._self, this._then);

  final KeyProver _self;
  final $Res Function(KeyProver) _then;

/// Create a copy of KeyProver
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cipher = null,Object? signingSeed = null,Object? signingKey = null,}) {
  return _then(KeyProver(
cipher: null == cipher ? _self.cipher : cipher // ignore: cast_nullable_to_non_nullable
as Cipher,signingSeed: null == signingSeed ? _self.signingSeed : signingSeed // ignore: cast_nullable_to_non_nullable
as Bytes,signingKey: null == signingKey ? _self.signingKey : signingKey // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}

}


/// Adds pattern-matching-related methods to [KeyProver].
extension KeyProverPatterns on KeyProver {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KeyProver value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KeyProver() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KeyProver value)  $default,){
final _that = this;
switch (_that) {
case _KeyProver():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KeyProver value)?  $default,){
final _that = this;
switch (_that) {
case _KeyProver() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Cipher cipher,  Bytes signingSeed,  Bytes signingKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KeyProver() when $default != null:
return $default(_that.cipher,_that.signingSeed,_that.signingKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Cipher cipher,  Bytes signingSeed,  Bytes signingKey)  $default,) {final _that = this;
switch (_that) {
case _KeyProver():
return $default(_that.cipher,_that.signingSeed,_that.signingKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Cipher cipher,  Bytes signingSeed,  Bytes signingKey)?  $default,) {final _that = this;
switch (_that) {
case _KeyProver() when $default != null:
return $default(_that.cipher,_that.signingSeed,_that.signingKey);case _:
  return null;

}
}

}

/// @nodoc


class _KeyProver extends KeyProver {
  const _KeyProver({required this.cipher, required this.signingSeed, required this.signingKey}): super._();
  

@override final  Cipher cipher;
@override final  Bytes signingSeed;
@override final  Bytes signingKey;

/// Create a copy of KeyProver
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KeyProverCopyWith<_KeyProver> get copyWith => __$KeyProverCopyWithImpl<_KeyProver>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KeyProver&&(identical(other.cipher, cipher) || other.cipher == cipher)&&(identical(other.signingSeed, signingSeed) || other.signingSeed == signingSeed)&&(identical(other.signingKey, signingKey) || other.signingKey == signingKey));
}


@override
int get hashCode {
    return Object.hash(runtimeType,cipher,signingSeed,signingKey);
}

@override
String toString() {
    return 'KeyProver(cipher: $cipher, signingSeed: $signingSeed, signingKey: $signingKey)';
}


}

/// @nodoc
abstract mixin class _$KeyProverCopyWith<$Res> implements $KeyProverCopyWith<$Res> {
  factory _$KeyProverCopyWith(_KeyProver value, $Res Function(_KeyProver) _then) = __$KeyProverCopyWithImpl;
@override @useResult
$Res call({
 Cipher cipher, Bytes signingSeed, Bytes signingKey
});




}
/// @nodoc
class __$KeyProverCopyWithImpl<$Res>
    implements _$KeyProverCopyWith<$Res> {
  __$KeyProverCopyWithImpl(this._self, this._then);

  final _KeyProver _self;
  final $Res Function(_KeyProver) _then;

/// Create a copy of KeyProver
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cipher = null,Object? signingSeed = null,Object? signingKey = null,}) {
  return _then(_KeyProver(
cipher: null == cipher ? _self.cipher : cipher // ignore: cast_nullable_to_non_nullable
as Cipher,signingSeed: null == signingSeed ? _self.signingSeed : signingSeed // ignore: cast_nullable_to_non_nullable
as Bytes,signingKey: null == signingKey ? _self.signingKey : signingKey // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}


}

// dart format on
