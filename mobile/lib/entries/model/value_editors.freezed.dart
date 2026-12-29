// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'value_editors.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ValueEditors {

 IMap<int, ValueEditor> get editors;
/// Create a copy of ValueEditors
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ValueEditorsCopyWith<ValueEditors> get copyWith => _$ValueEditorsCopyWithImpl<ValueEditors>(this as ValueEditors, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ValueEditors;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValueEditors&&(identical(other.editors, _this.editors) || other.editors == _this.editors));
}


@override
int get hashCode {
  final _this = this as ValueEditors;
  return Object.hash(runtimeType,_this.editors);
}

@override
String toString() {
  final _this = this as ValueEditors;
  return 'ValueEditors(editors: ${_this.editors})';
}


}

/// @nodoc
abstract mixin class $ValueEditorsCopyWith<$Res>  {
  factory $ValueEditorsCopyWith(ValueEditors value, $Res Function(ValueEditors) _then) = _$ValueEditorsCopyWithImpl;
@useResult
$Res call({
 IMap<int, ValueEditor> editors
});




}
/// @nodoc
class _$ValueEditorsCopyWithImpl<$Res>
    implements $ValueEditorsCopyWith<$Res> {
  _$ValueEditorsCopyWithImpl(this._self, this._then);

  final ValueEditors _self;
  final $Res Function(ValueEditors) _then;

/// Create a copy of ValueEditors
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? editors = null,}) {
  return _then(ValueEditors(
editors: null == editors ? _self.editors : editors // ignore: cast_nullable_to_non_nullable
as IMap<int, ValueEditor>,
  ));
}

}


/// Adds pattern-matching-related methods to [ValueEditors].
extension ValueEditorsPatterns on ValueEditors {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ValueEditors value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ValueEditors() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ValueEditors value)  $default,){
final _that = this;
switch (_that) {
case _ValueEditors():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ValueEditors value)?  $default,){
final _that = this;
switch (_that) {
case _ValueEditors() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IMap<int, ValueEditor> editors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ValueEditors() when $default != null:
return $default(_that.editors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IMap<int, ValueEditor> editors)  $default,) {final _that = this;
switch (_that) {
case _ValueEditors():
return $default(_that.editors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IMap<int, ValueEditor> editors)?  $default,) {final _that = this;
switch (_that) {
case _ValueEditors() when $default != null:
return $default(_that.editors);case _:
  return null;

}
}

}

/// @nodoc


class _ValueEditors extends ValueEditors {
  const _ValueEditors({this.editors = const IMapConst<int, ValueEditor>({})}): super._();
  

@override@JsonKey() final  IMap<int, ValueEditor> editors;

/// Create a copy of ValueEditors
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ValueEditorsCopyWith<_ValueEditors> get copyWith => __$ValueEditorsCopyWithImpl<_ValueEditors>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ValueEditors&&(identical(other.editors, editors) || other.editors == editors));
}


@override
int get hashCode {
    return Object.hash(runtimeType,editors);
}

@override
String toString() {
    return 'ValueEditors(editors: $editors)';
}


}

/// @nodoc
abstract mixin class _$ValueEditorsCopyWith<$Res> implements $ValueEditorsCopyWith<$Res> {
  factory _$ValueEditorsCopyWith(_ValueEditors value, $Res Function(_ValueEditors) _then) = __$ValueEditorsCopyWithImpl;
@override @useResult
$Res call({
 IMap<int, ValueEditor> editors
});




}
/// @nodoc
class __$ValueEditorsCopyWithImpl<$Res>
    implements _$ValueEditorsCopyWith<$Res> {
  __$ValueEditorsCopyWithImpl(this._self, this._then);

  final _ValueEditors _self;
  final $Res Function(_ValueEditors) _then;

/// Create a copy of ValueEditors
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? editors = null,}) {
  return _then(_ValueEditors(
editors: null == editors ? _self.editors : editors // ignore: cast_nullable_to_non_nullable
as IMap<int, ValueEditor>,
  ));
}


}

// dart format on
