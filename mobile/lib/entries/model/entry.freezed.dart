// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VaultEntry {

 String get entryId; EntryContent get content; Bytes get sealedContent; Bytes get sealedEntryKey; EntryKey get entryKey; int get keyCount; int get listedAtMillis; int get updatedAtMillis; bool get shared; int get version; String get ownerAccountId;
/// Create a copy of VaultEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VaultEntryCopyWith<VaultEntry> get copyWith => _$VaultEntryCopyWithImpl<VaultEntry>(this as VaultEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VaultEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VaultEntry&&(identical(other.entryId, _this.entryId) || other.entryId == _this.entryId)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.sealedContent, _this.sealedContent) || other.sealedContent == _this.sealedContent)&&(identical(other.sealedEntryKey, _this.sealedEntryKey) || other.sealedEntryKey == _this.sealedEntryKey)&&(identical(other.entryKey, _this.entryKey) || other.entryKey == _this.entryKey)&&(identical(other.keyCount, _this.keyCount) || other.keyCount == _this.keyCount)&&(identical(other.listedAtMillis, _this.listedAtMillis) || other.listedAtMillis == _this.listedAtMillis)&&(identical(other.updatedAtMillis, _this.updatedAtMillis) || other.updatedAtMillis == _this.updatedAtMillis)&&(identical(other.shared, _this.shared) || other.shared == _this.shared)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.ownerAccountId, _this.ownerAccountId) || other.ownerAccountId == _this.ownerAccountId));
}


@override
int get hashCode {
  final _this = this as VaultEntry;
  return Object.hash(runtimeType,_this.entryId,_this.content,_this.sealedContent,_this.sealedEntryKey,_this.entryKey,_this.keyCount,_this.listedAtMillis,_this.updatedAtMillis,_this.shared,_this.version,_this.ownerAccountId);
}

@override
String toString() {
  final _this = this as VaultEntry;
  return 'VaultEntry(entryId: ${_this.entryId}, content: ${_this.content}, sealedContent: ${_this.sealedContent}, sealedEntryKey: ${_this.sealedEntryKey}, entryKey: ${_this.entryKey}, keyCount: ${_this.keyCount}, listedAtMillis: ${_this.listedAtMillis}, updatedAtMillis: ${_this.updatedAtMillis}, shared: ${_this.shared}, version: ${_this.version}, ownerAccountId: ${_this.ownerAccountId})';
}


}

