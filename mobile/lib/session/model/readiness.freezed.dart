// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'readiness.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Readiness {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Readiness);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Readiness()';
}


}

/// @nodoc
class $ReadinessCopyWith<$Res>  {
$ReadinessCopyWith(Readiness _, $Res Function(Readiness) __);
}


/// Adds pattern-matching-related methods to [Readiness].
extension ReadinessPatterns on Readiness {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReadinessReady value)?  ready,TResult Function( ReadinessRefused value)?  refused,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReadinessReady() when ready != null:
return ready(_that);case ReadinessRefused() when refused != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReadinessReady value)  ready,required TResult Function( ReadinessRefused value)  refused,}){
final _that = this;
switch (_that) {
case ReadinessReady():
return ready(_that);case ReadinessRefused():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReadinessReady value)?  ready,TResult? Function( ReadinessRefused value)?  refused,}){
final _that = this;
switch (_that) {
case ReadinessReady() when ready != null:
return ready(_that);case ReadinessRefused() when refused != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  ready,TResult Function( String reason)?  refused,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReadinessReady() when ready != null:
return ready();case ReadinessRefused() when refused != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  ready,required TResult Function( String reason)  refused,}) {final _that = this;
switch (_that) {
case ReadinessReady():
return ready();case ReadinessRefused():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  ready,TResult? Function( String reason)?  refused,}) {final _that = this;
switch (_that) {
case ReadinessReady() when ready != null:
return ready();case ReadinessRefused() when refused != null:
return refused(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class ReadinessReady implements Readiness {
  const ReadinessReady();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadinessReady);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Readiness.ready()';
}


}




/// @nodoc


class ReadinessRefused implements Readiness {
  const ReadinessRefused(this.reason);
  

 final  String reason;

/// Create a copy of Readiness
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadinessRefusedCopyWith<ReadinessRefused> get copyWith => _$ReadinessRefusedCopyWithImpl<ReadinessRefused>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadinessRefused&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Readiness.refused(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $ReadinessRefusedCopyWith<$Res> implements $ReadinessCopyWith<$Res> {
  factory $ReadinessRefusedCopyWith(ReadinessRefused value, $Res Function(ReadinessRefused) _then) = _$ReadinessRefusedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$ReadinessRefusedCopyWithImpl<$Res>
    implements $ReadinessRefusedCopyWith<$Res> {
  _$ReadinessRefusedCopyWithImpl(this._self, this._then);

  final ReadinessRefused _self;
  final $Res Function(ReadinessRefused) _then;

/// Create a copy of Readiness
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(ReadinessRefused(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
