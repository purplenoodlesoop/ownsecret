// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AskedWord {

 int get position; String get typed;
/// Create a copy of AskedWord
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AskedWordCopyWith<AskedWord> get copyWith => _$AskedWordCopyWithImpl<AskedWord>(this as AskedWord, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AskedWord;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AskedWord&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.typed, _this.typed) || other.typed == _this.typed));
}


@override
int get hashCode {
  final _this = this as AskedWord;
  return Object.hash(runtimeType,_this.position,_this.typed);
}

@override
String toString() {
  final _this = this as AskedWord;
  return 'AskedWord(position: ${_this.position}, typed: ${_this.typed})';
}


}

/// @nodoc
abstract mixin class $AskedWordCopyWith<$Res>  {
  factory $AskedWordCopyWith(AskedWord value, $Res Function(AskedWord) _then) = _$AskedWordCopyWithImpl;
@useResult
$Res call({
 int position, String typed
});




}
/// @nodoc
class _$AskedWordCopyWithImpl<$Res>
    implements $AskedWordCopyWith<$Res> {
  _$AskedWordCopyWithImpl(this._self, this._then);

  final AskedWord _self;
  final $Res Function(AskedWord) _then;

/// Create a copy of AskedWord
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? position = null,Object? typed = null,}) {
  return _then(AskedWord(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,typed: null == typed ? _self.typed : typed // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AskedWord].
extension AskedWordPatterns on AskedWord {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AskedWord value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AskedWord() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AskedWord value)  $default,){
final _that = this;
switch (_that) {
case _AskedWord():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AskedWord value)?  $default,){
final _that = this;
switch (_that) {
case _AskedWord() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int position,  String typed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AskedWord() when $default != null:
return $default(_that.position,_that.typed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int position,  String typed)  $default,) {final _that = this;
switch (_that) {
case _AskedWord():
return $default(_that.position,_that.typed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int position,  String typed)?  $default,) {final _that = this;
switch (_that) {
case _AskedWord() when $default != null:
return $default(_that.position,_that.typed);case _:
  return null;

}
}

}

/// @nodoc


class _AskedWord implements AskedWord {
  const _AskedWord({required this.position, this.typed = ""});
  

@override final  int position;
@override@JsonKey() final  String typed;

/// Create a copy of AskedWord
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AskedWordCopyWith<_AskedWord> get copyWith => __$AskedWordCopyWithImpl<_AskedWord>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AskedWord&&(identical(other.position, position) || other.position == position)&&(identical(other.typed, typed) || other.typed == typed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,position,typed);
}

@override
String toString() {
    return 'AskedWord(position: $position, typed: $typed)';
}


}

/// @nodoc
abstract mixin class _$AskedWordCopyWith<$Res> implements $AskedWordCopyWith<$Res> {
  factory _$AskedWordCopyWith(_AskedWord value, $Res Function(_AskedWord) _then) = __$AskedWordCopyWithImpl;
@override @useResult
$Res call({
 int position, String typed
});




}
/// @nodoc
class __$AskedWordCopyWithImpl<$Res>
    implements _$AskedWordCopyWith<$Res> {
  __$AskedWordCopyWithImpl(this._self, this._then);

  final _AskedWord _self;
  final $Res Function(_AskedWord) _then;

/// Create a copy of AskedWord
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? position = null,Object? typed = null,}) {
  return _then(_AskedWord(
position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,typed: null == typed ? _self.typed : typed // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SignUp {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUp);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SignUp()';
}


}

/// @nodoc
class $SignUpCopyWith<$Res>  {
$SignUpCopyWith(SignUp _, $Res Function(SignUp) __);
}


/// Adds pattern-matching-related methods to [SignUp].
extension SignUpPatterns on SignUp {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SignUpAsking value)?  asking,TResult Function( SignUpChecking value)?  checking,TResult Function( SignUpReading value)?  reading,TResult Function( SignUpConfirming value)?  confirming,TResult Function( SignUpCreating value)?  creating,TResult Function( SignUpGoingOn value)?  goingOn,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SignUpAsking() when asking != null:
return asking(_that);case SignUpChecking() when checking != null:
return checking(_that);case SignUpReading() when reading != null:
return reading(_that);case SignUpConfirming() when confirming != null:
return confirming(_that);case SignUpCreating() when creating != null:
return creating(_that);case SignUpGoingOn() when goingOn != null:
return goingOn(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SignUpAsking value)  asking,required TResult Function( SignUpChecking value)  checking,required TResult Function( SignUpReading value)  reading,required TResult Function( SignUpConfirming value)  confirming,required TResult Function( SignUpCreating value)  creating,required TResult Function( SignUpGoingOn value)  goingOn,}){
final _that = this;
switch (_that) {
case SignUpAsking():
return asking(_that);case SignUpChecking():
return checking(_that);case SignUpReading():
return reading(_that);case SignUpConfirming():
return confirming(_that);case SignUpCreating():
return creating(_that);case SignUpGoingOn():
return goingOn(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SignUpAsking value)?  asking,TResult? Function( SignUpChecking value)?  checking,TResult? Function( SignUpReading value)?  reading,TResult? Function( SignUpConfirming value)?  confirming,TResult? Function( SignUpCreating value)?  creating,TResult? Function( SignUpGoingOn value)?  goingOn,}){
final _that = this;
switch (_that) {
case SignUpAsking() when asking != null:
return asking(_that);case SignUpChecking() when checking != null:
return checking(_that);case SignUpReading() when reading != null:
return reading(_that);case SignUpConfirming() when confirming != null:
return confirming(_that);case SignUpCreating() when creating != null:
return creating(_that);case SignUpGoingOn() when goingOn != null:
return goingOn(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String email,  String server,  String? error)?  asking,TResult Function( String email,  String server)?  checking,TResult Function( AddressPair pair,  RecoveryPhrase phrase,  NewAccount? asked)?  reading,TResult Function( AddressPair pair,  RecoveryPhrase phrase,  IList<AskedWord> words,  NewAccount? asked,  Setback? setback)?  confirming,TResult Function( AddressPair pair,  RecoveryPhrase phrase,  IList<AskedWord> words,  NewAccount? asked)?  creating,TResult Function( NewAccount asked,  Setback? setback)?  goingOn,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SignUpAsking() when asking != null:
return asking(_that.email,_that.server,_that.error);case SignUpChecking() when checking != null:
return checking(_that.email,_that.server);case SignUpReading() when reading != null:
return reading(_that.pair,_that.phrase,_that.asked);case SignUpConfirming() when confirming != null:
return confirming(_that.pair,_that.phrase,_that.words,_that.asked,_that.setback);case SignUpCreating() when creating != null:
return creating(_that.pair,_that.phrase,_that.words,_that.asked);case SignUpGoingOn() when goingOn != null:
return goingOn(_that.asked,_that.setback);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String email,  String server,  String? error)  asking,required TResult Function( String email,  String server)  checking,required TResult Function( AddressPair pair,  RecoveryPhrase phrase,  NewAccount? asked)  reading,required TResult Function( AddressPair pair,  RecoveryPhrase phrase,  IList<AskedWord> words,  NewAccount? asked,  Setback? setback)  confirming,required TResult Function( AddressPair pair,  RecoveryPhrase phrase,  IList<AskedWord> words,  NewAccount? asked)  creating,required TResult Function( NewAccount asked,  Setback? setback)  goingOn,}) {final _that = this;
switch (_that) {
case SignUpAsking():
return asking(_that.email,_that.server,_that.error);case SignUpChecking():
return checking(_that.email,_that.server);case SignUpReading():
return reading(_that.pair,_that.phrase,_that.asked);case SignUpConfirming():
return confirming(_that.pair,_that.phrase,_that.words,_that.asked,_that.setback);case SignUpCreating():
return creating(_that.pair,_that.phrase,_that.words,_that.asked);case SignUpGoingOn():
return goingOn(_that.asked,_that.setback);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String email,  String server,  String? error)?  asking,TResult? Function( String email,  String server)?  checking,TResult? Function( AddressPair pair,  RecoveryPhrase phrase,  NewAccount? asked)?  reading,TResult? Function( AddressPair pair,  RecoveryPhrase phrase,  IList<AskedWord> words,  NewAccount? asked,  Setback? setback)?  confirming,TResult? Function( AddressPair pair,  RecoveryPhrase phrase,  IList<AskedWord> words,  NewAccount? asked)?  creating,TResult? Function( NewAccount asked,  Setback? setback)?  goingOn,}) {final _that = this;
switch (_that) {
case SignUpAsking() when asking != null:
return asking(_that.email,_that.server,_that.error);case SignUpChecking() when checking != null:
return checking(_that.email,_that.server);case SignUpReading() when reading != null:
return reading(_that.pair,_that.phrase,_that.asked);case SignUpConfirming() when confirming != null:
return confirming(_that.pair,_that.phrase,_that.words,_that.asked,_that.setback);case SignUpCreating() when creating != null:
return creating(_that.pair,_that.phrase,_that.words,_that.asked);case SignUpGoingOn() when goingOn != null:
return goingOn(_that.asked,_that.setback);case _:
  return null;

}
}

}

