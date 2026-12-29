// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_name.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeviceName {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceName);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeviceName()';
}


}

/// @nodoc
class $DeviceNameCopyWith<$Res>  {
$DeviceNameCopyWith(DeviceName _, $Res Function(DeviceName) __);
}


/// Adds pattern-matching-related methods to [DeviceName].
extension DeviceNamePatterns on DeviceName {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeviceNameUnread value)?  unread,TResult Function( DeviceNameKnown value)?  known,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeviceNameUnread() when unread != null:
return unread(_that);case DeviceNameKnown() when known != null:
return known(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeviceNameUnread value)  unread,required TResult Function( DeviceNameKnown value)  known,}){
final _that = this;
switch (_that) {
case DeviceNameUnread():
return unread(_that);case DeviceNameKnown():
return known(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeviceNameUnread value)?  unread,TResult? Function( DeviceNameKnown value)?  known,}){
final _that = this;
switch (_that) {
case DeviceNameUnread() when unread != null:
return unread(_that);case DeviceNameKnown() when known != null:
return known(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unread,TResult Function( String text)?  known,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeviceNameUnread() when unread != null:
return unread();case DeviceNameKnown() when known != null:
return known(_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unread,required TResult Function( String text)  known,}) {final _that = this;
switch (_that) {
case DeviceNameUnread():
return unread();case DeviceNameKnown():
return known(_that.text);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unread,TResult? Function( String text)?  known,}) {final _that = this;
switch (_that) {
case DeviceNameUnread() when unread != null:
return unread();case DeviceNameKnown() when known != null:
return known(_that.text);case _:
  return null;

}
}

}

/// @nodoc


class DeviceNameUnread implements DeviceName {
  const DeviceNameUnread();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceNameUnread);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DeviceName.unread()';
}


}




/// @nodoc


class DeviceNameKnown implements DeviceName {
  const DeviceNameKnown(this.text);
  

 final  String text;

/// Create a copy of DeviceName
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceNameKnownCopyWith<DeviceNameKnown> get copyWith => _$DeviceNameKnownCopyWithImpl<DeviceNameKnown>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceNameKnown&&(identical(other.text, text) || other.text == text));
}


@override
int get hashCode {
    return Object.hash(runtimeType,text);
}

@override
String toString() {
    return 'DeviceName.known(text: $text)';
}


}

/// @nodoc
abstract mixin class $DeviceNameKnownCopyWith<$Res> implements $DeviceNameCopyWith<$Res> {
  factory $DeviceNameKnownCopyWith(DeviceNameKnown value, $Res Function(DeviceNameKnown) _then) = _$DeviceNameKnownCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$DeviceNameKnownCopyWithImpl<$Res>
    implements $DeviceNameKnownCopyWith<$Res> {
  _$DeviceNameKnownCopyWithImpl(this._self, this._then);

  final DeviceNameKnown _self;
  final $Res Function(DeviceNameKnown) _then;

/// Create a copy of DeviceName
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(DeviceNameKnown(
null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
