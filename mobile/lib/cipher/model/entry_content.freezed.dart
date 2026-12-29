// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entry_content.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
EntryField _$EntryFieldFromJson(
  Map<String, dynamic> json
) {
        switch (json['kind']) {
                  case 'image':
          return EntryImage.fromJson(
            json
          );
        
          default:
            return EntryText.fromJson(
  json
);
        }
      
}

/// @nodoc
mixin _$EntryField {

 String get key;
/// Create a copy of EntryField
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryFieldCopyWith<EntryField> get copyWith => _$EntryFieldCopyWithImpl<EntryField>(this as EntryField, _$identity);

  /// Serializes this EntryField to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EntryField;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryField&&(identical(other.key, _this.key) || other.key == _this.key));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EntryField;
  return Object.hash(runtimeType,_this.key);
}

@override
String toString() {
  final _this = this as EntryField;
  return 'EntryField(key: ${_this.key})';
}


}

/// @nodoc
abstract mixin class $EntryFieldCopyWith<$Res>  {
  factory $EntryFieldCopyWith(EntryField value, $Res Function(EntryField) _then) = _$EntryFieldCopyWithImpl;
@useResult
$Res call({
 String key
});




}
/// @nodoc
class _$EntryFieldCopyWithImpl<$Res>
    implements $EntryFieldCopyWith<$Res> {
  _$EntryFieldCopyWithImpl(this._self, this._then);

  final EntryField _self;
  final $Res Function(EntryField) _then;

/// Create a copy of EntryField
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EntryField].
extension EntryFieldPatterns on EntryField {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( EntryText value)?  $default,{TResult Function( EntryImage value)?  image,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EntryText() when $default != null:
return $default(_that);case EntryImage() when image != null:
return image(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( EntryText value)  $default,{required TResult Function( EntryImage value)  image,}){
final _that = this;
switch (_that) {
case EntryText():
return $default(_that);case EntryImage():
return image(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( EntryText value)?  $default,{TResult? Function( EntryImage value)?  image,}){
final _that = this;
switch (_that) {
case EntryText() when $default != null:
return $default(_that);case EntryImage() when image != null:
return image(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String value,  bool shown)?  $default,{TResult Function( String key, @BytesConverter()  Bytes image)?  image,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EntryText() when $default != null:
return $default(_that.key,_that.value,_that.shown);case EntryImage() when image != null:
return image(_that.key,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String value,  bool shown)  $default,{required TResult Function( String key, @BytesConverter()  Bytes image)  image,}) {final _that = this;
switch (_that) {
case EntryText():
return $default(_that.key,_that.value,_that.shown);case EntryImage():
return image(_that.key,_that.image);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String value,  bool shown)?  $default,{TResult? Function( String key, @BytesConverter()  Bytes image)?  image,}) {final _that = this;
switch (_that) {
case EntryText() when $default != null:
return $default(_that.key,_that.value,_that.shown);case EntryImage() when image != null:
return image(_that.key,_that.image);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class EntryText implements EntryField {
  const EntryText({this.key = "", this.value = "", this.shown = false,  String? $type}): $type = $type ?? 'text';
  factory EntryText.fromJson(Map<String, dynamic> json) => _$EntryTextFromJson(json);

@override@JsonKey() final  String key;
@JsonKey() final  String value;
@JsonKey() final  bool shown;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of EntryField
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryTextCopyWith<EntryText> get copyWith => _$EntryTextCopyWithImpl<EntryText>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EntryTextToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryText&&(identical(other.key, key) || other.key == key)&&(identical(other.value, value) || other.value == value)&&(identical(other.shown, shown) || other.shown == shown));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,value,shown);
}

@override
String toString() {
    return 'EntryField(key: $key, value: $value, shown: $shown)';
}


}

/// @nodoc
abstract mixin class $EntryTextCopyWith<$Res> implements $EntryFieldCopyWith<$Res> {
  factory $EntryTextCopyWith(EntryText value, $Res Function(EntryText) _then) = _$EntryTextCopyWithImpl;
@override @useResult
$Res call({
 String key, String value, bool shown
});




}
/// @nodoc
class _$EntryTextCopyWithImpl<$Res>
    implements $EntryTextCopyWith<$Res> {
  _$EntryTextCopyWithImpl(this._self, this._then);

  final EntryText _self;
  final $Res Function(EntryText) _then;

/// Create a copy of EntryField
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? value = null,Object? shown = null,}) {
  return _then(EntryText(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,shown: null == shown ? _self.shown : shown // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class EntryImage implements EntryField {
  const EntryImage({this.key = "", @BytesConverter() required this.image,  String? $type}): $type = $type ?? 'image';
  factory EntryImage.fromJson(Map<String, dynamic> json) => _$EntryImageFromJson(json);

@override@JsonKey() final  String key;
@BytesConverter() final  Bytes image;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of EntryField
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryImageCopyWith<EntryImage> get copyWith => _$EntryImageCopyWithImpl<EntryImage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EntryImageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryImage&&(identical(other.key, key) || other.key == key)&&(identical(other.image, image) || other.image == image));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,key,image);
}

@override
String toString() {
    return 'EntryField.image(key: $key, image: $image)';
}


}

/// @nodoc
abstract mixin class $EntryImageCopyWith<$Res> implements $EntryFieldCopyWith<$Res> {
  factory $EntryImageCopyWith(EntryImage value, $Res Function(EntryImage) _then) = _$EntryImageCopyWithImpl;
@override @useResult
$Res call({
 String key,@BytesConverter() Bytes image
});




}
/// @nodoc
class _$EntryImageCopyWithImpl<$Res>
    implements $EntryImageCopyWith<$Res> {
  _$EntryImageCopyWithImpl(this._self, this._then);

  final EntryImage _self;
  final $Res Function(EntryImage) _then;

/// Create a copy of EntryField
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? image = null,}) {
  return _then(EntryImage(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}


}


/// @nodoc
mixin _$EntryContent {

 String get name;@EntryFieldsConverter() IList<EntryField> get fields;
/// Create a copy of EntryContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryContentCopyWith<EntryContent> get copyWith => _$EntryContentCopyWithImpl<EntryContent>(this as EntryContent, _$identity);

  /// Serializes this EntryContent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EntryContent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryContent&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.fields, _this.fields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EntryContent;
  return Object.hash(runtimeType,_this.name,const DeepCollectionEquality().hash(_this.fields));
}

@override
String toString() {
  final _this = this as EntryContent;
  return 'EntryContent(name: ${_this.name}, fields: ${_this.fields})';
}


}

/// @nodoc
abstract mixin class $EntryContentCopyWith<$Res>  {
  factory $EntryContentCopyWith(EntryContent value, $Res Function(EntryContent) _then) = _$EntryContentCopyWithImpl;
@useResult
$Res call({
 String name,@EntryFieldsConverter() IList<EntryField> fields
});




}
/// @nodoc
class _$EntryContentCopyWithImpl<$Res>
    implements $EntryContentCopyWith<$Res> {
  _$EntryContentCopyWithImpl(this._self, this._then);

  final EntryContent _self;
  final $Res Function(EntryContent) _then;

/// Create a copy of EntryContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? fields = null,}) {
  return _then(EntryContent(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as IList<EntryField>,
  ));
}

}


/// Adds pattern-matching-related methods to [EntryContent].
extension EntryContentPatterns on EntryContent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EntryContent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EntryContent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EntryContent value)  $default,){
final _that = this;
switch (_that) {
case _EntryContent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EntryContent value)?  $default,){
final _that = this;
switch (_that) {
case _EntryContent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @EntryFieldsConverter()  IList<EntryField> fields)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EntryContent() when $default != null:
return $default(_that.name,_that.fields);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @EntryFieldsConverter()  IList<EntryField> fields)  $default,) {final _that = this;
switch (_that) {
case _EntryContent():
return $default(_that.name,_that.fields);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @EntryFieldsConverter()  IList<EntryField> fields)?  $default,) {final _that = this;
switch (_that) {
case _EntryContent() when $default != null:
return $default(_that.name,_that.fields);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EntryContent extends EntryContent {
  const _EntryContent({this.name = "", @EntryFieldsConverter() this.fields = const IListConst<EntryField>([])}): super._();
  factory _EntryContent.fromJson(Map<String, dynamic> json) => _$EntryContentFromJson(json);

@override@JsonKey() final  String name;
@override@JsonKey()@EntryFieldsConverter() final  IList<EntryField> fields;

/// Create a copy of EntryContent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EntryContentCopyWith<_EntryContent> get copyWith => __$EntryContentCopyWithImpl<_EntryContent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EntryContentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EntryContent&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.fields, fields));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,const DeepCollectionEquality().hash(fields));
}

@override
String toString() {
    return 'EntryContent(name: $name, fields: $fields)';
}


}

/// @nodoc
abstract mixin class _$EntryContentCopyWith<$Res> implements $EntryContentCopyWith<$Res> {
  factory _$EntryContentCopyWith(_EntryContent value, $Res Function(_EntryContent) _then) = __$EntryContentCopyWithImpl;
@override @useResult
$Res call({
 String name,@EntryFieldsConverter() IList<EntryField> fields
});




}
/// @nodoc
class __$EntryContentCopyWithImpl<$Res>
    implements _$EntryContentCopyWith<$Res> {
  __$EntryContentCopyWithImpl(this._self, this._then);

  final _EntryContent _self;
  final $Res Function(_EntryContent) _then;

/// Create a copy of EntryContent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? fields = null,}) {
  return _then(_EntryContent(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as IList<EntryField>,
  ));
}


}

// dart format on
