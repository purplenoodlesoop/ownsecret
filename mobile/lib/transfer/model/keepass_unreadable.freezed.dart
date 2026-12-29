// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'keepass_unreadable.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KeepassUnreadable {

 String get reason;
/// Create a copy of KeepassUnreadable
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeepassUnreadableCopyWith<KeepassUnreadable> get copyWith => _$KeepassUnreadableCopyWithImpl<KeepassUnreadable>(this as KeepassUnreadable, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KeepassUnreadable;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KeepassUnreadable&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}


@override
int get hashCode {
  final _this = this as KeepassUnreadable;
  return Object.hash(runtimeType,_this.reason);
}

@override
String toString() {
  final _this = this as KeepassUnreadable;
  return 'KeepassUnreadable(reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $KeepassUnreadableCopyWith<$Res>  {
  factory $KeepassUnreadableCopyWith(KeepassUnreadable value, $Res Function(KeepassUnreadable) _then) = _$KeepassUnreadableCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$KeepassUnreadableCopyWithImpl<$Res>
    implements $KeepassUnreadableCopyWith<$Res> {
  _$KeepassUnreadableCopyWithImpl(this._self, this._then);

  final KeepassUnreadable _self;
  final $Res Function(KeepassUnreadable) _then;

/// Create a copy of KeepassUnreadable
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = null,}) {
  return _then(KeepassUnreadable(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [KeepassUnreadable].
extension KeepassUnreadablePatterns on KeepassUnreadable {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KeepassUnreadable value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KeepassUnreadable() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KeepassUnreadable value)  $default,){
final _that = this;
switch (_that) {
case _KeepassUnreadable():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KeepassUnreadable value)?  $default,){
final _that = this;
switch (_that) {
case _KeepassUnreadable() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KeepassUnreadable() when $default != null:
return $default(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String reason)  $default,) {final _that = this;
switch (_that) {
case _KeepassUnreadable():
return $default(_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String reason)?  $default,) {final _that = this;
switch (_that) {
case _KeepassUnreadable() when $default != null:
return $default(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _KeepassUnreadable implements KeepassUnreadable {
  const _KeepassUnreadable(this.reason);
  

@override final  String reason;

/// Create a copy of KeepassUnreadable
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KeepassUnreadableCopyWith<_KeepassUnreadable> get copyWith => __$KeepassUnreadableCopyWithImpl<_KeepassUnreadable>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KeepassUnreadable&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'KeepassUnreadable(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$KeepassUnreadableCopyWith<$Res> implements $KeepassUnreadableCopyWith<$Res> {
  factory _$KeepassUnreadableCopyWith(_KeepassUnreadable value, $Res Function(_KeepassUnreadable) _then) = __$KeepassUnreadableCopyWithImpl;
@override @useResult
$Res call({
 String reason
});




}
/// @nodoc
class __$KeepassUnreadableCopyWithImpl<$Res>
    implements _$KeepassUnreadableCopyWith<$Res> {
  __$KeepassUnreadableCopyWithImpl(this._self, this._then);

  final _KeepassUnreadable _self;
  final $Res Function(_KeepassUnreadable) _then;

/// Create a copy of KeepassUnreadable
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(_KeepassUnreadable(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