/// @nodoc


class SignUpAsking extends SignUp {
  const SignUpAsking({this.email = "", this.server = "", this.error}): super._();
  

@JsonKey() final  String email;
@JsonKey() final  String server;
 final  String? error;

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpAskingCopyWith<SignUpAsking> get copyWith => _$SignUpAskingCopyWithImpl<SignUpAsking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpAsking&&(identical(other.email, email) || other.email == email)&&(identical(other.server, server) || other.server == server)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,server,error);
}

@override
String toString() {
    return 'SignUp.asking(email: $email, server: $server, error: $error)';
}


}

/// @nodoc
abstract mixin class $SignUpAskingCopyWith<$Res> implements $SignUpCopyWith<$Res> {
  factory $SignUpAskingCopyWith(SignUpAsking value, $Res Function(SignUpAsking) _then) = _$SignUpAskingCopyWithImpl;
@useResult
$Res call({
 String email, String server, String? error
});




}
/// @nodoc
class _$SignUpAskingCopyWithImpl<$Res>
    implements $SignUpAskingCopyWith<$Res> {
  _$SignUpAskingCopyWithImpl(this._self, this._then);

  final SignUpAsking _self;
  final $Res Function(SignUpAsking) _then;

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? server = null,Object? error = freezed,}) {
  return _then(SignUpAsking(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class SignUpChecking extends SignUp {
  const SignUpChecking({required this.email, required this.server}): super._();
  

 final  String email;
 final  String server;

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpCheckingCopyWith<SignUpChecking> get copyWith => _$SignUpCheckingCopyWithImpl<SignUpChecking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpChecking&&(identical(other.email, email) || other.email == email)&&(identical(other.server, server) || other.server == server));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,server);
}

@override
String toString() {
    return 'SignUp.checking(email: $email, server: $server)';
}


}

