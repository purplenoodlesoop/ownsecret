// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'keepass_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KeepassEntry {

 IList<int> get uuid; String get title; String get username; String get password; String get url; String get notes; IList<EntryText> get strings;
/// Create a copy of KeepassEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeepassEntryCopyWith<KeepassEntry> get copyWith => _$KeepassEntryCopyWithImpl<KeepassEntry>(this as KeepassEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KeepassEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KeepassEntry&&const DeepCollectionEquality().equals(other.uuid, _this.uuid)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.notes, _this.notes) || other.notes == _this.notes)&&const DeepCollectionEquality().equals(other.strings, _this.strings));
}


@override
int get hashCode {
  final _this = this as KeepassEntry;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.uuid),_this.title,_this.username,_this.password,_this.url,_this.notes,const DeepCollectionEquality().hash(_this.strings));
}

@override
String toString() {
  final _this = this as KeepassEntry;
  return 'KeepassEntry(uuid: ${_this.uuid}, title: ${_this.title}, username: ${_this.username}, password: ${_this.password}, url: ${_this.url}, notes: ${_this.notes}, strings: ${_this.strings})';
}


}

/// @nodoc
abstract mixin class $KeepassEntryCopyWith<$Res>  {
  factory $KeepassEntryCopyWith(KeepassEntry value, $Res Function(KeepassEntry) _then) = _$KeepassEntryCopyWithImpl;
@useResult
$Res call({
 IList<int> uuid, String title, String username, String password, String url, String notes, IList<EntryText> strings
});




}
/// @nodoc
class _$KeepassEntryCopyWithImpl<$Res>
    implements $KeepassEntryCopyWith<$Res> {
  _$KeepassEntryCopyWithImpl(this._self, this._then);

  final KeepassEntry _self;
  final $Res Function(KeepassEntry) _then;

/// Create a copy of KeepassEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? uuid = null,Object? title = null,Object? username = null,Object? password = null,Object? url = null,Object? notes = null,Object? strings = null,}) {
  return _then(KeepassEntry(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as IList<int>,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,strings: null == strings ? _self.strings : strings // ignore: cast_nullable_to_non_nullable
as IList<EntryText>,
  ));
}

}


/// Adds pattern-matching-related methods to [KeepassEntry].
extension KeepassEntryPatterns on KeepassEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KeepassEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KeepassEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KeepassEntry value)  $default,){
final _that = this;
switch (_that) {
case _KeepassEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KeepassEntry value)?  $default,){
final _that = this;
switch (_that) {
case _KeepassEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IList<int> uuid,  String title,  String username,  String password,  String url,  String notes,  IList<EntryText> strings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KeepassEntry() when $default != null:
return $default(_that.uuid,_that.title,_that.username,_that.password,_that.url,_that.notes,_that.strings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IList<int> uuid,  String title,  String username,  String password,  String url,  String notes,  IList<EntryText> strings)  $default,) {final _that = this;
switch (_that) {
case _KeepassEntry():
return $default(_that.uuid,_that.title,_that.username,_that.password,_that.url,_that.notes,_that.strings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IList<int> uuid,  String title,  String username,  String password,  String url,  String notes,  IList<EntryText> strings)?  $default,) {final _that = this;
switch (_that) {
case _KeepassEntry() when $default != null:
return $default(_that.uuid,_that.title,_that.username,_that.password,_that.url,_that.notes,_that.strings);case _:
  return null;

}
}

}

/// @nodoc


class _KeepassEntry extends KeepassEntry {
  const _KeepassEntry({required this.uuid, required this.title, required this.username, required this.password, required this.url, required this.notes, this.strings = const IListConst<EntryText>([])}): super._();
  

@override final  IList<int> uuid;
@override final  String title;
@override final  String username;
@override final  String password;
@override final  String url;
@override final  String notes;
@override@JsonKey() final  IList<EntryText> strings;

/// Create a copy of KeepassEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KeepassEntryCopyWith<_KeepassEntry> get copyWith => __$KeepassEntryCopyWithImpl<_KeepassEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KeepassEntry&&const DeepCollectionEquality().equals(other.uuid, uuid)&&(identical(other.title, title) || other.title == title)&&(identical(other.username, username) || other.username == username)&&(identical(other.password, password) || other.password == password)&&(identical(other.url, url) || other.url == url)&&(identical(other.notes, notes) || other.notes == notes)&&const DeepCollectionEquality().equals(other.strings, strings));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(uuid),title,username,password,url,notes,const DeepCollectionEquality().hash(strings));
}

@override
String toString() {
    return 'KeepassEntry(uuid: $uuid, title: $title, username: $username, password: $password, url: $url, notes: $notes, strings: $strings)';
}


}

/// @nodoc
abstract mixin class _$KeepassEntryCopyWith<$Res> implements $KeepassEntryCopyWith<$Res> {
  factory _$KeepassEntryCopyWith(_KeepassEntry value, $Res Function(_KeepassEntry) _then) = __$KeepassEntryCopyWithImpl;
@override @useResult
$Res call({
 IList<int> uuid, String title, String username, String password, String url, String notes, IList<EntryText> strings
});




}
/// @nodoc
class __$KeepassEntryCopyWithImpl<$Res>
    implements _$KeepassEntryCopyWith<$Res> {
  __$KeepassEntryCopyWithImpl(this._self, this._then);

  final _KeepassEntry _self;
  final $Res Function(_KeepassEntry) _then;

/// Create a copy of KeepassEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? uuid = null,Object? title = null,Object? username = null,Object? password = null,Object? url = null,Object? notes = null,Object? strings = null,}) {
  return _then(_KeepassEntry(
uuid: null == uuid ? _self.uuid : uuid // ignore: cast_nullable_to_non_nullable
as IList<int>,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,notes: null == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String,strings: null == strings ? _self.strings : strings // ignore: cast_nullable_to_non_nullable
as IList<EntryText>,
  ));
}


}

// dart format on
