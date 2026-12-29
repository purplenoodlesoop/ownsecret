// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'contacts.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Contacts {

 ISet<String> get invited; IList<Known> get known; IList<Sent> get sent; IList<Taken> get taken; IList<Known> get met;
/// Create a copy of Contacts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactsCopyWith<Contacts> get copyWith => _$ContactsCopyWithImpl<Contacts>(this as Contacts, _$identity);

  /// Serializes this Contacts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Contacts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Contacts&&const DeepCollectionEquality().equals(other.invited, _this.invited)&&const DeepCollectionEquality().equals(other.known, _this.known)&&const DeepCollectionEquality().equals(other.sent, _this.sent)&&const DeepCollectionEquality().equals(other.taken, _this.taken)&&const DeepCollectionEquality().equals(other.met, _this.met));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Contacts;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.invited),const DeepCollectionEquality().hash(_this.known),const DeepCollectionEquality().hash(_this.sent),const DeepCollectionEquality().hash(_this.taken),const DeepCollectionEquality().hash(_this.met));
}

@override
String toString() {
  final _this = this as Contacts;
  return 'Contacts(invited: ${_this.invited}, known: ${_this.known}, sent: ${_this.sent}, taken: ${_this.taken}, met: ${_this.met})';
}


}

/// @nodoc
abstract mixin class $ContactsCopyWith<$Res>  {
  factory $ContactsCopyWith(Contacts value, $Res Function(Contacts) _then) = _$ContactsCopyWithImpl;
@useResult
$Res call({
 ISet<String> invited, IList<Known> known, IList<Sent> sent, IList<Taken> taken, IList<Known> met
});




}
/// @nodoc
class _$ContactsCopyWithImpl<$Res>
    implements $ContactsCopyWith<$Res> {
  _$ContactsCopyWithImpl(this._self, this._then);

  final Contacts _self;
  final $Res Function(Contacts) _then;

/// Create a copy of Contacts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? invited = null,Object? known = null,Object? sent = null,Object? taken = null,Object? met = null,}) {
  return _then(Contacts(
invited: null == invited ? _self.invited : invited // ignore: cast_nullable_to_non_nullable
as ISet<String>,known: null == known ? _self.known : known // ignore: cast_nullable_to_non_nullable
as IList<Known>,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as IList<Sent>,taken: null == taken ? _self.taken : taken // ignore: cast_nullable_to_non_nullable
as IList<Taken>,met: null == met ? _self.met : met // ignore: cast_nullable_to_non_nullable
as IList<Known>,
  ));
}

}


/// Adds pattern-matching-related methods to [Contacts].
extension ContactsPatterns on Contacts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Contacts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Contacts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Contacts value)  $default,){
final _that = this;
switch (_that) {
case _Contacts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Contacts value)?  $default,){
final _that = this;
switch (_that) {
case _Contacts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ISet<String> invited,  IList<Known> known,  IList<Sent> sent,  IList<Taken> taken,  IList<Known> met)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Contacts() when $default != null:
return $default(_that.invited,_that.known,_that.sent,_that.taken,_that.met);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ISet<String> invited,  IList<Known> known,  IList<Sent> sent,  IList<Taken> taken,  IList<Known> met)  $default,) {final _that = this;
switch (_that) {
case _Contacts():
return $default(_that.invited,_that.known,_that.sent,_that.taken,_that.met);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ISet<String> invited,  IList<Known> known,  IList<Sent> sent,  IList<Taken> taken,  IList<Known> met)?  $default,) {final _that = this;
switch (_that) {
case _Contacts() when $default != null:
return $default(_that.invited,_that.known,_that.sent,_that.taken,_that.met);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Contacts extends Contacts {
  const _Contacts({this.invited = const ISetConst<String>({}), this.known = const IListConst<Known>([]), this.sent = const IListConst<Sent>([]), this.taken = const IListConst<Taken>([]), this.met = const IListConst<Known>([])}): super._();
  factory _Contacts.fromJson(Map<String, dynamic> json) => _$ContactsFromJson(json);

@override@JsonKey() final  ISet<String> invited;
@override@JsonKey() final  IList<Known> known;
@override@JsonKey() final  IList<Sent> sent;
@override@JsonKey() final  IList<Taken> taken;
@override@JsonKey() final  IList<Known> met;

/// Create a copy of Contacts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactsCopyWith<_Contacts> get copyWith => __$ContactsCopyWithImpl<_Contacts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ContactsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Contacts&&const DeepCollectionEquality().equals(other.invited, invited)&&const DeepCollectionEquality().equals(other.known, known)&&const DeepCollectionEquality().equals(other.sent, sent)&&const DeepCollectionEquality().equals(other.taken, taken)&&const DeepCollectionEquality().equals(other.met, met));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(invited),const DeepCollectionEquality().hash(known),const DeepCollectionEquality().hash(sent),const DeepCollectionEquality().hash(taken),const DeepCollectionEquality().hash(met));
}

@override
String toString() {
    return 'Contacts(invited: $invited, known: $known, sent: $sent, taken: $taken, met: $met)';
}


}

/// @nodoc
abstract mixin class _$ContactsCopyWith<$Res> implements $ContactsCopyWith<$Res> {
  factory _$ContactsCopyWith(_Contacts value, $Res Function(_Contacts) _then) = __$ContactsCopyWithImpl;
@override @useResult
$Res call({
 ISet<String> invited, IList<Known> known, IList<Sent> sent, IList<Taken> taken, IList<Known> met
});




}
/// @nodoc
class __$ContactsCopyWithImpl<$Res>
    implements _$ContactsCopyWith<$Res> {
  __$ContactsCopyWithImpl(this._self, this._then);

  final _Contacts _self;
  final $Res Function(_Contacts) _then;

/// Create a copy of Contacts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? invited = null,Object? known = null,Object? sent = null,Object? taken = null,Object? met = null,}) {
  return _then(_Contacts(
invited: null == invited ? _self.invited : invited // ignore: cast_nullable_to_non_nullable
as ISet<String>,known: null == known ? _self.known : known // ignore: cast_nullable_to_non_nullable
as IList<Known>,sent: null == sent ? _self.sent : sent // ignore: cast_nullable_to_non_nullable
as IList<Sent>,taken: null == taken ? _self.taken : taken // ignore: cast_nullable_to_non_nullable
as IList<Taken>,met: null == met ? _self.met : met // ignore: cast_nullable_to_non_nullable
as IList<Known>,
  ));
}


}

