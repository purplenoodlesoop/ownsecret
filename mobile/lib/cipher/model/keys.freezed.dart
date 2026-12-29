// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'keys.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AccountIdentity {

 Bytes get signingKey; Bytes get sealingKey;
/// Create a copy of AccountIdentity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountIdentityCopyWith<AccountIdentity> get copyWith => _$AccountIdentityCopyWithImpl<AccountIdentity>(this as AccountIdentity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AccountIdentity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountIdentity&&(identical(other.signingKey, _this.signingKey) || other.signingKey == _this.signingKey)&&(identical(other.sealingKey, _this.sealingKey) || other.sealingKey == _this.sealingKey));
}


@override
int get hashCode {
  final _this = this as AccountIdentity;
  return Object.hash(runtimeType,_this.signingKey,_this.sealingKey);
}

@override
String toString() {
  final _this = this as AccountIdentity;
  return 'AccountIdentity(signingKey: ${_this.signingKey}, sealingKey: ${_this.sealingKey})';
}


}

/// @nodoc
abstract mixin class $AccountIdentityCopyWith<$Res>  {
  factory $AccountIdentityCopyWith(AccountIdentity value, $Res Function(AccountIdentity) _then) = _$AccountIdentityCopyWithImpl;
@useResult
$Res call({
 Bytes signingKey, Bytes sealingKey
});




}
/// @nodoc
class _$AccountIdentityCopyWithImpl<$Res>
    implements $AccountIdentityCopyWith<$Res> {
  _$AccountIdentityCopyWithImpl(this._self, this._then);

  final AccountIdentity _self;
  final $Res Function(AccountIdentity) _then;

/// Create a copy of AccountIdentity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? signingKey = null,Object? sealingKey = null,}) {
  return _then(AccountIdentity(
signingKey: null == signingKey ? _self.signingKey : signingKey // ignore: cast_nullable_to_non_nullable
as Bytes,sealingKey: null == sealingKey ? _self.sealingKey : sealingKey // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}

}


/// Adds pattern-matching-related methods to [AccountIdentity].
extension AccountIdentityPatterns on AccountIdentity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountIdentity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountIdentity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountIdentity value)  $default,){
final _that = this;
switch (_that) {
case _AccountIdentity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountIdentity value)?  $default,){
final _that = this;
switch (_that) {
case _AccountIdentity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Bytes signingKey,  Bytes sealingKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountIdentity() when $default != null:
return $default(_that.signingKey,_that.sealingKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Bytes signingKey,  Bytes sealingKey)  $default,) {final _that = this;
switch (_that) {
case _AccountIdentity():
return $default(_that.signingKey,_that.sealingKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Bytes signingKey,  Bytes sealingKey)?  $default,) {final _that = this;
switch (_that) {
case _AccountIdentity() when $default != null:
return $default(_that.signingKey,_that.sealingKey);case _:
  return null;

}
}

}

/// @nodoc


class _AccountIdentity extends AccountIdentity {
  const _AccountIdentity({required this.signingKey, required this.sealingKey}): super._();
  

@override final  Bytes signingKey;
@override final  Bytes sealingKey;

/// Create a copy of AccountIdentity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountIdentityCopyWith<_AccountIdentity> get copyWith => __$AccountIdentityCopyWithImpl<_AccountIdentity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountIdentity&&(identical(other.signingKey, signingKey) || other.signingKey == signingKey)&&(identical(other.sealingKey, sealingKey) || other.sealingKey == sealingKey));
}


@override
int get hashCode {
    return Object.hash(runtimeType,signingKey,sealingKey);
}

@override
String toString() {
    return 'AccountIdentity(signingKey: $signingKey, sealingKey: $sealingKey)';
}


}

