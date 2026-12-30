// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Session {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Session);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Session()';
}


}

/// @nodoc
class $SessionCopyWith<$Res>  {
$SessionCopyWith(Session _, $Res Function(Session) __);
}


/// Adds pattern-matching-related methods to [Session].
extension SessionPatterns on Session {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SessionUnread value)?  unread,TResult Function( SessionSignedOut value)?  signedOut,TResult Function( SessionSignedIn value)?  signedIn,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SessionUnread() when unread != null:
return unread(_that);case SessionSignedOut() when signedOut != null:
return signedOut(_that);case SessionSignedIn() when signedIn != null:
return signedIn(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SessionUnread value)  unread,required TResult Function( SessionSignedOut value)  signedOut,required TResult Function( SessionSignedIn value)  signedIn,}){
final _that = this;
switch (_that) {
case SessionUnread():
return unread(_that);case SessionSignedOut():
return signedOut(_that);case SessionSignedIn():
return signedIn(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SessionUnread value)?  unread,TResult? Function( SessionSignedOut value)?  signedOut,TResult? Function( SessionSignedIn value)?  signedIn,}){
final _that = this;
switch (_that) {
case SessionUnread() when unread != null:
return unread(_that);case SessionSignedOut() when signedOut != null:
return signedOut(_that);case SessionSignedIn() when signedIn != null:
return signedIn(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unread,TResult Function( NewAccount? begun)?  signedOut,TResult Function( Account account,  DeviceSecrets device,  KeyMaterial material)?  signedIn,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SessionUnread() when unread != null:
return unread();case SessionSignedOut() when signedOut != null:
return signedOut(_that.begun);case SessionSignedIn() when signedIn != null:
return signedIn(_that.account,_that.device,_that.material);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unread,required TResult Function( NewAccount? begun)  signedOut,required TResult Function( Account account,  DeviceSecrets device,  KeyMaterial material)  signedIn,}) {final _that = this;
switch (_that) {
case SessionUnread():
return unread();case SessionSignedOut():
return signedOut(_that.begun);case SessionSignedIn():
return signedIn(_that.account,_that.device,_that.material);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unread,TResult? Function( NewAccount? begun)?  signedOut,TResult? Function( Account account,  DeviceSecrets device,  KeyMaterial material)?  signedIn,}) {final _that = this;
switch (_that) {
case SessionUnread() when unread != null:
return unread();case SessionSignedOut() when signedOut != null:
return signedOut(_that.begun);case SessionSignedIn() when signedIn != null:
return signedIn(_that.account,_that.device,_that.material);case _:
  return null;

}
}

}

/// @nodoc


class SessionUnread extends Session {
  const SessionUnread(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionUnread);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Session.unread()';
}


}




/// @nodoc


class SessionSignedOut extends Session {
  const SessionSignedOut({this.begun}): super._();
  

 final  NewAccount? begun;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionSignedOutCopyWith<SessionSignedOut> get copyWith => _$SessionSignedOutCopyWithImpl<SessionSignedOut>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionSignedOut&&(identical(other.begun, begun) || other.begun == begun));
}


@override
int get hashCode {
    return Object.hash(runtimeType,begun);
}

@override
String toString() {
    return 'Session.signedOut(begun: $begun)';
}


}

/// @nodoc
abstract mixin class $SessionSignedOutCopyWith<$Res> implements $SessionCopyWith<$Res> {
  factory $SessionSignedOutCopyWith(SessionSignedOut value, $Res Function(SessionSignedOut) _then) = _$SessionSignedOutCopyWithImpl;
@useResult
$Res call({
 NewAccount? begun
});


$NewAccountCopyWith<$Res>? get begun;

}
/// @nodoc
class _$SessionSignedOutCopyWithImpl<$Res>
    implements $SessionSignedOutCopyWith<$Res> {
  _$SessionSignedOutCopyWithImpl(this._self, this._then);

  final SessionSignedOut _self;
  final $Res Function(SessionSignedOut) _then;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? begun = freezed,}) {
  return _then(SessionSignedOut(
begun: freezed == begun ? _self.begun : begun // ignore: cast_nullable_to_non_nullable
as NewAccount?,
  ));
}

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewAccountCopyWith<$Res>? get begun {
    if (_self.begun == null) {
    return null;
  }

  return $NewAccountCopyWith<$Res>(_self.begun!, (value) {
    return _then(_self.copyWith(begun: value));
  });
}
}

/// @nodoc


class SessionSignedIn extends Session {
  const SessionSignedIn({required this.account, required this.device, required this.material}): super._();
  

 final  Account account;
 final  DeviceSecrets device;
 final  KeyMaterial material;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionSignedInCopyWith<SessionSignedIn> get copyWith => _$SessionSignedInCopyWithImpl<SessionSignedIn>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SessionSignedIn&&(identical(other.account, account) || other.account == account)&&(identical(other.device, device) || other.device == device)&&(identical(other.material, material) || other.material == material));
}


@override
int get hashCode {
    return Object.hash(runtimeType,account,device,material);
}

@override
String toString() {
    return 'Session.signedIn(account: $account, device: $device, material: $material)';
}


}

/// @nodoc
abstract mixin class $SessionSignedInCopyWith<$Res> implements $SessionCopyWith<$Res> {
  factory $SessionSignedInCopyWith(SessionSignedIn value, $Res Function(SessionSignedIn) _then) = _$SessionSignedInCopyWithImpl;
@useResult
$Res call({
 Account account, DeviceSecrets device, KeyMaterial material
});


$AccountCopyWith<$Res> get account;$DeviceSecretsCopyWith<$Res> get device;$KeyMaterialCopyWith<$Res> get material;

}
/// @nodoc
class _$SessionSignedInCopyWithImpl<$Res>
    implements $SessionSignedInCopyWith<$Res> {
  _$SessionSignedInCopyWithImpl(this._self, this._then);

  final SessionSignedIn _self;
  final $Res Function(SessionSignedIn) _then;

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? account = null,Object? device = null,Object? material = null,}) {
  return _then(SessionSignedIn(
account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as Account,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as DeviceSecrets,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as KeyMaterial,
  ));
}

/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AccountCopyWith<$Res> get account {
  
  return $AccountCopyWith<$Res>(_self.account, (value) {
    return _then(_self.copyWith(account: value));
  });
}/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceSecretsCopyWith<$Res> get device {
  
  return $DeviceSecretsCopyWith<$Res>(_self.device, (value) {
    return _then(_self.copyWith(device: value));
  });
}/// Create a copy of Session
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KeyMaterialCopyWith<$Res> get material {
  
  return $KeyMaterialCopyWith<$Res>(_self.material, (value) {
    return _then(_self.copyWith(material: value));
  });
}
}

// dart format on