/// @nodoc
abstract mixin class $SignUpCheckingCopyWith<$Res> implements $SignUpCopyWith<$Res> {
  factory $SignUpCheckingCopyWith(SignUpChecking value, $Res Function(SignUpChecking) _then) = _$SignUpCheckingCopyWithImpl;
@useResult
$Res call({
 String email, String server
});




}
/// @nodoc
class _$SignUpCheckingCopyWithImpl<$Res>
    implements $SignUpCheckingCopyWith<$Res> {
  _$SignUpCheckingCopyWithImpl(this._self, this._then);

  final SignUpChecking _self;
  final $Res Function(SignUpChecking) _then;

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,Object? server = null,}) {
  return _then(SignUpChecking(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SignUpReading extends SignUp {
  const SignUpReading({required this.pair, required this.phrase, this.asked}): super._();
  

 final  AddressPair pair;
 final  RecoveryPhrase phrase;
 final  NewAccount? asked;

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpReadingCopyWith<SignUpReading> get copyWith => _$SignUpReadingCopyWithImpl<SignUpReading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpReading&&(identical(other.pair, pair) || other.pair == pair)&&(identical(other.phrase, phrase) || other.phrase == phrase)&&(identical(other.asked, asked) || other.asked == asked));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pair,phrase,asked);
}

@override
String toString() {
    return 'SignUp.reading(pair: $pair, phrase: $phrase, asked: $asked)';
}


}

