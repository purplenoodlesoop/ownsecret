// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recovery_phrase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecoveryPhrase {

 IList<String> get words;
/// Create a copy of RecoveryPhrase
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecoveryPhraseCopyWith<RecoveryPhrase> get copyWith => _$RecoveryPhraseCopyWithImpl<RecoveryPhrase>(this as RecoveryPhrase, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecoveryPhrase;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecoveryPhrase&&const DeepCollectionEquality().equals(other.words, _this.words));
}


@override
int get hashCode {
  final _this = this as RecoveryPhrase;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.words));
}

@override
String toString() {
  final _this = this as RecoveryPhrase;
  return 'RecoveryPhrase(words: ${_this.words})';
}


}

/// @nodoc
abstract mixin class $RecoveryPhraseCopyWith<$Res>  {
  factory $RecoveryPhraseCopyWith(RecoveryPhrase value, $Res Function(RecoveryPhrase) _then) = _$RecoveryPhraseCopyWithImpl;
@useResult
$Res call({
 IList<String> words
});




}
/// @nodoc
class _$RecoveryPhraseCopyWithImpl<$Res>
    implements $RecoveryPhraseCopyWith<$Res> {
  _$RecoveryPhraseCopyWithImpl(this._self, this._then);

  final RecoveryPhrase _self;
  final $Res Function(RecoveryPhrase) _then;

/// Create a copy of RecoveryPhrase
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? words = null,}) {
  return _then(RecoveryPhrase(
words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as IList<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [RecoveryPhrase].
extension RecoveryPhrasePatterns on RecoveryPhrase {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecoveryPhrase value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecoveryPhrase() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecoveryPhrase value)  $default,){
final _that = this;
switch (_that) {
case _RecoveryPhrase():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecoveryPhrase value)?  $default,){
final _that = this;
switch (_that) {
case _RecoveryPhrase() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IList<String> words)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecoveryPhrase() when $default != null:
return $default(_that.words);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IList<String> words)  $default,) {final _that = this;
switch (_that) {
case _RecoveryPhrase():
return $default(_that.words);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IList<String> words)?  $default,) {final _that = this;
switch (_that) {
case _RecoveryPhrase() when $default != null:
return $default(_that.words);case _:
  return null;

}
}

}

/// @nodoc


class _RecoveryPhrase extends RecoveryPhrase {
  const _RecoveryPhrase({required this.words}): super._();
  

@override final  IList<String> words;

/// Create a copy of RecoveryPhrase
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecoveryPhraseCopyWith<_RecoveryPhrase> get copyWith => __$RecoveryPhraseCopyWithImpl<_RecoveryPhrase>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecoveryPhrase&&const DeepCollectionEquality().equals(other.words, words));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(words));
}

@override
String toString() {
    return 'RecoveryPhrase(words: $words)';
}


}

/// @nodoc
abstract mixin class _$RecoveryPhraseCopyWith<$Res> implements $RecoveryPhraseCopyWith<$Res> {
  factory _$RecoveryPhraseCopyWith(_RecoveryPhrase value, $Res Function(_RecoveryPhrase) _then) = __$RecoveryPhraseCopyWithImpl;
@override @useResult
$Res call({
 IList<String> words
});




}
/// @nodoc
class __$RecoveryPhraseCopyWithImpl<$Res>
    implements _$RecoveryPhraseCopyWith<$Res> {
  __$RecoveryPhraseCopyWithImpl(this._self, this._then);

  final _RecoveryPhrase _self;
  final $Res Function(_RecoveryPhrase) _then;

/// Create a copy of RecoveryPhrase
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? words = null,}) {
  return _then(_RecoveryPhrase(
words: null == words ? _self.words : words // ignore: cast_nullable_to_non_nullable
as IList<String>,
  ));
}


}

/// @nodoc
mixin _$PhraseResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PhraseResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PhraseResult()';
}


}

/// @nodoc
class $PhraseResultCopyWith<$Res>  {
$PhraseResultCopyWith(PhraseResult _, $Res Function(PhraseResult) __);
}


