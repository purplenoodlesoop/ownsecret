// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'email_address.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EmailAddress {

 String get text;
/// Create a copy of EmailAddress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmailAddressCopyWith<EmailAddress> get copyWith => _$EmailAddressCopyWithImpl<EmailAddress>(this as EmailAddress, _$identity);

  /// Serializes this EmailAddress to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EmailAddress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmailAddress&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EmailAddress;
  return Object.hash(runtimeType,_this.text);
}

@override
String toString() {
  final _this = this as EmailAddress;
  return 'EmailAddress(text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $EmailAddressCopyWith<$Res>  {
  factory $EmailAddressCopyWith(EmailAddress value, $Res Function(EmailAddress) _then) = _$EmailAddressCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$EmailAddressCopyWithImpl<$Res>
    implements $EmailAddressCopyWith<$Res> {
  _$EmailAddressCopyWithImpl(this._self, this._then);

  final EmailAddress _self;
  final $Res Function(EmailAddress) _then;

/// Create a copy of EmailAddress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,}) {
  return _then(EmailAddress(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EmailAddress].
extension EmailAddressPatterns on EmailAddress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmailAddress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmailAddress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmailAddress value)  $default,){
final _that = this;
switch (_that) {
case _EmailAddress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmailAddress value)?  $default,){
final _that = this;
switch (_that) {
case _EmailAddress() when $default != null:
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
case _EmailAddress() when $default != null:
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
case _EmailAddress():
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
case _EmailAddress() when $default != null:
return $default(_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EmailAddress extends EmailAddress {
  const _EmailAddress({required this.text}): super._();
  factory _EmailAddress.fromJson(Map<String, dynamic> json) => _$EmailAddressFromJson(json);

@override final  String text;

/// Create a copy of EmailAddress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmailAddressCopyWith<_EmailAddress> get copyWith => __$EmailAddressCopyWithImpl<_EmailAddress>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmailAddressToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmailAddress&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text);
}

@override
String toString() {
    return 'EmailAddress(text: $text)';
}


}

/// @nodoc
abstract mixin class _$EmailAddressCopyWith<$Res> implements $EmailAddressCopyWith<$Res> {
  factory _$EmailAddressCopyWith(_EmailAddress value, $Res Function(_EmailAddress) _then) = __$EmailAddressCopyWithImpl;
@override @useResult
$Res call({
 String text
});




}
/// @nodoc
class __$EmailAddressCopyWithImpl<$Res>
    implements _$EmailAddressCopyWith<$Res> {
  __$EmailAddressCopyWithImpl(this._self, this._then);

  final _EmailAddress _self;
  final $Res Function(_EmailAddress) _then;

/// Create a copy of EmailAddress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(_EmailAddress(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$EmailAddressResult {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EmailAddressResult);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EmailAddressResult()';
}


}

/// @nodoc
class $EmailAddressResultCopyWith<$Res>  {
$EmailAddressResultCopyWith(EmailAddressResult _, $Res Function(EmailAddressResult) __);
}


/// Adds pattern-matching-related methods to [EmailAddressResult].
extension EmailAddressResultPatterns on EmailAddressResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EmailAddressAccepted value)?  accepted,TResult Function( EmailAddressRefused value)?  refused,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EmailAddressAccepted() when accepted != null:
return accepted(_that);case EmailAddressRefused() when refused != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EmailAddressAccepted value)  accepted,required TResult Function( EmailAddressRefused value)  refused,}){
final _that = this;
switch (_that) {
case EmailAddressAccepted():
return accepted(_that);case EmailAddressRefused():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EmailAddressAccepted value)?  accepted,TResult? Function( EmailAddressRefused value)?  refused,}){
final _that = this;
switch (_that) {
case EmailAddressAccepted() when accepted != null:
return accepted(_that);case EmailAddressRefused() when refused != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( EmailAddress address)?  accepted,TResult Function( EmailAddressProblem problem)?  refused,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EmailAddressAccepted() when accepted != null:
return accepted(_that.address);case EmailAddressRefused() when refused != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( EmailAddress address)  accepted,required TResult Function( EmailAddressProblem problem)  refused,}) {final _that = this;
switch (_that) {
case EmailAddressAccepted():
return accepted(_that.address);case EmailAddressRefused():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( EmailAddress address)?  accepted,TResult? Function( EmailAddressProblem problem)?  refused,}) {final _that = this;
switch (_that) {
case EmailAddressAccepted() when accepted != null:
return accepted(_that.address);case EmailAddressRefused() when refused != null:
return refused(_that.problem);case _:
  return null;

}
}

}