/// @nodoc
abstract mixin class $SignUpReadingCopyWith<$Res> implements $SignUpCopyWith<$Res> {
  factory $SignUpReadingCopyWith(SignUpReading value, $Res Function(SignUpReading) _then) = _$SignUpReadingCopyWithImpl;
@useResult
$Res call({
 AddressPair pair, RecoveryPhrase phrase, NewAccount? asked
});


$AddressPairCopyWith<$Res> get pair;$RecoveryPhraseCopyWith<$Res> get phrase;$NewAccountCopyWith<$Res>? get asked;

}
/// @nodoc
class _$SignUpReadingCopyWithImpl<$Res>
    implements $SignUpReadingCopyWith<$Res> {
  _$SignUpReadingCopyWithImpl(this._self, this._then);

  final SignUpReading _self;
  final $Res Function(SignUpReading) _then;

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pair = null,Object? phrase = null,Object? asked = freezed,}) {
  return _then(SignUpReading(
pair: null == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as AddressPair,phrase: null == phrase ? _self.phrase : phrase // ignore: cast_nullable_to_non_nullable
as RecoveryPhrase,asked: freezed == asked ? _self.asked : asked // ignore: cast_nullable_to_non_nullable
as NewAccount?,
  ));
}

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressPairCopyWith<$Res> get pair {
  
  return $AddressPairCopyWith<$Res>(_self.pair, (value) {
    return _then(_self.copyWith(pair: value));
  });
}/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecoveryPhraseCopyWith<$Res> get phrase {
  
  return $RecoveryPhraseCopyWith<$Res>(_self.phrase, (value) {
    return _then(_self.copyWith(phrase: value));
  });
}/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewAccountCopyWith<$Res>? get asked {
    if (_self.asked == null) {
    return null;
  }

  return $NewAccountCopyWith<$Res>(_self.asked!, (value) {
    return _then(_self.copyWith(asked: value));
  });
}
}

/// @nodoc


class SignUpConfirming extends SignUp {
  const SignUpConfirming({required this.pair, required this.phrase, required this.words, this.asked, this.setback}): super._();
  

 final  AddressPair pair;
 final  RecoveryPhrase phrase;
 final  IList<AskedWord> words;
 final  NewAccount? asked;
 final  Setback? setback;

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpConfirmingCopyWith<SignUpConfirming> get copyWith => _$SignUpConfirmingCopyWithImpl<SignUpConfirming>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpConfirming&&(identical(other.pair, pair) || other.pair == pair)&&(identical(other.phrase, phrase) || other.phrase == phrase)&&const DeepCollectionEquality().equals(other.words, words)&&(identical(other.asked, asked) || other.asked == asked)&&(identical(other.setback, setback) || other.setback == setback));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pair,phrase,const DeepCollectionEquality().hash(words),asked,setback);
}

@override
String toString() {
    return 'SignUp.confirming(pair: $pair, phrase: $phrase, words: $words, asked: $asked, setback: $setback)';
}


}

