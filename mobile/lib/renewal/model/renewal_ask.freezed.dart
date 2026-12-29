// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'renewal_ask.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RenewalAsk {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RenewalAsk);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RenewalAsk()';
}


}

/// @nodoc
class $RenewalAskCopyWith<$Res>  {
$RenewalAskCopyWith(RenewalAsk _, $Res Function(RenewalAsk) __);
}


/// Adds pattern-matching-related methods to [RenewalAsk].
extension RenewalAskPatterns on RenewalAsk {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RenewalIdle value)?  idle,TResult Function( RenewalDue value)?  due,TResult Function( RenewalAsking value)?  asking,TResult Function( RenewalGiving value)?  giving,TResult Function( RenewalPutAside value)?  putAside,TResult Function( RenewalHeld value)?  held,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RenewalIdle() when idle != null:
return idle(_that);case RenewalDue() when due != null:
return due(_that);case RenewalAsking() when asking != null:
return asking(_that);case RenewalGiving() when giving != null:
return giving(_that);case RenewalPutAside() when putAside != null:
return putAside(_that);case RenewalHeld() when held != null:
return held(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RenewalIdle value)  idle,required TResult Function( RenewalDue value)  due,required TResult Function( RenewalAsking value)  asking,required TResult Function( RenewalGiving value)  giving,required TResult Function( RenewalPutAside value)  putAside,required TResult Function( RenewalHeld value)  held,}){
final _that = this;
switch (_that) {
case RenewalIdle():
return idle(_that);case RenewalDue():
return due(_that);case RenewalAsking():
return asking(_that);case RenewalGiving():
return giving(_that);case RenewalPutAside():
return putAside(_that);case RenewalHeld():
return held(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RenewalIdle value)?  idle,TResult? Function( RenewalDue value)?  due,TResult? Function( RenewalAsking value)?  asking,TResult? Function( RenewalGiving value)?  giving,TResult? Function( RenewalPutAside value)?  putAside,TResult? Function( RenewalHeld value)?  held,}){
final _that = this;
switch (_that) {
case RenewalIdle() when idle != null:
return idle(_that);case RenewalDue() when due != null:
return due(_that);case RenewalAsking() when asking != null:
return asking(_that);case RenewalGiving() when giving != null:
return giving(_that);case RenewalPutAside() when putAside != null:
return putAside(_that);case RenewalHeld() when held != null:
return held(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  due,TResult Function( String words,  String? error)?  asking,TResult Function()?  giving,TResult Function()?  putAside,TResult Function()?  held,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RenewalIdle() when idle != null:
return idle();case RenewalDue() when due != null:
return due();case RenewalAsking() when asking != null:
return asking(_that.words,_that.error);case RenewalGiving() when giving != null:
return giving();case RenewalPutAside() when putAside != null:
return putAside();case RenewalHeld() when held != null:
return held();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  due,required TResult Function( String words,  String? error)  asking,required TResult Function()  giving,required TResult Function()  putAside,required TResult Function()  held,}) {final _that = this;
switch (_that) {
case RenewalIdle():
return idle();case RenewalDue():
return due();case RenewalAsking():
return asking(_that.words,_that.error);case RenewalGiving():
return giving();case RenewalPutAside():
return putAside();case RenewalHeld():
return held();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  due,TResult? Function( String words,  String? error)?  asking,TResult? Function()?  giving,TResult? Function()?  putAside,TResult? Function()?  held,}) {final _that = this;
switch (_that) {
case RenewalIdle() when idle != null:
return idle();case RenewalDue() when due != null:
return due();case RenewalAsking() when asking != null:
return asking(_that.words,_that.error);case RenewalGiving() when giving != null:
return giving();case RenewalPutAside() when putAside != null:
return putAside();case RenewalHeld() when held != null:
return held();case _:
  return null;

}
}

}

/// @nodoc


class RenewalIdle extends RenewalAsk {
  const RenewalIdle(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RenewalIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RenewalAsk.idle()';
}


}




/// @nodoc


class RenewalDue extends RenewalAsk {
  const RenewalDue(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RenewalDue);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RenewalAsk.due()';
}


}




/// @nodoc


class RenewalAsking extends RenewalAsk {
  const RenewalAsking({this.words = "", this.error}): super._();
  

@JsonKey() final  String words;
 final  String? error;

/// Create a copy of RenewalAsk
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RenewalAskingCopyWith<RenewalAsking> get copyWith => _$RenewalAskingCopyWithImpl<RenewalAsking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RenewalAsking&&(identical(other.words, words) || other.words == words)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,words,error);
}

@override
String toString() {
    return 'RenewalAsk.asking(words: $words, error: $error)';
}


}

/// @nodoc
abstract mixin class $RenewalAskingCopyWith<$Res> implements $RenewalAskCopyWith<$Res> {
  factory $RenewalAskingCopyWith(RenewalAsking value, $Res Function(RenewalAsking) _then) = _$RenewalAskingCopyWithImpl;
@useResult
$Res call({
 String words, String? error
});




}
/// @nodoc
class _$RenewalAskingCopyWithImpl<$Res>
    implements $RenewalAskingCopyWith<$Res> {
  _$RenewalAskingCopyWithImpl(this._self, this._then);

  final RenewalAsking _self;
  final $Res Function(RenewalAsking) _then;

/// Create a copy of RenewalAsk
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? words = null,Object? error = freezed,}) {
  return _then(RenewalAsking(
words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class RenewalGiving extends RenewalAsk {
  const RenewalGiving(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RenewalGiving);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RenewalAsk.giving()';
}


}




/// @nodoc


class RenewalPutAside extends RenewalAsk {
  const RenewalPutAside(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RenewalPutAside);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RenewalAsk.putAside()';
}


}




/// @nodoc


class RenewalHeld extends RenewalAsk {
  const RenewalHeld(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RenewalHeld);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'RenewalAsk.held()';
}


}




// dart format on
