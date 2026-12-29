// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'export_file.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExportedEntry {

 String get id;@BytesConverter() Bytes get sealedEntryKey;@BytesConverter() Bytes get sealedContent;
/// Create a copy of ExportedEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExportedEntryCopyWith<ExportedEntry> get copyWith => _$ExportedEntryCopyWithImpl<ExportedEntry>(this as ExportedEntry, _$identity);

  /// Serializes this ExportedEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExportedEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportedEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.sealedEntryKey, _this.sealedEntryKey) || other.sealedEntryKey == _this.sealedEntryKey)&&(identical(other.sealedContent, _this.sealedContent) || other.sealedContent == _this.sealedContent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExportedEntry;
  return Object.hash(runtimeType,_this.id,_this.sealedEntryKey,_this.sealedContent);
}

@override
String toString() {
  final _this = this as ExportedEntry;
  return 'ExportedEntry(id: ${_this.id}, sealedEntryKey: ${_this.sealedEntryKey}, sealedContent: ${_this.sealedContent})';
}


}

/// @nodoc
abstract mixin class $ExportedEntryCopyWith<$Res>  {
  factory $ExportedEntryCopyWith(ExportedEntry value, $Res Function(ExportedEntry) _then) = _$ExportedEntryCopyWithImpl;
@useResult
$Res call({
 String id,@BytesConverter() Bytes sealedEntryKey,@BytesConverter() Bytes sealedContent
});




}
/// @nodoc
class _$ExportedEntryCopyWithImpl<$Res>
    implements $ExportedEntryCopyWith<$Res> {
  _$ExportedEntryCopyWithImpl(this._self, this._then);

  final ExportedEntry _self;
  final $Res Function(ExportedEntry) _then;

/// Create a copy of ExportedEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sealedEntryKey = null,Object? sealedContent = null,}) {
  return _then(ExportedEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sealedEntryKey: null == sealedEntryKey ? _self.sealedEntryKey : sealedEntryKey // ignore: cast_nullable_to_non_nullable
as Bytes,sealedContent: null == sealedContent ? _self.sealedContent : sealedContent // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}

}


/// Adds pattern-matching-related methods to [ExportedEntry].
extension ExportedEntryPatterns on ExportedEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExportedEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExportedEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExportedEntry value)  $default,){
final _that = this;
switch (_that) {
case _ExportedEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExportedEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ExportedEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @BytesConverter()  Bytes sealedEntryKey, @BytesConverter()  Bytes sealedContent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExportedEntry() when $default != null:
return $default(_that.id,_that.sealedEntryKey,_that.sealedContent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @BytesConverter()  Bytes sealedEntryKey, @BytesConverter()  Bytes sealedContent)  $default,) {final _that = this;
switch (_that) {
case _ExportedEntry():
return $default(_that.id,_that.sealedEntryKey,_that.sealedContent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @BytesConverter()  Bytes sealedEntryKey, @BytesConverter()  Bytes sealedContent)?  $default,) {final _that = this;
switch (_that) {
case _ExportedEntry() when $default != null:
return $default(_that.id,_that.sealedEntryKey,_that.sealedContent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExportedEntry implements ExportedEntry {
  const _ExportedEntry({required this.id, @BytesConverter() required this.sealedEntryKey, @BytesConverter() required this.sealedContent});
  factory _ExportedEntry.fromJson(Map<String, dynamic> json) => _$ExportedEntryFromJson(json);

@override final  String id;
@override@BytesConverter() final  Bytes sealedEntryKey;
@override@BytesConverter() final  Bytes sealedContent;

/// Create a copy of ExportedEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExportedEntryCopyWith<_ExportedEntry> get copyWith => __$ExportedEntryCopyWithImpl<_ExportedEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExportedEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExportedEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.sealedEntryKey, sealedEntryKey) || other.sealedEntryKey == sealedEntryKey)&&(identical(other.sealedContent, sealedContent) || other.sealedContent == sealedContent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,sealedEntryKey,sealedContent);
}

@override
String toString() {
    return 'ExportedEntry(id: $id, sealedEntryKey: $sealedEntryKey, sealedContent: $sealedContent)';
}


}

/// @nodoc
abstract mixin class _$ExportedEntryCopyWith<$Res> implements $ExportedEntryCopyWith<$Res> {
  factory _$ExportedEntryCopyWith(_ExportedEntry value, $Res Function(_ExportedEntry) _then) = __$ExportedEntryCopyWithImpl;
@override @useResult
$Res call({
 String id,@BytesConverter() Bytes sealedEntryKey,@BytesConverter() Bytes sealedContent
});




}
/// @nodoc
class __$ExportedEntryCopyWithImpl<$Res>
    implements _$ExportedEntryCopyWith<$Res> {
  __$ExportedEntryCopyWithImpl(this._self, this._then);

  final _ExportedEntry _self;
  final $Res Function(_ExportedEntry) _then;

/// Create a copy of ExportedEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sealedEntryKey = null,Object? sealedContent = null,}) {
  return _then(_ExportedEntry(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,sealedEntryKey: null == sealedEntryKey ? _self.sealedEntryKey : sealedEntryKey // ignore: cast_nullable_to_non_nullable
as Bytes,sealedContent: null == sealedContent ? _self.sealedContent : sealedContent // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}


}


/// @nodoc
mixin _$ExportFile {

 String get format; int get version;@ExportedEntriesConverter() IList<ExportedEntry> get entries;
/// Create a copy of ExportFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExportFileCopyWith<ExportFile> get copyWith => _$ExportFileCopyWithImpl<ExportFile>(this as ExportFile, _$identity);

  /// Serializes this ExportFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExportFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExportFile&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.version, _this.version) || other.version == _this.version)&&const DeepCollectionEquality().equals(other.entries, _this.entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExportFile;
  return Object.hash(runtimeType,_this.format,_this.version,const DeepCollectionEquality().hash(_this.entries));
}

@override
String toString() {
  final _this = this as ExportFile;
  return 'ExportFile(format: ${_this.format}, version: ${_this.version}, entries: ${_this.entries})';
}


}

/// @nodoc
abstract mixin class $ExportFileCopyWith<$Res>  {
  factory $ExportFileCopyWith(ExportFile value, $Res Function(ExportFile) _then) = _$ExportFileCopyWithImpl;
@useResult
$Res call({
 String format, int version,@ExportedEntriesConverter() IList<ExportedEntry> entries
});




}
/// @nodoc
class _$ExportFileCopyWithImpl<$Res>
    implements $ExportFileCopyWith<$Res> {
  _$ExportFileCopyWithImpl(this._self, this._then);

  final ExportFile _self;
  final $Res Function(ExportFile) _then;

/// Create a copy of ExportFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? format = null,Object? version = null,Object? entries = null,}) {
  return _then(ExportFile(
format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as IList<ExportedEntry>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExportFile].
extension ExportFilePatterns on ExportFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExportFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExportFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExportFile value)  $default,){
final _that = this;
switch (_that) {
case _ExportFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExportFile value)?  $default,){
final _that = this;
switch (_that) {
case _ExportFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String format,  int version, @ExportedEntriesConverter()  IList<ExportedEntry> entries)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExportFile() when $default != null:
return $default(_that.format,_that.version,_that.entries);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String format,  int version, @ExportedEntriesConverter()  IList<ExportedEntry> entries)  $default,) {final _that = this;
switch (_that) {
case _ExportFile():
return $default(_that.format,_that.version,_that.entries);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String format,  int version, @ExportedEntriesConverter()  IList<ExportedEntry> entries)?  $default,) {final _that = this;
switch (_that) {
case _ExportFile() when $default != null:
return $default(_that.format,_that.version,_that.entries);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExportFile extends ExportFile {
  const _ExportFile({this.format = ExportFile.currentFormat, this.version = ExportFile.currentVersion, @ExportedEntriesConverter() this.entries = const IListConst<ExportedEntry>([])}): super._();
  factory _ExportFile.fromJson(Map<String, dynamic> json) => _$ExportFileFromJson(json);

@override@JsonKey() final  String format;
@override@JsonKey() final  int version;
@override@JsonKey()@ExportedEntriesConverter() final  IList<ExportedEntry> entries;

/// Create a copy of ExportFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExportFileCopyWith<_ExportFile> get copyWith => __$ExportFileCopyWithImpl<_ExportFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExportFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExportFile&&(identical(other.format, format) || other.format == format)&&(identical(other.version, version) || other.version == version)&&const DeepCollectionEquality().equals(other.entries, entries));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,format,version,const DeepCollectionEquality().hash(entries));
}

@override
String toString() {
    return 'ExportFile(format: $format, version: $version, entries: $entries)';
}


}

/// @nodoc
abstract mixin class _$ExportFileCopyWith<$Res> implements $ExportFileCopyWith<$Res> {
  factory _$ExportFileCopyWith(_ExportFile value, $Res Function(_ExportFile) _then) = __$ExportFileCopyWithImpl;
@override @useResult
$Res call({
 String format, int version,@ExportedEntriesConverter() IList<ExportedEntry> entries
});




}
/// @nodoc
class __$ExportFileCopyWithImpl<$Res>
    implements _$ExportFileCopyWith<$Res> {
  __$ExportFileCopyWithImpl(this._self, this._then);

  final _ExportFile _self;
  final $Res Function(_ExportFile) _then;

/// Create a copy of ExportFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? format = null,Object? version = null,Object? entries = null,}) {
  return _then(_ExportFile(
format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,entries: null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as IList<ExportedEntry>,
  ));
}


}

// dart format on
