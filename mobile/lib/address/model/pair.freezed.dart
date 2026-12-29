// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pair.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddressPair {

 EmailAddress get email; ServerAddress get server;
/// Create a copy of AddressPair
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressPairCopyWith<AddressPair> get copyWith => _$AddressPairCopyWithImpl<AddressPair>(this as AddressPair, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AddressPair;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressPair&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.server, _this.server) || other.server == _this.server));
}


@override
int get hashCode {
  final _this = this as AddressPair;
  return Object.hash(runtimeType,_this.email,_this.server);
}

@override
String toString() {
  final _this = this as AddressPair;
  return 'AddressPair(email: ${_this.email}, server: ${_this.server})';
}


}

/// @nodoc
abstract mixin class $AddressPairCopyWith<$Res>  {
  factory $AddressPairCopyWith(AddressPair value, $Res Function(AddressPair) _then) = _$AddressPairCopyWithImpl;
@useResult
$Res call({
 EmailAddress email, ServerAddress server
});


$EmailAddressCopyWith<$Res> get email;$ServerAddressCopyWith<$Res> get server;

}
/// @nodoc
class _$AddressPairCopyWithImpl<$Res>
    implements $AddressPairCopyWith<$Res> {
  _$AddressPairCopyWithImpl(this._self, this._then);

  final AddressPair _self;
  final $Res Function(AddressPair) _then;

/// Create a copy of AddressPair
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? email = null,Object? server = null,}) {
  return _then(AddressPair(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as EmailAddress,server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as ServerAddress,
  ));
}
/// Create a copy of AddressPair
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmailAddressCopyWith<$Res> get email {
  
  return $EmailAddressCopyWith<$Res>(_self.email, (value) {
    return _then(_self.copyWith(email: value));
  });
}/// Create a copy of AddressPair
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerAddressCopyWith<$Res> get server {
  
  return $ServerAddressCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}
}


/// Adds pattern-matching-related methods to [AddressPair].
extension AddressPairPatterns on AddressPair {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddressPair value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddressPair() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddressPair value)  $default,){
final _that = this;
switch (_that) {
case _AddressPair():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddressPair value)?  $default,){
final _that = this;
switch (_that) {
case _AddressPair() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EmailAddress email,  ServerAddress server)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddressPair() when $default != null:
return $default(_that.email,_that.server);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EmailAddress email,  ServerAddress server)  $default,) {final _that = this;
switch (_that) {
case _AddressPair():
return $default(_that.email,_that.server);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EmailAddress email,  ServerAddress server)?  $default,) {final _that = this;
switch (_that) {
case _AddressPair() when $default != null:
return $default(_that.email,_that.server);case _:
  return null;

}
}

}

/// @nodoc


class _AddressPair implements AddressPair {
  const _AddressPair({required this.email, required this.server});
  

@override final  EmailAddress email;
@override final  ServerAddress server;

/// Create a copy of AddressPair
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressPairCopyWith<_AddressPair> get copyWith => __$AddressPairCopyWithImpl<_AddressPair>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressPair&&(identical(other.email, email) || other.email == email)&&(identical(other.server, server) || other.server == server));
}


@override
int get hashCode {
    return Object.hash(runtimeType,email,server);
}

@override
String toString() {
    return 'AddressPair(email: $email, server: $server)';
}


}

/// @nodoc
abstract mixin class _$AddressPairCopyWith<$Res> implements $AddressPairCopyWith<$Res> {
  factory _$AddressPairCopyWith(_AddressPair value, $Res Function(_AddressPair) _then) = __$AddressPairCopyWithImpl;
@override @useResult
$Res call({
 EmailAddress email, ServerAddress server
});


@override $EmailAddressCopyWith<$Res> get email;@override $ServerAddressCopyWith<$Res> get server;

}
/// @nodoc
class __$AddressPairCopyWithImpl<$Res>
    implements _$AddressPairCopyWith<$Res> {
  __$AddressPairCopyWithImpl(this._self, this._then);

  final _AddressPair _self;
  final $Res Function(_AddressPair) _then;

/// Create a copy of AddressPair
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? email = null,Object? server = null,}) {
  return _then(_AddressPair(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as EmailAddress,server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as ServerAddress,
  ));
}

