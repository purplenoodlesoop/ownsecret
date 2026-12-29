// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contacts_held.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ContactsHeld {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactsHeld);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ContactsHeld()';
}


}

/// @nodoc
class $ContactsHeldCopyWith<$Res>  {
$ContactsHeldCopyWith(ContactsHeld _, $Res Function(ContactsHeld) __);
}


/// Adds pattern-matching-related methods to [ContactsHeld].
extension ContactsHeldPatterns on ContactsHeld {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ContactsUnknown value)?  unknown,TResult Function( ContactsRead value)?  read,TResult Function( ContactsUnread value)?  unread,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ContactsUnknown() when unknown != null:
return unknown(_that);case ContactsRead() when read != null:
return read(_that);case ContactsUnread() when unread != null:
return unread(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ContactsUnknown value)  unknown,required TResult Function( ContactsRead value)  read,required TResult Function( ContactsUnread value)  unread,}){
final _that = this;
switch (_that) {
case ContactsUnknown():
return unknown(_that);case ContactsRead():
return read(_that);case ContactsUnread():
return unread(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ContactsUnknown value)?  unknown,TResult? Function( ContactsRead value)?  read,TResult? Function( ContactsUnread value)?  unread,}){
final _that = this;
switch (_that) {
case ContactsUnknown() when unknown != null:
return unknown(_that);case ContactsRead() when read != null:
return read(_that);case ContactsUnread() when unread != null:
return unread(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  unknown,TResult Function( ContactsRecord record)?  read,TResult Function( String reason)?  unread,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ContactsUnknown() when unknown != null:
return unknown();case ContactsRead() when read != null:
return read(_that.record);case ContactsUnread() when unread != null:
return unread(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  unknown,required TResult Function( ContactsRecord record)  read,required TResult Function( String reason)  unread,}) {final _that = this;
switch (_that) {
case ContactsUnknown():
return unknown();case ContactsRead():
return read(_that.record);case ContactsUnread():
return unread(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  unknown,TResult? Function( ContactsRecord record)?  read,TResult? Function( String reason)?  unread,}) {final _that = this;
switch (_that) {
case ContactsUnknown() when unknown != null:
return unknown();case ContactsRead() when read != null:
return read(_that.record);case ContactsUnread() when unread != null:
return unread(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class ContactsUnknown extends ContactsHeld {
  const ContactsUnknown(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactsUnknown);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ContactsHeld.unknown()';
}


}




/// @nodoc


class ContactsRead extends ContactsHeld {
  const ContactsRead(this.record): super._();
  

 final  ContactsRecord record;

/// Create a copy of ContactsHeld
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactsReadCopyWith<ContactsRead> get copyWith => _$ContactsReadCopyWithImpl<ContactsRead>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactsRead&&(identical(other.record, record) || other.record == record));
}


@override
int get hashCode {
    return Object.hash(runtimeType,record);
}

@override
String toString() {
    return 'ContactsHeld.read(record: $record)';
}


}

/// @nodoc
abstract mixin class $ContactsReadCopyWith<$Res> implements $ContactsHeldCopyWith<$Res> {
  factory $ContactsReadCopyWith(ContactsRead value, $Res Function(ContactsRead) _then) = _$ContactsReadCopyWithImpl;
@useResult
$Res call({
 ContactsRecord record
});


$ContactsRecordCopyWith<$Res> get record;

}
/// @nodoc
class _$ContactsReadCopyWithImpl<$Res>
    implements $ContactsReadCopyWith<$Res> {
  _$ContactsReadCopyWithImpl(this._self, this._then);

  final ContactsRead _self;
  final $Res Function(ContactsRead) _then;

/// Create a copy of ContactsHeld
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? record = null,}) {
  return _then(ContactsRead(
null == record ? _self.record : record // ignore: cast_nullable_to_non_nullable
as ContactsRecord,
  ));
}

/// Create a copy of ContactsHeld
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactsRecordCopyWith<$Res> get record {
  
  return $ContactsRecordCopyWith<$Res>(_self.record, (value) {
    return _then(_self.copyWith(record: value));
  });
}
}

/// @nodoc


class ContactsUnread extends ContactsHeld {
  const ContactsUnread(this.reason): super._();
  

 final  String reason;

/// Create a copy of ContactsHeld
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactsUnreadCopyWith<ContactsUnread> get copyWith => _$ContactsUnreadCopyWithImpl<ContactsUnread>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactsUnread&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'ContactsHeld.unread(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $ContactsUnreadCopyWith<$Res> implements $ContactsHeldCopyWith<$Res> {
  factory $ContactsUnreadCopyWith(ContactsUnread value, $Res Function(ContactsUnread) _then) = _$ContactsUnreadCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$ContactsUnreadCopyWithImpl<$Res>
    implements $ContactsUnreadCopyWith<$Res> {
  _$ContactsUnreadCopyWithImpl(this._self, this._then);

  final ContactsUnread _self;
  final $Res Function(ContactsUnread) _then;

/// Create a copy of ContactsHeld
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(ContactsUnread(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
