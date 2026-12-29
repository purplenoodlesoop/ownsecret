// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'server_address.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServerAddress {

 String get text;
/// Create a copy of ServerAddress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerAddressCopyWith<ServerAddress> get copyWith => _$ServerAddressCopyWithImpl<ServerAddress>(this as ServerAddress, _$identity);

  /// Serializes this ServerAddress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServerAddress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerAddress&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServerAddress;
  return Object.hash(runtimeType,_this.text);
}

@override
String toString() {
  final _this = this as ServerAddress;
  return 'ServerAddress(text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $ServerAddressCopyWith<$Res>  {
  factory $ServerAddressCopyWith(ServerAddress value, $Res Function(ServerAddress) _then) = _$ServerAddressCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$ServerAddressCopyWithImpl<$Res>
    implements $ServerAddressCopyWith<$Res> {
  _$ServerAddressCopyWithImpl(this._self, this._then);

  final ServerAddress _self;
  final $Res Function(ServerAddress) _then;

/// Create a copy of ServerAddress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,}) {
  return _then(ServerAddress(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerAddress].
extension ServerAddressPatterns on ServerAddress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerAddress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerAddress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerAddress value)  $default,){
final _that = this;
switch (_that) {
case _ServerAddress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerAddress value)?  $default,){
final _that = this;
switch (_that) {
case _ServerAddress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerAddress() when $default != null:
return $default(_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text)  $default,) {final _that = this;
switch (_that) {
case _ServerAddress():
return $default(_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text)?  $default,) {final _that = this;
switch (_that) {
case _ServerAddress() when $default != null:
return $default(_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerAddress extends ServerAddress {
  const _ServerAddress({required this.text}): super._();
  factory _ServerAddress.fromJson(Map<String, dynamic> json) => _$ServerAddressFromJson(json);

@override final  String text;

/// Create a copy of ServerAddress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerAddressCopyWith<_ServerAddress> get copyWith => __$ServerAddressCopyWithImpl<_ServerAddress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerAddressToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerAddress&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text);
}

@override
String toString() {
    return 'ServerAddress(text: $text)';
}


}

/// @nodoc
abstract mixin class _$ServerAddressCopyWith<$Res> implements $ServerAddressCopyWith<$Res> {
  factory _$ServerAddressCopyWith(_ServerAddress value, $Res Function(_ServerAddress) _then) = __$ServerAddressCopyWithImpl;
@override @useResult
$Res call({
 String text
});




}
/// @nodoc
class __$ServerAddressCopyWithImpl<$Res>
    implements _$ServerAddressCopyWith<$Res> {
  __$ServerAddressCopyWithImpl(this._self, this._then);

  final _ServerAddress _self;
  final $Res Function(_ServerAddress) _then;

/// Create a copy of ServerAddress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(_ServerAddress(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ServerAddressResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerAddressResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ServerAddressResult()';
}


}

/// @nodoc
class $ServerAddressResultCopyWith<$Res>  {
$ServerAddressResultCopyWith(ServerAddressResult _, $Res Function(ServerAddressResult) __);
}


/// Adds pattern-matching-related methods to [ServerAddressResult].
extension ServerAddressResultPatterns on ServerAddressResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ServerAddressAccepted value)?  accepted,TResult Function( ServerAddressRefused value)?  refused,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ServerAddressAccepted() when accepted != null:
return accepted(_that);case ServerAddressRefused() when refused != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ServerAddressAccepted value)  accepted,required TResult Function( ServerAddressRefused value)  refused,}){
final _that = this;
switch (_that) {
case ServerAddressAccepted():
return accepted(_that);case ServerAddressRefused():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ServerAddressAccepted value)?  accepted,TResult? Function( ServerAddressRefused value)?  refused,}){
final _that = this;
switch (_that) {
case ServerAddressAccepted() when accepted != null:
return accepted(_that);case ServerAddressRefused() when refused != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ServerAddress address)?  accepted,TResult Function( ServerAddressProblem problem)?  refused,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ServerAddressAccepted() when accepted != null:
return accepted(_that.address);case ServerAddressRefused() when refused != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ServerAddress address)  accepted,required TResult Function( ServerAddressProblem problem)  refused,}) {final _that = this;
switch (_that) {
case ServerAddressAccepted():
return accepted(_that.address);case ServerAddressRefused():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ServerAddress address)?  accepted,TResult? Function( ServerAddressProblem problem)?  refused,}) {final _that = this;
switch (_that) {
case ServerAddressAccepted() when accepted != null:
return accepted(_that.address);case ServerAddressRefused() when refused != null:
return refused(_that.problem);case _:
  return null;

}
}

}

/// @nodoc


class ServerAddressAccepted implements ServerAddressResult {
  const ServerAddressAccepted(this.address);
  

 final  ServerAddress address;

/// Create a copy of ServerAddressResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerAddressAcceptedCopyWith<ServerAddressAccepted> get copyWith => _$ServerAddressAcceptedCopyWithImpl<ServerAddressAccepted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerAddressAccepted&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode {
    return Object.hash(runtimeType,address);
}

@override
String toString() {
    return 'ServerAddressResult.accepted(address: $address)';
}


}

/// @nodoc
abstract mixin class $ServerAddressAcceptedCopyWith<$Res> implements $ServerAddressResultCopyWith<$Res> {
  factory $ServerAddressAcceptedCopyWith(ServerAddressAccepted value, $Res Function(ServerAddressAccepted) _then) = _$ServerAddressAcceptedCopyWithImpl;
@useResult
$Res call({
 ServerAddress address
});


$ServerAddressCopyWith<$Res> get address;

}
/// @nodoc
class _$ServerAddressAcceptedCopyWithImpl<$Res>
    implements $ServerAddressAcceptedCopyWith<$Res> {
  _$ServerAddressAcceptedCopyWithImpl(this._self, this._then);

  final ServerAddressAccepted _self;
  final $Res Function(ServerAddressAccepted) _then;

/// Create a copy of ServerAddressResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? address = null,}) {
  return _then(ServerAddressAccepted(
null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as ServerAddress,
  ));
}

/// Create a copy of ServerAddressResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerAddressCopyWith<$Res> get address {
  
  return $ServerAddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}

/// @nodoc


class ServerAddressRefused implements ServerAddressResult {
  const ServerAddressRefused(this.problem);
  

 final  ServerAddressProblem problem;

/// Create a copy of ServerAddressResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerAddressRefusedCopyWith<ServerAddressRefused> get copyWith => _$ServerAddressRefusedCopyWithImpl<ServerAddressRefused>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerAddressRefused&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode {
    return Object.hash(runtimeType,problem);
}

@override
String toString() {
    return 'ServerAddressResult.refused(problem: $problem)';
}


}

/// @nodoc
abstract mixin class $ServerAddressRefusedCopyWith<$Res> implements $ServerAddressResultCopyWith<$Res> {
  factory $ServerAddressRefusedCopyWith(ServerAddressRefused value, $Res Function(ServerAddressRefused) _then) = _$ServerAddressRefusedCopyWithImpl;
@useResult
$Res call({
 ServerAddressProblem problem
});




}
/// @nodoc
class _$ServerAddressRefusedCopyWithImpl<$Res>
    implements $ServerAddressRefusedCopyWith<$Res> {
  _$ServerAddressRefusedCopyWithImpl(this._self, this._then);

  final ServerAddressRefused _self;
  final $Res Function(ServerAddressRefused) _then;

/// Create a copy of ServerAddressResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? problem = null,}) {
  return _then(ServerAddressRefused(
null == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as ServerAddressProblem,
  ));
}


}

// dart format on
