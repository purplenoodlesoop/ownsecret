// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exchange.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Known {

 String get email;@BytesText() Bytes get identityKey;@BytesText()@JsonKey(includeIfNull: false) Bytes? get fingerprint;
/// Create a copy of Known
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KnownCopyWith<Known> get copyWith => _$KnownCopyWithImpl<Known>(this as Known, _$identity);

  /// Serializes this Known to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Known;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Known&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.identityKey, _this.identityKey) || other.identityKey == _this.identityKey)&&(identical(other.fingerprint, _this.fingerprint) || other.fingerprint == _this.fingerprint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Known;
  return Object.hash(runtimeType,_this.email,_this.identityKey,_this.fingerprint);
}

@override
String toString() {
  final _this = this as Known;
  return 'Known(email: ${_this.email}, identityKey: ${_this.identityKey}, fingerprint: ${_this.fingerprint})';
}


}

/// @nodoc
abstract mixin class $KnownCopyWith<$Res>  {
  factory $KnownCopyWith(Known value, $Res Function(Known) _then) = _$KnownCopyWithImpl;
@useResult
$Res call({
 String email,@BytesText() Bytes identityKey,@BytesText()@JsonKey(includeIfNull: false) Bytes? fingerprint
});




}
/// @nodoc
class _$KnownCopyWithImpl<$Res>
    implements $KnownCopyWith<$Res> {
  _$KnownCopyWithImpl(this._self, this._then);

  final Known _self;
  final $Res Function(Known) _then;

/// Create a copy of Known
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? identityKey = null,Object? fingerprint = freezed,}) {
  return _then(Known(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,identityKey: null == identityKey ? _self.identityKey : identityKey // ignore: cast_nullable_to_non_nullable
as Bytes,fingerprint: freezed == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as Bytes?,
  ));
}

}


/// Adds pattern-matching-related methods to [Known].
extension KnownPatterns on Known {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Known value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Known() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Known value)  $default,){
final _that = this;
switch (_that) {
case _Known():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Known value)?  $default,){
final _that = this;
switch (_that) {
case _Known() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String email, @BytesText()  Bytes identityKey, @BytesText()@JsonKey(includeIfNull: false)  Bytes? fingerprint)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Known() when $default != null:
return $default(_that.email,_that.identityKey,_that.fingerprint);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String email, @BytesText()  Bytes identityKey, @BytesText()@JsonKey(includeIfNull: false)  Bytes? fingerprint)  $default,) {final _that = this;
switch (_that) {
case _Known():
return $default(_that.email,_that.identityKey,_that.fingerprint);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String email, @BytesText()  Bytes identityKey, @BytesText()@JsonKey(includeIfNull: false)  Bytes? fingerprint)?  $default,) {final _that = this;
switch (_that) {
case _Known() when $default != null:
return $default(_that.email,_that.identityKey,_that.fingerprint);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Known extends Known {
  const _Known({required this.email, @BytesText() required this.identityKey, @BytesText()@JsonKey(includeIfNull: false) this.fingerprint}): super._();
  factory _Known.fromJson(Map<String, dynamic> json) => _$KnownFromJson(json);

@override final  String email;
@override@BytesText() final  Bytes identityKey;
@override@BytesText()@JsonKey(includeIfNull: false) final  Bytes? fingerprint;

/// Create a copy of Known
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KnownCopyWith<_Known> get copyWith => __$KnownCopyWithImpl<_Known>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KnownToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Known&&(identical(other.email, email) || other.email == email)&&(identical(other.identityKey, identityKey) || other.identityKey == identityKey)&&(identical(other.fingerprint, fingerprint) || other.fingerprint == fingerprint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,email,identityKey,fingerprint);
}

@override
String toString() {
    return 'Known(email: $email, identityKey: $identityKey, fingerprint: $fingerprint)';
}


}

/// @nodoc
abstract mixin class _$KnownCopyWith<$Res> implements $KnownCopyWith<$Res> {
  factory _$KnownCopyWith(_Known value, $Res Function(_Known) _then) = __$KnownCopyWithImpl;
@override @useResult
$Res call({
 String email,@BytesText() Bytes identityKey,@BytesText()@JsonKey(includeIfNull: false) Bytes? fingerprint
});




}
/// @nodoc
class __$KnownCopyWithImpl<$Res>
    implements _$KnownCopyWith<$Res> {
  __$KnownCopyWithImpl(this._self, this._then);

  final _Known _self;
  final $Res Function(_Known) _then;

/// Create a copy of Known
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? identityKey = null,Object? fingerprint = freezed,}) {
  return _then(_Known(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,identityKey: null == identityKey ? _self.identityKey : identityKey // ignore: cast_nullable_to_non_nullable
as Bytes,fingerprint: freezed == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as Bytes?,
  ));
}


}