/// @nodoc
abstract mixin class $SignUpConfirmingCopyWith<$Res> implements $SignUpCopyWith<$Res> {
  factory $SignUpConfirmingCopyWith(SignUpConfirming value, $Res Function(SignUpConfirming) _then) = _$SignUpConfirmingCopyWithImpl;
@useResult
$Res call({
 AddressPair pair, RecoveryPhrase phrase, IList<AskedWord> words, NewAccount? asked, Setback? setback
});


$AddressPairCopyWith<$Res> get pair;$RecoveryPhraseCopyWith<$Res> get phrase;$NewAccountCopyWith<$Res>? get asked;$SetbackCopyWith<$Res>? get setback;

}
/// @nodoc
class _$SignUpConfirmingCopyWithImpl<$Res>
    implements $SignUpConfirmingCopyWith<$Res> {
  _$SignUpConfirmingCopyWithImpl(this._self, this._then);

  final SignUpConfirming _self;
  final $Res Function(SignUpConfirming) _then;

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pair = null,Object? phrase = null,Object? words = null,Object? asked = freezed,Object? setback = freezed,}) {
  return _then(SignUpConfirming(
pair: null == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as AddressPair,phrase: null == phrase ? _self.phrase : phrase // ignore: cast_nullable_to_non_nullable
as RecoveryPhrase,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as IList<AskedWord>,asked: freezed == asked ? _self.asked : asked // ignore: cast_nullable_to_non_nullable
as NewAccount?,setback: freezed == setback ? _self.setback : setback // ignore: cast_nullable_to_non_nullable
as Setback?,
  ));
}

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressPairCopyWith<$Res> get pair {
  
  return $AddressPairCopyWith<$Res>(_self.pair, (value) {
    return _then(_self.copyWith(pair: value));
  });
}/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecoveryPhraseCopyWith<$Res> get phrase {
  
  return $RecoveryPhraseCopyWith<$Res>(_self.phrase, (value) {
    return _then(_self.copyWith(phrase: value));
  });
}/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewAccountCopyWith<$Res>? get asked {
    if (_self.asked == null) {
    return null;
  }

  return $NewAccountCopyWith<$Res>(_self.asked!, (value) {
    return _then(_self.copyWith(asked: value));
  });
}/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SetbackCopyWith<$Res>? get setback {
    if (_self.setback == null) {
    return null;
  }

  return $SetbackCopyWith<$Res>(_self.setback!, (value) {
    return _then(_self.copyWith(setback: value));
  });
}
}

/// @nodoc


class SignUpCreating extends SignUp {
  const SignUpCreating({required this.pair, required this.phrase, required this.words, this.asked}): super._();
  

 final  AddressPair pair;
 final  RecoveryPhrase phrase;
 final  IList<AskedWord> words;
 final  NewAccount? asked;

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpCreatingCopyWith<SignUpCreating> get copyWith => _$SignUpCreatingCopyWithImpl<SignUpCreating>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpCreating&&(identical(other.pair, pair) || other.pair == pair)&&(identical(other.phrase, phrase) || other.phrase == phrase)&&const DeepCollectionEquality().equals(other.words, words)&&(identical(other.asked, asked) || other.asked == asked));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pair,phrase,const DeepCollectionEquality().hash(words),asked);
}

@override
String toString() {
    return 'SignUp.creating(pair: $pair, phrase: $phrase, words: $words, asked: $asked)';
}


}