/// @nodoc
abstract mixin class $VaultEntryCopyWith<$Res>  {
  factory $VaultEntryCopyWith(VaultEntry value, $Res Function(VaultEntry) _then) = _$VaultEntryCopyWithImpl;
@useResult
$Res call({
 String entryId, EntryContent content, Bytes sealedContent, Bytes sealedEntryKey, EntryKey entryKey, int keyCount, int listedAtMillis, int updatedAtMillis, bool shared, int version, String ownerAccountId
});


$EntryContentCopyWith<$Res> get content;$EntryKeyCopyWith<$Res> get entryKey;

}
/// @nodoc
class _$VaultEntryCopyWithImpl<$Res>
    implements $VaultEntryCopyWith<$Res> {
  _$VaultEntryCopyWithImpl(this._self, this._then);

  final VaultEntry _self;
  final $Res Function(VaultEntry) _then;

/// Create a copy of VaultEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entryId = null,Object? content = null,Object? sealedContent = null,Object? sealedEntryKey = null,Object? entryKey = null,Object? keyCount = null,Object? listedAtMillis = null,Object? updatedAtMillis = null,Object? shared = null,Object? version = null,Object? ownerAccountId = null,}) {
  return _then(VaultEntry(
entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as EntryContent,sealedContent: null == sealedContent ? _self.sealedContent : sealedContent // ignore: cast_nullable_to_non_nullable
as Bytes,sealedEntryKey: null == sealedEntryKey ? _self.sealedEntryKey : sealedEntryKey // ignore: cast_nullable_to_non_nullable
as Bytes,entryKey: null == entryKey ? _self.entryKey : entryKey // ignore: cast_nullable_to_non_nullable
as EntryKey,keyCount: null == keyCount ? _self.keyCount : keyCount // ignore: cast_nullable_to_non_nullable
as int,listedAtMillis: null == listedAtMillis ? _self.listedAtMillis : listedAtMillis // ignore: cast_nullable_to_non_nullable
as int,updatedAtMillis: null == updatedAtMillis ? _self.updatedAtMillis : updatedAtMillis // ignore: cast_nullable_to_non_nullable
as int,shared: null == shared ? _self.shared : shared // ignore: cast_nullable_to_non_nullable
as bool,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,ownerAccountId: null == ownerAccountId ? _self.ownerAccountId : ownerAccountId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of VaultEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryContentCopyWith<$Res> get content {
  
  return $EntryContentCopyWith<$Res>(_self.content, (value) {
    return _then(_self.copyWith(content: value));
  });
}/// Create a copy of VaultEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryKeyCopyWith<$Res> get entryKey {
  
  return $EntryKeyCopyWith<$Res>(_self.entryKey, (value) {
    return _then(_self.copyWith(entryKey: value));
  });
}
}


/// Adds pattern-matching-related methods to [VaultEntry].
extension VaultEntryPatterns on VaultEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VaultEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VaultEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VaultEntry value)  $default,){
final _that = this;
switch (_that) {
case _VaultEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VaultEntry value)?  $default,){
final _that = this;
switch (_that) {
case _VaultEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String entryId,  EntryContent content,  Bytes sealedContent,  Bytes sealedEntryKey,  EntryKey entryKey,  int keyCount,  int listedAtMillis,  int updatedAtMillis,  bool shared,  int version,  String ownerAccountId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VaultEntry() when $default != null:
return $default(_that.entryId,_that.content,_that.sealedContent,_that.sealedEntryKey,_that.entryKey,_that.keyCount,_that.listedAtMillis,_that.updatedAtMillis,_that.shared,_that.version,_that.ownerAccountId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String entryId,  EntryContent content,  Bytes sealedContent,  Bytes sealedEntryKey,  EntryKey entryKey,  int keyCount,  int listedAtMillis,  int updatedAtMillis,  bool shared,  int version,  String ownerAccountId)  $default,) {final _that = this;
switch (_that) {
case _VaultEntry():
return $default(_that.entryId,_that.content,_that.sealedContent,_that.sealedEntryKey,_that.entryKey,_that.keyCount,_that.listedAtMillis,_that.updatedAtMillis,_that.shared,_that.version,_that.ownerAccountId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String entryId,  EntryContent content,  Bytes sealedContent,  Bytes sealedEntryKey,  EntryKey entryKey,  int keyCount,  int listedAtMillis,  int updatedAtMillis,  bool shared,  int version,  String ownerAccountId)?  $default,) {final _that = this;
switch (_that) {
case _VaultEntry() when $default != null:
return $default(_that.entryId,_that.content,_that.sealedContent,_that.sealedEntryKey,_that.entryKey,_that.keyCount,_that.listedAtMillis,_that.updatedAtMillis,_that.shared,_that.version,_that.ownerAccountId);case _:
  return null;

}
}

}

/// @nodoc


class _VaultEntry extends VaultEntry {
  const _VaultEntry({required this.entryId, required this.content, required this.sealedContent, required this.sealedEntryKey, required this.entryKey, required this.keyCount, required this.listedAtMillis, required this.updatedAtMillis, required this.shared, required this.version, required this.ownerAccountId}): super._();
  

@override final  String entryId;
@override final  EntryContent content;
@override final  Bytes sealedContent;
@override final  Bytes sealedEntryKey;
@override final  EntryKey entryKey;
@override final  int keyCount;
@override final  int listedAtMillis;
@override final  int updatedAtMillis;
@override final  bool shared;
@override final  int version;
@override final  String ownerAccountId;

/// Create a copy of VaultEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VaultEntryCopyWith<_VaultEntry> get copyWith => __$VaultEntryCopyWithImpl<_VaultEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VaultEntry&&(identical(other.entryId, entryId) || other.entryId == entryId)&&(identical(other.content, content) || other.content == content)&&(identical(other.sealedContent, sealedContent) || other.sealedContent == sealedContent)&&(identical(other.sealedEntryKey, sealedEntryKey) || other.sealedEntryKey == sealedEntryKey)&&(identical(other.entryKey, entryKey) || other.entryKey == entryKey)&&(identical(other.keyCount, keyCount) || other.keyCount == keyCount)&&(identical(other.listedAtMillis, listedAtMillis) || other.listedAtMillis == listedAtMillis)&&(identical(other.updatedAtMillis, updatedAtMillis) || other.updatedAtMillis == updatedAtMillis)&&(identical(other.shared, shared) || other.shared == shared)&&(identical(other.version, version) || other.version == version)&&(identical(other.ownerAccountId, ownerAccountId) || other.ownerAccountId == ownerAccountId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entryId,content,sealedContent,sealedEntryKey,entryKey,keyCount,listedAtMillis,updatedAtMillis,shared,version,ownerAccountId);
}

@override
String toString() {
    return 'VaultEntry(entryId: $entryId, content: $content, sealedContent: $sealedContent, sealedEntryKey: $sealedEntryKey, entryKey: $entryKey, keyCount: $keyCount, listedAtMillis: $listedAtMillis, updatedAtMillis: $updatedAtMillis, shared: $shared, version: $version, ownerAccountId: $ownerAccountId)';
}


}