/// @nodoc
mixin _$Sent {

 String get entryId; String get email;@BytesText() Bytes get identityKey;@BytesText() Bytes get opening;@BytesText()@JsonKey(includeIfNull: false) Bytes? get fingerprint;
/// Create a copy of Sent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SentCopyWith<Sent> get copyWith => _$SentCopyWithImpl<Sent>(this as Sent, _$identity);

  /// Serializes this Sent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Sent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Sent&&(identical(other.entryId, _this.entryId) || other.entryId == _this.entryId)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.identityKey, _this.identityKey) || other.identityKey == _this.identityKey)&&(identical(other.opening, _this.opening) || other.opening == _this.opening)&&(identical(other.fingerprint, _this.fingerprint) || other.fingerprint == _this.fingerprint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Sent;
  return Object.hash(runtimeType,_this.entryId,_this.email,_this.identityKey,_this.opening,_this.fingerprint);
}

@override
String toString() {
  final _this = this as Sent;
  return 'Sent(entryId: ${_this.entryId}, email: ${_this.email}, identityKey: ${_this.identityKey}, opening: ${_this.opening}, fingerprint: ${_this.fingerprint})';
}


}

/// @nodoc
abstract mixin class $SentCopyWith<$Res>  {
  factory $SentCopyWith(Sent value, $Res Function(Sent) _then) = _$SentCopyWithImpl;
@useResult
$Res call({
 String entryId, String email,@BytesText() Bytes identityKey,@BytesText() Bytes opening,@BytesText()@JsonKey(includeIfNull: false) Bytes? fingerprint
});




}
/// @nodoc
class _$SentCopyWithImpl<$Res>
    implements $SentCopyWith<$Res> {
  _$SentCopyWithImpl(this._self, this._then);

  final Sent _self;
  final $Res Function(Sent) _then;

/// Create a copy of Sent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entryId = null,Object? email = null,Object? identityKey = null,Object? opening = null,Object? fingerprint = freezed,}) {
  return _then(Sent(
entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,identityKey: null == identityKey ? _self.identityKey : identityKey // ignore: cast_nullable_to_non_nullable
as Bytes,opening: null == opening ? _self.opening : opening // ignore: cast_nullable_to_non_nullable
as Bytes,fingerprint: freezed == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as Bytes?,
  ));
}

}