/// @nodoc
abstract mixin class $SignUpCreatingCopyWith<$Res> implements $SignUpCopyWith<$Res> {
  factory $SignUpCreatingCopyWith(SignUpCreating value, $Res Function(SignUpCreating) _then) = _$SignUpCreatingCopyWithImpl;
@useResult
$Res call({
 AddressPair pair, RecoveryPhrase phrase, IList<AskedWord> words, NewAccount? asked
});


$AddressPairCopyWith<$Res> get pair;$RecoveryPhraseCopyWith<$Res> get phrase;$NewAccountCopyWith<$Res>? get asked;

}
/// @nodoc
class _$SignUpCreatingCopyWithImpl<$Res>
    implements $SignUpCreatingCopyWith<$Res> {
  _$SignUpCreatingCopyWithImpl(this._self, this._then);

  final SignUpCreating _self;
  final $Res Function(SignUpCreating) _then;

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pair = null,Object? phrase = null,Object? words = null,Object? asked = freezed,}) {
  return _then(SignUpCreating(
pair: null == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as AddressPair,phrase: null == phrase ? _self.phrase : phrase // ignore: cast_nullable_to_non_nullable
as RecoveryPhrase,words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as IList<AskedWord>,asked: freezed == asked ? _self.asked : asked // ignore: cast_nullable_to_non_nullable
as NewAccount?,
  ));
}

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressPairCopyWith<$Res> get pair {
  
  return $AddressPairCopyWith<$Res>(_self.pair, (value) {
    return _then(_self.copyWith(pair: value));
  });
}/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecoveryPhraseCopyWith<$Res> get phrase {
  
  return $RecoveryPhraseCopyWith<$Res>(_self.phrase, (value) {
    return _then(_self.copyWith(phrase: value));
  });
}/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewAccountCopyWith<$Res>? get asked {
    if (_self.asked == null) {
    return null;
  }

  return $NewAccountCopyWith<$Res>(_self.asked!, (value) {
    return _then(_self.copyWith(asked: value));
  });
}
}

/// @nodoc


class SignUpGoingOn extends SignUp {
  const SignUpGoingOn({required this.asked, this.setback}): super._();
  

 final  NewAccount asked;
 final  Setback? setback;

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpGoingOnCopyWith<SignUpGoingOn> get copyWith => _$SignUpGoingOnCopyWithImpl<SignUpGoingOn>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpGoingOn&&(identical(other.asked, asked) || other.asked == asked)&&(identical(other.setback, setback) || other.setback == setback));
}


@override
int get hashCode {
    return Object.hash(runtimeType,asked,setback);
}

@override
String toString() {
    return 'SignUp.goingOn(asked: $asked, setback: $setback)';
}


}

/// @nodoc
abstract mixin class $SignUpGoingOnCopyWith<$Res> implements $SignUpCopyWith<$Res> {
  factory $SignUpGoingOnCopyWith(SignUpGoingOn value, $Res Function(SignUpGoingOn) _then) = _$SignUpGoingOnCopyWithImpl;
@useResult
$Res call({
 NewAccount asked, Setback? setback
});


$NewAccountCopyWith<$Res> get asked;$SetbackCopyWith<$Res>? get setback;

}
/// @nodoc
class _$SignUpGoingOnCopyWithImpl<$Res>
    implements $SignUpGoingOnCopyWith<$Res> {
  _$SignUpGoingOnCopyWithImpl(this._self, this._then);

  final SignUpGoingOn _self;
  final $Res Function(SignUpGoingOn) _then;

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? asked = null,Object? setback = freezed,}) {
  return _then(SignUpGoingOn(
asked: null == asked ? _self.asked : asked // ignore: cast_nullable_to_non_nullable
as NewAccount,setback: freezed == setback ? _self.setback : setback // ignore: cast_nullable_to_non_nullable
as Setback?,
  ));
}

/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NewAccountCopyWith<$Res> get asked {
  
  return $NewAccountCopyWith<$Res>(_self.asked, (value) {
    return _then(_self.copyWith(asked: value));
  });
}/// Create a copy of SignUp
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SetbackCopyWith<$Res>? get setback {
    if (_self.setback == null) {
    return null;
  }

  return $SetbackCopyWith<$Res>(_self.setback!, (value) {
    return _then(_self.copyWith(setback: value));
  });
}
}

// dart format on
