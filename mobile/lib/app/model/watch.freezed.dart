// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'watch.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Watch {

 DateTime? get left; Duration? get away; bool get unfocusedIsAway;
/// Create a copy of Watch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchCopyWith<Watch> get copyWith => _$WatchCopyWithImpl<Watch>(this as Watch, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Watch;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Watch&&(identical(other.left, _this.left) || other.left == _this.left)&&(identical(other.away, _this.away) || other.away == _this.away)&&(identical(other.unfocusedIsAway, _this.unfocusedIsAway) || other.unfocusedIsAway == _this.unfocusedIsAway));
}


@override
int get hashCode {
  final _this = this as Watch;
  return Object.hash(runtimeType,_this.left,_this.away,_this.unfocusedIsAway);
}

@override
String toString() {
  final _this = this as Watch;
  return 'Watch(left: ${_this.left}, away: ${_this.away}, unfocusedIsAway: ${_this.unfocusedIsAway})';
}


}

/// @nodoc
abstract mixin class $WatchCopyWith<$Res>  {
  factory $WatchCopyWith(Watch value, $Res Function(Watch) _then) = _$WatchCopyWithImpl;
@useResult
$Res call({
 DateTime? left, Duration? away, bool unfocusedIsAway
});




}
/// @nodoc
class _$WatchCopyWithImpl<$Res>
    implements $WatchCopyWith<$Res> {
  _$WatchCopyWithImpl(this._self, this._then);

  final Watch _self;
  final $Res Function(Watch) _then;

/// Create a copy of Watch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? left = freezed,Object? away = freezed,Object? unfocusedIsAway = null,}) {
  return _then(Watch(
left: freezed == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as DateTime?,away: freezed == away ? _self.away : away // ignore: cast_nullable_to_non_nullable
as Duration?,unfocusedIsAway: null == unfocusedIsAway ? _self.unfocusedIsAway : unfocusedIsAway // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Watch].
extension WatchPatterns on Watch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Watch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Watch() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Watch value)  $default,){
final _that = this;
switch (_that) {
case _Watch():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Watch value)?  $default,){
final _that = this;
switch (_that) {
case _Watch() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime? left,  Duration? away,  bool unfocusedIsAway)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Watch() when $default != null:
return $default(_that.left,_that.away,_that.unfocusedIsAway);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime? left,  Duration? away,  bool unfocusedIsAway)  $default,) {final _that = this;
switch (_that) {
case _Watch():
return $default(_that.left,_that.away,_that.unfocusedIsAway);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime? left,  Duration? away,  bool unfocusedIsAway)?  $default,) {final _that = this;
switch (_that) {
case _Watch() when $default != null:
return $default(_that.left,_that.away,_that.unfocusedIsAway);case _:
  return null;

}
}

}

/// @nodoc


class _Watch extends Watch {
  const _Watch({this.left, this.away, this.unfocusedIsAway = true}): super._();
  

@override final  DateTime? left;
@override final  Duration? away;
@override@JsonKey() final  bool unfocusedIsAway;

/// Create a copy of Watch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WatchCopyWith<_Watch> get copyWith => __$WatchCopyWithImpl<_Watch>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Watch&&(identical(other.left, left) || other.left == left)&&(identical(other.away, away) || other.away == away)&&(identical(other.unfocusedIsAway, unfocusedIsAway) || other.unfocusedIsAway == unfocusedIsAway));
}


@override
int get hashCode {
    return Object.hash(runtimeType,left,away,unfocusedIsAway);
}

@override
String toString() {
    return 'Watch(left: $left, away: $away, unfocusedIsAway: $unfocusedIsAway)';
}


}

/// @nodoc
abstract mixin class _$WatchCopyWith<$Res> implements $WatchCopyWith<$Res> {
  factory _$WatchCopyWith(_Watch value, $Res Function(_Watch) _then) = __$WatchCopyWithImpl;
@override @useResult
$Res call({
 DateTime? left, Duration? away, bool unfocusedIsAway
});




}
/// @nodoc
class __$WatchCopyWithImpl<$Res>
    implements _$WatchCopyWith<$Res> {
  __$WatchCopyWithImpl(this._self, this._then);

  final _Watch _self;
  final $Res Function(_Watch) _then;

/// Create a copy of Watch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? left = freezed,Object? away = freezed,Object? unfocusedIsAway = null,}) {
  return _then(_Watch(
left: freezed == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as DateTime?,away: freezed == away ? _self.away : away // ignore: cast_nullable_to_non_nullable
as Duration?,unfocusedIsAway: null == unfocusedIsAway ? _self.unfocusedIsAway : unfocusedIsAway // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
