// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'image_taking.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ImageTaking {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageTaking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ImageTaking()';
}


}

/// @nodoc
class $ImageTakingCopyWith<$Res>  {
$ImageTakingCopyWith(ImageTaking _, $Res Function(ImageTaking) __);
}


/// Adds pattern-matching-related methods to [ImageTaking].
extension ImageTakingPatterns on ImageTaking {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ImageIdle value)?  idle,TResult Function( ImageRefused value)?  refused,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ImageIdle() when idle != null:
return idle(_that);case ImageRefused() when refused != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ImageIdle value)  idle,required TResult Function( ImageRefused value)  refused,}){
final _that = this;
switch (_that) {
case ImageIdle():
return idle(_that);case ImageRefused():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ImageIdle value)?  idle,TResult? Function( ImageRefused value)?  refused,}){
final _that = this;
switch (_that) {
case ImageIdle() when idle != null:
return idle(_that);case ImageRefused() when refused != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function( String reason)?  refused,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ImageIdle() when idle != null:
return idle();case ImageRefused() when refused != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function( String reason)  refused,}) {final _that = this;
switch (_that) {
case ImageIdle():
return idle();case ImageRefused():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function( String reason)?  refused,}) {final _that = this;
switch (_that) {
case ImageIdle() when idle != null:
return idle();case ImageRefused() when refused != null:
return refused(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class ImageIdle implements ImageTaking {
  const ImageIdle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ImageTaking.idle()';
}


}




/// @nodoc


class ImageRefused implements ImageTaking {
  const ImageRefused(this.reason);
  

 final  String reason;

/// Create a copy of ImageTaking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageRefusedCopyWith<ImageRefused> get copyWith => _$ImageRefusedCopyWithImpl<ImageRefused>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageRefused&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'ImageTaking.refused(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $ImageRefusedCopyWith<$Res> implements $ImageTakingCopyWith<$Res> {
  factory $ImageRefusedCopyWith(ImageRefused value, $Res Function(ImageRefused) _then) = _$ImageRefusedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$ImageRefusedCopyWithImpl<$Res>
    implements $ImageRefusedCopyWith<$Res> {
  _$ImageRefusedCopyWithImpl(this._self, this._then);

  final ImageRefused _self;
  final $Res Function(ImageRefused) _then;

/// Create a copy of ImageTaking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(ImageRefused(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
