// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leaving.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Leaving {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Leaving);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Leaving()';
}


}

/// @nodoc
class $LeavingCopyWith<$Res>  {
$LeavingCopyWith(Leaving _, $Res Function(Leaving) __);
}


/// Adds pattern-matching-related methods to [Leaving].
extension LeavingPatterns on Leaving {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LeavingHere value)?  here,TResult Function( LeavingGoing value)?  going,TResult Function( LeavingFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LeavingHere() when here != null:
return here(_that);case LeavingGoing() when going != null:
return going(_that);case LeavingFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LeavingHere value)  here,required TResult Function( LeavingGoing value)  going,required TResult Function( LeavingFailed value)  failed,}){
final _that = this;
switch (_that) {
case LeavingHere():
return here(_that);case LeavingGoing():
return going(_that);case LeavingFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LeavingHere value)?  here,TResult? Function( LeavingGoing value)?  going,TResult? Function( LeavingFailed value)?  failed,}){
final _that = this;
switch (_that) {
case LeavingHere() when here != null:
return here(_that);case LeavingGoing() when going != null:
return going(_that);case LeavingFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  here,TResult Function()?  going,TResult Function( String reason)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LeavingHere() when here != null:
return here();case LeavingGoing() when going != null:
return going();case LeavingFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  here,required TResult Function()  going,required TResult Function( String reason)  failed,}) {final _that = this;
switch (_that) {
case LeavingHere():
return here();case LeavingGoing():
return going();case LeavingFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  here,TResult? Function()?  going,TResult? Function( String reason)?  failed,}) {final _that = this;
switch (_that) {
case LeavingHere() when here != null:
return here();case LeavingGoing() when going != null:
return going();case LeavingFailed() when failed != null:
return failed(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class LeavingHere implements Leaving {
  const LeavingHere();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeavingHere);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Leaving.here()';
}


}




/// @nodoc


class LeavingGoing implements Leaving {
  const LeavingGoing();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeavingGoing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Leaving.going()';
}


}




/// @nodoc


class LeavingFailed implements Leaving {
  const LeavingFailed(this.reason);
  

 final  String reason;

/// Create a copy of Leaving
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeavingFailedCopyWith<LeavingFailed> get copyWith => _$LeavingFailedCopyWithImpl<LeavingFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LeavingFailed&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Leaving.failed(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $LeavingFailedCopyWith<$Res> implements $LeavingCopyWith<$Res> {
  factory $LeavingFailedCopyWith(LeavingFailed value, $Res Function(LeavingFailed) _then) = _$LeavingFailedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$LeavingFailedCopyWithImpl<$Res>
    implements $LeavingFailedCopyWith<$Res> {
  _$LeavingFailedCopyWithImpl(this._self, this._then);

  final LeavingFailed _self;
  final $Res Function(LeavingFailed) _then;

/// Create a copy of Leaving
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(LeavingFailed(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
