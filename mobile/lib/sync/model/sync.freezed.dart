// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sync.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Sync {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Sync);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Sync()';
}


}

/// @nodoc
class $SyncCopyWith<$Res>  {
$SyncCopyWith(Sync _, $Res Function(Sync) __);
}


/// Adds pattern-matching-related methods to [Sync].
extension SyncPatterns on Sync {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SyncIdle value)?  idle,TResult Function( SyncLive value)?  live,TResult Function( SyncLost value)?  lost,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SyncIdle() when idle != null:
return idle(_that);case SyncLive() when live != null:
return live(_that);case SyncLost() when lost != null:
return lost(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SyncIdle value)  idle,required TResult Function( SyncLive value)  live,required TResult Function( SyncLost value)  lost,}){
final _that = this;
switch (_that) {
case SyncIdle():
return idle(_that);case SyncLive():
return live(_that);case SyncLost():
return lost(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SyncIdle value)?  idle,TResult? Function( SyncLive value)?  live,TResult? Function( SyncLost value)?  lost,}){
final _that = this;
switch (_that) {
case SyncIdle() when idle != null:
return idle(_that);case SyncLive() when live != null:
return live(_that);case SyncLost() when lost != null:
return lost(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  live,TResult Function( String reason)?  lost,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SyncIdle() when idle != null:
return idle();case SyncLive() when live != null:
return live();case SyncLost() when lost != null:
return lost(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  live,required TResult Function( String reason)  lost,}) {final _that = this;
switch (_that) {
case SyncIdle():
return idle();case SyncLive():
return live();case SyncLost():
return lost(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  live,TResult? Function( String reason)?  lost,}) {final _that = this;
switch (_that) {
case SyncIdle() when idle != null:
return idle();case SyncLive() when live != null:
return live();case SyncLost() when lost != null:
return lost(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class SyncIdle implements Sync {
  const SyncIdle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Sync.idle()';
}


}




/// @nodoc


class SyncLive implements Sync {
  const SyncLive();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncLive);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Sync.live()';
}


}




/// @nodoc


class SyncLost implements Sync {
  const SyncLost(this.reason);
  

 final  String reason;

/// Create a copy of Sync
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SyncLostCopyWith<SyncLost> get copyWith => _$SyncLostCopyWithImpl<SyncLost>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SyncLost&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Sync.lost(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $SyncLostCopyWith<$Res> implements $SyncCopyWith<$Res> {
  factory $SyncLostCopyWith(SyncLost value, $Res Function(SyncLost) _then) = _$SyncLostCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$SyncLostCopyWithImpl<$Res>
    implements $SyncLostCopyWith<$Res> {
  _$SyncLostCopyWithImpl(this._self, this._then);

  final SyncLost _self;
  final $Res Function(SyncLost) _then;

/// Create a copy of Sync
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(SyncLost(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
