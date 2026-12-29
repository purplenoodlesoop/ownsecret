// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'undo.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$History {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is History);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'History()';
}


}

/// @nodoc
class $HistoryCopyWith<$Res>  {
$HistoryCopyWith(History _, $Res Function(History) __);
}


/// Adds pattern-matching-related methods to [History].
extension HistoryPatterns on History {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( HistoryAsking value)?  asking,TResult Function( HistoryKnown value)?  known,TResult Function( HistoryUnknown value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case HistoryAsking() when asking != null:
return asking(_that);case HistoryKnown() when known != null:
return known(_that);case HistoryUnknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( HistoryAsking value)  asking,required TResult Function( HistoryKnown value)  known,required TResult Function( HistoryUnknown value)  unknown,}){
final _that = this;
switch (_that) {
case HistoryAsking():
return asking(_that);case HistoryKnown():
return known(_that);case HistoryUnknown():
return unknown(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( HistoryAsking value)?  asking,TResult? Function( HistoryKnown value)?  known,TResult? Function( HistoryUnknown value)?  unknown,}){
final _that = this;
switch (_that) {
case HistoryAsking() when asking != null:
return asking(_that);case HistoryKnown() when known != null:
return known(_that);case HistoryUnknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  asking,TResult Function( IList<pb.KeptVersion> versions)?  known,TResult Function( String reason)?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case HistoryAsking() when asking != null:
return asking();case HistoryKnown() when known != null:
return known(_that.versions);case HistoryUnknown() when unknown != null:
return unknown(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  asking,required TResult Function( IList<pb.KeptVersion> versions)  known,required TResult Function( String reason)  unknown,}) {final _that = this;
switch (_that) {
case HistoryAsking():
return asking();case HistoryKnown():
return known(_that.versions);case HistoryUnknown():
return unknown(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  asking,TResult? Function( IList<pb.KeptVersion> versions)?  known,TResult? Function( String reason)?  unknown,}) {final _that = this;
switch (_that) {
case HistoryAsking() when asking != null:
return asking();case HistoryKnown() when known != null:
return known(_that.versions);case HistoryUnknown() when unknown != null:
return unknown(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class HistoryAsking implements History {
  const HistoryAsking();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryAsking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'History.asking()';
}


}




/// @nodoc


class HistoryKnown implements History {
  const HistoryKnown(this.versions);
  

 final  IList<pb.KeptVersion> versions;

/// Create a copy of History
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryKnownCopyWith<HistoryKnown> get copyWith => _$HistoryKnownCopyWithImpl<HistoryKnown>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryKnown&&const DeepCollectionEquality().equals(other.versions, versions));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(versions));
}

@override
String toString() {
    return 'History.known(versions: $versions)';
}


}

/// @nodoc
abstract mixin class $HistoryKnownCopyWith<$Res> implements $HistoryCopyWith<$Res> {
  factory $HistoryKnownCopyWith(HistoryKnown value, $Res Function(HistoryKnown) _then) = _$HistoryKnownCopyWithImpl;
@useResult
$Res call({
 IList<pb.KeptVersion> versions
});




}
/// @nodoc
class _$HistoryKnownCopyWithImpl<$Res>
    implements $HistoryKnownCopyWith<$Res> {
  _$HistoryKnownCopyWithImpl(this._self, this._then);

  final HistoryKnown _self;
  final $Res Function(HistoryKnown) _then;

/// Create a copy of History
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? versions = null,}) {
  return _then(HistoryKnown(
null == versions ? _self.versions : versions // ignore: cast_nullable_to_non_nullable
as IList<pb.KeptVersion>,
  ));
}


}

/// @nodoc


class HistoryUnknown implements History {
  const HistoryUnknown(this.reason);
  