/// Adds pattern-matching-related methods to [Sent].
extension SentPatterns on Sent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Sent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Sent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Sent value)  $default,){
final _that = this;
switch (_that) {
case _Sent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Sent value)?  $default,){
final _that = this;
switch (_that) {
case _Sent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String entryId,  String email, @BytesText()  Bytes identityKey, @BytesText()  Bytes opening, @BytesText()@JsonKey(includeIfNull: false)  Bytes? fingerprint)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Sent() when $default != null:
return $default(_that.entryId,_that.email,_that.identityKey,_that.opening,_that.fingerprint);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String entryId,  String email, @BytesText()  Bytes identityKey, @BytesText()  Bytes opening, @BytesText()@JsonKey(includeIfNull: false)  Bytes? fingerprint)  $default,) {final _that = this;
switch (_that) {
case _Sent():
return $default(_that.entryId,_that.email,_that.identityKey,_that.opening,_that.fingerprint);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String entryId,  String email, @BytesText()  Bytes identityKey, @BytesText()  Bytes opening, @BytesText()@JsonKey(includeIfNull: false)  Bytes? fingerprint)?  $default,) {final _that = this;
switch (_that) {
case _Sent() when $default != null:
return $default(_that.entryId,_that.email,_that.identityKey,_that.opening,_that.fingerprint);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Sent extends Sent {
  const _Sent({required this.entryId, required this.email, @BytesText() required this.identityKey, @BytesText() required this.opening, @BytesText()@JsonKey(includeIfNull: false) this.fingerprint}): super._();
  factory _Sent.fromJson(Map<String, dynamic> json) => _$SentFromJson(json);

@override final  String entryId;
@override final  String email;
@override@BytesText() final  Bytes identityKey;
@override@BytesText() final  Bytes opening;
@override@BytesText()@JsonKey(includeIfNull: false) final  Bytes? fingerprint;

/// Create a copy of Sent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SentCopyWith<_Sent> get copyWith => __$SentCopyWithImpl<_Sent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Sent&&(identical(other.entryId, entryId) || other.entryId == entryId)&&(identical(other.email, email) || other.email == email)&&(identical(other.identityKey, identityKey) || other.identityKey == identityKey)&&(identical(other.opening, opening) || other.opening == opening)&&(identical(other.fingerprint, fingerprint) || other.fingerprint == fingerprint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,entryId,email,identityKey,opening,fingerprint);
}

@override
String toString() {
    return 'Sent(entryId: $entryId, email: $email, identityKey: $identityKey, opening: $opening, fingerprint: $fingerprint)';
}


}

/// @nodoc
abstract mixin class _$SentCopyWith<$Res> implements $SentCopyWith<$Res> {
  factory _$SentCopyWith(_Sent value, $Res Function(_Sent) _then) = __$SentCopyWithImpl;
@override @useResult
$Res call({
 String entryId, String email,@BytesText() Bytes identityKey,@BytesText() Bytes opening,@BytesText()@JsonKey(includeIfNull: false) Bytes? fingerprint
});




}
/// @nodoc
class __$SentCopyWithImpl<$Res>
    implements _$SentCopyWith<$Res> {
  __$SentCopyWithImpl(this._self, this._then);

  final _Sent _self;
  final $Res Function(_Sent) _then;

/// Create a copy of Sent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entryId = null,Object? email = null,Object? identityKey = null,Object? opening = null,Object? fingerprint = freezed,}) {
  return _then(_Sent(
entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,identityKey: null == identityKey ? _self.identityKey : identityKey // ignore: cast_nullable_to_non_nullable
as Bytes,opening: null == opening ? _self.opening : opening // ignore: cast_nullable_to_non_nullable
as Bytes,fingerprint: freezed == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as Bytes?,
  ));
}


}


/// @nodoc
mixin _$Taken {

 String get entryId; String get fromEmail;@BytesText() Bytes get ownerIdentityKey;@BytesText() Bytes get commitment;@BytesText() Bytes get answer;@BytesText()@JsonKey(includeIfNull: false) Bytes? get ownerFingerprint;
/// Create a copy of Taken
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TakenCopyWith<Taken> get copyWith => _$TakenCopyWithImpl<Taken>(this as Taken, _$identity);

  /// Serializes this Taken to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Taken;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Taken&&(identical(other.entryId, _this.entryId) || other.entryId == _this.entryId)&&(identical(other.fromEmail, _this.fromEmail) || other.fromEmail == _this.fromEmail)&&(identical(other.ownerIdentityKey, _this.ownerIdentityKey) || other.ownerIdentityKey == _this.ownerIdentityKey)&&(identical(other.commitment, _this.commitment) || other.commitment == _this.commitment)&&(identical(other.answer, _this.answer) || other.answer == _this.answer)&&(identical(other.ownerFingerprint, _this.ownerFingerprint) || other.ownerFingerprint == _this.ownerFingerprint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Taken;
  return Object.hash(runtimeType,_this.entryId,_this.fromEmail,_this.ownerIdentityKey,_this.commitment,_this.answer,_this.ownerFingerprint);
}

