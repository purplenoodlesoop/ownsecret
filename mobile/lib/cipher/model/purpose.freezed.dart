// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purpose.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Purpose {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Purpose);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Purpose()';
}


}

/// @nodoc
class $PurposeCopyWith<$Res>  {
$PurposeCopyWith(Purpose _, $Res Function(Purpose) __);
}


/// Adds pattern-matching-related methods to [Purpose].
extension PurposePatterns on Purpose {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EntryKeyPurpose value)?  entryKey,TResult Function( EntryNamePurpose value)?  entryName,TResult Function( LinkSecretPurpose value)?  linkSecret,TResult Function( ExportKeyPurpose value)?  exportKey,TResult Function( KeyMaterialPurpose value)?  keyMaterial,TResult Function( KeptSessionPurpose value)?  keptSession,TResult Function( KeptSignUpPurpose value)?  keptSignUp,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EntryKeyPurpose() when entryKey != null:
return entryKey(_that);case EntryNamePurpose() when entryName != null:
return entryName(_that);case LinkSecretPurpose() when linkSecret != null:
return linkSecret(_that);case ExportKeyPurpose() when exportKey != null:
return exportKey(_that);case KeyMaterialPurpose() when keyMaterial != null:
return keyMaterial(_that);case KeptSessionPurpose() when keptSession != null:
return keptSession(_that);case KeptSignUpPurpose() when keptSignUp != null:
return keptSignUp(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EntryKeyPurpose value)  entryKey,required TResult Function( EntryNamePurpose value)  entryName,required TResult Function( LinkSecretPurpose value)  linkSecret,required TResult Function( ExportKeyPurpose value)  exportKey,required TResult Function( KeyMaterialPurpose value)  keyMaterial,required TResult Function( KeptSessionPurpose value)  keptSession,required TResult Function( KeptSignUpPurpose value)  keptSignUp,}){
final _that = this;
switch (_that) {
case EntryKeyPurpose():
return entryKey(_that);case EntryNamePurpose():
return entryName(_that);case LinkSecretPurpose():
return linkSecret(_that);case ExportKeyPurpose():
return exportKey(_that);case KeyMaterialPurpose():
return keyMaterial(_that);case KeptSessionPurpose():
return keptSession(_that);case KeptSignUpPurpose():
return keptSignUp(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EntryKeyPurpose value)?  entryKey,TResult? Function( EntryNamePurpose value)?  entryName,TResult? Function( LinkSecretPurpose value)?  linkSecret,TResult? Function( ExportKeyPurpose value)?  exportKey,TResult? Function( KeyMaterialPurpose value)?  keyMaterial,TResult? Function( KeptSessionPurpose value)?  keptSession,TResult? Function( KeptSignUpPurpose value)?  keptSignUp,}){
final _that = this;
switch (_that) {
case EntryKeyPurpose() when entryKey != null:
return entryKey(_that);case EntryNamePurpose() when entryName != null:
return entryName(_that);case LinkSecretPurpose() when linkSecret != null:
return linkSecret(_that);case ExportKeyPurpose() when exportKey != null:
return exportKey(_that);case KeyMaterialPurpose() when keyMaterial != null:
return keyMaterial(_that);case KeptSessionPurpose() when keptSession != null:
return keptSession(_that);case KeptSignUpPurpose() when keptSignUp != null:
return keptSignUp(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String entryId)?  entryKey,TResult Function( String entryId)?  entryName,TResult Function( String linkId)?  linkSecret,TResult Function( String entryId)?  exportKey,TResult Function()?  keyMaterial,TResult Function()?  keptSession,TResult Function()?  keptSignUp,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EntryKeyPurpose() when entryKey != null:
return entryKey(_that.entryId);case EntryNamePurpose() when entryName != null:
return entryName(_that.entryId);case LinkSecretPurpose() when linkSecret != null:
return linkSecret(_that.linkId);case ExportKeyPurpose() when exportKey != null:
return exportKey(_that.entryId);case KeyMaterialPurpose() when keyMaterial != null:
return keyMaterial();case KeptSessionPurpose() when keptSession != null:
return keptSession();case KeptSignUpPurpose() when keptSignUp != null:
return keptSignUp();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String entryId)  entryKey,required TResult Function( String entryId)  entryName,required TResult Function( String linkId)  linkSecret,required TResult Function( String entryId)  exportKey,required TResult Function()  keyMaterial,required TResult Function()  keptSession,required TResult Function()  keptSignUp,}) {final _that = this;
switch (_that) {
case EntryKeyPurpose():
return entryKey(_that.entryId);case EntryNamePurpose():
return entryName(_that.entryId);case LinkSecretPurpose():
return linkSecret(_that.linkId);case ExportKeyPurpose():
return exportKey(_that.entryId);case KeyMaterialPurpose():
return keyMaterial();case KeptSessionPurpose():
return keptSession();case KeptSignUpPurpose():
return keptSignUp();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String entryId)?  entryKey,TResult? Function( String entryId)?  entryName,TResult? Function( String linkId)?  linkSecret,TResult? Function( String entryId)?  exportKey,TResult? Function()?  keyMaterial,TResult? Function()?  keptSession,TResult? Function()?  keptSignUp,}) {final _that = this;
switch (_that) {
case EntryKeyPurpose() when entryKey != null:
return entryKey(_that.entryId);case EntryNamePurpose() when entryName != null:
return entryName(_that.entryId);case LinkSecretPurpose() when linkSecret != null:
return linkSecret(_that.linkId);case ExportKeyPurpose() when exportKey != null:
return exportKey(_that.entryId);case KeyMaterialPurpose() when keyMaterial != null:
return keyMaterial();case KeptSessionPurpose() when keptSession != null:
return keptSession();case KeptSignUpPurpose() when keptSignUp != null:
return keptSignUp();case _:
  return null;

}
}

}