/// @nodoc
abstract mixin class _$AccountIdentityCopyWith<$Res> implements $AccountIdentityCopyWith<$Res> {
  factory _$AccountIdentityCopyWith(_AccountIdentity value, $Res Function(_AccountIdentity) _then) = __$AccountIdentityCopyWithImpl;
@override @useResult
$Res call({
 Bytes signingKey, Bytes sealingKey
});




}
/// @nodoc
class __$AccountIdentityCopyWithImpl<$Res>
    implements _$AccountIdentityCopyWith<$Res> {
  __$AccountIdentityCopyWithImpl(this._self, this._then);

  final _AccountIdentity _self;
  final $Res Function(_AccountIdentity) _then;

/// Create a copy of AccountIdentity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? signingKey = null,Object? sealingKey = null,}) {
  return _then(_AccountIdentity(
signingKey: null == signingKey ? _self.signingKey : signingKey // ignore: cast_nullable_to_non_nullable
as Bytes,sealingKey: null == sealingKey ? _self.sealingKey : sealingKey // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}


}

/// @nodoc
mixin _$SigningSeeds {

 Bytes get classical; Bytes get lattice;
/// Create a copy of SigningSeeds
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SigningSeedsCopyWith<SigningSeeds> get copyWith => _$SigningSeedsCopyWithImpl<SigningSeeds>(this as SigningSeeds, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SigningSeeds;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SigningSeeds&&(identical(other.classical, _this.classical) || other.classical == _this.classical)&&(identical(other.lattice, _this.lattice) || other.lattice == _this.lattice));
}


@override
int get hashCode {
  final _this = this as SigningSeeds;
  return Object.hash(runtimeType,_this.classical,_this.lattice);
}

@override
String toString() {
  final _this = this as SigningSeeds;
  return 'SigningSeeds(classical: ${_this.classical}, lattice: ${_this.lattice})';
}


}

/// @nodoc
abstract mixin class $SigningSeedsCopyWith<$Res>  {
  factory $SigningSeedsCopyWith(SigningSeeds value, $Res Function(SigningSeeds) _then) = _$SigningSeedsCopyWithImpl;
@useResult
$Res call({
 Bytes classical, Bytes lattice
});




}
/// @nodoc
class _$SigningSeedsCopyWithImpl<$Res>
    implements $SigningSeedsCopyWith<$Res> {
  _$SigningSeedsCopyWithImpl(this._self, this._then);

  final SigningSeeds _self;
  final $Res Function(SigningSeeds) _then;

/// Create a copy of SigningSeeds
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? classical = null,Object? lattice = null,}) {
  return _then(SigningSeeds(
classical: null == classical ? _self.classical : classical // ignore: cast_nullable_to_non_nullable
as Bytes,lattice: null == lattice ? _self.lattice : lattice // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}

}


/// Adds pattern-matching-related methods to [SigningSeeds].
extension SigningSeedsPatterns on SigningSeeds {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SigningSeeds value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SigningSeeds() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SigningSeeds value)  $default,){
final _that = this;
switch (_that) {
case _SigningSeeds():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SigningSeeds value)?  $default,){
final _that = this;
switch (_that) {
case _SigningSeeds() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Bytes classical,  Bytes lattice)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SigningSeeds() when $default != null:
return $default(_that.classical,_that.lattice);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Bytes classical,  Bytes lattice)  $default,) {final _that = this;
switch (_that) {
case _SigningSeeds():
return $default(_that.classical,_that.lattice);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Bytes classical,  Bytes lattice)?  $default,) {final _that = this;
switch (_that) {
case _SigningSeeds() when $default != null:
return $default(_that.classical,_that.lattice);case _:
  return null;

}
}

}

/// @nodoc


class _SigningSeeds implements SigningSeeds {
  const _SigningSeeds({required this.classical, required this.lattice});
  

@override final  Bytes classical;
@override final  Bytes lattice;

/// Create a copy of SigningSeeds
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SigningSeedsCopyWith<_SigningSeeds> get copyWith => __$SigningSeedsCopyWithImpl<_SigningSeeds>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SigningSeeds&&(identical(other.classical, classical) || other.classical == classical)&&(identical(other.lattice, lattice) || other.lattice == lattice));
}


@override
int get hashCode {
    return Object.hash(runtimeType,classical,lattice);
}

@override
String toString() {
    return 'SigningSeeds(classical: $classical, lattice: $lattice)';
}


}

/// @nodoc
abstract mixin class _$SigningSeedsCopyWith<$Res> implements $SigningSeedsCopyWith<$Res> {
  factory _$SigningSeedsCopyWith(_SigningSeeds value, $Res Function(_SigningSeeds) _then) = __$SigningSeedsCopyWithImpl;
@override @useResult
$Res call({
 Bytes classical, Bytes lattice
});




}
/// @nodoc
class __$SigningSeedsCopyWithImpl<$Res>
    implements _$SigningSeedsCopyWith<$Res> {
  __$SigningSeedsCopyWithImpl(this._self, this._then);

  final _SigningSeeds _self;
  final $Res Function(_SigningSeeds) _then;

/// Create a copy of SigningSeeds
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? classical = null,Object? lattice = null,}) {
  return _then(_SigningSeeds(
classical: null == classical ? _self.classical : classical // ignore: cast_nullable_to_non_nullable
as Bytes,lattice: null == lattice ? _self.lattice : lattice // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}


}

/// @nodoc
mixin _$FormerSecrets {

 Bytes get sealingSeed; AccountIdentity get identity;
/// Create a copy of FormerSecrets
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FormerSecretsCopyWith<FormerSecrets> get copyWith => _$FormerSecretsCopyWithImpl<FormerSecrets>(this as FormerSecrets, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FormerSecrets;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FormerSecrets&&(identical(other.sealingSeed, _this.sealingSeed) || other.sealingSeed == _this.sealingSeed)&&(identical(other.identity, _this.identity) || other.identity == _this.identity));
}


@override
int get hashCode {
  final _this = this as FormerSecrets;
  return Object.hash(runtimeType,_this.sealingSeed,_this.identity);
}

@override
String toString() {
  final _this = this as FormerSecrets;
  return 'FormerSecrets(sealingSeed: ${_this.sealingSeed}, identity: ${_this.identity})';
}


}

/// @nodoc
abstract mixin class $FormerSecretsCopyWith<$Res>  {
  factory $FormerSecretsCopyWith(FormerSecrets value, $Res Function(FormerSecrets) _then) = _$FormerSecretsCopyWithImpl;
@useResult
$Res call({
 Bytes sealingSeed, AccountIdentity identity
});


$AccountIdentityCopyWith<$Res> get identity;

}
/// @nodoc
class _$FormerSecretsCopyWithImpl<$Res>
    implements $FormerSecretsCopyWith<$Res> {
  _$FormerSecretsCopyWithImpl(this._self, this._then);

  final FormerSecrets _self;
  final $Res Function(FormerSecrets) _then;

/// Create a copy of FormerSecrets
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sealingSeed = null,Object? identity = null,}) {
  return _then(FormerSecrets(
sealingSeed: null == sealingSeed ? _self.sealingSeed : sealingSeed // ignore: cast_nullable_to_non_nullable
as Bytes,identity: null == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as AccountIdentity,
  ));
}
/// Create a copy of FormerSecrets
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountIdentityCopyWith<$Res> get identity {
  
  return $AccountIdentityCopyWith<$Res>(_self.identity, (value) {
    return _then(_self.copyWith(identity: value));
  });
}
}


