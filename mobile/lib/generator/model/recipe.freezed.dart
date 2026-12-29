// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Recipe {

 int get length; bool get symbols; bool get numbers; bool get uppercase;
/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeCopyWith<Recipe> get copyWith => _$RecipeCopyWithImpl<Recipe>(this as Recipe, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Recipe;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Recipe&&(identical(other.length, _this.length) || other.length == _this.length)&&(identical(other.symbols, _this.symbols) || other.symbols == _this.symbols)&&(identical(other.numbers, _this.numbers) || other.numbers == _this.numbers)&&(identical(other.uppercase, _this.uppercase) || other.uppercase == _this.uppercase));
}


@override
int get hashCode {
  final _this = this as Recipe;
  return Object.hash(runtimeType,_this.length,_this.symbols,_this.numbers,_this.uppercase);
}

@override
String toString() {
  final _this = this as Recipe;
  return 'Recipe(length: ${_this.length}, symbols: ${_this.symbols}, numbers: ${_this.numbers}, uppercase: ${_this.uppercase})';
}


}

/// @nodoc
abstract mixin class $RecipeCopyWith<$Res>  {
  factory $RecipeCopyWith(Recipe value, $Res Function(Recipe) _then) = _$RecipeCopyWithImpl;
@useResult
$Res call({
 int length, bool symbols, bool numbers, bool uppercase
});




}
/// @nodoc
class _$RecipeCopyWithImpl<$Res>
    implements $RecipeCopyWith<$Res> {
  _$RecipeCopyWithImpl(this._self, this._then);

  final Recipe _self;
  final $Res Function(Recipe) _then;

/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? length = null,Object? symbols = null,Object? numbers = null,Object? uppercase = null,}) {
  return _then(Recipe(
length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as int,symbols: null == symbols ? _self.symbols : symbols // ignore: cast_nullable_to_non_nullable
as bool,numbers: null == numbers ? _self.numbers : numbers // ignore: cast_nullable_to_non_nullable
as bool,uppercase: null == uppercase ? _self.uppercase : uppercase // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Recipe].
extension RecipePatterns on Recipe {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Recipe value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Recipe() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Recipe value)  $default,){
final _that = this;
switch (_that) {
case _Recipe():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Recipe value)?  $default,){
final _that = this;
switch (_that) {
case _Recipe() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int length,  bool symbols,  bool numbers,  bool uppercase)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Recipe() when $default != null:
return $default(_that.length,_that.symbols,_that.numbers,_that.uppercase);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int length,  bool symbols,  bool numbers,  bool uppercase)  $default,) {final _that = this;
switch (_that) {
case _Recipe():
return $default(_that.length,_that.symbols,_that.numbers,_that.uppercase);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int length,  bool symbols,  bool numbers,  bool uppercase)?  $default,) {final _that = this;
switch (_that) {
case _Recipe() when $default != null:
return $default(_that.length,_that.symbols,_that.numbers,_that.uppercase);case _:
  return null;

}
}

}

/// @nodoc


class _Recipe extends Recipe {
  const _Recipe({this.length = Recipe.openingLength, this.symbols = true, this.numbers = true, this.uppercase = true}): super._();
  

@override@JsonKey() final  int length;
@override@JsonKey() final  bool symbols;
@override@JsonKey() final  bool numbers;
@override@JsonKey() final  bool uppercase;

/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeCopyWith<_Recipe> get copyWith => __$RecipeCopyWithImpl<_Recipe>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Recipe&&(identical(other.length, length) || other.length == length)&&(identical(other.symbols, symbols) || other.symbols == symbols)&&(identical(other.numbers, numbers) || other.numbers == numbers)&&(identical(other.uppercase, uppercase) || other.uppercase == uppercase));
}


@override
int get hashCode {
    return Object.hash(runtimeType,length,symbols,numbers,uppercase);
}

@override
String toString() {
    return 'Recipe(length: $length, symbols: $symbols, numbers: $numbers, uppercase: $uppercase)';
}


}

/// @nodoc
abstract mixin class _$RecipeCopyWith<$Res> implements $RecipeCopyWith<$Res> {
  factory _$RecipeCopyWith(_Recipe value, $Res Function(_Recipe) _then) = __$RecipeCopyWithImpl;
@override @useResult
$Res call({
 int length, bool symbols, bool numbers, bool uppercase
});




}
/// @nodoc
class __$RecipeCopyWithImpl<$Res>
    implements _$RecipeCopyWith<$Res> {
  __$RecipeCopyWithImpl(this._self, this._then);

  final _Recipe _self;
  final $Res Function(_Recipe) _then;

/// Create a copy of Recipe
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? length = null,Object? symbols = null,Object? numbers = null,Object? uppercase = null,}) {
  return _then(_Recipe(
length: null == length ? _self.length : length // ignore: cast_nullable_to_non_nullable
as int,symbols: null == symbols ? _self.symbols : symbols // ignore: cast_nullable_to_non_nullable
as bool,numbers: null == numbers ? _self.numbers : numbers // ignore: cast_nullable_to_non_nullable
as bool,uppercase: null == uppercase ? _self.uppercase : uppercase // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