/// @nodoc
abstract mixin class _$VaultEntryCopyWith<$Res> implements $VaultEntryCopyWith<$Res> {
  factory _$VaultEntryCopyWith(_VaultEntry value, $Res Function(_VaultEntry) _then) = __$VaultEntryCopyWithImpl;
@override @useResult
$Res call({
 String entryId, EntryContent content, Bytes sealedContent, Bytes sealedEntryKey, EntryKey entryKey, int keyCount, int listedAtMillis, int updatedAtMillis, bool shared, int version, String ownerAccountId
});


@override $EntryContentCopyWith<$Res> get content;@override $EntryKeyCopyWith<$Res> get entryKey;

}
/// @nodoc
class __$VaultEntryCopyWithImpl<$Res>
    implements _$VaultEntryCopyWith<$Res> {
  __$VaultEntryCopyWithImpl(this._self, this._then);

  final _VaultEntry _self;
  final $Res Function(_VaultEntry) _then;

/// Create a copy of VaultEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entryId = null,Object? content = null,Object? sealedContent = null,Object? sealedEntryKey = null,Object? entryKey = null,Object? keyCount = null,Object? listedAtMillis = null,Object? updatedAtMillis = null,Object? shared = null,Object? version = null,Object? ownerAccountId = null,}) {
  return _then(_VaultEntry(
entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as EntryContent,sealedContent: null == sealedContent ? _self.sealedContent : sealedContent // ignore: cast_nullable_to_non_nullable
as Bytes,sealedEntryKey: null == sealedEntryKey ? _self.sealedEntryKey : sealedEntryKey // ignore: cast_nullable_to_non_nullable
as Bytes,entryKey: null == entryKey ? _self.entryKey : entryKey // ignore: cast_nullable_to_non_nullable
as EntryKey,keyCount: null == keyCount ? _self.keyCount : keyCount // ignore: cast_nullable_to_non_nullable
as int,listedAtMillis: null == listedAtMillis ? _self.listedAtMillis : listedAtMillis // ignore: cast_nullable_to_non_nullable
as int,updatedAtMillis: null == updatedAtMillis ? _self.updatedAtMillis : updatedAtMillis // ignore: cast_nullable_to_non_nullable
as int,shared: null == shared ? _self.shared : shared // ignore: cast_nullable_to_non_nullable
as bool,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,ownerAccountId: null == ownerAccountId ? _self.ownerAccountId : ownerAccountId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of VaultEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryContentCopyWith<$Res> get content {
  
  return $EntryContentCopyWith<$Res>(_self.content, (value) {
    return _then(_self.copyWith(content: value));
  });
}/// Create a copy of VaultEntry
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryKeyCopyWith<$Res> get entryKey {
  
  return $EntryKeyCopyWith<$Res>(_self.entryKey, (value) {
    return _then(_self.copyWith(entryKey: value));
  });
}
}

/// @nodoc
mixin _$VaultInvitation {

 String get entryId; String get fromEmail; String get name; int get invitedAtMillis; Bytes get sealedName; Bytes get sealedEntryKey; Bytes get fromIdentityKey; Bytes get commitment; Bytes get opening;
/// Create a copy of VaultInvitation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VaultInvitationCopyWith<VaultInvitation> get copyWith => _$VaultInvitationCopyWithImpl<VaultInvitation>(this as VaultInvitation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VaultInvitation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VaultInvitation&&(identical(other.entryId, _this.entryId) || other.entryId == _this.entryId)&&(identical(other.fromEmail, _this.fromEmail) || other.fromEmail == _this.fromEmail)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.invitedAtMillis, _this.invitedAtMillis) || other.invitedAtMillis == _this.invitedAtMillis)&&(identical(other.sealedName, _this.sealedName) || other.sealedName == _this.sealedName)&&(identical(other.sealedEntryKey, _this.sealedEntryKey) || other.sealedEntryKey == _this.sealedEntryKey)&&(identical(other.fromIdentityKey, _this.fromIdentityKey) || other.fromIdentityKey == _this.fromIdentityKey)&&(identical(other.commitment, _this.commitment) || other.commitment == _this.commitment)&&(identical(other.opening, _this.opening) || other.opening == _this.opening));
}


@override
int get hashCode {
  final _this = this as VaultInvitation;
  return Object.hash(runtimeType,_this.entryId,_this.fromEmail,_this.name,_this.invitedAtMillis,_this.sealedName,_this.sealedEntryKey,_this.fromIdentityKey,_this.commitment,_this.opening);
}

@override
String toString() {
  final _this = this as VaultInvitation;
  return 'VaultInvitation(entryId: ${_this.entryId}, fromEmail: ${_this.fromEmail}, name: ${_this.name}, invitedAtMillis: ${_this.invitedAtMillis}, sealedName: ${_this.sealedName}, sealedEntryKey: ${_this.sealedEntryKey}, fromIdentityKey: ${_this.fromIdentityKey}, commitment: ${_this.commitment}, opening: ${_this.opening})';
}


}

/// @nodoc
abstract mixin class $VaultInvitationCopyWith<$Res>  {
  factory $VaultInvitationCopyWith(VaultInvitation value, $Res Function(VaultInvitation) _then) = _$VaultInvitationCopyWithImpl;
@useResult
$Res call({
 String entryId, String fromEmail, String name, int invitedAtMillis, Bytes sealedName, Bytes sealedEntryKey, Bytes fromIdentityKey, Bytes commitment, Bytes opening
});




}
/// @nodoc
class _$VaultInvitationCopyWithImpl<$Res>
    implements $VaultInvitationCopyWith<$Res> {
  _$VaultInvitationCopyWithImpl(this._self, this._then);

  final VaultInvitation _self;
  final $Res Function(VaultInvitation) _then;

/// Create a copy of VaultInvitation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entryId = null,Object? fromEmail = null,Object? name = null,Object? invitedAtMillis = null,Object? sealedName = null,Object? sealedEntryKey = null,Object? fromIdentityKey = null,Object? commitment = null,Object? opening = null,}) {
  return _then(VaultInvitation(
entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,fromEmail: null == fromEmail ? _self.fromEmail : fromEmail // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,invitedAtMillis: null == invitedAtMillis ? _self.invitedAtMillis : invitedAtMillis // ignore: cast_nullable_to_non_nullable
as int,sealedName: null == sealedName ? _self.sealedName : sealedName // ignore: cast_nullable_to_non_nullable
as Bytes,sealedEntryKey: null == sealedEntryKey ? _self.sealedEntryKey : sealedEntryKey // ignore: cast_nullable_to_non_nullable
as Bytes,fromIdentityKey: null == fromIdentityKey ? _self.fromIdentityKey : fromIdentityKey // ignore: cast_nullable_to_non_nullable
as Bytes,commitment: null == commitment ? _self.commitment : commitment // ignore: cast_nullable_to_non_nullable
as Bytes,opening: null == opening ? _self.opening : opening // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}

}


/// Adds pattern-matching-related methods to [VaultInvitation].
extension VaultInvitationPatterns on VaultInvitation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VaultInvitation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VaultInvitation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VaultInvitation value)  $default,){
final _that = this;
switch (_that) {
case _VaultInvitation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VaultInvitation value)?  $default,){
final _that = this;
switch (_that) {
case _VaultInvitation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String entryId,  String fromEmail,  String name,  int invitedAtMillis,  Bytes sealedName,  Bytes sealedEntryKey,  Bytes fromIdentityKey,  Bytes commitment,  Bytes opening)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VaultInvitation() when $default != null:
return $default(_that.entryId,_that.fromEmail,_that.name,_that.invitedAtMillis,_that.sealedName,_that.sealedEntryKey,_that.fromIdentityKey,_that.commitment,_that.opening);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String entryId,  String fromEmail,  String name,  int invitedAtMillis,  Bytes sealedName,  Bytes sealedEntryKey,  Bytes fromIdentityKey,  Bytes commitment,  Bytes opening)  $default,) {final _that = this;
switch (_that) {
case _VaultInvitation():
return $default(_that.entryId,_that.fromEmail,_that.name,_that.invitedAtMillis,_that.sealedName,_that.sealedEntryKey,_that.fromIdentityKey,_that.commitment,_that.opening);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String entryId,  String fromEmail,  String name,  int invitedAtMillis,  Bytes sealedName,  Bytes sealedEntryKey,  Bytes fromIdentityKey,  Bytes commitment,  Bytes opening)?  $default,) {final _that = this;
switch (_that) {
case _VaultInvitation() when $default != null:
return $default(_that.entryId,_that.fromEmail,_that.name,_that.invitedAtMillis,_that.sealedName,_that.sealedEntryKey,_that.fromIdentityKey,_that.commitment,_that.opening);case _:
  return null;

}
}

}