/// Adds pattern-matching-related methods to [FormerSecrets].
extension FormerSecretsPatterns on FormerSecrets {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FormerSecrets value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FormerSecrets() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FormerSecrets value)  $default,){
final _that = this;
switch (_that) {
case _FormerSecrets():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FormerSecrets value)?  $default,){
final _that = this;
switch (_that) {
case _FormerSecrets() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Bytes sealingSeed,  AccountIdentity identity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FormerSecrets() when $default != null:
return $default(_that.sealingSeed,_that.identity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Bytes sealingSeed,  AccountIdentity identity)  $default,) {final _that = this;
switch (_that) {
case _FormerSecrets():
return $default(_that.sealingSeed,_that.identity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Bytes sealingSeed,  AccountIdentity identity)?  $default,) {final _that = this;
switch (_that) {
case _FormerSecrets() when $default != null:
return $default(_that.sealingSeed,_that.identity);case _:
  return null;

}
}

}

/// @nodoc


class _FormerSecrets implements FormerSecrets {
  const _FormerSecrets({required this.sealingSeed, required this.identity});
  

@override final  Bytes sealingSeed;
@override final  AccountIdentity identity;

/// Create a copy of FormerSecrets
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FormerSecretsCopyWith<_FormerSecrets> get copyWith => __$FormerSecretsCopyWithImpl<_FormerSecrets>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FormerSecrets&&(identical(other.sealingSeed, sealingSeed) || other.sealingSeed == sealingSeed)&&(identical(other.identity, identity) || other.identity == identity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sealingSeed,identity);
}

@override
String toString() {
    return 'FormerSecrets(sealingSeed: $sealingSeed, identity: $identity)';
}


}

/// @nodoc
abstract mixin class _$FormerSecretsCopyWith<$Res> implements $FormerSecretsCopyWith<$Res> {
  factory _$FormerSecretsCopyWith(_FormerSecrets value, $Res Function(_FormerSecrets) _then) = __$FormerSecretsCopyWithImpl;
@override @useResult
$Res call({
 Bytes sealingSeed, AccountIdentity identity
});


@override $AccountIdentityCopyWith<$Res> get identity;

}
/// @nodoc
class __$FormerSecretsCopyWithImpl<$Res>
    implements _$FormerSecretsCopyWith<$Res> {
  __$FormerSecretsCopyWithImpl(this._self, this._then);

  final _FormerSecrets _self;
  final $Res Function(_FormerSecrets) _then;

/// Create a copy of FormerSecrets
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sealingSeed = null,Object? identity = null,}) {
  return _then(_FormerSecrets(
sealingSeed: null == sealingSeed ? _self.sealingSeed : sealingSeed // ignore: cast_nullable_to_non_nullable
as Bytes,identity: null == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as AccountIdentity,
  ));
}

/// Create a copy of FormerSecrets
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountIdentityCopyWith<$Res> get identity {
  
  return $AccountIdentityCopyWith<$Res>(_self.identity, (value) {
    return _then(_self.copyWith(identity: value));
  });
}
}

/// @nodoc
mixin _$AccountSecrets {

 SigningSeeds get signing; Bytes get sealingSeed; AccountIdentity get identity; FormerSecrets get former;
/// Create a copy of AccountSecrets
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountSecretsCopyWith<AccountSecrets> get copyWith => _$AccountSecretsCopyWithImpl<AccountSecrets>(this as AccountSecrets, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AccountSecrets;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountSecrets&&(identical(other.signing, _this.signing) || other.signing == _this.signing)&&(identical(other.sealingSeed, _this.sealingSeed) || other.sealingSeed == _this.sealingSeed)&&(identical(other.identity, _this.identity) || other.identity == _this.identity)&&(identical(other.former, _this.former) || other.former == _this.former));
}


@override
int get hashCode {
  final _this = this as AccountSecrets;
  return Object.hash(runtimeType,_this.signing,_this.sealingSeed,_this.identity,_this.former);
}