 final  String reason;

/// Create a copy of History
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryUnknownCopyWith<HistoryUnknown> get copyWith => _$HistoryUnknownCopyWithImpl<HistoryUnknown>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryUnknown&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'History.unknown(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $HistoryUnknownCopyWith<$Res> implements $HistoryCopyWith<$Res> {
  factory $HistoryUnknownCopyWith(HistoryUnknown value, $Res Function(HistoryUnknown) _then) = _$HistoryUnknownCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$HistoryUnknownCopyWithImpl<$Res>
    implements $HistoryUnknownCopyWith<$Res> {
  _$HistoryUnknownCopyWithImpl(this._self, this._then);

  final HistoryUnknown _self;
  final $Res Function(HistoryUnknown) _then;

/// Create a copy of History
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(HistoryUnknown(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$OpenVersion {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenVersion);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OpenVersion()';
}


}

/// @nodoc
class $OpenVersionCopyWith<$Res>  {
$OpenVersionCopyWith(OpenVersion _, $Res Function(OpenVersion) __);
}


/// Adds pattern-matching-related methods to [OpenVersion].
extension OpenVersionPatterns on OpenVersion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( VersionOpening value)?  opening,TResult Function( VersionOpened value)?  opened,TResult Function( VersionFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case VersionOpening() when opening != null:
return opening(_that);case VersionOpened() when opened != null:
return opened(_that);case VersionFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( VersionOpening value)  opening,required TResult Function( VersionOpened value)  opened,required TResult Function( VersionFailed value)  failed,}){
final _that = this;
switch (_that) {
case VersionOpening():
return opening(_that);case VersionOpened():
return opened(_that);case VersionFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( VersionOpening value)?  opening,TResult? Function( VersionOpened value)?  opened,TResult? Function( VersionFailed value)?  failed,}){
final _that = this;
switch (_that) {
case VersionOpening() when opening != null:
return opening(_that);case VersionOpened() when opened != null:
return opened(_that);case VersionFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  opening,TResult Function( EntryContent content,  int writtenAtMillis)?  opened,TResult Function( String reason)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case VersionOpening() when opening != null:
return opening();case VersionOpened() when opened != null:
return opened(_that.content,_that.writtenAtMillis);case VersionFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  opening,required TResult Function( EntryContent content,  int writtenAtMillis)  opened,required TResult Function( String reason)  failed,}) {final _that = this;
switch (_that) {
case VersionOpening():
return opening();case VersionOpened():
return opened(_that.content,_that.writtenAtMillis);case VersionFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  opening,TResult? Function( EntryContent content,  int writtenAtMillis)?  opened,TResult? Function( String reason)?  failed,}) {final _that = this;
switch (_that) {
case VersionOpening() when opening != null:
return opening();case VersionOpened() when opened != null:
return opened(_that.content,_that.writtenAtMillis);case VersionFailed() when failed != null:
return failed(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class VersionOpening implements OpenVersion {
  const VersionOpening();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VersionOpening);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OpenVersion.opening()';
}


}




/// @nodoc


class VersionOpened implements OpenVersion {
  const VersionOpened(this.content, this.writtenAtMillis);
  

 final  EntryContent content;
 final  int writtenAtMillis;

/// Create a copy of OpenVersion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VersionOpenedCopyWith<VersionOpened> get copyWith => _$VersionOpenedCopyWithImpl<VersionOpened>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VersionOpened&&(identical(other.content, content) || other.content == content)&&(identical(other.writtenAtMillis, writtenAtMillis) || other.writtenAtMillis == writtenAtMillis));
}


@override
int get hashCode {
    return Object.hash(runtimeType,content,writtenAtMillis);
}

@override
String toString() {
    return 'OpenVersion.opened(content: $content, writtenAtMillis: $writtenAtMillis)';
}


}

/// @nodoc
abstract mixin class $VersionOpenedCopyWith<$Res> implements $OpenVersionCopyWith<$Res> {
  factory $VersionOpenedCopyWith(VersionOpened value, $Res Function(VersionOpened) _then) = _$VersionOpenedCopyWithImpl;
@useResult
$Res call({
 EntryContent content, int writtenAtMillis
});


$EntryContentCopyWith<$Res> get content;

}
/// @nodoc
class _$VersionOpenedCopyWithImpl<$Res>
    implements $VersionOpenedCopyWith<$Res> {
  _$VersionOpenedCopyWithImpl(this._self, this._then);

  final VersionOpened _self;
  final $Res Function(VersionOpened) _then;

/// Create a copy of OpenVersion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? content = null,Object? writtenAtMillis = null,}) {
  return _then(VersionOpened(
null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as EntryContent,null == writtenAtMillis ? _self.writtenAtMillis : writtenAtMillis // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of OpenVersion
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryContentCopyWith<$Res> get content {
  
  return $EntryContentCopyWith<$Res>(_self.content, (value) {
    return _then(_self.copyWith(content: value));
  });
}
}

/// @nodoc


class VersionFailed implements OpenVersion {
  const VersionFailed(this.reason);
  

 final  String reason;

/// Create a copy of OpenVersion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VersionFailedCopyWith<VersionFailed> get copyWith => _$VersionFailedCopyWithImpl<VersionFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is VersionFailed&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'OpenVersion.failed(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $VersionFailedCopyWith<$Res> implements $OpenVersionCopyWith<$Res> {
  factory $VersionFailedCopyWith(VersionFailed value, $Res Function(VersionFailed) _then) = _$VersionFailedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$VersionFailedCopyWithImpl<$Res>
    implements $VersionFailedCopyWith<$Res> {
  _$VersionFailedCopyWithImpl(this._self, this._then);

  final VersionFailed _self;
  final $Res Function(VersionFailed) _then;

/// Create a copy of OpenVersion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(VersionFailed(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$DeletedRow {

 pb.DeletedEntry get deleted; EntryContent? get content;
/// Create a copy of DeletedRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeletedRowCopyWith<DeletedRow> get copyWith => _$DeletedRowCopyWithImpl<DeletedRow>(this as DeletedRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeletedRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeletedRow&&(identical(other.deleted, _this.deleted) || other.deleted == _this.deleted)&&(identical(other.content, _this.content) || other.content == _this.content));
}


@override
int get hashCode {
  final _this = this as DeletedRow;
  return Object.hash(runtimeType,_this.deleted,_this.content);
}

@override
String toString() {
  final _this = this as DeletedRow;
  return 'DeletedRow(deleted: ${_this.deleted}, content: ${_this.content})';
}


}

/// @nodoc
abstract mixin class $DeletedRowCopyWith<$Res>  {
  factory $DeletedRowCopyWith(DeletedRow value, $Res Function(DeletedRow) _then) = _$DeletedRowCopyWithImpl;
@useResult
$Res call({
 pb.DeletedEntry deleted, EntryContent? content
});


$EntryContentCopyWith<$Res>? get content;

}
/// @nodoc
class _$DeletedRowCopyWithImpl<$Res>
    implements $DeletedRowCopyWith<$Res> {
  _$DeletedRowCopyWithImpl(this._self, this._then);

  final DeletedRow _self;
  final $Res Function(DeletedRow) _then;

/// Create a copy of DeletedRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deleted = null,Object? content = freezed,}) {
  return _then(DeletedRow(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as pb.DeletedEntry,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as EntryContent?,
  ));
}
/// Create a copy of DeletedRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryContentCopyWith<$Res>? get content {
    if (_self.content == null) {
    return null;
  }

  return $EntryContentCopyWith<$Res>(_self.content!, (value) {
    return _then(_self.copyWith(content: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeletedRow].
extension DeletedRowPatterns on DeletedRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeletedRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeletedRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeletedRow value)  $default,){
final _that = this;
switch (_that) {
case _DeletedRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeletedRow value)?  $default,){
final _that = this;
switch (_that) {
case _DeletedRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( pb.DeletedEntry deleted,  EntryContent? content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeletedRow() when $default != null:
return $default(_that.deleted,_that.content);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( pb.DeletedEntry deleted,  EntryContent? content)  $default,) {final _that = this;
switch (_that) {
case _DeletedRow():
return $default(_that.deleted,_that.content);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( pb.DeletedEntry deleted,  EntryContent? content)?  $default,) {final _that = this;
switch (_that) {
case _DeletedRow() when $default != null:
return $default(_that.deleted,_that.content);case _:
  return null;

}
}

}

/// @nodoc


class _DeletedRow extends DeletedRow {
  const _DeletedRow({required this.deleted, required this.content}): super._();
  

@override final  pb.DeletedEntry deleted;
@override final  EntryContent? content;

/// Create a copy of DeletedRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeletedRowCopyWith<_DeletedRow> get copyWith => __$DeletedRowCopyWithImpl<_DeletedRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeletedRow&&(identical(other.deleted, deleted) || other.deleted == deleted)&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode {
    return Object.hash(runtimeType,deleted,content);
}

@override
String toString() {
    return 'DeletedRow(deleted: $deleted, content: $content)';
}


}

/// @nodoc
abstract mixin class _$DeletedRowCopyWith<$Res> implements $DeletedRowCopyWith<$Res> {
  factory _$DeletedRowCopyWith(_DeletedRow value, $Res Function(_DeletedRow) _then) = __$DeletedRowCopyWithImpl;
@override @useResult
$Res call({
 pb.DeletedEntry deleted, EntryContent? content
});


@override $EntryContentCopyWith<$Res>? get content;

}
/// @nodoc
class __$DeletedRowCopyWithImpl<$Res>
    implements _$DeletedRowCopyWith<$Res> {
  __$DeletedRowCopyWithImpl(this._self, this._then);

  final _DeletedRow _self;
  final $Res Function(_DeletedRow) _then;

/// Create a copy of DeletedRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deleted = null,Object? content = freezed,}) {
  return _then(_DeletedRow(
deleted: null == deleted ? _self.deleted : deleted // ignore: cast_nullable_to_non_nullable
as pb.DeletedEntry,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as EntryContent?,
  ));
}

/// Create a copy of DeletedRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryContentCopyWith<$Res>? get content {
    if (_self.content == null) {
    return null;
  }

  return $EntryContentCopyWith<$Res>(_self.content!, (value) {
    return _then(_self.copyWith(content: value));
  });
}
}

/// @nodoc
mixin _$Deleted {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Deleted);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Deleted()';
}


}

/// @nodoc
class $DeletedCopyWith<$Res>  {
$DeletedCopyWith(Deleted _, $Res Function(Deleted) __);
}


/// Adds pattern-matching-related methods to [Deleted].
extension DeletedPatterns on Deleted {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DeletedAsking value)?  asking,TResult Function( DeletedKnown value)?  known,TResult Function( DeletedUnknown value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DeletedAsking() when asking != null:
return asking(_that);case DeletedKnown() when known != null:
return known(_that);case DeletedUnknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DeletedAsking value)  asking,required TResult Function( DeletedKnown value)  known,required TResult Function( DeletedUnknown value)  unknown,}){
final _that = this;
switch (_that) {
case DeletedAsking():
return asking(_that);case DeletedKnown():
return known(_that);case DeletedUnknown():
return unknown(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DeletedAsking value)?  asking,TResult? Function( DeletedKnown value)?  known,TResult? Function( DeletedUnknown value)?  unknown,}){
final _that = this;
switch (_that) {
case DeletedAsking() when asking != null:
return asking(_that);case DeletedKnown() when known != null:
return known(_that);case DeletedUnknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  asking,TResult Function( IList<DeletedRow> rows)?  known,TResult Function( String reason)?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DeletedAsking() when asking != null:
return asking();case DeletedKnown() when known != null:
return known(_that.rows);case DeletedUnknown() when unknown != null:
return unknown(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  asking,required TResult Function( IList<DeletedRow> rows)  known,required TResult Function( String reason)  unknown,}) {final _that = this;
switch (_that) {
case DeletedAsking():
return asking();case DeletedKnown():
return known(_that.rows);case DeletedUnknown():
return unknown(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  asking,TResult? Function( IList<DeletedRow> rows)?  known,TResult? Function( String reason)?  unknown,}) {final _that = this;
switch (_that) {
case DeletedAsking() when asking != null:
return asking();case DeletedKnown() when known != null:
return known(_that.rows);case DeletedUnknown() when unknown != null:
return unknown(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class DeletedAsking implements Deleted {
  const DeletedAsking();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeletedAsking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Deleted.asking()';
}


}




/// @nodoc


class DeletedKnown implements Deleted {
  const DeletedKnown(this.rows);
  

 final  IList<DeletedRow> rows;

/// Create a copy of Deleted
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeletedKnownCopyWith<DeletedKnown> get copyWith => _$DeletedKnownCopyWithImpl<DeletedKnown>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeletedKnown&&const DeepCollectionEquality().equals(other.rows, rows));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(rows));
}

@override
String toString() {
    return 'Deleted.known(rows: $rows)';
}


}

/// @nodoc
abstract mixin class $DeletedKnownCopyWith<$Res> implements $DeletedCopyWith<$Res> {
  factory $DeletedKnownCopyWith(DeletedKnown value, $Res Function(DeletedKnown) _then) = _$DeletedKnownCopyWithImpl;
@useResult
$Res call({
 IList<DeletedRow> rows
});




}
/// @nodoc
class _$DeletedKnownCopyWithImpl<$Res>
    implements $DeletedKnownCopyWith<$Res> {
  _$DeletedKnownCopyWithImpl(this._self, this._then);

  final DeletedKnown _self;
  final $Res Function(DeletedKnown) _then;

/// Create a copy of Deleted
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rows = null,}) {
  return _then(DeletedKnown(
null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as IList<DeletedRow>,
  ));
}


}

/// @nodoc


class DeletedUnknown implements Deleted {
  const DeletedUnknown(this.reason);
  

 final  String reason;

/// Create a copy of Deleted
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeletedUnknownCopyWith<DeletedUnknown> get copyWith => _$DeletedUnknownCopyWithImpl<DeletedUnknown>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeletedUnknown&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Deleted.unknown(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $DeletedUnknownCopyWith<$Res> implements $DeletedCopyWith<$Res> {
  factory $DeletedUnknownCopyWith(DeletedUnknown value, $Res Function(DeletedUnknown) _then) = _$DeletedUnknownCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$DeletedUnknownCopyWithImpl<$Res>
    implements $DeletedUnknownCopyWith<$Res> {
  _$DeletedUnknownCopyWithImpl(this._self, this._then);

  final DeletedUnknown _self;
  final $Res Function(DeletedUnknown) _then;

/// Create a copy of Deleted
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(DeletedUnknown(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