/// @nodoc


class _VaultInvitation extends VaultInvitation {
  const _VaultInvitation({required this.entryId, required this.fromEmail, required this.name, required this.invitedAtMillis, required this.sealedName, required this.sealedEntryKey, required this.fromIdentityKey, required this.commitment, required this.opening}): super._();
  

@override final  String entryId;
@override final  String fromEmail;
@override final  String name;
@override final  int invitedAtMillis;
@override final  Bytes sealedName;
@override final  Bytes sealedEntryKey;
@override final  Bytes fromIdentityKey;
@override final  Bytes commitment;
@override final  Bytes opening;

/// Create a copy of VaultInvitation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VaultInvitationCopyWith<_VaultInvitation> get copyWith => __$VaultInvitationCopyWithImpl<_VaultInvitation>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VaultInvitation&&(identical(other.entryId, entryId) || other.entryId == entryId)&&(identical(other.fromEmail, fromEmail) || other.fromEmail == fromEmail)&&(identical(other.name, name) || other.name == name)&&(identical(other.invitedAtMillis, invitedAtMillis) || other.invitedAtMillis == invitedAtMillis)&&(identical(other.sealedName, sealedName) || other.sealedName == sealedName)&&(identical(other.sealedEntryKey, sealedEntryKey) || other.sealedEntryKey == sealedEntryKey)&&(identical(other.fromIdentityKey, fromIdentityKey) || other.fromIdentityKey == fromIdentityKey)&&(identical(other.commitment, commitment) || other.commitment == commitment)&&(identical(other.opening, opening) || other.opening == opening));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entryId,fromEmail,name,invitedAtMillis,sealedName,sealedEntryKey,fromIdentityKey,commitment,opening);
}

