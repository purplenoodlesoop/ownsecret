// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'filling.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Filling {

 FillerState get state; int get waiting; IList<Pick> get picks; IList<Login>? get kept; String? get trouble;
/// Create a copy of Filling
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FillingCopyWith<Filling> get copyWith => _$FillingCopyWithImpl<Filling>(this as Filling, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Filling;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Filling&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.waiting, _this.waiting) || other.waiting == _this.waiting)&&const DeepCollectionEquality().equals(other.picks, _this.picks)&&const DeepCollectionEquality().equals(other.kept, _this.kept)&&(identical(other.trouble, _this.trouble) || other.trouble == _this.trouble));
}


@override
int get hashCode {
  final _this = this as Filling;
  return Object.hash(runtimeType,_this.state,_this.waiting,const DeepCollectionEquality().hash(_this.picks),const DeepCollectionEquality().hash(_this.kept),_this.trouble);
}

@override
String toString() {
  final _this = this as Filling;
  return 'Filling(state: ${_this.state}, waiting: ${_this.waiting}, picks: ${_this.picks}, kept: ${_this.kept}, trouble: ${_this.trouble})';
}


}

/// @nodoc
abstract mixin class $FillingCopyWith<$Res>  {
  factory $FillingCopyWith(Filling value, $Res Function(Filling) _then) = _$FillingCopyWithImpl;
@useResult
$Res call({
 FillerState state, int waiting, IList<Pick> picks, IList<Login>? kept, String? trouble
});




}
/// @nodoc
class _$FillingCopyWithImpl<$Res>
    implements $FillingCopyWith<$Res> {
  _$FillingCopyWithImpl(this._self, this._then);

  final Filling _self;
  final $Res Function(Filling) _then;

/// Create a copy of Filling
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? waiting = null,Object? picks = null,Object? kept = freezed,Object? trouble = freezed,}) {
  return _then(Filling(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as FillerState,waiting: null == waiting ? _self.waiting : waiting // ignore: cast_nullable_to_non_nullable
as int,picks: null == picks ? _self.picks : picks // ignore: cast_nullable_to_non_nullable
as IList<Pick>,kept: freezed == kept ? _self.kept : kept // ignore: cast_nullable_to_non_nullable
as IList<Login>?,trouble: freezed == trouble ? _self.trouble : trouble // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Filling].
extension FillingPatterns on Filling {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Filling value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Filling() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Filling value)  $default,){
final _that = this;
switch (_that) {
case _Filling():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Filling value)?  $default,){
final _that = this;
switch (_that) {
case _Filling() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FillerState state,  int waiting,  IList<Pick> picks,  IList<Login>? kept,  String? trouble)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Filling() when $default != null:
return $default(_that.state,_that.waiting,_that.picks,_that.kept,_that.trouble);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FillerState state,  int waiting,  IList<Pick> picks,  IList<Login>? kept,  String? trouble)  $default,) {final _that = this;
switch (_that) {
case _Filling():
return $default(_that.state,_that.waiting,_that.picks,_that.kept,_that.trouble);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FillerState state,  int waiting,  IList<Pick> picks,  IList<Login>? kept,  String? trouble)?  $default,) {final _that = this;
switch (_that) {
case _Filling() when $default != null:
return $default(_that.state,_that.waiting,_that.picks,_that.kept,_that.trouble);case _:
  return null;

}
}

}

/// @nodoc


class _Filling extends Filling {
  const _Filling({this.state = FillerState.unavailable, this.waiting = 0, this.picks = const IListConst<Pick>([]), this.kept, this.trouble}): super._();
  

@override@JsonKey() final  FillerState state;
@override@JsonKey() final  int waiting;
@override@JsonKey() final  IList<Pick> picks;
@override final  IList<Login>? kept;
@override final  String? trouble;

/// Create a copy of Filling
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FillingCopyWith<_Filling> get copyWith => __$FillingCopyWithImpl<_Filling>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Filling&&(identical(other.state, state) || other.state == state)&&(identical(other.waiting, waiting) || other.waiting == waiting)&&const DeepCollectionEquality().equals(other.picks, picks)&&const DeepCollectionEquality().equals(other.kept, kept)&&(identical(other.trouble, trouble) || other.trouble == trouble));
}


@override
int get hashCode {
    return Object.hash(runtimeType,state,waiting,const DeepCollectionEquality().hash(picks),const DeepCollectionEquality().hash(kept),trouble);
}

@override
String toString() {
    return 'Filling(state: $state, waiting: $waiting, picks: $picks, kept: $kept, trouble: $trouble)';
}


}

