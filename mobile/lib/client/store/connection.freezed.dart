// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'connection.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Connection {

 Account get account; Prover get prover; OwnSecretClient get dialled; OwnSecretClient get client; Vault get vault;
/// Create a copy of Connection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectionCopyWith<Connection> get copyWith => _$ConnectionCopyWithImpl<Connection>(this as Connection, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Connection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Connection&&(identical(other.account, _this.account) || other.account == _this.account)&&(identical(other.prover, _this.prover) || other.prover == _this.prover)&&(identical(other.dialled, _this.dialled) || other.dialled == _this.dialled)&&(identical(other.client, _this.client) || other.client == _this.client)&&(identical(other.vault, _this.vault) || other.vault == _this.vault));
}


@override
int get hashCode {
  final _this = this as Connection;
  return Object.hash(runtimeType,_this.account,_this.prover,_this.dialled,_this.client,_this.vault);
}

@override
String toString() {
  final _this = this as Connection;
  return 'Connection(account: ${_this.account}, prover: ${_this.prover}, dialled: ${_this.dialled}, client: ${_this.client}, vault: ${_this.vault})';
}


}

/// @nodoc
abstract mixin class $ConnectionCopyWith<$Res>  {
  factory $ConnectionCopyWith(Connection value, $Res Function(Connection) _then) = _$ConnectionCopyWithImpl;
@useResult
$Res call({
 Account account, Prover prover, OwnSecretClient dialled, OwnSecretClient client, Vault vault
});


$AccountCopyWith<$Res> get account;

}
/// @nodoc
class _$ConnectionCopyWithImpl<$Res>
    implements $ConnectionCopyWith<$Res> {
  _$ConnectionCopyWithImpl(this._self, this._then);

  final Connection _self;
  final $Res Function(Connection) _then;

/// Create a copy of Connection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? account = null,Object? prover = null,Object? dialled = null,Object? client = null,Object? vault = null,}) {
  return _then(Connection(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as Account,prover: null == prover ? _self.prover : prover // ignore: cast_nullable_to_non_nullable
as Prover,dialled: null == dialled ? _self.dialled : dialled // ignore: cast_nullable_to_non_nullable
as OwnSecretClient,client: null == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as OwnSecretClient,vault: null == vault ? _self.vault : vault // ignore: cast_nullable_to_non_nullable
as Vault,
  ));
}
/// Create a copy of Connection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountCopyWith<$Res> get account {
  
  return $AccountCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}
}


/// Adds pattern-matching-related methods to [Connection].
extension ConnectionPatterns on Connection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Connection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Connection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Connection value)  $default,){
final _that = this;
switch (_that) {
case _Connection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Connection value)?  $default,){
final _that = this;
switch (_that) {
case _Connection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Account account,  Prover prover,  OwnSecretClient dialled,  OwnSecretClient client,  Vault vault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Connection() when $default != null:
return $default(_that.account,_that.prover,_that.dialled,_that.client,_that.vault);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Account account,  Prover prover,  OwnSecretClient dialled,  OwnSecretClient client,  Vault vault)  $default,) {final _that = this;
switch (_that) {
case _Connection():
return $default(_that.account,_that.prover,_that.dialled,_that.client,_that.vault);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Account account,  Prover prover,  OwnSecretClient dialled,  OwnSecretClient client,  Vault vault)?  $default,) {final _that = this;
switch (_that) {
case _Connection() when $default != null:
return $default(_that.account,_that.prover,_that.dialled,_that.client,_that.vault);case _:
  return null;

}
}

}

/// @nodoc


class _Connection extends Connection {
  const _Connection({required this.account, required this.prover, required this.dialled, required this.client, required this.vault}): super._();
  

@override final  Account account;
@override final  Prover prover;
@override final  OwnSecretClient dialled;
@override final  OwnSecretClient client;
@override final  Vault vault;

/// Create a copy of Connection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectionCopyWith<_Connection> get copyWith => __$ConnectionCopyWithImpl<_Connection>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Connection&&(identical(other.account, account) || other.account == account)&&(identical(other.prover, prover) || other.prover == prover)&&(identical(other.dialled, dialled) || other.dialled == dialled)&&(identical(other.client, client) || other.client == client)&&(identical(other.vault, vault) || other.vault == vault));
}


@override
int get hashCode {
    return Object.hash(runtimeType,account,prover,dialled,client,vault);
}

@override
String toString() {
    return 'Connection(account: $account, prover: $prover, dialled: $dialled, client: $client, vault: $vault)';
}


}

/// @nodoc
abstract mixin class _$ConnectionCopyWith<$Res> implements $ConnectionCopyWith<$Res> {
  factory _$ConnectionCopyWith(_Connection value, $Res Function(_Connection) _then) = __$ConnectionCopyWithImpl;
@override @useResult
$Res call({
 Account account, Prover prover, OwnSecretClient dialled, OwnSecretClient client, Vault vault
});


@override $AccountCopyWith<$Res> get account;

}
/// @nodoc
class __$ConnectionCopyWithImpl<$Res>
    implements _$ConnectionCopyWith<$Res> {
  __$ConnectionCopyWithImpl(this._self, this._then);

  final _Connection _self;
  final $Res Function(_Connection) _then;

/// Create a copy of Connection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? account = null,Object? prover = null,Object? dialled = null,Object? client = null,Object? vault = null,}) {
  return _then(_Connection(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as Account,prover: null == prover ? _self.prover : prover // ignore: cast_nullable_to_non_nullable
as Prover,dialled: null == dialled ? _self.dialled : dialled // ignore: cast_nullable_to_non_nullable
as OwnSecretClient,client: null == client ? _self.client : client // ignore: cast_nullable_to_non_nullable
as OwnSecretClient,vault: null == vault ? _self.vault : vault // ignore: cast_nullable_to_non_nullable
as Vault,
  ));
}

/// Create a copy of Connection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountCopyWith<$Res> get account {
  
  return $AccountCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}
}

// dart format on
