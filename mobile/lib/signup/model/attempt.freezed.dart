// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attempt.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Attempt {

 NewAccount get wanted; Duration get wait;
/// Create a copy of Attempt
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttemptCopyWith<Attempt> get copyWith => _$AttemptCopyWithImpl<Attempt>(this as Attempt, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Attempt;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Attempt&&(identical(other.wanted, _this.wanted) || other.wanted == _this.wanted)&&(identical(other.wait, _this.wait) || other.wait == _this.wait));
}


@override
int get hashCode {
  final _this = this as Attempt;
  return Object.hash(runtimeType,_this.wanted,_this.wait);
}

@override
String toString() {
  final _this = this as Attempt;
  return 'Attempt(wanted: ${_this.wanted}, wait: ${_this.wait})';
}


}

/// @nodoc
abstract mixin class $AttemptCopyWith<$Res>  {
  factory $AttemptCopyWith(Attempt value, $Res Function(Attempt) _then) = _$AttemptCopyWithImpl;
@useResult
$Res call({
 NewAccount wanted, Duration wait
});


$NewAccountCopyWith<$Res> get wanted;

}
/// @nodoc
class _$AttemptCopyWithImpl<$Res>
    implements $AttemptCopyWith<$Res> {
  _$AttemptCopyWithImpl(this._self, this._then);

  final Attempt _self;
  final $Res Function(Attempt) _then;

/// Create a copy of Attempt
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? wanted = null,Object? wait = null,}) {
  return _then(Attempt(
null == wanted ? _self.wanted : wanted // ignore: cast_nullable_to_non_nullable
as NewAccount,wait: null == wait ? _self.wait : wait // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}
/// Create a copy of Attempt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewAccountCopyWith<$Res> get wanted {
  
  return $NewAccountCopyWith<$Res>(_self.wanted, (value) {
    return _then(_self.copyWith(wanted: value));
  });
}
}


/// Adds pattern-matching-related methods to [Attempt].
extension AttemptPatterns on Attempt {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Attempt value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Attempt() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Attempt value)  $default,){
final _that = this;
switch (_that) {
case _Attempt():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Attempt value)?  $default,){
final _that = this;
switch (_that) {
case _Attempt() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NewAccount wanted,  Duration wait)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Attempt() when $default != null:
return $default(_that.wanted,_that.wait);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NewAccount wanted,  Duration wait)  $default,) {final _that = this;
switch (_that) {
case _Attempt():
return $default(_that.wanted,_that.wait);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NewAccount wanted,  Duration wait)?  $default,) {final _that = this;
switch (_that) {
case _Attempt() when $default != null:
return $default(_that.wanted,_that.wait);case _:
  return null;

}
}

}

/// @nodoc


class _Attempt extends Attempt {
  const _Attempt(this.wanted, {this.wait = Attempt.firstWait}): super._();
  

@override final  NewAccount wanted;
@override@JsonKey() final  Duration wait;

/// Create a copy of Attempt
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttemptCopyWith<_Attempt> get copyWith => __$AttemptCopyWithImpl<_Attempt>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Attempt&&(identical(other.wanted, wanted) || other.wanted == wanted)&&(identical(other.wait, wait) || other.wait == wait));
}


@override
int get hashCode {
    return Object.hash(runtimeType,wanted,wait);
}

@override
String toString() {
    return 'Attempt(wanted: $wanted, wait: $wait)';
}


}

/// @nodoc
abstract mixin class _$AttemptCopyWith<$Res> implements $AttemptCopyWith<$Res> {
  factory _$AttemptCopyWith(_Attempt value, $Res Function(_Attempt) _then) = __$AttemptCopyWithImpl;
@override @useResult
$Res call({
 NewAccount wanted, Duration wait
});


@override $NewAccountCopyWith<$Res> get wanted;

}
/// @nodoc
class __$AttemptCopyWithImpl<$Res>
    implements _$AttemptCopyWith<$Res> {
  __$AttemptCopyWithImpl(this._self, this._then);

  final _Attempt _self;
  final $Res Function(_Attempt) _then;

/// Create a copy of Attempt
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? wanted = null,Object? wait = null,}) {
  return _then(_Attempt(
null == wanted ? _self.wanted : wanted // ignore: cast_nullable_to_non_nullable
as NewAccount,wait: null == wait ? _self.wait : wait // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

/// Create a copy of Attempt
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewAccountCopyWith<$Res> get wanted {
  
  return $NewAccountCopyWith<$Res>(_self.wanted, (value) {
    return _then(_self.copyWith(wanted: value));
  });
}
}

// dart format on
