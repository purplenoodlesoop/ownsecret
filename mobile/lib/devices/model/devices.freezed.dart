// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'devices.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Devices {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Devices);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Devices()';
}


}

/// @nodoc
class $DevicesCopyWith<$Res>  {
$DevicesCopyWith(Devices _, $Res Function(Devices) __);
}


/// Adds pattern-matching-related methods to [Devices].
extension DevicesPatterns on Devices {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DevicesUnread value)?  unread,TResult Function( DevicesListed value)?  listed,TResult Function( DevicesFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DevicesUnread() when unread != null:
return unread(_that);case DevicesListed() when listed != null:
return listed(_that);case DevicesFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DevicesUnread value)  unread,required TResult Function( DevicesListed value)  listed,required TResult Function( DevicesFailed value)  failed,}){
final _that = this;
switch (_that) {
case DevicesUnread():
return unread(_that);case DevicesListed():
return listed(_that);case DevicesFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DevicesUnread value)?  unread,TResult? Function( DevicesListed value)?  listed,TResult? Function( DevicesFailed value)?  failed,}){
final _that = this;
switch (_that) {
case DevicesUnread() when unread != null:
return unread(_that);case DevicesListed() when listed != null:
return listed(_that);case DevicesFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unread,TResult Function( IList<Device> devices,  String currentDeviceId)?  listed,TResult Function( String reason)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DevicesUnread() when unread != null:
return unread();case DevicesListed() when listed != null:
return listed(_that.devices,_that.currentDeviceId);case DevicesFailed() when failed != null:
return failed(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unread,required TResult Function( IList<Device> devices,  String currentDeviceId)  listed,required TResult Function( String reason)  failed,}) {final _that = this;
switch (_that) {
case DevicesUnread():
return unread();case DevicesListed():
return listed(_that.devices,_that.currentDeviceId);case DevicesFailed():
return failed(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unread,TResult? Function( IList<Device> devices,  String currentDeviceId)?  listed,TResult? Function( String reason)?  failed,}) {final _that = this;
switch (_that) {
case DevicesUnread() when unread != null:
return unread();case DevicesListed() when listed != null:
return listed(_that.devices,_that.currentDeviceId);case DevicesFailed() when failed != null:
return failed(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class DevicesUnread extends Devices {
  const DevicesUnread(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DevicesUnread);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Devices.unread()';
}


}




/// @nodoc


class DevicesListed extends Devices {
  const DevicesListed({required this.devices, required this.currentDeviceId}): super._();
  

 final  IList<Device> devices;
 final  String currentDeviceId;

/// Create a copy of Devices
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DevicesListedCopyWith<DevicesListed> get copyWith => _$DevicesListedCopyWithImpl<DevicesListed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DevicesListed&&const DeepCollectionEquality().equals(other.devices, devices)&&(identical(other.currentDeviceId, currentDeviceId) || other.currentDeviceId == currentDeviceId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(devices),currentDeviceId);
}

@override
String toString() {
    return 'Devices.listed(devices: $devices, currentDeviceId: $currentDeviceId)';
}


}

/// @nodoc
abstract mixin class $DevicesListedCopyWith<$Res> implements $DevicesCopyWith<$Res> {
  factory $DevicesListedCopyWith(DevicesListed value, $Res Function(DevicesListed) _then) = _$DevicesListedCopyWithImpl;
@useResult
$Res call({
 IList<Device> devices, String currentDeviceId
});




}
/// @nodoc
class _$DevicesListedCopyWithImpl<$Res>
    implements $DevicesListedCopyWith<$Res> {
  _$DevicesListedCopyWithImpl(this._self, this._then);

  final DevicesListed _self;
  final $Res Function(DevicesListed) _then;

/// Create a copy of Devices
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? devices = null,Object? currentDeviceId = null,}) {
  return _then(DevicesListed(
devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as IList<Device>,currentDeviceId: null == currentDeviceId ? _self.currentDeviceId : currentDeviceId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class DevicesFailed extends Devices {
  const DevicesFailed(this.reason): super._();
  

 final  String reason;

/// Create a copy of Devices
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DevicesFailedCopyWith<DevicesFailed> get copyWith => _$DevicesFailedCopyWithImpl<DevicesFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DevicesFailed&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Devices.failed(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $DevicesFailedCopyWith<$Res> implements $DevicesCopyWith<$Res> {
  factory $DevicesFailedCopyWith(DevicesFailed value, $Res Function(DevicesFailed) _then) = _$DevicesFailedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$DevicesFailedCopyWithImpl<$Res>
    implements $DevicesFailedCopyWith<$Res> {
  _$DevicesFailedCopyWithImpl(this._self, this._then);

  final DevicesFailed _self;
  final $Res Function(DevicesFailed) _then;

/// Create a copy of Devices
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(DevicesFailed(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