/// @nodoc
mixin _$ContactsRecord {

 Contacts get contacts; int get version;
/// Create a copy of ContactsRecord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ContactsRecordCopyWith<ContactsRecord> get copyWith => _$ContactsRecordCopyWithImpl<ContactsRecord>(this as ContactsRecord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ContactsRecord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ContactsRecord&&(identical(other.contacts, _this.contacts) || other.contacts == _this.contacts)&&(identical(other.version, _this.version) || other.version == _this.version));
}


@override
int get hashCode {
  final _this = this as ContactsRecord;
  return Object.hash(runtimeType,_this.contacts,_this.version);
}

@override
String toString() {
  final _this = this as ContactsRecord;
  return 'ContactsRecord(contacts: ${_this.contacts}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $ContactsRecordCopyWith<$Res>  {
  factory $ContactsRecordCopyWith(ContactsRecord value, $Res Function(ContactsRecord) _then) = _$ContactsRecordCopyWithImpl;
@useResult
$Res call({
 Contacts contacts, int version
});


$ContactsCopyWith<$Res> get contacts;

}
/// @nodoc
class _$ContactsRecordCopyWithImpl<$Res>
    implements $ContactsRecordCopyWith<$Res> {
  _$ContactsRecordCopyWithImpl(this._self, this._then);

  final ContactsRecord _self;
  final $Res Function(ContactsRecord) _then;

/// Create a copy of ContactsRecord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contacts = null,Object? version = null,}) {
  return _then(ContactsRecord(
contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as Contacts,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of ContactsRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactsCopyWith<$Res> get contacts {
  
  return $ContactsCopyWith<$Res>(_self.contacts, (value) {
    return _then(_self.copyWith(contacts: value));
  });
}
}


/// Adds pattern-matching-related methods to [ContactsRecord].
extension ContactsRecordPatterns on ContactsRecord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ContactsRecord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ContactsRecord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ContactsRecord value)  $default,){
final _that = this;
switch (_that) {
case _ContactsRecord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ContactsRecord value)?  $default,){
final _that = this;
switch (_that) {
case _ContactsRecord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Contacts contacts,  int version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ContactsRecord() when $default != null:
return $default(_that.contacts,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Contacts contacts,  int version)  $default,) {final _that = this;
switch (_that) {
case _ContactsRecord():
return $default(_that.contacts,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Contacts contacts,  int version)?  $default,) {final _that = this;
switch (_that) {
case _ContactsRecord() when $default != null:
return $default(_that.contacts,_that.version);case _:
  return null;

}
}

}

/// @nodoc


class _ContactsRecord extends ContactsRecord {
  const _ContactsRecord({required this.contacts, required this.version}): super._();
  

@override final  Contacts contacts;
@override final  int version;

/// Create a copy of ContactsRecord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ContactsRecordCopyWith<_ContactsRecord> get copyWith => __$ContactsRecordCopyWithImpl<_ContactsRecord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ContactsRecord&&(identical(other.contacts, contacts) || other.contacts == contacts)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode {
    return Object.hash(runtimeType,contacts,version);
}

@override
String toString() {
    return 'ContactsRecord(contacts: $contacts, version: $version)';
}


}

/// @nodoc
abstract mixin class _$ContactsRecordCopyWith<$Res> implements $ContactsRecordCopyWith<$Res> {
  factory _$ContactsRecordCopyWith(_ContactsRecord value, $Res Function(_ContactsRecord) _then) = __$ContactsRecordCopyWithImpl;
@override @useResult
$Res call({
 Contacts contacts, int version
});


@override $ContactsCopyWith<$Res> get contacts;

}
/// @nodoc
class __$ContactsRecordCopyWithImpl<$Res>
    implements _$ContactsRecordCopyWith<$Res> {
  __$ContactsRecordCopyWithImpl(this._self, this._then);

  final _ContactsRecord _self;
  final $Res Function(_ContactsRecord) _then;

/// Create a copy of ContactsRecord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contacts = null,Object? version = null,}) {
  return _then(_ContactsRecord(
contacts: null == contacts ? _self.contacts : contacts // ignore: cast_nullable_to_non_nullable
as Contacts,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of ContactsRecord
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ContactsCopyWith<$Res> get contacts {
  
  return $ContactsCopyWith<$Res>(_self.contacts, (value) {
    return _then(_self.copyWith(contacts: value));
  });
}
}

// dart format on