/// Adds pattern-matching-related methods to [PhraseResult].
extension PhraseResultPatterns on PhraseResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PhraseAccepted value)?  accepted,TResult Function( PhraseRefused value)?  refused,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PhraseAccepted() when accepted != null:
return accepted(_that);case PhraseRefused() when refused != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PhraseAccepted value)  accepted,required TResult Function( PhraseRefused value)  refused,}){
final _that = this;
switch (_that) {
case PhraseAccepted():
return accepted(_that);case PhraseRefused():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PhraseAccepted value)?  accepted,TResult? Function( PhraseRefused value)?  refused,}){
final _that = this;
switch (_that) {
case PhraseAccepted() when accepted != null:
return accepted(_that);case PhraseRefused() when refused != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( RecoveryPhrase phrase)?  accepted,TResult Function( PhraseProblem problem)?  refused,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PhraseAccepted() when accepted != null:
return accepted(_that.phrase);case PhraseRefused() when refused != null:
return refused(_that.problem);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( RecoveryPhrase phrase)  accepted,required TResult Function( PhraseProblem problem)  refused,}) {final _that = this;
switch (_that) {
case PhraseAccepted():
return accepted(_that.phrase);case PhraseRefused():
return refused(_that.problem);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( RecoveryPhrase phrase)?  accepted,TResult? Function( PhraseProblem problem)?  refused,}) {final _that = this;
switch (_that) {
case PhraseAccepted() when accepted != null:
return accepted(_that.phrase);case PhraseRefused() when refused != null:
return refused(_that.problem);case _:
  return null;

}
}

}

/// @nodoc


class PhraseAccepted implements PhraseResult {
  const PhraseAccepted(this.phrase);
  

 final  RecoveryPhrase phrase;

/// Create a copy of PhraseResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhraseAcceptedCopyWith<PhraseAccepted> get copyWith => _$PhraseAcceptedCopyWithImpl<PhraseAccepted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PhraseAccepted&&(identical(other.phrase, phrase) || other.phrase == phrase));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phrase);
}

@override
String toString() {
    return 'PhraseResult.accepted(phrase: $phrase)';
}


}

/// @nodoc
abstract mixin class $PhraseAcceptedCopyWith<$Res> implements $PhraseResultCopyWith<$Res> {
  factory $PhraseAcceptedCopyWith(PhraseAccepted value, $Res Function(PhraseAccepted) _then) = _$PhraseAcceptedCopyWithImpl;
@useResult
$Res call({
 RecoveryPhrase phrase
});


$RecoveryPhraseCopyWith<$Res> get phrase;

}
/// @nodoc
class _$PhraseAcceptedCopyWithImpl<$Res>
    implements $PhraseAcceptedCopyWith<$Res> {
  _$PhraseAcceptedCopyWithImpl(this._self, this._then);

  final PhraseAccepted _self;
  final $Res Function(PhraseAccepted) _then;

/// Create a copy of PhraseResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? phrase = null,}) {
  return _then(PhraseAccepted(
null == phrase ? _self.phrase : phrase // ignore: cast_nullable_to_non_nullable
as RecoveryPhrase,
  ));
}

/// Create a copy of PhraseResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RecoveryPhraseCopyWith<$Res> get phrase {
  
  return $RecoveryPhraseCopyWith<$Res>(_self.phrase, (value) {
    return _then(_self.copyWith(phrase: value));
  });
}
}

/// @nodoc


class PhraseRefused implements PhraseResult {
  const PhraseRefused(this.problem);
  

 final  PhraseProblem problem;

/// Create a copy of PhraseResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhraseRefusedCopyWith<PhraseRefused> get copyWith => _$PhraseRefusedCopyWithImpl<PhraseRefused>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PhraseRefused&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode {
    return Object.hash(runtimeType,problem);
}

@override
String toString() {
    return 'PhraseResult.refused(problem: $problem)';
}


}

/// @nodoc
abstract mixin class $PhraseRefusedCopyWith<$Res> implements $PhraseResultCopyWith<$Res> {
  factory $PhraseRefusedCopyWith(PhraseRefused value, $Res Function(PhraseRefused) _then) = _$PhraseRefusedCopyWithImpl;
@useResult
$Res call({
 PhraseProblem problem
});




}
/// @nodoc
class _$PhraseRefusedCopyWithImpl<$Res>
    implements $PhraseRefusedCopyWith<$Res> {
  _$PhraseRefusedCopyWithImpl(this._self, this._then);

  final PhraseRefused _self;
  final $Res Function(PhraseRefused) _then;

/// Create a copy of PhraseResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? problem = null,}) {
  return _then(PhraseRefused(
null == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as PhraseProblem,
  ));
}


}

// dart format on
