// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exchanging.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Exchanging {

 ISet<String> get done; String? get failure;
/// Create a copy of Exchanging
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExchangingCopyWith<Exchanging> get copyWith => _$ExchangingCopyWithImpl<Exchanging>(this as Exchanging, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Exchanging;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Exchanging&&const DeepCollectionEquality().equals(other.done, _this.done)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as Exchanging;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.done),_this.failure);
}

@override
String toString() {
  final _this = this as Exchanging;
  return 'Exchanging(done: ${_this.done}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $ExchangingCopyWith<$Res>  {
  factory $ExchangingCopyWith(Exchanging value, $Res Function(Exchanging) _then) = _$ExchangingCopyWithImpl;
@useResult
$Res call({
 ISet<String> done, String? failure
});




}
/// @nodoc
class _$ExchangingCopyWithImpl<$Res>
    implements $ExchangingCopyWith<$Res> {
  _$ExchangingCopyWithImpl(this._self, this._then);

  final Exchanging _self;
  final $Res Function(Exchanging) _then;

/// Create a copy of Exchanging
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? done = null,Object? failure = freezed,}) {
  return _then(Exchanging(
done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as ISet<String>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Exchanging].
extension ExchangingPatterns on Exchanging {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Exchanging value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Exchanging() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Exchanging value)  $default,){
final _that = this;
switch (_that) {
case _Exchanging():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Exchanging value)?  $default,){
final _that = this;
switch (_that) {
case _Exchanging() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ISet<String> done,  String? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Exchanging() when $default != null:
return $default(_that.done,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ISet<String> done,  String? failure)  $default,) {final _that = this;
switch (_that) {
case _Exchanging():
return $default(_that.done,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ISet<String> done,  String? failure)?  $default,) {final _that = this;
switch (_that) {
case _Exchanging() when $default != null:
return $default(_that.done,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _Exchanging extends Exchanging {
  const _Exchanging({this.done = const ISetConst<String>({}), this.failure}): super._();
  

@override@JsonKey() final  ISet<String> done;
@override final  String? failure;

/// Create a copy of Exchanging
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExchangingCopyWith<_Exchanging> get copyWith => __$ExchangingCopyWithImpl<_Exchanging>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Exchanging&&const DeepCollectionEquality().equals(other.done, done)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(done),failure);
}

@override
String toString() {
    return 'Exchanging(done: $done, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$ExchangingCopyWith<$Res> implements $ExchangingCopyWith<$Res> {
  factory _$ExchangingCopyWith(_Exchanging value, $Res Function(_Exchanging) _then) = __$ExchangingCopyWithImpl;
@override @useResult
$Res call({
 ISet<String> done, String? failure
});




}
/// @nodoc
class __$ExchangingCopyWithImpl<$Res>
    implements _$ExchangingCopyWith<$Res> {
  __$ExchangingCopyWithImpl(this._self, this._then);

  final _Exchanging _self;
  final $Res Function(_Exchanging) _then;

/// Create a copy of Exchanging
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? done = null,Object? failure = freezed,}) {
  return _then(_Exchanging(
done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as ISet<String>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
