// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entrance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Entrance {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Entrance);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Entrance()';
}


}

/// @nodoc
class $EntranceCopyWith<$Res>  {
$EntranceCopyWith(Entrance _, $Res Function(Entrance) __);
}


/// Adds pattern-matching-related methods to [Entrance].
extension EntrancePatterns on Entrance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EntranceSigningIn value)?  signingIn,TResult Function( EntranceSigningUp value)?  signingUp,TResult Function( EntranceJoining value)?  joining,TResult Function( EntranceRecovering value)?  recovering,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EntranceSigningIn() when signingIn != null:
return signingIn(_that);case EntranceSigningUp() when signingUp != null:
return signingUp(_that);case EntranceJoining() when joining != null:
return joining(_that);case EntranceRecovering() when recovering != null:
return recovering(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EntranceSigningIn value)  signingIn,required TResult Function( EntranceSigningUp value)  signingUp,required TResult Function( EntranceJoining value)  joining,required TResult Function( EntranceRecovering value)  recovering,}){
final _that = this;
switch (_that) {
case EntranceSigningIn():
return signingIn(_that);case EntranceSigningUp():
return signingUp(_that);case EntranceJoining():
return joining(_that);case EntranceRecovering():
return recovering(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EntranceSigningIn value)?  signingIn,TResult? Function( EntranceSigningUp value)?  signingUp,TResult? Function( EntranceJoining value)?  joining,TResult? Function( EntranceRecovering value)?  recovering,}){
final _that = this;
switch (_that) {
case EntranceSigningIn() when signingIn != null:
return signingIn(_that);case EntranceSigningUp() when signingUp != null:
return signingUp(_that);case EntranceJoining() when joining != null:
return joining(_that);case EntranceRecovering() when recovering != null:
return recovering(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  signingIn,TResult Function()?  signingUp,TResult Function()?  joining,TResult Function()?  recovering,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EntranceSigningIn() when signingIn != null:
return signingIn();case EntranceSigningUp() when signingUp != null:
return signingUp();case EntranceJoining() when joining != null:
return joining();case EntranceRecovering() when recovering != null:
return recovering();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  signingIn,required TResult Function()  signingUp,required TResult Function()  joining,required TResult Function()  recovering,}) {final _that = this;
switch (_that) {
case EntranceSigningIn():
return signingIn();case EntranceSigningUp():
return signingUp();case EntranceJoining():
return joining();case EntranceRecovering():
return recovering();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  signingIn,TResult? Function()?  signingUp,TResult? Function()?  joining,TResult? Function()?  recovering,}) {final _that = this;
switch (_that) {
case EntranceSigningIn() when signingIn != null:
return signingIn();case EntranceSigningUp() when signingUp != null:
return signingUp();case EntranceJoining() when joining != null:
return joining();case EntranceRecovering() when recovering != null:
return recovering();case _:
  return null;

}
}

}

/// @nodoc


class EntranceSigningIn implements Entrance {
  const EntranceSigningIn();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EntranceSigningIn);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Entrance.signingIn()';
}


}




/// @nodoc


class EntranceSigningUp implements Entrance {
  const EntranceSigningUp();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EntranceSigningUp);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Entrance.signingUp()';
}


}




/// @nodoc


class EntranceJoining implements Entrance {
  const EntranceJoining();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EntranceJoining);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Entrance.joining()';
}


}




/// @nodoc


class EntranceRecovering implements Entrance {
  const EntranceRecovering();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EntranceRecovering);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Entrance.recovering()';
}


}




// dart format on
