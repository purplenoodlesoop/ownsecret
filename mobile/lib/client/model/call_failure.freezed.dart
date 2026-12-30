// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CallFailure {

 String get reason;
/// Create a copy of CallFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallFailureCopyWith<CallFailure> get copyWith => _$CallFailureCopyWithImpl<CallFailure>(this as CallFailure, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CallFailure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CallFailure&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}


@override
int get hashCode {
  final _this = this as CallFailure;
  return Object.hash(runtimeType,_this.reason);
}

@override
String toString() {
  final _this = this as CallFailure;
  return 'CallFailure(reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $CallFailureCopyWith<$Res>  {
  factory $CallFailureCopyWith(CallFailure value, $Res Function(CallFailure) _then) = _$CallFailureCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$CallFailureCopyWithImpl<$Res>
    implements $CallFailureCopyWith<$Res> {
  _$CallFailureCopyWithImpl(this._self, this._then);

  final CallFailure _self;
  final $Res Function(CallFailure) _then;

/// Create a copy of CallFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = null,}) {
  return _then(_self.copyWith(
reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CallFailure].
extension CallFailurePatterns on CallFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CallUnreachable value)?  unreachable,TResult Function( CallRefused value)?  refused,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CallUnreachable() when unreachable != null:
return unreachable(_that);case CallRefused() when refused != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CallUnreachable value)  unreachable,required TResult Function( CallRefused value)  refused,}){
final _that = this;
switch (_that) {
case CallUnreachable():
return unreachable(_that);case CallRefused():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CallUnreachable value)?  unreachable,TResult? Function( CallRefused value)?  refused,}){
final _that = this;
switch (_that) {
case CallUnreachable() when unreachable != null:
return unreachable(_that);case CallRefused() when refused != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String reason)?  unreachable,TResult Function( String reason,  bool isLasting)?  refused,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CallUnreachable() when unreachable != null:
return unreachable(_that.reason);case CallRefused() when refused != null:
return refused(_that.reason,_that.isLasting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String reason)  unreachable,required TResult Function( String reason,  bool isLasting)  refused,}) {final _that = this;
switch (_that) {
case CallUnreachable():
return unreachable(_that.reason);case CallRefused():
return refused(_that.reason,_that.isLasting);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String reason)?  unreachable,TResult? Function( String reason,  bool isLasting)?  refused,}) {final _that = this;
switch (_that) {
case CallUnreachable() when unreachable != null:
return unreachable(_that.reason);case CallRefused() when refused != null:
return refused(_that.reason,_that.isLasting);case _:
  return null;

}
}

}

/// @nodoc


class CallUnreachable implements CallFailure {
  const CallUnreachable(this.reason);
  

@override final  String reason;

/// Create a copy of CallFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallUnreachableCopyWith<CallUnreachable> get copyWith => _$CallUnreachableCopyWithImpl<CallUnreachable>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CallUnreachable&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'CallFailure.unreachable(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $CallUnreachableCopyWith<$Res> implements $CallFailureCopyWith<$Res> {
  factory $CallUnreachableCopyWith(CallUnreachable value, $Res Function(CallUnreachable) _then) = _$CallUnreachableCopyWithImpl;
@override @useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$CallUnreachableCopyWithImpl<$Res>
    implements $CallUnreachableCopyWith<$Res> {
  _$CallUnreachableCopyWithImpl(this._self, this._then);

  final CallUnreachable _self;
  final $Res Function(CallUnreachable) _then;

/// Create a copy of CallFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(CallUnreachable(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CallRefused implements CallFailure {
  const CallRefused(this.reason, {this.isLasting = false});
  

@override final  String reason;
@JsonKey() final  bool isLasting;

/// Create a copy of CallFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CallRefusedCopyWith<CallRefused> get copyWith => _$CallRefusedCopyWithImpl<CallRefused>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CallRefused&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.isLasting, isLasting) || other.isLasting == isLasting));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason,isLasting);
}

@override
String toString() {
    return 'CallFailure.refused(reason: $reason, isLasting: $isLasting)';
}


}

/// @nodoc
abstract mixin class $CallRefusedCopyWith<$Res> implements $CallFailureCopyWith<$Res> {
  factory $CallRefusedCopyWith(CallRefused value, $Res Function(CallRefused) _then) = _$CallRefusedCopyWithImpl;
@override @useResult
$Res call({
 String reason, bool isLasting
});




}
/// @nodoc
class _$CallRefusedCopyWithImpl<$Res>
    implements $CallRefusedCopyWith<$Res> {
  _$CallRefusedCopyWithImpl(this._self, this._then);

  final CallRefused _self;
  final $Res Function(CallRefused) _then;

/// Create a copy of CallFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = null,Object? isLasting = null,}) {
  return _then(CallRefused(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,isLasting: null == isLasting ? _self.isLasting : isLasting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
