// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recovery.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Recovery {

 String get server; String get words;
/// Create a copy of Recovery
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecoveryCopyWith<Recovery> get copyWith => _$RecoveryCopyWithImpl<Recovery>(this as Recovery, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Recovery;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Recovery&&(identical(other.server, _this.server) || other.server == _this.server)&&(identical(other.words, _this.words) || other.words == _this.words));
}


@override
int get hashCode {
  final _this = this as Recovery;
  return Object.hash(runtimeType,_this.server,_this.words);
}

@override
String toString() {
  final _this = this as Recovery;
  return 'Recovery(server: ${_this.server}, words: ${_this.words})';
}


}

/// @nodoc
abstract mixin class $RecoveryCopyWith<$Res>  {
  factory $RecoveryCopyWith(Recovery value, $Res Function(Recovery) _then) = _$RecoveryCopyWithImpl;
@useResult
$Res call({
 String server, String words
});




}
/// @nodoc
class _$RecoveryCopyWithImpl<$Res>
    implements $RecoveryCopyWith<$Res> {
  _$RecoveryCopyWithImpl(this._self, this._then);

  final Recovery _self;
  final $Res Function(Recovery) _then;

/// Create a copy of Recovery
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? server = null,Object? words = null,}) {
  return _then(_self.copyWith(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as String,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Recovery].
extension RecoveryPatterns on Recovery {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RecoveryTyping value)?  typing,TResult Function( RecoveryWorking value)?  working,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RecoveryTyping() when typing != null:
return typing(_that);case RecoveryWorking() when working != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RecoveryTyping value)  typing,required TResult Function( RecoveryWorking value)  working,}){
final _that = this;
switch (_that) {
case RecoveryTyping():
return typing(_that);case RecoveryWorking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RecoveryTyping value)?  typing,TResult? Function( RecoveryWorking value)?  working,}){
final _that = this;
switch (_that) {
case RecoveryTyping() when typing != null:
return typing(_that);case RecoveryWorking() when working != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String server,  String words,  String? error)?  typing,TResult Function( String server,  String words)?  working,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RecoveryTyping() when typing != null:
return typing(_that.server,_that.words,_that.error);case RecoveryWorking() when working != null:
return working(_that.server,_that.words);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String server,  String words,  String? error)  typing,required TResult Function( String server,  String words)  working,}) {final _that = this;
switch (_that) {
case RecoveryTyping():
return typing(_that.server,_that.words,_that.error);case RecoveryWorking():
return working(_that.server,_that.words);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String server,  String words,  String? error)?  typing,TResult? Function( String server,  String words)?  working,}) {final _that = this;
switch (_that) {
case RecoveryTyping() when typing != null:
return typing(_that.server,_that.words,_that.error);case RecoveryWorking() when working != null:
return working(_that.server,_that.words);case _:
  return null;

}
}

}

/// @nodoc


class RecoveryTyping extends Recovery {
  const RecoveryTyping({this.server = "", this.words = "", this.error}): super._();
  

@override@JsonKey() final  String server;
@override@JsonKey() final  String words;
 final  String? error;

/// Create a copy of Recovery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecoveryTypingCopyWith<RecoveryTyping> get copyWith => _$RecoveryTypingCopyWithImpl<RecoveryTyping>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecoveryTyping&&(identical(other.server, server) || other.server == server)&&(identical(other.words, words) || other.words == words)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,server,words,error);
}

@override
String toString() {
    return 'Recovery.typing(server: $server, words: $words, error: $error)';
}


}

/// @nodoc
abstract mixin class $RecoveryTypingCopyWith<$Res> implements $RecoveryCopyWith<$Res> {
  factory $RecoveryTypingCopyWith(RecoveryTyping value, $Res Function(RecoveryTyping) _then) = _$RecoveryTypingCopyWithImpl;
@override @useResult
$Res call({
 String server, String words, String? error
});




}
/// @nodoc
class _$RecoveryTypingCopyWithImpl<$Res>
    implements $RecoveryTypingCopyWith<$Res> {
  _$RecoveryTypingCopyWithImpl(this._self, this._then);

  final RecoveryTyping _self;
  final $Res Function(RecoveryTyping) _then;

/// Create a copy of Recovery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? server = null,Object? words = null,Object? error = freezed,}) {
  return _then(RecoveryTyping(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as String,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class RecoveryWorking extends Recovery {
  const RecoveryWorking({required this.server, required this.words}): super._();
  

@override final  String server;
@override final  String words;

/// Create a copy of Recovery
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecoveryWorkingCopyWith<RecoveryWorking> get copyWith => _$RecoveryWorkingCopyWithImpl<RecoveryWorking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecoveryWorking&&(identical(other.server, server) || other.server == server)&&(identical(other.words, words) || other.words == words));
}


@override
int get hashCode {
    return Object.hash(runtimeType,server,words);
}

@override
String toString() {
    return 'Recovery.working(server: $server, words: $words)';
}


}

/// @nodoc
abstract mixin class $RecoveryWorkingCopyWith<$Res> implements $RecoveryCopyWith<$Res> {
  factory $RecoveryWorkingCopyWith(RecoveryWorking value, $Res Function(RecoveryWorking) _then) = _$RecoveryWorkingCopyWithImpl;
@override @useResult
$Res call({
 String server, String words
});




}
/// @nodoc
class _$RecoveryWorkingCopyWithImpl<$Res>
    implements $RecoveryWorkingCopyWith<$Res> {
  _$RecoveryWorkingCopyWithImpl(this._self, this._then);

  final RecoveryWorking _self;
  final $Res Function(RecoveryWorking) _then;

/// Create a copy of Recovery
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? server = null,Object? words = null,}) {
  return _then(RecoveryWorking(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as String,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
