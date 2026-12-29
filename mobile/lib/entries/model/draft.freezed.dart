// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'draft.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DraftField {

 int get id; EntryField get body; int get revision; bool get made;
/// Create a copy of DraftField
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DraftFieldCopyWith<DraftField> get copyWith => _$DraftFieldCopyWithImpl<DraftField>(this as DraftField, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DraftField;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DraftField&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.body, _this.body) || other.body == _this.body)&&(identical(other.revision, _this.revision) || other.revision == _this.revision)&&(identical(other.made, _this.made) || other.made == _this.made));
}


@override
int get hashCode {
  final _this = this as DraftField;
  return Object.hash(runtimeType,_this.id,_this.body,_this.revision,_this.made);
}

@override
String toString() {
  final _this = this as DraftField;
  return 'DraftField(id: ${_this.id}, body: ${_this.body}, revision: ${_this.revision}, made: ${_this.made})';
}


}

/// @nodoc
abstract mixin class $DraftFieldCopyWith<$Res>  {
  factory $DraftFieldCopyWith(DraftField value, $Res Function(DraftField) _then) = _$DraftFieldCopyWithImpl;
@useResult
$Res call({
 int id, EntryField body, int revision, bool made
});


$EntryFieldCopyWith<$Res> get body;

}
/// @nodoc
class _$DraftFieldCopyWithImpl<$Res>
    implements $DraftFieldCopyWith<$Res> {
  _$DraftFieldCopyWithImpl(this._self, this._then);

  final DraftField _self;
  final $Res Function(DraftField) _then;

/// Create a copy of DraftField
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? body = null,Object? revision = null,Object? made = null,}) {
  return _then(DraftField(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as EntryField,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,made: null == made ? _self.made : made // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of DraftField
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryFieldCopyWith<$Res> get body {
  
  return $EntryFieldCopyWith<$Res>(_self.body, (value) {
    return _then(_self.copyWith(body: value));
  });
}
}


/// Adds pattern-matching-related methods to [DraftField].
extension DraftFieldPatterns on DraftField {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DraftField value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DraftField() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DraftField value)  $default,){
final _that = this;
switch (_that) {
case _DraftField():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DraftField value)?  $default,){
final _that = this;
switch (_that) {
case _DraftField() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  EntryField body,  int revision,  bool made)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DraftField() when $default != null:
return $default(_that.id,_that.body,_that.revision,_that.made);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  EntryField body,  int revision,  bool made)  $default,) {final _that = this;
switch (_that) {
case _DraftField():
return $default(_that.id,_that.body,_that.revision,_that.made);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  EntryField body,  int revision,  bool made)?  $default,) {final _that = this;
switch (_that) {
case _DraftField() when $default != null:
return $default(_that.id,_that.body,_that.revision,_that.made);case _:
  return null;

}
}

}

/// @nodoc


class _DraftField extends DraftField {
  const _DraftField({required this.id, this.body = const EntryField(), this.revision = 0, this.made = false}): super._();
  

@override final  int id;
@override@JsonKey() final  EntryField body;
@override@JsonKey() final  int revision;
@override@JsonKey() final  bool made;

/// Create a copy of DraftField
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DraftFieldCopyWith<_DraftField> get copyWith => __$DraftFieldCopyWithImpl<_DraftField>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DraftField&&(identical(other.id, id) || other.id == id)&&(identical(other.body, body) || other.body == body)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.made, made) || other.made == made));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,body,revision,made);
}

@override
String toString() {
    return 'DraftField(id: $id, body: $body, revision: $revision, made: $made)';
}


}

