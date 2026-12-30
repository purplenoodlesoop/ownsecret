// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'giving.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Giving {

 IList<int> get places; IList<String> get words; String get typed; int? get changed; String? get said; Clipping get clipping;
/// Create a copy of Giving
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GivingCopyWith<Giving> get copyWith => _$GivingCopyWithImpl<Giving>(this as Giving, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Giving;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Giving&&const DeepCollectionEquality().equals(other.places, _this.places)&&const DeepCollectionEquality().equals(other.words, _this.words)&&(identical(other.typed, _this.typed) || other.typed == _this.typed)&&(identical(other.changed, _this.changed) || other.changed == _this.changed)&&(identical(other.said, _this.said) || other.said == _this.said)&&(identical(other.clipping, _this.clipping) || other.clipping == _this.clipping));
}


@override
int get hashCode {
  final _this = this as Giving;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.places),const DeepCollectionEquality().hash(_this.words),_this.typed,_this.changed,_this.said,_this.clipping);
}



}

/// @nodoc
abstract mixin class $GivingCopyWith<$Res>  {
  factory $GivingCopyWith(Giving value, $Res Function(Giving) _then) = _$GivingCopyWithImpl;
@useResult
$Res call({
 IList<int> places, IList<String> words, String typed, int? changed, String? said, Clipping clipping
});




}
/// @nodoc
class _$GivingCopyWithImpl<$Res>
    implements $GivingCopyWith<$Res> {
  _$GivingCopyWithImpl(this._self, this._then);

  final Giving _self;
  final $Res Function(Giving) _then;

/// Create a copy of Giving
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? places = null,Object? words = null,Object? typed = null,Object? changed = freezed,Object? said = freezed,Object? clipping = null,}) {
  return _then(Giving(
places: null == places ? _self.places : places // ignore: cast_nullable_to_non_nullable
as IList<int>,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as IList<String>,typed: null == typed ? _self.typed : typed // ignore: cast_nullable_to_non_nullable
as String,changed: freezed == changed ? _self.changed : changed // ignore: cast_nullable_to_non_nullable
as int?,said: freezed == said ? _self.said : said // ignore: cast_nullable_to_non_nullable
as String?,clipping: null == clipping ? _self.clipping : clipping // ignore: cast_nullable_to_non_nullable
as Clipping,
  ));
}

}


/// Adds pattern-matching-related methods to [Giving].
extension GivingPatterns on Giving {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Giving value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Giving() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Giving value)  $default,){
final _that = this;
switch (_that) {
case _Giving():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Giving value)?  $default,){
final _that = this;
switch (_that) {
case _Giving() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IList<int> places,  IList<String> words,  String typed,  int? changed,  String? said,  Clipping clipping)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Giving() when $default != null:
return $default(_that.places,_that.words,_that.typed,_that.changed,_that.said,_that.clipping);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IList<int> places,  IList<String> words,  String typed,  int? changed,  String? said,  Clipping clipping)  $default,) {final _that = this;
switch (_that) {
case _Giving():
return $default(_that.places,_that.words,_that.typed,_that.changed,_that.said,_that.clipping);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IList<int> places,  IList<String> words,  String typed,  int? changed,  String? said,  Clipping clipping)?  $default,) {final _that = this;
switch (_that) {
case _Giving() when $default != null:
return $default(_that.places,_that.words,_that.typed,_that.changed,_that.said,_that.clipping);case _:
  return null;

}
}

}

/// @nodoc


class _Giving extends Giving {
  const _Giving({required this.places, this.words = const IListConst([]), this.typed = "", this.changed, this.said, this.clipping = Clipping.none}): super._();
  

@override final  IList<int> places;
@override@JsonKey() final  IList<String> words;
@override@JsonKey() final  String typed;
@override final  int? changed;
@override final  String? said;
@override@JsonKey() final  Clipping clipping;

/// Create a copy of Giving
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GivingCopyWith<_Giving> get copyWith => __$GivingCopyWithImpl<_Giving>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Giving&&const DeepCollectionEquality().equals(other.places, places)&&const DeepCollectionEquality().equals(other.words, words)&&(identical(other.typed, typed) || other.typed == typed)&&(identical(other.changed, changed) || other.changed == changed)&&(identical(other.said, said) || other.said == said)&&(identical(other.clipping, clipping) || other.clipping == clipping));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(places),const DeepCollectionEquality().hash(words),typed,changed,said,clipping);
}



}

/// @nodoc
abstract mixin class _$GivingCopyWith<$Res> implements $GivingCopyWith<$Res> {
  factory _$GivingCopyWith(_Giving value, $Res Function(_Giving) _then) = __$GivingCopyWithImpl;
@override @useResult
$Res call({
 IList<int> places, IList<String> words, String typed, int? changed, String? said, Clipping clipping
});




}
/// @nodoc
class __$GivingCopyWithImpl<$Res>
    implements _$GivingCopyWith<$Res> {
  __$GivingCopyWithImpl(this._self, this._then);

  final _Giving _self;
  final $Res Function(_Giving) _then;

/// Create a copy of Giving
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? places = null,Object? words = null,Object? typed = null,Object? changed = freezed,Object? said = freezed,Object? clipping = null,}) {
  return _then(_Giving(
places: null == places ? _self.places : places // ignore: cast_nullable_to_non_nullable
as IList<int>,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as IList<String>,typed: null == typed ? _self.typed : typed // ignore: cast_nullable_to_non_nullable
as String,changed: freezed == changed ? _self.changed : changed // ignore: cast_nullable_to_non_nullable
as int?,said: freezed == said ? _self.said : said // ignore: cast_nullable_to_non_nullable
as String?,clipping: null == clipping ? _self.clipping : clipping // ignore: cast_nullable_to_non_nullable
as Clipping,
  ));
}


}

// dart format on