/// @nodoc
abstract mixin class _$FillingCopyWith<$Res> implements $FillingCopyWith<$Res> {
  factory _$FillingCopyWith(_Filling value, $Res Function(_Filling) _then) = __$FillingCopyWithImpl;
@override @useResult
$Res call({
 FillerState state, int waiting, IList<Pick> picks, IList<Login>? kept, String? trouble
});




}
/// @nodoc
class __$FillingCopyWithImpl<$Res>
    implements _$FillingCopyWith<$Res> {
  __$FillingCopyWithImpl(this._self, this._then);

  final _Filling _self;
  final $Res Function(_Filling) _then;

/// Create a copy of Filling
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? waiting = null,Object? picks = null,Object? kept = freezed,Object? trouble = freezed,}) {
  return _then(_Filling(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as FillerState,waiting: null == waiting ? _self.waiting : waiting // ignore: cast_nullable_to_non_nullable
as int,picks: null == picks ? _self.picks : picks // ignore: cast_nullable_to_non_nullable
as IList<Pick>,kept: freezed == kept ? _self.kept : kept // ignore: cast_nullable_to_non_nullable
as IList<Login>?,trouble: freezed == trouble ? _self.trouble : trouble // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$Arrivals {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Arrivals);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Arrivals()';
}


}

/// @nodoc
class $ArrivalsCopyWith<$Res>  {
$ArrivalsCopyWith(Arrivals _, $Res Function(Arrivals) __);
}


/// Adds pattern-matching-related methods to [Arrivals].
extension ArrivalsPatterns on Arrivals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ArrivalsSealed value)?  sealed,TResult Function( ArrivalsOpened value)?  opened,TResult Function( ArrivalsRefused value)?  refused,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ArrivalsSealed() when sealed != null:
return sealed(_that);case ArrivalsOpened() when opened != null:
return opened(_that);case ArrivalsRefused() when refused != null:
return refused(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ArrivalsSealed value)  sealed,required TResult Function( ArrivalsOpened value)  opened,required TResult Function( ArrivalsRefused value)  refused,}){
final _that = this;
switch (_that) {
case ArrivalsSealed():
return sealed(_that);case ArrivalsOpened():
return opened(_that);case ArrivalsRefused():
return refused(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ArrivalsSealed value)?  sealed,TResult? Function( ArrivalsOpened value)?  opened,TResult? Function( ArrivalsRefused value)?  refused,}){
final _that = this;
switch (_that) {
case ArrivalsSealed() when sealed != null:
return sealed(_that);case ArrivalsOpened() when opened != null:
return opened(_that);case ArrivalsRefused() when refused != null:
return refused(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  sealed,TResult Function( IList<Arrival> held)?  opened,TResult Function( String reason)?  refused,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ArrivalsSealed() when sealed != null:
return sealed();case ArrivalsOpened() when opened != null:
return opened(_that.held);case ArrivalsRefused() when refused != null:
return refused(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  sealed,required TResult Function( IList<Arrival> held)  opened,required TResult Function( String reason)  refused,}) {final _that = this;
switch (_that) {
case ArrivalsSealed():
return sealed();case ArrivalsOpened():
return opened(_that.held);case ArrivalsRefused():
return refused(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  sealed,TResult? Function( IList<Arrival> held)?  opened,TResult? Function( String reason)?  refused,}) {final _that = this;
switch (_that) {
case ArrivalsSealed() when sealed != null:
return sealed();case ArrivalsOpened() when opened != null:
return opened(_that.held);case ArrivalsRefused() when refused != null:
return refused(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class ArrivalsSealed extends Arrivals {
  const ArrivalsSealed(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ArrivalsSealed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Arrivals.sealed()';
}


}




/// @nodoc


class ArrivalsOpened extends Arrivals {
  const ArrivalsOpened(this.held): super._();
  

 final  IList<Arrival> held;

/// Create a copy of Arrivals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArrivalsOpenedCopyWith<ArrivalsOpened> get copyWith => _$ArrivalsOpenedCopyWithImpl<ArrivalsOpened>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ArrivalsOpened&&const DeepCollectionEquality().equals(other.held, held));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(held));
}

@override
String toString() {
    return 'Arrivals.opened(held: $held)';
}


}

/// @nodoc
abstract mixin class $ArrivalsOpenedCopyWith<$Res> implements $ArrivalsCopyWith<$Res> {
  factory $ArrivalsOpenedCopyWith(ArrivalsOpened value, $Res Function(ArrivalsOpened) _then) = _$ArrivalsOpenedCopyWithImpl;
@useResult
$Res call({
 IList<Arrival> held
});




}
/// @nodoc
class _$ArrivalsOpenedCopyWithImpl<$Res>
    implements $ArrivalsOpenedCopyWith<$Res> {
  _$ArrivalsOpenedCopyWithImpl(this._self, this._then);

  final ArrivalsOpened _self;
  final $Res Function(ArrivalsOpened) _then;

/// Create a copy of Arrivals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? held = null,}) {
  return _then(ArrivalsOpened(
null == held ? _self.held : held // ignore: cast_nullable_to_non_nullable
as IList<Arrival>,
  ));
}


}

/// @nodoc


class ArrivalsRefused extends Arrivals {
  const ArrivalsRefused(this.reason): super._();
  

 final  String reason;

/// Create a copy of Arrivals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArrivalsRefusedCopyWith<ArrivalsRefused> get copyWith => _$ArrivalsRefusedCopyWithImpl<ArrivalsRefused>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ArrivalsRefused&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Arrivals.refused(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $ArrivalsRefusedCopyWith<$Res> implements $ArrivalsCopyWith<$Res> {
  factory $ArrivalsRefusedCopyWith(ArrivalsRefused value, $Res Function(ArrivalsRefused) _then) = _$ArrivalsRefusedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$ArrivalsRefusedCopyWithImpl<$Res>
    implements $ArrivalsRefusedCopyWith<$Res> {
  _$ArrivalsRefusedCopyWithImpl(this._self, this._then);

  final ArrivalsRefused _self;
  final $Res Function(ArrivalsRefused) _then;

/// Create a copy of Arrivals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(ArrivalsRefused(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