@override
String toString() {
  final _this = this as AccountSecrets;
  return 'AccountSecrets(signing: ${_this.signing}, sealingSeed: ${_this.sealingSeed}, identity: ${_this.identity}, former: ${_this.former})';
}


}

/// @nodoc
abstract mixin class $AccountSecretsCopyWith<$Res>  {
  factory $AccountSecretsCopyWith(AccountSecrets value, $Res Function(AccountSecrets) _then) = _$AccountSecretsCopyWithImpl;
@useResult
$Res call({
 SigningSeeds signing, Bytes sealingSeed, AccountIdentity identity, FormerSecrets former
});


$SigningSeedsCopyWith<$Res> get signing;$AccountIdentityCopyWith<$Res> get identity;$FormerSecretsCopyWith<$Res> get former;

}
/// @nodoc
class _$AccountSecretsCopyWithImpl<$Res>
    implements $AccountSecretsCopyWith<$Res> {
  _$AccountSecretsCopyWithImpl(this._self, this._then);

  final AccountSecrets _self;
  final $Res Function(AccountSecrets) _then;

/// Create a copy of AccountSecrets
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? signing = null,Object? sealingSeed = null,Object? identity = null,Object? former = null,}) {
  return _then(AccountSecrets(
signing: null == signing ? _self.signing : signing // ignore: cast_nullable_to_non_nullable
as SigningSeeds,sealingSeed: null == sealingSeed ? _self.sealingSeed : sealingSeed // ignore: cast_nullable_to_non_nullable
as Bytes,identity: null == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as AccountIdentity,former: null == former ? _self.former : former // ignore: cast_nullable_to_non_nullable
as FormerSecrets,
  ));
}
/// Create a copy of AccountSecrets
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SigningSeedsCopyWith<$Res> get signing {
  
  return $SigningSeedsCopyWith<$Res>(_self.signing, (value) {
    return _then(_self.copyWith(signing: value));
  });
}/// Create a copy of AccountSecrets
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountIdentityCopyWith<$Res> get identity {
  
  return $AccountIdentityCopyWith<$Res>(_self.identity, (value) {
    return _then(_self.copyWith(identity: value));
  });
}/// Create a copy of AccountSecrets
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FormerSecretsCopyWith<$Res> get former {
  
  return $FormerSecretsCopyWith<$Res>(_self.former, (value) {
    return _then(_self.copyWith(former: value));
  });
}
}


/// Adds pattern-matching-related methods to [AccountSecrets].
extension AccountSecretsPatterns on AccountSecrets {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccountSecrets value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccountSecrets() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccountSecrets value)  $default,){
final _that = this;
switch (_that) {
case _AccountSecrets():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccountSecrets value)?  $default,){
final _that = this;
switch (_that) {
case _AccountSecrets() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SigningSeeds signing,  Bytes sealingSeed,  AccountIdentity identity,  FormerSecrets former)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccountSecrets() when $default != null:
return $default(_that.signing,_that.sealingSeed,_that.identity,_that.former);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SigningSeeds signing,  Bytes sealingSeed,  AccountIdentity identity,  FormerSecrets former)  $default,) {final _that = this;
switch (_that) {
case _AccountSecrets():
return $default(_that.signing,_that.sealingSeed,_that.identity,_that.former);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SigningSeeds signing,  Bytes sealingSeed,  AccountIdentity identity,  FormerSecrets former)?  $default,) {final _that = this;
switch (_that) {
case _AccountSecrets() when $default != null:
return $default(_that.signing,_that.sealingSeed,_that.identity,_that.former);case _:
  return null;

}
}

}

/// @nodoc


class _AccountSecrets extends AccountSecrets {
  const _AccountSecrets({required this.signing, required this.sealingSeed, required this.identity, required this.former}): super._();
  

@override final  SigningSeeds signing;
@override final  Bytes sealingSeed;
@override final  AccountIdentity identity;
@override final  FormerSecrets former;

/// Create a copy of AccountSecrets
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountSecretsCopyWith<_AccountSecrets> get copyWith => __$AccountSecretsCopyWithImpl<_AccountSecrets>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccountSecrets&&(identical(other.signing, signing) || other.signing == signing)&&(identical(other.sealingSeed, sealingSeed) || other.sealingSeed == sealingSeed)&&(identical(other.identity, identity) || other.identity == identity)&&(identical(other.former, former) || other.former == former));
}


@override
int get hashCode {
    return Object.hash(runtimeType,signing,sealingSeed,identity,former);
}

@override
String toString() {
    return 'AccountSecrets(signing: $signing, sealingSeed: $sealingSeed, identity: $identity, former: $former)';
}


}

