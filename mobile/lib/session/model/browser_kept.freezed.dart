// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'browser_kept.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BrowserKept {

 String get credential; String get salt; String get wrappedSeed; String get sealingKey; String? get session; String? get begun; String? get device;
/// Create a copy of BrowserKept
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrowserKeptCopyWith<BrowserKept> get copyWith => _$BrowserKeptCopyWithImpl<BrowserKept>(this as BrowserKept, _$identity);

  /// Serializes this BrowserKept to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as BrowserKept;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrowserKept&&(identical(other.credential, _this.credential) || other.credential == _this.credential)&&(identical(other.salt, _this.salt) || other.salt == _this.salt)&&(identical(other.wrappedSeed, _this.wrappedSeed) || other.wrappedSeed == _this.wrappedSeed)&&(identical(other.sealingKey, _this.sealingKey) || other.sealingKey == _this.sealingKey)&&(identical(other.session, _this.session) || other.session == _this.session)&&(identical(other.begun, _this.begun) || other.begun == _this.begun)&&(identical(other.device, _this.device) || other.device == _this.device));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as BrowserKept;
  return Object.hash(runtimeType,_this.credential,_this.salt,_this.wrappedSeed,_this.sealingKey,_this.session,_this.begun,_this.device);
}

@override
String toString() {
  final _this = this as BrowserKept;
  return 'BrowserKept(credential: ${_this.credential}, salt: ${_this.salt}, wrappedSeed: ${_this.wrappedSeed}, sealingKey: ${_this.sealingKey}, session: ${_this.session}, begun: ${_this.begun}, device: ${_this.device})';
}


}

/// @nodoc
abstract mixin class $BrowserKeptCopyWith<$Res>  {
  factory $BrowserKeptCopyWith(BrowserKept value, $Res Function(BrowserKept) _then) = _$BrowserKeptCopyWithImpl;
@useResult
$Res call({
 String credential, String salt, String wrappedSeed, String sealingKey, String? session, String? begun, String? device
});




}
/// @nodoc
class _$BrowserKeptCopyWithImpl<$Res>
    implements $BrowserKeptCopyWith<$Res> {
  _$BrowserKeptCopyWithImpl(this._self, this._then);

  final BrowserKept _self;
  final $Res Function(BrowserKept) _then;

/// Create a copy of BrowserKept
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? credential = null,Object? salt = null,Object? wrappedSeed = null,Object? sealingKey = null,Object? session = freezed,Object? begun = freezed,Object? device = freezed,}) {
  return _then(BrowserKept(
credential: null == credential ? _self.credential : credential // ignore: cast_nullable_to_non_nullable
as String,salt: null == salt ? _self.salt : salt // ignore: cast_nullable_to_non_nullable
as String,wrappedSeed: null == wrappedSeed ? _self.wrappedSeed : wrappedSeed // ignore: cast_nullable_to_non_nullable
as String,sealingKey: null == sealingKey ? _self.sealingKey : sealingKey // ignore: cast_nullable_to_non_nullable
as String,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as String?,begun: freezed == begun ? _self.begun : begun // ignore: cast_nullable_to_non_nullable
as String?,device: freezed == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [BrowserKept].
extension BrowserKeptPatterns on BrowserKept {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrowserKept value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrowserKept() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrowserKept value)  $default,){
final _that = this;
switch (_that) {
case _BrowserKept():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrowserKept value)?  $default,){
final _that = this;
switch (_that) {
case _BrowserKept() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String credential,  String salt,  String wrappedSeed,  String sealingKey,  String? session,  String? begun,  String? device)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrowserKept() when $default != null:
return $default(_that.credential,_that.salt,_that.wrappedSeed,_that.sealingKey,_that.session,_that.begun,_that.device);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String credential,  String salt,  String wrappedSeed,  String sealingKey,  String? session,  String? begun,  String? device)  $default,) {final _that = this;
switch (_that) {
case _BrowserKept():
return $default(_that.credential,_that.salt,_that.wrappedSeed,_that.sealingKey,_that.session,_that.begun,_that.device);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String credential,  String salt,  String wrappedSeed,  String sealingKey,  String? session,  String? begun,  String? device)?  $default,) {final _that = this;
switch (_that) {
case _BrowserKept() when $default != null:
return $default(_that.credential,_that.salt,_that.wrappedSeed,_that.sealingKey,_that.session,_that.begun,_that.device);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BrowserKept extends BrowserKept {
  const _BrowserKept({required this.credential, required this.salt, required this.wrappedSeed, required this.sealingKey, this.session, this.begun, this.device}): super._();
  factory _BrowserKept.fromJson(Map<String, dynamic> json) => _$BrowserKeptFromJson(json);

@override final  String credential;
@override final  String salt;
@override final  String wrappedSeed;
@override final  String sealingKey;
@override final  String? session;
@override final  String? begun;
@override final  String? device;

/// Create a copy of BrowserKept
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrowserKeptCopyWith<_BrowserKept> get copyWith => __$BrowserKeptCopyWithImpl<_BrowserKept>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BrowserKeptToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrowserKept&&(identical(other.credential, credential) || other.credential == credential)&&(identical(other.salt, salt) || other.salt == salt)&&(identical(other.wrappedSeed, wrappedSeed) || other.wrappedSeed == wrappedSeed)&&(identical(other.sealingKey, sealingKey) || other.sealingKey == sealingKey)&&(identical(other.session, session) || other.session == session)&&(identical(other.begun, begun) || other.begun == begun)&&(identical(other.device, device) || other.device == device));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,credential,salt,wrappedSeed,sealingKey,session,begun,device);
}

@override
String toString() {
    return 'BrowserKept(credential: $credential, salt: $salt, wrappedSeed: $wrappedSeed, sealingKey: $sealingKey, session: $session, begun: $begun, device: $device)';
}


}

/// @nodoc
abstract mixin class _$BrowserKeptCopyWith<$Res> implements $BrowserKeptCopyWith<$Res> {
  factory _$BrowserKeptCopyWith(_BrowserKept value, $Res Function(_BrowserKept) _then) = __$BrowserKeptCopyWithImpl;
@override @useResult
$Res call({
 String credential, String salt, String wrappedSeed, String sealingKey, String? session, String? begun, String? device
});




}
/// @nodoc
class __$BrowserKeptCopyWithImpl<$Res>
    implements _$BrowserKeptCopyWith<$Res> {
  __$BrowserKeptCopyWithImpl(this._self, this._then);

  final _BrowserKept _self;
  final $Res Function(_BrowserKept) _then;

/// Create a copy of BrowserKept
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? credential = null,Object? salt = null,Object? wrappedSeed = null,Object? sealingKey = null,Object? session = freezed,Object? begun = freezed,Object? device = freezed,}) {
  return _then(_BrowserKept(
credential: null == credential ? _self.credential : credential // ignore: cast_nullable_to_non_nullable
as String,salt: null == salt ? _self.salt : salt // ignore: cast_nullable_to_non_nullable
as String,wrappedSeed: null == wrappedSeed ? _self.wrappedSeed : wrappedSeed // ignore: cast_nullable_to_non_nullable
as String,sealingKey: null == sealingKey ? _self.sealingKey : sealingKey // ignore: cast_nullable_to_non_nullable
as String,session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as String?,begun: freezed == begun ? _self.begun : begun // ignore: cast_nullable_to_non_nullable
as String?,device: freezed == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