/// @nodoc
abstract mixin class _$DraftFieldCopyWith<$Res> implements $DraftFieldCopyWith<$Res> {
  factory _$DraftFieldCopyWith(_DraftField value, $Res Function(_DraftField) _then) = __$DraftFieldCopyWithImpl;
@override @useResult
$Res call({
 int id, EntryField body, int revision, bool made
});


@override $EntryFieldCopyWith<$Res> get body;

}
/// @nodoc
class __$DraftFieldCopyWithImpl<$Res>
    implements _$DraftFieldCopyWith<$Res> {
  __$DraftFieldCopyWithImpl(this._self, this._then);

  final _DraftField _self;
  final $Res Function(_DraftField) _then;

/// Create a copy of DraftField
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? body = null,Object? revision = null,Object? made = null,}) {
  return _then(_DraftField(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as EntryField,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,made: null == made ? _self.made : made // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of DraftField
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryFieldCopyWith<$Res> get body {
  
  return $EntryFieldCopyWith<$Res>(_self.body, (value) {
    return _then(_self.copyWith(body: value));
  });
}
}

/// @nodoc
mixin _$EntryDraft {

 String get name; IList<DraftField> get fields; EntryContent get saved; bool get written; int get nextField; int get loads;
/// Create a copy of EntryDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EntryDraftCopyWith<EntryDraft> get copyWith => _$EntryDraftCopyWithImpl<EntryDraft>(this as EntryDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EntryDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EntryDraft&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.fields, _this.fields)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&(identical(other.written, _this.written) || other.written == _this.written)&&(identical(other.nextField, _this.nextField) || other.nextField == _this.nextField)&&(identical(other.loads, _this.loads) || other.loads == _this.loads));
}


@override
int get hashCode {
  final _this = this as EntryDraft;
  return Object.hash(runtimeType,_this.name,const DeepCollectionEquality().hash(_this.fields),_this.saved,_this.written,_this.nextField,_this.loads);
}

@override
String toString() {
  final _this = this as EntryDraft;
  return 'EntryDraft(name: ${_this.name}, fields: ${_this.fields}, saved: ${_this.saved}, written: ${_this.written}, nextField: ${_this.nextField}, loads: ${_this.loads})';
}


}

/// @nodoc
abstract mixin class $EntryDraftCopyWith<$Res>  {
  factory $EntryDraftCopyWith(EntryDraft value, $Res Function(EntryDraft) _then) = _$EntryDraftCopyWithImpl;
@useResult
$Res call({
 String name, IList<DraftField> fields, EntryContent saved, bool written, int nextField, int loads
});


$EntryContentCopyWith<$Res> get saved;

}
/// @nodoc
class _$EntryDraftCopyWithImpl<$Res>
    implements $EntryDraftCopyWith<$Res> {
  _$EntryDraftCopyWithImpl(this._self, this._then);

  final EntryDraft _self;
  final $Res Function(EntryDraft) _then;

/// Create a copy of EntryDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? fields = null,Object? saved = null,Object? written = null,Object? nextField = null,Object? loads = null,}) {
  return _then(EntryDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as IList<DraftField>,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as EntryContent,written: null == written ? _self.written : written // ignore: cast_nullable_to_non_nullable
as bool,nextField: null == nextField ? _self.nextField : nextField // ignore: cast_nullable_to_non_nullable
as int,loads: null == loads ? _self.loads : loads // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of EntryDraft
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryContentCopyWith<$Res> get saved {
  
  return $EntryContentCopyWith<$Res>(_self.saved, (value) {
    return _then(_self.copyWith(saved: value));
  });
}
}


/// Adds pattern-matching-related methods to [EntryDraft].
extension EntryDraftPatterns on EntryDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EntryDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EntryDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EntryDraft value)  $default,){
final _that = this;
switch (_that) {
case _EntryDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EntryDraft value)?  $default,){
final _that = this;
switch (_that) {
case _EntryDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  IList<DraftField> fields,  EntryContent saved,  bool written,  int nextField,  int loads)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EntryDraft() when $default != null:
return $default(_that.name,_that.fields,_that.saved,_that.written,_that.nextField,_that.loads);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  IList<DraftField> fields,  EntryContent saved,  bool written,  int nextField,  int loads)  $default,) {final _that = this;
switch (_that) {
case _EntryDraft():
return $default(_that.name,_that.fields,_that.saved,_that.written,_that.nextField,_that.loads);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  IList<DraftField> fields,  EntryContent saved,  bool written,  int nextField,  int loads)?  $default,) {final _that = this;
switch (_that) {
case _EntryDraft() when $default != null:
return $default(_that.name,_that.fields,_that.saved,_that.written,_that.nextField,_that.loads);case _:
  return null;

}
}

}

/// @nodoc


class _EntryDraft extends EntryDraft {
  const _EntryDraft({required this.name, required this.fields, required this.saved, required this.written, required this.nextField, required this.loads}): super._();
  

@override final  String name;
@override final  IList<DraftField> fields;
@override final  EntryContent saved;
@override final  bool written;
@override final  int nextField;
@override final  int loads;

/// Create a copy of EntryDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EntryDraftCopyWith<_EntryDraft> get copyWith => __$EntryDraftCopyWithImpl<_EntryDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EntryDraft&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.fields, fields)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.written, written) || other.written == written)&&(identical(other.nextField, nextField) || other.nextField == nextField)&&(identical(other.loads, loads) || other.loads == loads));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,const DeepCollectionEquality().hash(fields),saved,written,nextField,loads);
}

@override
String toString() {
    return 'EntryDraft(name: $name, fields: $fields, saved: $saved, written: $written, nextField: $nextField, loads: $loads)';
}


}

/// @nodoc
abstract mixin class _$EntryDraftCopyWith<$Res> implements $EntryDraftCopyWith<$Res> {
  factory _$EntryDraftCopyWith(_EntryDraft value, $Res Function(_EntryDraft) _then) = __$EntryDraftCopyWithImpl;
@override @useResult
$Res call({
 String name, IList<DraftField> fields, EntryContent saved, bool written, int nextField, int loads
});


@override $EntryContentCopyWith<$Res> get saved;

}
/// @nodoc
class __$EntryDraftCopyWithImpl<$Res>
    implements _$EntryDraftCopyWith<$Res> {
  __$EntryDraftCopyWithImpl(this._self, this._then);

  final _EntryDraft _self;
  final $Res Function(_EntryDraft) _then;

/// Create a copy of EntryDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? fields = null,Object? saved = null,Object? written = null,Object? nextField = null,Object? loads = null,}) {
  return _then(_EntryDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,fields: null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as IList<DraftField>,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as EntryContent,written: null == written ? _self.written : written // ignore: cast_nullable_to_non_nullable
as bool,nextField: null == nextField ? _self.nextField : nextField // ignore: cast_nullable_to_non_nullable
as int,loads: null == loads ? _self.loads : loads // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of EntryDraft
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryContentCopyWith<$Res> get saved {
  
  return $EntryContentCopyWith<$Res>(_self.saved, (value) {
    return _then(_self.copyWith(saved: value));
  });
}
}

// dart format on