/// @nodoc
abstract mixin class _$AccountSecretsCopyWith<$Res> implements $AccountSecretsCopyWith<$Res> {
  factory _$AccountSecretsCopyWith(_AccountSecrets value, $Res Function(_AccountSecrets) _then) = __$AccountSecretsCopyWithImpl;
@override @useResult
$Res call({
 SigningSeeds signing, Bytes sealingSeed, AccountIdentity identity, FormerSecrets former
});


@override $SigningSeedsCopyWith<$Res> get signing;@override $AccountIdentityCopyWith<$Res> get identity;@override $FormerSecretsCopyWith<$Res> get former;

}
/// @nodoc
class __$AccountSecretsCopyWithImpl<$Res>
    implements _$AccountSecretsCopyWith<$Res> {
  __$AccountSecretsCopyWithImpl(this._self, this._then);

  final _AccountSecrets _self;
  final $Res Function(_AccountSecrets) _then;

/// Create a copy of AccountSecrets
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? signing = null,Object? sealingSeed = null,Object? identity = null,Object? former = null,}) {
  return _then(_AccountSecrets(
signing: null == signing ? _self.signing : signing // ignore: cast_nullable_to_non_nullable
as SigningSeeds,sealingSeed: null == sealingSeed ? _self.sealingSeed : sealingSeed // ignore: cast_nullable_to_non_nullable
as Bytes,identity: null == identity ? _self.identity : identity // ignore: cast_nullable_to_non_nullable
as AccountIdentity,former: null == former ? _self.former : former // ignore: cast_nullable_to_non_nullable
as FormerSecrets,
  ));
}

/// Create a copy of AccountSecrets
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SigningSeedsCopyWith<$Res> get signing {
  
  return $SigningSeedsCopyWith<$Res>(_self.signing, (value) {
    return _then(_self.copyWith(signing: value));
  });
}/// Create a copy of AccountSecrets
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountIdentityCopyWith<$Res> get identity {
  
  return $AccountIdentityCopyWith<$Res>(_self.identity, (value) {
    return _then(_self.copyWith(identity: value));
  });
}/// Create a copy of AccountSecrets
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FormerSecretsCopyWith<$Res> get former {
  
  return $FormerSecretsCopyWith<$Res>(_self.former, (value) {
    return _then(_self.copyWith(former: value));
  });
}
}

/// @nodoc
mixin _$DeviceSecrets {

 Bytes get signingSeed; Bytes get signingKey; Bytes? get sealingSeed; Bytes? get sealingKey; Bytes? get formerSealingSeed;
/// Create a copy of DeviceSecrets
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceSecretsCopyWith<DeviceSecrets> get copyWith => _$DeviceSecretsCopyWithImpl<DeviceSecrets>(this as DeviceSecrets, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeviceSecrets;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceSecrets&&(identical(other.signingSeed, _this.signingSeed) || other.signingSeed == _this.signingSeed)&&(identical(other.signingKey, _this.signingKey) || other.signingKey == _this.signingKey)&&(identical(other.sealingSeed, _this.sealingSeed) || other.sealingSeed == _this.sealingSeed)&&(identical(other.sealingKey, _this.sealingKey) || other.sealingKey == _this.sealingKey)&&(identical(other.formerSealingSeed, _this.formerSealingSeed) || other.formerSealingSeed == _this.formerSealingSeed));
}


@override
int get hashCode {
  final _this = this as DeviceSecrets;
  return Object.hash(runtimeType,_this.signingSeed,_this.signingKey,_this.sealingSeed,_this.sealingKey,_this.formerSealingSeed);
}

@override
String toString() {
  final _this = this as DeviceSecrets;
  return 'DeviceSecrets(signingSeed: ${_this.signingSeed}, signingKey: ${_this.signingKey}, sealingSeed: ${_this.sealingSeed}, sealingKey: ${_this.sealingKey}, formerSealingSeed: ${_this.formerSealingSeed})';
}


}

