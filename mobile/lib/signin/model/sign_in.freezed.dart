// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_in.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SignInForm {

 String get server; String get email; String? get error;
/// Create a copy of SignInForm
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignInFormCopyWith<SignInForm> get copyWith => _$SignInFormCopyWithImpl<SignInForm>(this as SignInForm, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SignInForm;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignInForm&&(identical(other.server, _this.server) || other.server == _this.server)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as SignInForm;
  return Object.hash(runtimeType,_this.server,_this.email,_this.error);
}

@override
String toString() {
  final _this = this as SignInForm;
  return 'SignInForm(server: ${_this.server}, email: ${_this.email}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $SignInFormCopyWith<$Res>  {
  factory $SignInFormCopyWith(SignInForm value, $Res Function(SignInForm) _then) = _$SignInFormCopyWithImpl;
@useResult
$Res call({
 String server, String email, String? error
});




}
/// @nodoc
class _$SignInFormCopyWithImpl<$Res>
    implements $SignInFormCopyWith<$Res> {
  _$SignInFormCopyWithImpl(this._self, this._then);

  final SignInForm _self;
  final $Res Function(SignInForm) _then;

/// Create a copy of SignInForm
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? server = null,Object? email = null,Object? error = freezed,}) {
  return _then(SignInForm(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SignInForm].
extension SignInFormPatterns on SignInForm {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignInForm value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignInForm() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignInForm value)  $default,){
final _that = this;
switch (_that) {
case _SignInForm():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignInForm value)?  $default,){
final _that = this;
switch (_that) {
case _SignInForm() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String server,  String email,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignInForm() when $default != null:
return $default(_that.server,_that.email,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String server,  String email,  String? error)  $default,) {final _that = this;
switch (_that) {
case _SignInForm():
return $default(_that.server,_that.email,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String server,  String email,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _SignInForm() when $default != null:
return $default(_that.server,_that.email,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _SignInForm extends SignInForm {
  const _SignInForm({this.server = "", this.email = "", this.error}): super._();
  

@override@JsonKey() final  String server;
@override@JsonKey() final  String email;
@override final  String? error;

/// Create a copy of SignInForm
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignInFormCopyWith<_SignInForm> get copyWith => __$SignInFormCopyWithImpl<_SignInForm>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignInForm&&(identical(other.server, server) || other.server == server)&&(identical(other.email, email) || other.email == email)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,server,email,error);
}

@override
String toString() {
    return 'SignInForm(server: $server, email: $email, error: $error)';
}


}

/// @nodoc
abstract mixin class _$SignInFormCopyWith<$Res> implements $SignInFormCopyWith<$Res> {
  factory _$SignInFormCopyWith(_SignInForm value, $Res Function(_SignInForm) _then) = __$SignInFormCopyWithImpl;
@override @useResult
$Res call({
 String server, String email, String? error
});




}
/// @nodoc
class __$SignInFormCopyWithImpl<$Res>
    implements _$SignInFormCopyWith<$Res> {
  __$SignInFormCopyWithImpl(this._self, this._then);

  final _SignInForm _self;
  final $Res Function(_SignInForm) _then;

/// Create a copy of SignInForm
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? server = null,Object? email = null,Object? error = freezed,}) {
  return _then(_SignInForm(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