/// Create a copy of AddressPair
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmailAddressCopyWith<$Res> get email {
  
  return $EmailAddressCopyWith<$Res>(_self.email, (value) {
    return _then(_self.copyWith(email: value));
  });
}/// Create a copy of AddressPair
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerAddressCopyWith<$Res> get server {
  
  return $ServerAddressCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}
}

/// @nodoc
mixin _$PairResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PairResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'PairResult()';
}


}

/// @nodoc
class $PairResultCopyWith<$Res>  {
$PairResultCopyWith(PairResult _, $Res Function(PairResult) __);
}


/// Adds pattern-matching-related methods to [PairResult].
extension PairResultPatterns on PairResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Paired value)?  paired,TResult Function( PairRefused value)?  refused,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Paired() when paired != null:
return paired(_that);case PairRefused() when refused != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Paired value)  paired,required TResult Function( PairRefused value)  refused,}){
final _that = this;
switch (_that) {
case Paired():
return paired(_that);case PairRefused():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Paired value)?  paired,TResult? Function( PairRefused value)?  refused,}){
final _that = this;
switch (_that) {
case Paired() when paired != null:
return paired(_that);case PairRefused() when refused != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AddressPair pair)?  paired,TResult Function( String reason)?  refused,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Paired() when paired != null:
return paired(_that.pair);case PairRefused() when refused != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AddressPair pair)  paired,required TResult Function( String reason)  refused,}) {final _that = this;
switch (_that) {
case Paired():
return paired(_that.pair);case PairRefused():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AddressPair pair)?  paired,TResult? Function( String reason)?  refused,}) {final _that = this;
switch (_that) {
case Paired() when paired != null:
return paired(_that.pair);case PairRefused() when refused != null:
return refused(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class Paired implements PairResult {
  const Paired(this.pair);
  

 final  AddressPair pair;

/// Create a copy of PairResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PairedCopyWith<Paired> get copyWith => _$PairedCopyWithImpl<Paired>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Paired&&(identical(other.pair, pair) || other.pair == pair));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pair);
}

@override
String toString() {
    return 'PairResult.paired(pair: $pair)';
}


}

/// @nodoc
abstract mixin class $PairedCopyWith<$Res> implements $PairResultCopyWith<$Res> {
  factory $PairedCopyWith(Paired value, $Res Function(Paired) _then) = _$PairedCopyWithImpl;
@useResult
$Res call({
 AddressPair pair
});


$AddressPairCopyWith<$Res> get pair;

}
/// @nodoc
class _$PairedCopyWithImpl<$Res>
    implements $PairedCopyWith<$Res> {
  _$PairedCopyWithImpl(this._self, this._then);

  final Paired _self;
  final $Res Function(Paired) _then;

/// Create a copy of PairResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pair = null,}) {
  return _then(Paired(
null == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as AddressPair,
  ));
}

/// Create a copy of PairResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressPairCopyWith<$Res> get pair {
  
  return $AddressPairCopyWith<$Res>(_self.pair, (value) {
    return _then(_self.copyWith(pair: value));
  });
}
}

/// @nodoc


class PairRefused implements PairResult {
  const PairRefused(this.reason);
  

 final  String reason;

/// Create a copy of PairResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PairRefusedCopyWith<PairRefused> get copyWith => _$PairRefusedCopyWithImpl<PairRefused>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PairRefused&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'PairResult.refused(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $PairRefusedCopyWith<$Res> implements $PairResultCopyWith<$Res> {
  factory $PairRefusedCopyWith(PairRefused value, $Res Function(PairRefused) _then) = _$PairRefusedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$PairRefusedCopyWithImpl<$Res>
    implements $PairRefusedCopyWith<$Res> {
  _$PairRefusedCopyWithImpl(this._self, this._then);

  final PairRefused _self;
  final $Res Function(PairRefused) _then;

/// Create a copy of PairResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(PairRefused(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
