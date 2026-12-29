// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'passkeys.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Enrolment {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Enrolment);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Enrolment()';
}


}

/// @nodoc
class $EnrolmentCopyWith<$Res>  {
$EnrolmentCopyWith(Enrolment _, $Res Function(Enrolment) __);
}


/// Adds pattern-matching-related methods to [Enrolment].
extension EnrolmentPatterns on Enrolment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EnrolmentMade value)?  made,TResult Function( EnrolmentRefused value)?  refused,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EnrolmentMade() when made != null:
return made(_that);case EnrolmentRefused() when refused != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EnrolmentMade value)  made,required TResult Function( EnrolmentRefused value)  refused,}){
final _that = this;
switch (_that) {
case EnrolmentMade():
return made(_that);case EnrolmentRefused():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EnrolmentMade value)?  made,TResult? Function( EnrolmentRefused value)?  refused,}){
final _that = this;
switch (_that) {
case EnrolmentMade() when made != null:
return made(_that);case EnrolmentRefused() when refused != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Bytes credential,  Bytes secret)?  made,TResult Function( PasskeyRefusal refusal)?  refused,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EnrolmentMade() when made != null:
return made(_that.credential,_that.secret);case EnrolmentRefused() when refused != null:
return refused(_that.refusal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Bytes credential,  Bytes secret)  made,required TResult Function( PasskeyRefusal refusal)  refused,}) {final _that = this;
switch (_that) {
case EnrolmentMade():
return made(_that.credential,_that.secret);case EnrolmentRefused():
return refused(_that.refusal);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Bytes credential,  Bytes secret)?  made,TResult? Function( PasskeyRefusal refusal)?  refused,}) {final _that = this;
switch (_that) {
case EnrolmentMade() when made != null:
return made(_that.credential,_that.secret);case EnrolmentRefused() when refused != null:
return refused(_that.refusal);case _:
  return null;

}
}

}

/// @nodoc


class EnrolmentMade implements Enrolment {
  const EnrolmentMade({required this.credential, required this.secret});
  

 final  Bytes credential;
 final  Bytes secret;

/// Create a copy of Enrolment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnrolmentMadeCopyWith<EnrolmentMade> get copyWith => _$EnrolmentMadeCopyWithImpl<EnrolmentMade>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnrolmentMade&&(identical(other.credential, credential) || other.credential == credential)&&(identical(other.secret, secret) || other.secret == secret));
}


@override
int get hashCode {
    return Object.hash(runtimeType,credential,secret);
}

@override
String toString() {
    return 'Enrolment.made(credential: $credential, secret: $secret)';
}


}

/// @nodoc
abstract mixin class $EnrolmentMadeCopyWith<$Res> implements $EnrolmentCopyWith<$Res> {
  factory $EnrolmentMadeCopyWith(EnrolmentMade value, $Res Function(EnrolmentMade) _then) = _$EnrolmentMadeCopyWithImpl;
@useResult
$Res call({
 Bytes credential, Bytes secret
});




}
/// @nodoc
class _$EnrolmentMadeCopyWithImpl<$Res>
    implements $EnrolmentMadeCopyWith<$Res> {
  _$EnrolmentMadeCopyWithImpl(this._self, this._then);

  final EnrolmentMade _self;
  final $Res Function(EnrolmentMade) _then;

/// Create a copy of Enrolment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? credential = null,Object? secret = null,}) {
  return _then(EnrolmentMade(
credential: null == credential ? _self.credential : credential // ignore: cast_nullable_to_non_nullable
as Bytes,secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}


}

/// @nodoc


class EnrolmentRefused implements Enrolment {
  const EnrolmentRefused(this.refusal);
  

 final  PasskeyRefusal refusal;

/// Create a copy of Enrolment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnrolmentRefusedCopyWith<EnrolmentRefused> get copyWith => _$EnrolmentRefusedCopyWithImpl<EnrolmentRefused>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnrolmentRefused&&(identical(other.refusal, refusal) || other.refusal == refusal));
}


@override
int get hashCode {
    return Object.hash(runtimeType,refusal);
}

@override
String toString() {
    return 'Enrolment.refused(refusal: $refusal)';
}


}

/// @nodoc
abstract mixin class $EnrolmentRefusedCopyWith<$Res> implements $EnrolmentCopyWith<$Res> {
  factory $EnrolmentRefusedCopyWith(EnrolmentRefused value, $Res Function(EnrolmentRefused) _then) = _$EnrolmentRefusedCopyWithImpl;
@useResult
$Res call({
 PasskeyRefusal refusal
});




}
/// @nodoc
class _$EnrolmentRefusedCopyWithImpl<$Res>
    implements $EnrolmentRefusedCopyWith<$Res> {
  _$EnrolmentRefusedCopyWithImpl(this._self, this._then);

  final EnrolmentRefused _self;
  final $Res Function(EnrolmentRefused) _then;

/// Create a copy of Enrolment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? refusal = null,}) {
  return _then(EnrolmentRefused(
null == refusal ? _self.refusal : refusal // ignore: cast_nullable_to_non_nullable
as PasskeyRefusal,
  ));
}


}

// dart format on