@override
String toString() {
    return 'VaultInvitation(entryId: $entryId, fromEmail: $fromEmail, name: $name, invitedAtMillis: $invitedAtMillis, sealedName: $sealedName, sealedEntryKey: $sealedEntryKey, fromIdentityKey: $fromIdentityKey, commitment: $commitment, opening: $opening)';
}


}

/// @nodoc
abstract mixin class _$VaultInvitationCopyWith<$Res> implements $VaultInvitationCopyWith<$Res> {
  factory _$VaultInvitationCopyWith(_VaultInvitation value, $Res Function(_VaultInvitation) _then) = __$VaultInvitationCopyWithImpl;
@override @useResult
$Res call({
 String entryId, String fromEmail, String name, int invitedAtMillis, Bytes sealedName, Bytes sealedEntryKey, Bytes fromIdentityKey, Bytes commitment, Bytes opening
});




}
/// @nodoc
class __$VaultInvitationCopyWithImpl<$Res>
    implements _$VaultInvitationCopyWith<$Res> {
  __$VaultInvitationCopyWithImpl(this._self, this._then);

  final _VaultInvitation _self;
  final $Res Function(_VaultInvitation) _then;

/// Create a copy of VaultInvitation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entryId = null,Object? fromEmail = null,Object? name = null,Object? invitedAtMillis = null,Object? sealedName = null,Object? sealedEntryKey = null,Object? fromIdentityKey = null,Object? commitment = null,Object? opening = null,}) {
  return _then(_VaultInvitation(
entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,fromEmail: null == fromEmail ? _self.fromEmail : fromEmail // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,invitedAtMillis: null == invitedAtMillis ? _self.invitedAtMillis : invitedAtMillis // ignore: cast_nullable_to_non_nullable
as int,sealedName: null == sealedName ? _self.sealedName : sealedName // ignore: cast_nullable_to_non_nullable
as Bytes,sealedEntryKey: null == sealedEntryKey ? _self.sealedEntryKey : sealedEntryKey // ignore: cast_nullable_to_non_nullable
as Bytes,fromIdentityKey: null == fromIdentityKey ? _self.fromIdentityKey : fromIdentityKey // ignore: cast_nullable_to_non_nullable
as Bytes,commitment: null == commitment ? _self.commitment : commitment // ignore: cast_nullable_to_non_nullable
as Bytes,opening: null == opening ? _self.opening : opening // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}


}

/// @nodoc
mixin _$Entries {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Entries);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Entries()';
}


}

