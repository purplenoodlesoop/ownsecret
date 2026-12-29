// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cut_off.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CutOff {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CutOff);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CutOff()';
}


}

/// @nodoc
class $CutOffCopyWith<$Res>  {
$CutOffCopyWith(CutOff _, $Res Function(CutOff) __);
}


/// Adds pattern-matching-related methods to [CutOff].
extension CutOffPatterns on CutOff {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CutOffNone value)?  none,TResult Function( CutOffAsking value)?  asking,TResult Function( CutOffWorking value)?  working,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CutOffNone() when none != null:
return none(_that);case CutOffAsking() when asking != null:
return asking(_that);case CutOffWorking() when working != null:
return working(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CutOffNone value)  none,required TResult Function( CutOffAsking value)  asking,required TResult Function( CutOffWorking value)  working,}){
final _that = this;
switch (_that) {
case CutOffNone():
return none(_that);case CutOffAsking():
return asking(_that);case CutOffWorking():
return working(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CutOffNone value)?  none,TResult? Function( CutOffAsking value)?  asking,TResult? Function( CutOffWorking value)?  working,}){
final _that = this;
switch (_that) {
case CutOffNone() when none != null:
return none(_that);case CutOffAsking() when asking != null:
return asking(_that);case CutOffWorking() when working != null:
return working(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  none,TResult Function( String deviceId,  String name,  String words,  String? error)?  asking,TResult Function( String deviceId,  String name)?  working,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CutOffNone() when none != null:
return none();case CutOffAsking() when asking != null:
return asking(_that.deviceId,_that.name,_that.words,_that.error);case CutOffWorking() when working != null:
return working(_that.deviceId,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  none,required TResult Function( String deviceId,  String name,  String words,  String? error)  asking,required TResult Function( String deviceId,  String name)  working,}) {final _that = this;
switch (_that) {
case CutOffNone():
return none();case CutOffAsking():
return asking(_that.deviceId,_that.name,_that.words,_that.error);case CutOffWorking():
return working(_that.deviceId,_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  none,TResult? Function( String deviceId,  String name,  String words,  String? error)?  asking,TResult? Function( String deviceId,  String name)?  working,}) {final _that = this;
switch (_that) {
case CutOffNone() when none != null:
return none();case CutOffAsking() when asking != null:
return asking(_that.deviceId,_that.name,_that.words,_that.error);case CutOffWorking() when working != null:
return working(_that.deviceId,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class CutOffNone extends CutOff {
  const CutOffNone(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CutOffNone);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CutOff.none()';
}


}




/// @nodoc


class CutOffAsking extends CutOff {
  const CutOffAsking({required this.deviceId, required this.name, this.words = "", this.error}): super._();
  

 final  String deviceId;
 final  String name;
@JsonKey() final  String words;
 final  String? error;

/// Create a copy of CutOff
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CutOffAskingCopyWith<CutOffAsking> get copyWith => _$CutOffAskingCopyWithImpl<CutOffAsking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CutOffAsking&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.name, name) || other.name == name)&&(identical(other.words, words) || other.words == words)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,deviceId,name,words,error);
}

@override
String toString() {
    return 'CutOff.asking(deviceId: $deviceId, name: $name, words: $words, error: $error)';
}


}

/// @nodoc
abstract mixin class $CutOffAskingCopyWith<$Res> implements $CutOffCopyWith<$Res> {
  factory $CutOffAskingCopyWith(CutOffAsking value, $Res Function(CutOffAsking) _then) = _$CutOffAskingCopyWithImpl;
@useResult
$Res call({
 String deviceId, String name, String words, String? error
});




}
/// @nodoc
class _$CutOffAskingCopyWithImpl<$Res>
    implements $CutOffAskingCopyWith<$Res> {
  _$CutOffAskingCopyWithImpl(this._self, this._then);

  final CutOffAsking _self;
  final $Res Function(CutOffAsking) _then;

/// Create a copy of CutOff
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? deviceId = null,Object? name = null,Object? words = null,Object? error = freezed,}) {
  return _then(CutOffAsking(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class CutOffWorking extends CutOff {
  const CutOffWorking({required this.deviceId, required this.name}): super._();
  

 final  String deviceId;
 final  String name;

/// Create a copy of CutOff
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CutOffWorkingCopyWith<CutOffWorking> get copyWith => _$CutOffWorkingCopyWithImpl<CutOffWorking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CutOffWorking&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,deviceId,name);
}

@override
String toString() {
    return 'CutOff.working(deviceId: $deviceId, name: $name)';
}


}

/// @nodoc
abstract mixin class $CutOffWorkingCopyWith<$Res> implements $CutOffCopyWith<$Res> {
  factory $CutOffWorkingCopyWith(CutOffWorking value, $Res Function(CutOffWorking) _then) = _$CutOffWorkingCopyWithImpl;
@useResult
$Res call({
 String deviceId, String name
});




}
/// @nodoc
class _$CutOffWorkingCopyWithImpl<$Res>
    implements $CutOffWorkingCopyWith<$Res> {
  _$CutOffWorkingCopyWithImpl(this._self, this._then);

  final CutOffWorking _self;
  final $Res Function(CutOffWorking) _then;

/// Create a copy of CutOff
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? deviceId = null,Object? name = null,}) {
  return _then(CutOffWorking(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