/// @nodoc
abstract mixin class $DeviceSecretsCopyWith<$Res>  {
  factory $DeviceSecretsCopyWith(DeviceSecrets value, $Res Function(DeviceSecrets) _then) = _$DeviceSecretsCopyWithImpl;
@useResult
$Res call({
 Bytes signingSeed, Bytes signingKey, Bytes? sealingSeed, Bytes? sealingKey, Bytes? formerSealingSeed
});




}
/// @nodoc
class _$DeviceSecretsCopyWithImpl<$Res>
    implements $DeviceSecretsCopyWith<$Res> {
  _$DeviceSecretsCopyWithImpl(this._self, this._then);

  final DeviceSecrets _self;
  final $Res Function(DeviceSecrets) _then;

/// Create a copy of DeviceSecrets
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? signingSeed = null,Object? signingKey = null,Object? sealingSeed = freezed,Object? sealingKey = freezed,Object? formerSealingSeed = freezed,}) {
  return _then(DeviceSecrets(
signingSeed: null == signingSeed ? _self.signingSeed : signingSeed // ignore: cast_nullable_to_non_nullable
as Bytes,signingKey: null == signingKey ? _self.signingKey : signingKey // ignore: cast_nullable_to_non_nullable
as Bytes,sealingSeed: freezed == sealingSeed ? _self.sealingSeed : sealingSeed // ignore: cast_nullable_to_non_nullable
as Bytes?,sealingKey: freezed == sealingKey ? _self.sealingKey : sealingKey // ignore: cast_nullable_to_non_nullable
as Bytes?,formerSealingSeed: freezed == formerSealingSeed ? _self.formerSealingSeed : formerSealingSeed // ignore: cast_nullable_to_non_nullable
as Bytes?,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceSecrets].
extension DeviceSecretsPatterns on DeviceSecrets {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceSecrets value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceSecrets() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceSecrets value)  $default,){
final _that = this;
switch (_that) {
case _DeviceSecrets():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceSecrets value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceSecrets() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Bytes signingSeed,  Bytes signingKey,  Bytes? sealingSeed,  Bytes? sealingKey,  Bytes? formerSealingSeed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceSecrets() when $default != null:
return $default(_that.signingSeed,_that.signingKey,_that.sealingSeed,_that.sealingKey,_that.formerSealingSeed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Bytes signingSeed,  Bytes signingKey,  Bytes? sealingSeed,  Bytes? sealingKey,  Bytes? formerSealingSeed)  $default,) {final _that = this;
switch (_that) {
case _DeviceSecrets():
return $default(_that.signingSeed,_that.signingKey,_that.sealingSeed,_that.sealingKey,_that.formerSealingSeed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Bytes signingSeed,  Bytes signingKey,  Bytes? sealingSeed,  Bytes? sealingKey,  Bytes? formerSealingSeed)?  $default,) {final _that = this;
switch (_that) {
case _DeviceSecrets() when $default != null:
return $default(_that.signingSeed,_that.signingKey,_that.sealingSeed,_that.sealingKey,_that.formerSealingSeed);case _:
  return null;

}
}

}

/// @nodoc


class _DeviceSecrets implements DeviceSecrets {
  const _DeviceSecrets({required this.signingSeed, required this.signingKey, this.sealingSeed, this.sealingKey, this.formerSealingSeed});
  

@override final  Bytes signingSeed;
@override final  Bytes signingKey;
@override final  Bytes? sealingSeed;
@override final  Bytes? sealingKey;
@override final  Bytes? formerSealingSeed;

/// Create a copy of DeviceSecrets
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceSecretsCopyWith<_DeviceSecrets> get copyWith => __$DeviceSecretsCopyWithImpl<_DeviceSecrets>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceSecrets&&(identical(other.signingSeed, signingSeed) || other.signingSeed == signingSeed)&&(identical(other.signingKey, signingKey) || other.signingKey == signingKey)&&(identical(other.sealingSeed, sealingSeed) || other.sealingSeed == sealingSeed)&&(identical(other.sealingKey, sealingKey) || other.sealingKey == sealingKey)&&(identical(other.formerSealingSeed, formerSealingSeed) || other.formerSealingSeed == formerSealingSeed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,signingSeed,signingKey,sealingSeed,sealingKey,formerSealingSeed);
}

@override
String toString() {
    return 'DeviceSecrets(signingSeed: $signingSeed, signingKey: $signingKey, sealingSeed: $sealingSeed, sealingKey: $sealingKey, formerSealingSeed: $formerSealingSeed)';
}


}

/// @nodoc
abstract mixin class _$DeviceSecretsCopyWith<$Res> implements $DeviceSecretsCopyWith<$Res> {
  factory _$DeviceSecretsCopyWith(_DeviceSecrets value, $Res Function(_DeviceSecrets) _then) = __$DeviceSecretsCopyWithImpl;
@override @useResult
$Res call({
 Bytes signingSeed, Bytes signingKey, Bytes? sealingSeed, Bytes? sealingKey, Bytes? formerSealingSeed
});




}
/// @nodoc
class __$DeviceSecretsCopyWithImpl<$Res>
    implements _$DeviceSecretsCopyWith<$Res> {
  __$DeviceSecretsCopyWithImpl(this._self, this._then);

  final _DeviceSecrets _self;
  final $Res Function(_DeviceSecrets) _then;

/// Create a copy of DeviceSecrets
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? signingSeed = null,Object? signingKey = null,Object? sealingSeed = freezed,Object? sealingKey = freezed,Object? formerSealingSeed = freezed,}) {
  return _then(_DeviceSecrets(
signingSeed: null == signingSeed ? _self.signingSeed : signingSeed // ignore: cast_nullable_to_non_nullable
as Bytes,signingKey: null == signingKey ? _self.signingKey : signingKey // ignore: cast_nullable_to_non_nullable
as Bytes,sealingSeed: freezed == sealingSeed ? _self.sealingSeed : sealingSeed // ignore: cast_nullable_to_non_nullable
as Bytes?,sealingKey: freezed == sealingKey ? _self.sealingKey : sealingKey // ignore: cast_nullable_to_non_nullable
as Bytes?,formerSealingSeed: freezed == formerSealingSeed ? _self.formerSealingSeed : formerSealingSeed // ignore: cast_nullable_to_non_nullable
as Bytes?,
  ));
}


}

/// @nodoc
mixin _$EntryKey {

 Bytes get key; bool get isFormer;
/// Create a copy of EntryKey
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryKeyCopyWith<EntryKey> get copyWith => _$EntryKeyCopyWithImpl<EntryKey>(this as EntryKey, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EntryKey;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryKey&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.isFormer, _this.isFormer) || other.isFormer == _this.isFormer));
}