/// @nodoc
class $EntriesCopyWith<$Res>  {
$EntriesCopyWith(Entries _, $Res Function(Entries) __);
}


/// Adds pattern-matching-related methods to [Entries].
extension EntriesPatterns on Entries {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EntriesReading value)?  reading,TResult Function( EntriesRead value)?  read,TResult Function( EntriesUnread value)?  unread,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EntriesReading() when reading != null:
return reading(_that);case EntriesRead() when read != null:
return read(_that);case EntriesUnread() when unread != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EntriesReading value)  reading,required TResult Function( EntriesRead value)  read,required TResult Function( EntriesUnread value)  unread,}){
final _that = this;
switch (_that) {
case EntriesReading():
return reading(_that);case EntriesRead():
return read(_that);case EntriesUnread():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EntriesReading value)?  reading,TResult? Function( EntriesRead value)?  read,TResult? Function( EntriesUnread value)?  unread,}){
final _that = this;
switch (_that) {
case EntriesReading() when reading != null:
return reading(_that);case EntriesRead() when read != null:
return read(_that);case EntriesUnread() when unread != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  reading,TResult Function( IList<VaultEntry> entries,  IList<VaultInvitation> invitations,  IList<pb.Entry> unopened)?  read,TResult Function( String reason)?  unread,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EntriesReading() when reading != null:
return reading();case EntriesRead() when read != null:
return read(_that.entries,_that.invitations,_that.unopened);case EntriesUnread() when unread != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  reading,required TResult Function( IList<VaultEntry> entries,  IList<VaultInvitation> invitations,  IList<pb.Entry> unopened)  read,required TResult Function( String reason)  unread,}) {final _that = this;
switch (_that) {
case EntriesReading():
return reading();case EntriesRead():
return read(_that.entries,_that.invitations,_that.unopened);case EntriesUnread():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  reading,TResult? Function( IList<VaultEntry> entries,  IList<VaultInvitation> invitations,  IList<pb.Entry> unopened)?  read,TResult? Function( String reason)?  unread,}) {final _that = this;
switch (_that) {
case EntriesReading() when reading != null:
return reading();case EntriesRead() when read != null:
return read(_that.entries,_that.invitations,_that.unopened);case EntriesUnread() when unread != null:
return unread(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class EntriesReading extends Entries {
  const EntriesReading(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EntriesReading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Entries.reading()';
}


}




/// @nodoc


class EntriesRead extends Entries {
  const EntriesRead({required this.entries, this.invitations = const IListConst<VaultInvitation>([]), this.unopened = const IListConst<pb.Entry>([])}): super._();
  

 final  IList<VaultEntry> entries;
@JsonKey() final  IList<VaultInvitation> invitations;
@JsonKey() final  IList<pb.Entry> unopened;

/// Create a copy of Entries
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntriesReadCopyWith<EntriesRead> get copyWith => _$EntriesReadCopyWithImpl<EntriesRead>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EntriesRead&&const DeepCollectionEquality().equals(other.entries, entries)&&const DeepCollectionEquality().equals(other.invitations, invitations)&&const DeepCollectionEquality().equals(other.unopened, unopened));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(entries),const DeepCollectionEquality().hash(invitations),const DeepCollectionEquality().hash(unopened));
}

@override
String toString() {
    return 'Entries.read(entries: $entries, invitations: $invitations, unopened: $unopened)';
}


}