@override
String toString() {
  final _this = this as Taken;
  return 'Taken(entryId: ${_this.entryId}, fromEmail: ${_this.fromEmail}, ownerIdentityKey: ${_this.ownerIdentityKey}, commitment: ${_this.commitment}, answer: ${_this.answer}, ownerFingerprint: ${_this.ownerFingerprint})';
}


}

/// @nodoc
abstract mixin class $TakenCopyWith<$Res>  {
  factory $TakenCopyWith(Taken value, $Res Function(Taken) _then) = _$TakenCopyWithImpl;
@useResult
$Res call({
 String entryId, String fromEmail,@BytesText() Bytes ownerIdentityKey,@BytesText() Bytes commitment,@BytesText() Bytes answer,@BytesText()@JsonKey(includeIfNull: false) Bytes? ownerFingerprint
});




}
/// @nodoc
class _$TakenCopyWithImpl<$Res>
    implements $TakenCopyWith<$Res> {
  _$TakenCopyWithImpl(this._self, this._then);

  final Taken _self;
  final $Res Function(Taken) _then;

/// Create a copy of Taken
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entryId = null,Object? fromEmail = null,Object? ownerIdentityKey = null,Object? commitment = null,Object? answer = null,Object? ownerFingerprint = freezed,}) {
  return _then(Taken(
entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,fromEmail: null == fromEmail ? _self.fromEmail : fromEmail // ignore: cast_nullable_to_non_nullable
as String,ownerIdentityKey: null == ownerIdentityKey ? _self.ownerIdentityKey : ownerIdentityKey // ignore: cast_nullable_to_non_nullable
as Bytes,commitment: null == commitment ? _self.commitment : commitment // ignore: cast_nullable_to_non_nullable
as Bytes,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as Bytes,ownerFingerprint: freezed == ownerFingerprint ? _self.ownerFingerprint : ownerFingerprint // ignore: cast_nullable_to_non_nullable
as Bytes?,
  ));
}

}