/// @nodoc


class EmailAddressAccepted implements EmailAddressResult {
  const EmailAddressAccepted(this.address);
  

 final  EmailAddress address;

/// Create a copy of EmailAddressResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmailAddressAcceptedCopyWith<EmailAddressAccepted> get copyWith => _$EmailAddressAcceptedCopyWithImpl<EmailAddressAccepted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EmailAddressAccepted&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode {
    return Object.hash(runtimeType,address);
}

@override
String toString() {
    return 'EmailAddressResult.accepted(address: $address)';
}


}

/// @nodoc
abstract mixin class $EmailAddressAcceptedCopyWith<$Res> implements $EmailAddressResultCopyWith<$Res> {
  factory $EmailAddressAcceptedCopyWith(EmailAddressAccepted value, $Res Function(EmailAddressAccepted) _then) = _$EmailAddressAcceptedCopyWithImpl;
@useResult
$Res call({
 EmailAddress address
});


$EmailAddressCopyWith<$Res> get address;

}
/// @nodoc
class _$EmailAddressAcceptedCopyWithImpl<$Res>
    implements $EmailAddressAcceptedCopyWith<$Res> {
  _$EmailAddressAcceptedCopyWithImpl(this._self, this._then);

  final EmailAddressAccepted _self;
  final $Res Function(EmailAddressAccepted) _then;

/// Create a copy of EmailAddressResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? address = null,}) {
  return _then(EmailAddressAccepted(
null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as EmailAddress,
  ));
}

/// Create a copy of EmailAddressResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmailAddressCopyWith<$Res> get address {
  
  return $EmailAddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}

/// @nodoc


class EmailAddressRefused implements EmailAddressResult {
  const EmailAddressRefused(this.problem);
  

 final  EmailAddressProblem problem;

/// Create a copy of EmailAddressResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmailAddressRefusedCopyWith<EmailAddressRefused> get copyWith => _$EmailAddressRefusedCopyWithImpl<EmailAddressRefused>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EmailAddressRefused&&(identical(other.problem, problem) || other.problem == problem));
}


@override
int get hashCode {
    return Object.hash(runtimeType,problem);
}

@override
String toString() {
    return 'EmailAddressResult.refused(problem: $problem)';
}


}

/// @nodoc
abstract mixin class $EmailAddressRefusedCopyWith<$Res> implements $EmailAddressResultCopyWith<$Res> {
  factory $EmailAddressRefusedCopyWith(EmailAddressRefused value, $Res Function(EmailAddressRefused) _then) = _$EmailAddressRefusedCopyWithImpl;
@useResult
$Res call({
 EmailAddressProblem problem
});




}
/// @nodoc
class _$EmailAddressRefusedCopyWithImpl<$Res>
    implements $EmailAddressRefusedCopyWith<$Res> {
  _$EmailAddressRefusedCopyWithImpl(this._self, this._then);

  final EmailAddressRefused _self;
  final $Res Function(EmailAddressRefused) _then;

/// Create a copy of EmailAddressResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? problem = null,}) {
  return _then(EmailAddressRefused(
null == problem ? _self.problem : problem // ignore: cast_nullable_to_non_nullable
as EmailAddressProblem,
  ));
}


}

// dart format on
