// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_place.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImagePlace {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImagePlace);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ImagePlace()';
}


}

/// @nodoc
class $ImagePlaceCopyWith<$Res>  {
$ImagePlaceCopyWith(ImagePlace _, $Res Function(ImagePlace) __);
}


/// Adds pattern-matching-related methods to [ImagePlace].
extension ImagePlacePatterns on ImagePlace {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ImageAdded value)?  added,TResult Function( ImageReplacing value)?  replacing,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ImageAdded() when added != null:
return added(_that);case ImageReplacing() when replacing != null:
return replacing(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ImageAdded value)  added,required TResult Function( ImageReplacing value)  replacing,}){
final _that = this;
switch (_that) {
case ImageAdded():
return added(_that);case ImageReplacing():
return replacing(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ImageAdded value)?  added,TResult? Function( ImageReplacing value)?  replacing,}){
final _that = this;
switch (_that) {
case ImageAdded() when added != null:
return added(_that);case ImageReplacing() when replacing != null:
return replacing(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  added,TResult Function( int field)?  replacing,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ImageAdded() when added != null:
return added();case ImageReplacing() when replacing != null:
return replacing(_that.field);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  added,required TResult Function( int field)  replacing,}) {final _that = this;
switch (_that) {
case ImageAdded():
return added();case ImageReplacing():
return replacing(_that.field);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  added,TResult? Function( int field)?  replacing,}) {final _that = this;
switch (_that) {
case ImageAdded() when added != null:
return added();case ImageReplacing() when replacing != null:
return replacing(_that.field);case _:
  return null;

}
}

}

/// @nodoc


class ImageAdded implements ImagePlace {
  const ImageAdded();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageAdded);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ImagePlace.added()';
}


}




/// @nodoc


class ImageReplacing implements ImagePlace {
  const ImageReplacing(this.field);
  

 final  int field;

/// Create a copy of ImagePlace
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageReplacingCopyWith<ImageReplacing> get copyWith => _$ImageReplacingCopyWithImpl<ImageReplacing>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageReplacing&&(identical(other.field, field) || other.field == field));
}


@override
int get hashCode {
    return Object.hash(runtimeType,field);
}

@override
String toString() {
    return 'ImagePlace.replacing(field: $field)';
}


}

/// @nodoc
abstract mixin class $ImageReplacingCopyWith<$Res> implements $ImagePlaceCopyWith<$Res> {
  factory $ImageReplacingCopyWith(ImageReplacing value, $Res Function(ImageReplacing) _then) = _$ImageReplacingCopyWithImpl;
@useResult
$Res call({
 int field
});




}
/// @nodoc
class _$ImageReplacingCopyWithImpl<$Res>
    implements $ImageReplacingCopyWith<$Res> {
  _$ImageReplacingCopyWithImpl(this._self, this._then);

  final ImageReplacing _self;
  final $Res Function(ImageReplacing) _then;

/// Create a copy of ImagePlace
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field = null,}) {
  return _then(ImageReplacing(
null == field ? _self.field : field // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