/// @nodoc


class EntryKeyPurpose extends Purpose {
  const EntryKeyPurpose(this.entryId): super._();
  

 final  String entryId;

/// Create a copy of Purpose
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryKeyPurposeCopyWith<EntryKeyPurpose> get copyWith => _$EntryKeyPurposeCopyWithImpl<EntryKeyPurpose>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryKeyPurpose&&(identical(other.entryId, entryId) || other.entryId == entryId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entryId);
}

@override
String toString() {
    return 'Purpose.entryKey(entryId: $entryId)';
}


}

/// @nodoc
abstract mixin class $EntryKeyPurposeCopyWith<$Res> implements $PurposeCopyWith<$Res> {
  factory $EntryKeyPurposeCopyWith(EntryKeyPurpose value, $Res Function(EntryKeyPurpose) _then) = _$EntryKeyPurposeCopyWithImpl;
@useResult
$Res call({
 String entryId
});




}
/// @nodoc
class _$EntryKeyPurposeCopyWithImpl<$Res>
    implements $EntryKeyPurposeCopyWith<$Res> {
  _$EntryKeyPurposeCopyWithImpl(this._self, this._then);

  final EntryKeyPurpose _self;
  final $Res Function(EntryKeyPurpose) _then;

/// Create a copy of Purpose
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entryId = null,}) {
  return _then(EntryKeyPurpose(
null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class EntryNamePurpose extends Purpose {
  const EntryNamePurpose(this.entryId): super._();
  

 final  String entryId;

/// Create a copy of Purpose
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryNamePurposeCopyWith<EntryNamePurpose> get copyWith => _$EntryNamePurposeCopyWithImpl<EntryNamePurpose>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryNamePurpose&&(identical(other.entryId, entryId) || other.entryId == entryId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entryId);
}

@override
String toString() {
    return 'Purpose.entryName(entryId: $entryId)';
}


}

/// @nodoc
abstract mixin class $EntryNamePurposeCopyWith<$Res> implements $PurposeCopyWith<$Res> {
  factory $EntryNamePurposeCopyWith(EntryNamePurpose value, $Res Function(EntryNamePurpose) _then) = _$EntryNamePurposeCopyWithImpl;
@useResult
$Res call({
 String entryId
});




}
/// @nodoc
class _$EntryNamePurposeCopyWithImpl<$Res>
    implements $EntryNamePurposeCopyWith<$Res> {
  _$EntryNamePurposeCopyWithImpl(this._self, this._then);

  final EntryNamePurpose _self;
  final $Res Function(EntryNamePurpose) _then;

/// Create a copy of Purpose
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entryId = null,}) {
  return _then(EntryNamePurpose(
null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LinkSecretPurpose extends Purpose {
  const LinkSecretPurpose(this.linkId): super._();
  

 final  String linkId;

/// Create a copy of Purpose
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkSecretPurposeCopyWith<LinkSecretPurpose> get copyWith => _$LinkSecretPurposeCopyWithImpl<LinkSecretPurpose>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkSecretPurpose&&(identical(other.linkId, linkId) || other.linkId == linkId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,linkId);
}

@override
String toString() {
    return 'Purpose.linkSecret(linkId: $linkId)';
}


}

/// @nodoc
abstract mixin class $LinkSecretPurposeCopyWith<$Res> implements $PurposeCopyWith<$Res> {
  factory $LinkSecretPurposeCopyWith(LinkSecretPurpose value, $Res Function(LinkSecretPurpose) _then) = _$LinkSecretPurposeCopyWithImpl;
@useResult
$Res call({
 String linkId
});




}
/// @nodoc
class _$LinkSecretPurposeCopyWithImpl<$Res>
    implements $LinkSecretPurposeCopyWith<$Res> {
  _$LinkSecretPurposeCopyWithImpl(this._self, this._then);

  final LinkSecretPurpose _self;
  final $Res Function(LinkSecretPurpose) _then;

/// Create a copy of Purpose
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? linkId = null,}) {
  return _then(LinkSecretPurpose(
null == linkId ? _self.linkId : linkId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ExportKeyPurpose extends Purpose {
  const ExportKeyPurpose(this.entryId): super._();
  

 final  String entryId;

/// Create a copy of Purpose
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExportKeyPurposeCopyWith<ExportKeyPurpose> get copyWith => _$ExportKeyPurposeCopyWithImpl<ExportKeyPurpose>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportKeyPurpose&&(identical(other.entryId, entryId) || other.entryId == entryId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entryId);
}

@override
String toString() {
    return 'Purpose.exportKey(entryId: $entryId)';
}


}

/// @nodoc
abstract mixin class $ExportKeyPurposeCopyWith<$Res> implements $PurposeCopyWith<$Res> {
  factory $ExportKeyPurposeCopyWith(ExportKeyPurpose value, $Res Function(ExportKeyPurpose) _then) = _$ExportKeyPurposeCopyWithImpl;
@useResult
$Res call({
 String entryId
});




}
/// @nodoc
class _$ExportKeyPurposeCopyWithImpl<$Res>
    implements $ExportKeyPurposeCopyWith<$Res> {
  _$ExportKeyPurposeCopyWithImpl(this._self, this._then);

  final ExportKeyPurpose _self;
  final $Res Function(ExportKeyPurpose) _then;

/// Create a copy of Purpose
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entryId = null,}) {
  return _then(ExportKeyPurpose(
null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class KeyMaterialPurpose extends Purpose {
  const KeyMaterialPurpose(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is KeyMaterialPurpose);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Purpose.keyMaterial()';
}


}




/// @nodoc


class KeptSessionPurpose extends Purpose {
  const KeptSessionPurpose(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is KeptSessionPurpose);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Purpose.keptSession()';
}


}




/// @nodoc


class KeptSignUpPurpose extends Purpose {
  const KeptSignUpPurpose(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is KeptSignUpPurpose);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Purpose.keptSignUp()';
}


}




// dart format on
