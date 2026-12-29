// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Reading {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Reading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Reading()';
}


}

/// @nodoc
class $ReadingCopyWith<$Res>  {
$ReadingCopyWith(Reading _, $Res Function(Reading) __);
}


/// Adds pattern-matching-related methods to [Reading].
extension ReadingPatterns on Reading {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReadingOpened value)?  opened,TResult Function( ReadingRefused value)?  refused,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReadingOpened() when opened != null:
return opened(_that);case ReadingRefused() when refused != null:
return refused(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReadingOpened value)  opened,required TResult Function( ReadingRefused value)  refused,}){
final _that = this;
switch (_that) {
case ReadingOpened():
return opened(_that);case ReadingRefused():
return refused(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReadingOpened value)?  opened,TResult? Function( ReadingRefused value)?  refused,}){
final _that = this;
switch (_that) {
case ReadingOpened() when opened != null:
return opened(_that);case ReadingRefused() when refused != null:
return refused(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( IList<Imported> entries)?  opened,TResult Function( String reason)?  refused,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReadingOpened() when opened != null:
return opened(_that.entries);case ReadingRefused() when refused != null:
return refused(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( IList<Imported> entries)  opened,required TResult Function( String reason)  refused,}) {final _that = this;
switch (_that) {
case ReadingOpened():
return opened(_that.entries);case ReadingRefused():
return refused(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( IList<Imported> entries)?  opened,TResult? Function( String reason)?  refused,}) {final _that = this;
switch (_that) {
case ReadingOpened() when opened != null:
return opened(_that.entries);case ReadingRefused() when refused != null:
return refused(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class ReadingOpened implements Reading {
  const ReadingOpened(this.entries);
  

 final  IList<Imported> entries;

/// Create a copy of Reading
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingOpenedCopyWith<ReadingOpened> get copyWith => _$ReadingOpenedCopyWithImpl<ReadingOpened>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingOpened&&const DeepCollectionEquality().equals(other.entries, entries));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(entries));
}

@override
String toString() {
    return 'Reading.opened(entries: $entries)';
}


}

/// @nodoc
abstract mixin class $ReadingOpenedCopyWith<$Res> implements $ReadingCopyWith<$Res> {
  factory $ReadingOpenedCopyWith(ReadingOpened value, $Res Function(ReadingOpened) _then) = _$ReadingOpenedCopyWithImpl;
@useResult
$Res call({
 IList<Imported> entries
});




}
/// @nodoc
class _$ReadingOpenedCopyWithImpl<$Res>
    implements $ReadingOpenedCopyWith<$Res> {
  _$ReadingOpenedCopyWithImpl(this._self, this._then);

  final ReadingOpened _self;
  final $Res Function(ReadingOpened) _then;

/// Create a copy of Reading
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entries = null,}) {
  return _then(ReadingOpened(
null == entries ? _self.entries : entries // ignore: cast_nullable_to_non_nullable
as IList<Imported>,
  ));
}


}

/// @nodoc


class ReadingRefused implements Reading {
  const ReadingRefused(this.reason);
  

 final  String reason;

/// Create a copy of Reading
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingRefusedCopyWith<ReadingRefused> get copyWith => _$ReadingRefusedCopyWithImpl<ReadingRefused>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingRefused&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Reading.refused(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $ReadingRefusedCopyWith<$Res> implements $ReadingCopyWith<$Res> {
  factory $ReadingRefusedCopyWith(ReadingRefused value, $Res Function(ReadingRefused) _then) = _$ReadingRefusedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$ReadingRefusedCopyWithImpl<$Res>
    implements $ReadingRefusedCopyWith<$Res> {
  _$ReadingRefusedCopyWithImpl(this._self, this._then);

  final ReadingRefused _self;
  final $Res Function(ReadingRefused) _then;

/// Create a copy of Reading
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(ReadingRefused(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