@override
int get hashCode {
  final _this = this as EntryKey;
  return Object.hash(runtimeType,_this.key,_this.isFormer);
}

@override
String toString() {
  final _this = this as EntryKey;
  return 'EntryKey(key: ${_this.key}, isFormer: ${_this.isFormer})';
}


}

/// @nodoc
abstract mixin class $EntryKeyCopyWith<$Res>  {
  factory $EntryKeyCopyWith(EntryKey value, $Res Function(EntryKey) _then) = _$EntryKeyCopyWithImpl;
@useResult
$Res call({
 Bytes key, bool isFormer
});




}
/// @nodoc
class _$EntryKeyCopyWithImpl<$Res>
    implements $EntryKeyCopyWith<$Res> {
  _$EntryKeyCopyWithImpl(this._self, this._then);

  final EntryKey _self;
  final $Res Function(EntryKey) _then;

/// Create a copy of EntryKey
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? isFormer = null,}) {
  return _then(EntryKey(
null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as Bytes,isFormer: null == isFormer ? _self.isFormer : isFormer // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EntryKey].
extension EntryKeyPatterns on EntryKey {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EntryKey value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EntryKey() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EntryKey value)  $default,){
final _that = this;
switch (_that) {
case _EntryKey():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EntryKey value)?  $default,){
final _that = this;
switch (_that) {
case _EntryKey() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Bytes key,  bool isFormer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EntryKey() when $default != null:
return $default(_that.key,_that.isFormer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Bytes key,  bool isFormer)  $default,) {final _that = this;
switch (_that) {
case _EntryKey():
return $default(_that.key,_that.isFormer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Bytes key,  bool isFormer)?  $default,) {final _that = this;
switch (_that) {
case _EntryKey() when $default != null:
return $default(_that.key,_that.isFormer);case _:
  return null;

}
}

}

/// @nodoc


class _EntryKey extends EntryKey {
  const _EntryKey(this.key, {this.isFormer = false}): super._();
  

@override final  Bytes key;
@override@JsonKey() final  bool isFormer;

/// Create a copy of EntryKey
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EntryKeyCopyWith<_EntryKey> get copyWith => __$EntryKeyCopyWithImpl<_EntryKey>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EntryKey&&(identical(other.key, key) || other.key == key)&&(identical(other.isFormer, isFormer) || other.isFormer == isFormer));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,isFormer);
}

@override
String toString() {
    return 'EntryKey(key: $key, isFormer: $isFormer)';
}


}

/// @nodoc
abstract mixin class _$EntryKeyCopyWith<$Res> implements $EntryKeyCopyWith<$Res> {
  factory _$EntryKeyCopyWith(_EntryKey value, $Res Function(_EntryKey) _then) = __$EntryKeyCopyWithImpl;
@override @useResult
$Res call({
 Bytes key, bool isFormer
});




}
/// @nodoc
class __$EntryKeyCopyWithImpl<$Res>
    implements _$EntryKeyCopyWith<$Res> {
  __$EntryKeyCopyWithImpl(this._self, this._then);

  final _EntryKey _self;
  final $Res Function(_EntryKey) _then;

/// Create a copy of EntryKey
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? isFormer = null,}) {
  return _then(_EntryKey(
null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as Bytes,isFormer: null == isFormer ? _self.isFormer : isFormer // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$KeyMaterial {

 Bytes get seed; AccountIdentity get recovery; int get count; Bytes get proof; Bytes? get formerSeed;
/// Create a copy of KeyMaterial
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeyMaterialCopyWith<KeyMaterial> get copyWith => _$KeyMaterialCopyWithImpl<KeyMaterial>(this as KeyMaterial, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KeyMaterial;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KeyMaterial&&(identical(other.seed, _this.seed) || other.seed == _this.seed)&&(identical(other.recovery, _this.recovery) || other.recovery == _this.recovery)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.proof, _this.proof) || other.proof == _this.proof)&&(identical(other.formerSeed, _this.formerSeed) || other.formerSeed == _this.formerSeed));
}


@override
int get hashCode {
  final _this = this as KeyMaterial;
  return Object.hash(runtimeType,_this.seed,_this.recovery,_this.count,_this.proof,_this.formerSeed);
}

@override
String toString() {
  final _this = this as KeyMaterial;
  return 'KeyMaterial(seed: ${_this.seed}, recovery: ${_this.recovery}, count: ${_this.count}, proof: ${_this.proof}, formerSeed: ${_this.formerSeed})';
}


}

