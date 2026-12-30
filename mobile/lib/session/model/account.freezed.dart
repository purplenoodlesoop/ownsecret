// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Account {

 ServerAddress get server; String get accountId; String get deviceId; EmailAddress get email;@JsonKey(name: "links", includeIfNull: false) ServerAddress? get unsettled;
/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountCopyWith<Account> get copyWith => _$AccountCopyWithImpl<Account>(this as Account, _$identity);

  /// Serializes this Account to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Account;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Account&&(identical(other.server, _this.server) || other.server == _this.server)&&(identical(other.accountId, _this.accountId) || other.accountId == _this.accountId)&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.unsettled, _this.unsettled) || other.unsettled == _this.unsettled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Account;
  return Object.hash(runtimeType,_this.server,_this.accountId,_this.deviceId,_this.email,_this.unsettled);
}

@override
String toString() {
  final _this = this as Account;
  return 'Account(server: ${_this.server}, accountId: ${_this.accountId}, deviceId: ${_this.deviceId}, email: ${_this.email}, unsettled: ${_this.unsettled})';
}


}

/// @nodoc
abstract mixin class $AccountCopyWith<$Res>  {
  factory $AccountCopyWith(Account value, $Res Function(Account) _then) = _$AccountCopyWithImpl;
@useResult
$Res call({
 ServerAddress server, String accountId, String deviceId, EmailAddress email,@JsonKey(name: "links", includeIfNull: false) ServerAddress? unsettled
});


$ServerAddressCopyWith<$Res> get server;$EmailAddressCopyWith<$Res> get email;$ServerAddressCopyWith<$Res>? get unsettled;

}
/// @nodoc
class _$AccountCopyWithImpl<$Res>
    implements $AccountCopyWith<$Res> {
  _$AccountCopyWithImpl(this._self, this._then);

  final Account _self;
  final $Res Function(Account) _then;

/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? server = null,Object? accountId = null,Object? deviceId = null,Object? email = null,Object? unsettled = freezed,}) {
  return _then(Account(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as ServerAddress,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as EmailAddress,unsettled: freezed == unsettled ? _self.unsettled : unsettled // ignore: cast_nullable_to_non_nullable
as ServerAddress?,
  ));
}
/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerAddressCopyWith<$Res> get server {
  
  return $ServerAddressCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmailAddressCopyWith<$Res> get email {
  
  return $EmailAddressCopyWith<$Res>(_self.email, (value) {
    return _then(_self.copyWith(email: value));
  });
}/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerAddressCopyWith<$Res>? get unsettled {
    if (_self.unsettled == null) {
    return null;
  }

  return $ServerAddressCopyWith<$Res>(_self.unsettled!, (value) {
    return _then(_self.copyWith(unsettled: value));
  });
}
}


/// Adds pattern-matching-related methods to [Account].
extension AccountPatterns on Account {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Account value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Account() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Account value)  $default,){
final _that = this;
switch (_that) {
case _Account():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Account value)?  $default,){
final _that = this;
switch (_that) {
case _Account() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ServerAddress server,  String accountId,  String deviceId,  EmailAddress email, @JsonKey(name: "links", includeIfNull: false)  ServerAddress? unsettled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Account() when $default != null:
return $default(_that.server,_that.accountId,_that.deviceId,_that.email,_that.unsettled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ServerAddress server,  String accountId,  String deviceId,  EmailAddress email, @JsonKey(name: "links", includeIfNull: false)  ServerAddress? unsettled)  $default,) {final _that = this;
switch (_that) {
case _Account():
return $default(_that.server,_that.accountId,_that.deviceId,_that.email,_that.unsettled);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ServerAddress server,  String accountId,  String deviceId,  EmailAddress email, @JsonKey(name: "links", includeIfNull: false)  ServerAddress? unsettled)?  $default,) {final _that = this;
switch (_that) {
case _Account() when $default != null:
return $default(_that.server,_that.accountId,_that.deviceId,_that.email,_that.unsettled);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Account extends Account {
  const _Account({required this.server, required this.accountId, required this.deviceId, required this.email, @JsonKey(name: "links", includeIfNull: false) this.unsettled}): super._();
  factory _Account.fromJson(Map<String, dynamic> json) => _$AccountFromJson(json);

@override final  ServerAddress server;
@override final  String accountId;
@override final  String deviceId;
@override final  EmailAddress email;
@override@JsonKey(name: "links", includeIfNull: false) final  ServerAddress? unsettled;

/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccountCopyWith<_Account> get copyWith => __$AccountCopyWithImpl<_Account>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccountToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Account&&(identical(other.server, server) || other.server == server)&&(identical(other.accountId, accountId) || other.accountId == accountId)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.email, email) || other.email == email)&&(identical(other.unsettled, unsettled) || other.unsettled == unsettled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,server,accountId,deviceId,email,unsettled);
}

@override
String toString() {
    return 'Account(server: $server, accountId: $accountId, deviceId: $deviceId, email: $email, unsettled: $unsettled)';
}


}

/// @nodoc
abstract mixin class _$AccountCopyWith<$Res> implements $AccountCopyWith<$Res> {
  factory _$AccountCopyWith(_Account value, $Res Function(_Account) _then) = __$AccountCopyWithImpl;
@override @useResult
$Res call({
 ServerAddress server, String accountId, String deviceId, EmailAddress email,@JsonKey(name: "links", includeIfNull: false) ServerAddress? unsettled
});


@override $ServerAddressCopyWith<$Res> get server;@override $EmailAddressCopyWith<$Res> get email;@override $ServerAddressCopyWith<$Res>? get unsettled;

}
/// @nodoc
class __$AccountCopyWithImpl<$Res>
    implements _$AccountCopyWith<$Res> {
  __$AccountCopyWithImpl(this._self, this._then);

  final _Account _self;
  final $Res Function(_Account) _then;

/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? server = null,Object? accountId = null,Object? deviceId = null,Object? email = null,Object? unsettled = freezed,}) {
  return _then(_Account(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as ServerAddress,accountId: null == accountId ? _self.accountId : accountId // ignore: cast_nullable_to_non_nullable
as String,deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as EmailAddress,unsettled: freezed == unsettled ? _self.unsettled : unsettled // ignore: cast_nullable_to_non_nullable
as ServerAddress?,
  ));
}

/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerAddressCopyWith<$Res> get server {
  
  return $ServerAddressCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmailAddressCopyWith<$Res> get email {
  
  return $EmailAddressCopyWith<$Res>(_self.email, (value) {
    return _then(_self.copyWith(email: value));
  });
}/// Create a copy of Account
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerAddressCopyWith<$Res>? get unsettled {
    if (_self.unsettled == null) {
    return null;
  }

  return $ServerAddressCopyWith<$Res>(_self.unsettled!, (value) {
    return _then(_self.copyWith(unsettled: value));
  });
}
}

// dart format on