/// @nodoc
abstract mixin class $EntriesReadCopyWith<$Res> implements $EntriesCopyWith<$Res> {
  factory $EntriesReadCopyWith(EntriesRead value, $Res Function(EntriesRead) _then) = _$EntriesReadCopyWithImpl;
@useResult
$Res call({
 IList<VaultEntry> entries, IList<VaultInvitation> invitations, IList<pb.Entry> unopened
});




}
/// @nodoc
class _$EntriesReadCopyWithImpl<$Res>
    implements $EntriesReadCopyWith<$Res> {
  _$EntriesReadCopyWithImpl(this._self, this._then);

  final EntriesRead _self;
  final $Res Function(EntriesRead) _then;

/// Create a copy of Entries
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entries = null,Object? invitations = null,Object? unopened = null,}) {
  return _then(EntriesRead(
entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as IList<VaultEntry>,invitations: null == invitations ? _self.invitations : invitations // ignore: cast_nullable_to_non_nullable
as IList<VaultInvitation>,unopened: null == unopened ? _self.unopened : unopened // ignore: cast_nullable_to_non_nullable
as IList<pb.Entry>,
  ));
}


}

/// @nodoc


class EntriesUnread extends Entries {
  const EntriesUnread(this.reason): super._();
  

 final  String reason;

/// Create a copy of Entries
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntriesUnreadCopyWith<EntriesUnread> get copyWith => _$EntriesUnreadCopyWithImpl<EntriesUnread>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EntriesUnread&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Entries.unread(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $EntriesUnreadCopyWith<$Res> implements $EntriesCopyWith<$Res> {
  factory $EntriesUnreadCopyWith(EntriesUnread value, $Res Function(EntriesUnread) _then) = _$EntriesUnreadCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$EntriesUnreadCopyWithImpl<$Res>
    implements $EntriesUnreadCopyWith<$Res> {
  _$EntriesUnreadCopyWithImpl(this._self, this._then);

  final EntriesUnread _self;
  final $Res Function(EntriesUnread) _then;

/// Create a copy of Entries
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(EntriesUnread(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ListRow {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ListRow);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ListRow()';
}


}

/// @nodoc
class $ListRowCopyWith<$Res>  {
$ListRowCopyWith(ListRow _, $Res Function(ListRow) __);
}


/// Adds pattern-matching-related methods to [ListRow].
extension ListRowPatterns on ListRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InvitedRow value)?  invited,TResult Function( ListedRow value)?  listed,TResult Function( UnopenedRow value)?  unopened,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InvitedRow() when invited != null:
return invited(_that);case ListedRow() when listed != null:
return listed(_that);case UnopenedRow() when unopened != null:
return unopened(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InvitedRow value)  invited,required TResult Function( ListedRow value)  listed,required TResult Function( UnopenedRow value)  unopened,}){
final _that = this;
switch (_that) {
case InvitedRow():
return invited(_that);case ListedRow():
return listed(_that);case UnopenedRow():
return unopened(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InvitedRow value)?  invited,TResult? Function( ListedRow value)?  listed,TResult? Function( UnopenedRow value)?  unopened,}){
final _that = this;
switch (_that) {
case InvitedRow() when invited != null:
return invited(_that);case ListedRow() when listed != null:
return listed(_that);case UnopenedRow() when unopened != null:
return unopened(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( VaultInvitation invitation)?  invited,TResult Function( VaultEntry entry)?  listed,TResult Function( pb.Entry sealed)?  unopened,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InvitedRow() when invited != null:
return invited(_that.invitation);case ListedRow() when listed != null:
return listed(_that.entry);case UnopenedRow() when unopened != null:
return unopened(_that.sealed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( VaultInvitation invitation)  invited,required TResult Function( VaultEntry entry)  listed,required TResult Function( pb.Entry sealed)  unopened,}) {final _that = this;
switch (_that) {
case InvitedRow():
return invited(_that.invitation);case ListedRow():
return listed(_that.entry);case UnopenedRow():
return unopened(_that.sealed);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( VaultInvitation invitation)?  invited,TResult? Function( VaultEntry entry)?  listed,TResult? Function( pb.Entry sealed)?  unopened,}) {final _that = this;
switch (_that) {
case InvitedRow() when invited != null:
return invited(_that.invitation);case ListedRow() when listed != null:
return listed(_that.entry);case UnopenedRow() when unopened != null:
return unopened(_that.sealed);case _:
  return null;

}
}

}

/// @nodoc


class InvitedRow implements ListRow {
  const InvitedRow(this.invitation);
  

 final  VaultInvitation invitation;

/// Create a copy of ListRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InvitedRowCopyWith<InvitedRow> get copyWith => _$InvitedRowCopyWithImpl<InvitedRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InvitedRow&&(identical(other.invitation, invitation) || other.invitation == invitation));
}


@override
int get hashCode {
    return Object.hash(runtimeType,invitation);
}

@override
String toString() {
    return 'ListRow.invited(invitation: $invitation)';
}


}

/// @nodoc
abstract mixin class $InvitedRowCopyWith<$Res> implements $ListRowCopyWith<$Res> {
  factory $InvitedRowCopyWith(InvitedRow value, $Res Function(InvitedRow) _then) = _$InvitedRowCopyWithImpl;
@useResult
$Res call({
 VaultInvitation invitation
});


$VaultInvitationCopyWith<$Res> get invitation;

}
/// @nodoc
class _$InvitedRowCopyWithImpl<$Res>
    implements $InvitedRowCopyWith<$Res> {
  _$InvitedRowCopyWithImpl(this._self, this._then);

  final InvitedRow _self;
  final $Res Function(InvitedRow) _then;

/// Create a copy of ListRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? invitation = null,}) {
  return _then(InvitedRow(
null == invitation ? _self.invitation : invitation // ignore: cast_nullable_to_non_nullable
as VaultInvitation,
  ));
}

/// Create a copy of ListRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VaultInvitationCopyWith<$Res> get invitation {
  