/// Adds pattern-matching-related methods to [Taken].
extension TakenPatterns on Taken {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Taken value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Taken() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Taken value)  $default,){
final _that = this;
switch (_that) {
case _Taken():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Taken value)?  $default,){
final _that = this;
switch (_that) {
case _Taken() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String entryId,  String fromEmail, @BytesText()  Bytes ownerIdentityKey, @BytesText()  Bytes commitment, @BytesText()  Bytes answer, @BytesText()@JsonKey(includeIfNull: false)  Bytes? ownerFingerprint)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Taken() when $default != null:
return $default(_that.entryId,_that.fromEmail,_that.ownerIdentityKey,_that.commitment,_that.answer,_that.ownerFingerprint);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String entryId,  String fromEmail, @BytesText()  Bytes ownerIdentityKey, @BytesText()  Bytes commitment, @BytesText()  Bytes answer, @BytesText()@JsonKey(includeIfNull: false)  Bytes? ownerFingerprint)  $default,) {final _that = this;
switch (_that) {
case _Taken():
return $default(_that.entryId,_that.fromEmail,_that.ownerIdentityKey,_that.commitment,_that.answer,_that.ownerFingerprint);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String entryId,  String fromEmail, @BytesText()  Bytes ownerIdentityKey, @BytesText()  Bytes commitment, @BytesText()  Bytes answer, @BytesText()@JsonKey(includeIfNull: false)  Bytes? ownerFingerprint)?  $default,) {final _that = this;
switch (_that) {
case _Taken() when $default != null:
return $default(_that.entryId,_that.fromEmail,_that.ownerIdentityKey,_that.commitment,_that.answer,_that.ownerFingerprint);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Taken extends Taken {
  const _Taken({required this.entryId, required this.fromEmail, @BytesText() required this.ownerIdentityKey, @BytesText() required this.commitment, @BytesText() required this.answer, @BytesText()@JsonKey(includeIfNull: false) this.ownerFingerprint}): super._();
  factory _Taken.fromJson(Map<String, dynamic> json) => _$TakenFromJson(json);

@override final  String entryId;
@override final  String fromEmail;
@override@BytesText() final  Bytes ownerIdentityKey;
@override@BytesText() final  Bytes commitment;
@override@BytesText() final  Bytes answer;
@override@BytesText()@JsonKey(includeIfNull: false) final  Bytes? ownerFingerprint;

/// Create a copy of Taken
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TakenCopyWith<_Taken> get copyWith => __$TakenCopyWithImpl<_Taken>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TakenToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Taken&&(identical(other.entryId, entryId) || other.entryId == entryId)&&(identical(other.fromEmail, fromEmail) || other.fromEmail == fromEmail)&&(identical(other.ownerIdentityKey, ownerIdentityKey) || other.ownerIdentityKey == ownerIdentityKey)&&(identical(other.commitment, commitment) || other.commitment == commitment)&&(identical(other.answer, answer) || other.answer == answer)&&(identical(other.ownerFingerprint, ownerFingerprint) || other.ownerFingerprint == ownerFingerprint));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,entryId,fromEmail,ownerIdentityKey,commitment,answer,ownerFingerprint);
}

@override
String toString() {
    return 'Taken(entryId: $entryId, fromEmail: $fromEmail, ownerIdentityKey: $ownerIdentityKey, commitment: $commitment, answer: $answer, ownerFingerprint: $ownerFingerprint)';
}


}

/// @nodoc
abstract mixin class _$TakenCopyWith<$Res> implements $TakenCopyWith<$Res> {
  factory _$TakenCopyWith(_Taken value, $Res Function(_Taken) _then) = __$TakenCopyWithImpl;
@override @useResult
$Res call({
 String entryId, String fromEmail,@BytesText() Bytes ownerIdentityKey,@BytesText() Bytes commitment,@BytesText() Bytes answer,@BytesText()@JsonKey(includeIfNull: false) Bytes? ownerFingerprint
});




}
/// @nodoc
class __$TakenCopyWithImpl<$Res>
    implements _$TakenCopyWith<$Res> {
  __$TakenCopyWithImpl(this._self, this._then);

  final _Taken _self;
  final $Res Function(_Taken) _then;

/// Create a copy of Taken
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entryId = null,Object? fromEmail = null,Object? ownerIdentityKey = null,Object? commitment = null,Object? answer = null,Object? ownerFingerprint = freezed,}) {
  return _then(_Taken(
entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,fromEmail: null == fromEmail ? _self.fromEmail : fromEmail // ignore: cast_nullable_to_non_nullable
as String,ownerIdentityKey: null == ownerIdentityKey ? _self.ownerIdentityKey : ownerIdentityKey // ignore: cast_nullable_to_non_nullable
as Bytes,commitment: null == commitment ? _self.commitment : commitment // ignore: cast_nullable_to_non_nullable
as Bytes,answer: null == answer ? _self.answer : answer // ignore: cast_nullable_to_non_nullable
as Bytes,ownerFingerprint: freezed == ownerFingerprint ? _self.ownerFingerprint : ownerFingerprint // ignore: cast_nullable_to_non_nullable
as Bytes?,
  ));
}


}

// dart format on
