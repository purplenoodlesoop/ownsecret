// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'holding.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Holding {

 EntryKey get entryKey; ISet<String> get holders;
/// Create a copy of Holding
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HoldingCopyWith<Holding> get copyWith => _$HoldingCopyWithImpl<Holding>(this as Holding, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Holding;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Holding&&(identical(other.entryKey, _this.entryKey) || other.entryKey == _this.entryKey)&&const DeepCollectionEquality().equals(other.holders, _this.holders));
}


@override
int get hashCode {
  final _this = this as Holding;
  return Object.hash(runtimeType,_this.entryKey,const DeepCollectionEquality().hash(_this.holders));
}

@override
String toString() {
  final _this = this as Holding;
  return 'Holding(entryKey: ${_this.entryKey}, holders: ${_this.holders})';
}


}

/// @nodoc
abstract mixin class $HoldingCopyWith<$Res>  {
  factory $HoldingCopyWith(Holding value, $Res Function(Holding) _then) = _$HoldingCopyWithImpl;
@useResult
$Res call({
 EntryKey entryKey, ISet<String> holders
});


$EntryKeyCopyWith<$Res> get entryKey;

}
/// @nodoc
class _$HoldingCopyWithImpl<$Res>
    implements $HoldingCopyWith<$Res> {
  _$HoldingCopyWithImpl(this._self, this._then);

  final Holding _self;
  final $Res Function(Holding) _then;

/// Create a copy of Holding
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entryKey = null,Object? holders = null,}) {
  return _then(Holding(
entryKey: null == entryKey ? _self.entryKey : entryKey // ignore: cast_nullable_to_non_nullable
as EntryKey,holders: null == holders ? _self.holders : holders // ignore: cast_nullable_to_non_nullable
as ISet<String>,
  ));
}
/// Create a copy of Holding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryKeyCopyWith<$Res> get entryKey {
  
  return $EntryKeyCopyWith<$Res>(_self.entryKey, (value) {
    return _then(_self.copyWith(entryKey: value));
  });
}
}


/// Adds pattern-matching-related methods to [Holding].
extension HoldingPatterns on Holding {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Holding value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Holding() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Holding value)  $default,){
final _that = this;
switch (_that) {
case _Holding():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Holding value)?  $default,){
final _that = this;
switch (_that) {
case _Holding() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EntryKey entryKey,  ISet<String> holders)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Holding() when $default != null:
return $default(_that.entryKey,_that.holders);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EntryKey entryKey,  ISet<String> holders)  $default,) {final _that = this;
switch (_that) {
case _Holding():
return $default(_that.entryKey,_that.holders);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EntryKey entryKey,  ISet<String> holders)?  $default,) {final _that = this;
switch (_that) {
case _Holding() when $default != null:
return $default(_that.entryKey,_that.holders);case _:
  return null;

}
}

}

/// @nodoc


class _Holding extends Holding {
  const _Holding({required this.entryKey, required this.holders}): super._();
  

@override final  EntryKey entryKey;
@override final  ISet<String> holders;

/// Create a copy of Holding
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HoldingCopyWith<_Holding> get copyWith => __$HoldingCopyWithImpl<_Holding>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Holding&&(identical(other.entryKey, entryKey) || other.entryKey == entryKey)&&const DeepCollectionEquality().equals(other.holders, holders));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entryKey,const DeepCollectionEquality().hash(holders));
}

@override
String toString() {
    return 'Holding(entryKey: $entryKey, holders: $holders)';
}


}

/// @nodoc
abstract mixin class _$HoldingCopyWith<$Res> implements $HoldingCopyWith<$Res> {
  factory _$HoldingCopyWith(_Holding value, $Res Function(_Holding) _then) = __$HoldingCopyWithImpl;
@override @useResult
$Res call({
 EntryKey entryKey, ISet<String> holders
});


@override $EntryKeyCopyWith<$Res> get entryKey;

}
/// @nodoc
class __$HoldingCopyWithImpl<$Res>
    implements _$HoldingCopyWith<$Res> {
  __$HoldingCopyWithImpl(this._self, this._then);

  final _Holding _self;
  final $Res Function(_Holding) _then;

/// Create a copy of Holding
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entryKey = null,Object? holders = null,}) {
  return _then(_Holding(
entryKey: null == entryKey ? _self.entryKey : entryKey // ignore: cast_nullable_to_non_nullable
as EntryKey,holders: null == holders ? _self.holders : holders // ignore: cast_nullable_to_non_nullable
as ISet<String>,
  ));
}

/// Create a copy of Holding
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryKeyCopyWith<$Res> get entryKey {
  
  return $EntryKeyCopyWith<$Res>(_self.entryKey, (value) {
    return _then(_self.copyWith(entryKey: value));
  });
}
}

// dart format on