/// @nodoc
abstract mixin class $KeyMaterialCopyWith<$Res>  {
  factory $KeyMaterialCopyWith(KeyMaterial value, $Res Function(KeyMaterial) _then) = _$KeyMaterialCopyWithImpl;
@useResult
$Res call({
 Bytes seed, AccountIdentity recovery, int count, Bytes proof, Bytes? formerSeed
});


$AccountIdentityCopyWith<$Res> get recovery;

}
/// @nodoc
class _$KeyMaterialCopyWithImpl<$Res>
    implements $KeyMaterialCopyWith<$Res> {
  _$KeyMaterialCopyWithImpl(this._self, this._then);

  final KeyMaterial _self;
  final $Res Function(KeyMaterial) _then;

/// Create a copy of KeyMaterial
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? seed = null,Object? recovery = null,Object? count = null,Object? proof = null,Object? formerSeed = freezed,}) {
  return _then(KeyMaterial(
seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as Bytes,recovery: null == recovery ? _self.recovery : recovery // ignore: cast_nullable_to_non_nullable
as AccountIdentity,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,proof: null == proof ? _self.proof : proof // ignore: cast_nullable_to_non_nullable
as Bytes,formerSeed: freezed == formerSeed ? _self.formerSeed : formerSeed // ignore: cast_nullable_to_non_nullable
as Bytes?,
  ));
}
/// Create a copy of KeyMaterial
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountIdentityCopyWith<$Res> get recovery {
  
  return $AccountIdentityCopyWith<$Res>(_self.recovery, (value) {
    return _then(_self.copyWith(recovery: value));
  });
}
}


/// Adds pattern-matching-related methods to [KeyMaterial].
extension KeyMaterialPatterns on KeyMaterial {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KeyMaterial value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KeyMaterial() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KeyMaterial value)  $default,){
final _that = this;
switch (_that) {
case _KeyMaterial():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KeyMaterial value)?  $default,){
final _that = this;
switch (_that) {
case _KeyMaterial() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Bytes seed,  AccountIdentity recovery,  int count,  Bytes proof,  Bytes? formerSeed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KeyMaterial() when $default != null:
return $default(_that.seed,_that.recovery,_that.count,_that.proof,_that.formerSeed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Bytes seed,  AccountIdentity recovery,  int count,  Bytes proof,  Bytes? formerSeed)  $default,) {final _that = this;
switch (_that) {
case _KeyMaterial():
return $default(_that.seed,_that.recovery,_that.count,_that.proof,_that.formerSeed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Bytes seed,  AccountIdentity recovery,  int count,  Bytes proof,  Bytes? formerSeed)?  $default,) {final _that = this;
switch (_that) {
case _KeyMaterial() when $default != null:
return $default(_that.seed,_that.recovery,_that.count,_that.proof,_that.formerSeed);case _:
  return null;

}
}

}

/// @nodoc


class _KeyMaterial extends KeyMaterial {
  const _KeyMaterial({required this.seed, required this.recovery, required this.count, required this.proof, this.formerSeed}): super._();
  

@override final  Bytes seed;
@override final  AccountIdentity recovery;
@override final  int count;
@override final  Bytes proof;
@override final  Bytes? formerSeed;

/// Create a copy of KeyMaterial
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KeyMaterialCopyWith<_KeyMaterial> get copyWith => __$KeyMaterialCopyWithImpl<_KeyMaterial>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KeyMaterial&&(identical(other.seed, seed) || other.seed == seed)&&(identical(other.recovery, recovery) || other.recovery == recovery)&&(identical(other.count, count) || other.count == count)&&(identical(other.proof, proof) || other.proof == proof)&&(identical(other.formerSeed, formerSeed) || other.formerSeed == formerSeed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,seed,recovery,count,proof,formerSeed);
}

@override
String toString() {
    return 'KeyMaterial(seed: $seed, recovery: $recovery, count: $count, proof: $proof, formerSeed: $formerSeed)';
}


}

/// @nodoc
abstract mixin class _$KeyMaterialCopyWith<$Res> implements $KeyMaterialCopyWith<$Res> {
  factory _$KeyMaterialCopyWith(_KeyMaterial value, $Res Function(_KeyMaterial) _then) = __$KeyMaterialCopyWithImpl;
@override @useResult
$Res call({
 Bytes seed, AccountIdentity recovery, int count, Bytes proof, Bytes? formerSeed
});


@override $AccountIdentityCopyWith<$Res> get recovery;

}
/// @nodoc
class __$KeyMaterialCopyWithImpl<$Res>
    implements _$KeyMaterialCopyWith<$Res> {
  __$KeyMaterialCopyWithImpl(this._self, this._then);

  final _KeyMaterial _self;
  final $Res Function(_KeyMaterial) _then;

/// Create a copy of KeyMaterial
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? seed = null,Object? recovery = null,Object? count = null,Object? proof = null,Object? formerSeed = freezed,}) {
  return _then(_KeyMaterial(
seed: null == seed ? _self.seed : seed // ignore: cast_nullable_to_non_nullable
as Bytes,recovery: null == recovery ? _self.recovery : recovery // ignore: cast_nullable_to_non_nullable
as AccountIdentity,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,proof: null == proof ? _self.proof : proof // ignore: cast_nullable_to_non_nullable
as Bytes,formerSeed: freezed == formerSeed ? _self.formerSeed : formerSeed // ignore: cast_nullable_to_non_nullable
as Bytes?,
  ));
}

/// Create a copy of KeyMaterial
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountIdentityCopyWith<$Res> get recovery {
  
  return $AccountIdentityCopyWith<$Res>(_self.recovery, (value) {
    return _then(_self.copyWith(recovery: value));
  });
}
}

// dart format on
