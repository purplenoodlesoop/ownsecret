// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reach.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Reach {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Reach);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Reach()';
}


}

/// @nodoc
class $ReachCopyWith<$Res>  {
$ReachCopyWith(Reach _, $Res Function(Reach) __);
}


/// Adds pattern-matching-related methods to [Reach].
extension ReachPatterns on Reach {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ReachUntried value)?  untried,TResult Function( ReachReachable value)?  reachable,TResult Function( ReachUnreachable value)?  unreachable,TResult Function( ReachUnrecognised value)?  unrecognised,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ReachUntried() when untried != null:
return untried(_that);case ReachReachable() when reachable != null:
return reachable(_that);case ReachUnreachable() when unreachable != null:
return unreachable(_that);case ReachUnrecognised() when unrecognised != null:
return unrecognised(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ReachUntried value)  untried,required TResult Function( ReachReachable value)  reachable,required TResult Function( ReachUnreachable value)  unreachable,required TResult Function( ReachUnrecognised value)  unrecognised,}){
final _that = this;
switch (_that) {
case ReachUntried():
return untried(_that);case ReachReachable():
return reachable(_that);case ReachUnreachable():
return unreachable(_that);case ReachUnrecognised():
return unrecognised(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ReachUntried value)?  untried,TResult? Function( ReachReachable value)?  reachable,TResult? Function( ReachUnreachable value)?  unreachable,TResult? Function( ReachUnrecognised value)?  unrecognised,}){
final _that = this;
switch (_that) {
case ReachUntried() when untried != null:
return untried(_that);case ReachReachable() when reachable != null:
return reachable(_that);case ReachUnreachable() when unreachable != null:
return unreachable(_that);case ReachUnrecognised() when unrecognised != null:
return unrecognised(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  untried,TResult Function()?  reachable,TResult Function( String reason)?  unreachable,TResult Function( String reason)?  unrecognised,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ReachUntried() when untried != null:
return untried();case ReachReachable() when reachable != null:
return reachable();case ReachUnreachable() when unreachable != null:
return unreachable(_that.reason);case ReachUnrecognised() when unrecognised != null:
return unrecognised(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  untried,required TResult Function()  reachable,required TResult Function( String reason)  unreachable,required TResult Function( String reason)  unrecognised,}) {final _that = this;
switch (_that) {
case ReachUntried():
return untried();case ReachReachable():
return reachable();case ReachUnreachable():
return unreachable(_that.reason);case ReachUnrecognised():
return unrecognised(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  untried,TResult? Function()?  reachable,TResult? Function( String reason)?  unreachable,TResult? Function( String reason)?  unrecognised,}) {final _that = this;
switch (_that) {
case ReachUntried() when untried != null:
return untried();case ReachReachable() when reachable != null:
return reachable();case ReachUnreachable() when unreachable != null:
return unreachable(_that.reason);case ReachUnrecognised() when unrecognised != null:
return unrecognised(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class ReachUntried extends Reach {
  const ReachUntried(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReachUntried);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Reach.untried()';
}


}




/// @nodoc


class ReachReachable extends Reach {
  const ReachReachable(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReachReachable);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Reach.reachable()';
}


}




/// @nodoc


class ReachUnreachable extends Reach {
  const ReachUnreachable(this.reason): super._();
  

 final  String reason;

/// Create a copy of Reach
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReachUnreachableCopyWith<ReachUnreachable> get copyWith => _$ReachUnreachableCopyWithImpl<ReachUnreachable>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReachUnreachable&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Reach.unreachable(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $ReachUnreachableCopyWith<$Res> implements $ReachCopyWith<$Res> {
  factory $ReachUnreachableCopyWith(ReachUnreachable value, $Res Function(ReachUnreachable) _then) = _$ReachUnreachableCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$ReachUnreachableCopyWithImpl<$Res>
    implements $ReachUnreachableCopyWith<$Res> {
  _$ReachUnreachableCopyWithImpl(this._self, this._then);

  final ReachUnreachable _self;
  final $Res Function(ReachUnreachable) _then;

/// Create a copy of Reach
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(ReachUnreachable(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ReachUnrecognised extends Reach {
  const ReachUnrecognised(this.reason): super._();
  

 final  String reason;

/// Create a copy of Reach
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReachUnrecognisedCopyWith<ReachUnrecognised> get copyWith => _$ReachUnrecognisedCopyWithImpl<ReachUnrecognised>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReachUnrecognised&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Reach.unrecognised(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $ReachUnrecognisedCopyWith<$Res> implements $ReachCopyWith<$Res> {
  factory $ReachUnrecognisedCopyWith(ReachUnrecognised value, $Res Function(ReachUnrecognised) _then) = _$ReachUnrecognisedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$ReachUnrecognisedCopyWithImpl<$Res>
    implements $ReachUnrecognisedCopyWith<$Res> {
  _$ReachUnrecognisedCopyWithImpl(this._self, this._then);

  final ReachUnrecognised _self;
  final $Res Function(ReachUnrecognised) _then;

/// Create a copy of Reach
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(ReachUnrecognised(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$AccountChanges {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountChanges);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountChanges()';
}


}

/// @nodoc
class $AccountChangesCopyWith<$Res>  {
$AccountChangesCopyWith(AccountChanges _, $Res Function(AccountChanges) __);
}


/// Adds pattern-matching-related methods to [AccountChanges].
extension AccountChangesPatterns on AccountChanges {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ChangesAllowed value)?  allowed,TResult Function( ChangesBlocked value)?  blocked,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ChangesAllowed() when allowed != null:
return allowed(_that);case ChangesBlocked() when blocked != null:
return blocked(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ChangesAllowed value)  allowed,required TResult Function( ChangesBlocked value)  blocked,}){
final _that = this;
switch (_that) {
case ChangesAllowed():
return allowed(_that);case ChangesBlocked():
return blocked(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ChangesAllowed value)?  allowed,TResult? Function( ChangesBlocked value)?  blocked,}){
final _that = this;
switch (_that) {
case ChangesAllowed() when allowed != null:
return allowed(_that);case ChangesBlocked() when blocked != null:
return blocked(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  allowed,TResult Function( String reason)?  blocked,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ChangesAllowed() when allowed != null:
return allowed();case ChangesBlocked() when blocked != null:
return blocked(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  allowed,required TResult Function( String reason)  blocked,}) {final _that = this;
switch (_that) {
case ChangesAllowed():
return allowed();case ChangesBlocked():
return blocked(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  allowed,TResult? Function( String reason)?  blocked,}) {final _that = this;
switch (_that) {
case ChangesAllowed() when allowed != null:
return allowed();case ChangesBlocked() when blocked != null:
return blocked(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class ChangesAllowed implements AccountChanges {
  const ChangesAllowed();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesAllowed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AccountChanges.allowed()';
}


}




/// @nodoc


class ChangesBlocked implements AccountChanges {
  const ChangesBlocked(this.reason);
  

 final  String reason;

/// Create a copy of AccountChanges
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChangesBlockedCopyWith<ChangesBlocked> get copyWith => _$ChangesBlockedCopyWithImpl<ChangesBlocked>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChangesBlocked&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'AccountChanges.blocked(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $ChangesBlockedCopyWith<$Res> implements $AccountChangesCopyWith<$Res> {
  factory $ChangesBlockedCopyWith(ChangesBlocked value, $Res Function(ChangesBlocked) _then) = _$ChangesBlockedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$ChangesBlockedCopyWithImpl<$Res>
    implements $ChangesBlockedCopyWith<$Res> {
  _$ChangesBlockedCopyWithImpl(this._self, this._then);

  final ChangesBlocked _self;
  final $Res Function(ChangesBlocked) _then;

/// Create a copy of AccountChanges
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(ChangesBlocked(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