  return $VaultInvitationCopyWith<$Res>(_self.invitation, (value) {
    return _then(_self.copyWith(invitation: value));
  });
}
}

/// @nodoc


class ListedRow implements ListRow {
  const ListedRow(this.entry);
  

 final  VaultEntry entry;

/// Create a copy of ListRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListedRowCopyWith<ListedRow> get copyWith => _$ListedRowCopyWithImpl<ListedRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ListedRow&&(identical(other.entry, entry) || other.entry == entry));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entry);
}

@override
String toString() {
    return 'ListRow.listed(entry: $entry)';
}


}

/// @nodoc
abstract mixin class $ListedRowCopyWith<$Res> implements $ListRowCopyWith<$Res> {
  factory $ListedRowCopyWith(ListedRow value, $Res Function(ListedRow) _then) = _$ListedRowCopyWithImpl;
@useResult
$Res call({
 VaultEntry entry
});


$VaultEntryCopyWith<$Res> get entry;

}
/// @nodoc
class _$ListedRowCopyWithImpl<$Res>
    implements $ListedRowCopyWith<$Res> {
  _$ListedRowCopyWithImpl(this._self, this._then);

  final ListedRow _self;
  final $Res Function(ListedRow) _then;

/// Create a copy of ListRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entry = null,}) {
  return _then(ListedRow(
null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as VaultEntry,
  ));
}

/// Create a copy of ListRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VaultEntryCopyWith<$Res> get entry {
  
  return $VaultEntryCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}
}

/// @nodoc


class UnopenedRow implements ListRow {
  const UnopenedRow(this.sealed);
  

 final  pb.Entry sealed;

/// Create a copy of ListRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnopenedRowCopyWith<UnopenedRow> get copyWith => _$UnopenedRowCopyWithImpl<UnopenedRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UnopenedRow&&(identical(other.sealed, sealed) || other.sealed == sealed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sealed);
}

@override
String toString() {
    return 'ListRow.unopened(sealed: $sealed)';
}


}

/// @nodoc
abstract mixin class $UnopenedRowCopyWith<$Res> implements $ListRowCopyWith<$Res> {
  factory $UnopenedRowCopyWith(UnopenedRow value, $Res Function(UnopenedRow) _then) = _$UnopenedRowCopyWithImpl;
@useResult
$Res call({
 pb.Entry sealed
});




}
/// @nodoc
class _$UnopenedRowCopyWithImpl<$Res>
    implements $UnopenedRowCopyWith<$Res> {
  _$UnopenedRowCopyWithImpl(this._self, this._then);

  final UnopenedRow _self;
  final $Res Function(UnopenedRow) _then;

/// Create a copy of ListRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sealed = null,}) {
  return _then(UnopenedRow(
null == sealed ? _self.sealed : sealed // ignore: cast_nullable_to_non_nullable
as pb.Entry,
  ));
}


}

// dart format on
