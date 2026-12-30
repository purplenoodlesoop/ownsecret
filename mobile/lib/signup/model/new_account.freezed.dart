// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'new_account.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewAccount {

 AddressPair get pair; CreateAccountRequest get request; DeviceSecrets get device; KeyMaterial get material;
/// Create a copy of NewAccount
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewAccountCopyWith<NewAccount> get copyWith => _$NewAccountCopyWithImpl<NewAccount>(this as NewAccount, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NewAccount;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewAccount&&(identical(other.pair, _this.pair) || other.pair == _this.pair)&&(identical(other.request, _this.request) || other.request == _this.request)&&(identical(other.device, _this.device) || other.device == _this.device)&&(identical(other.material, _this.material) || other.material == _this.material));
}


@override
int get hashCode {
  final _this = this as NewAccount;
  return Object.hash(runtimeType,_this.pair,_this.request,_this.device,_this.material);
}

@override
String toString() {
  final _this = this as NewAccount;
  return 'NewAccount(pair: ${_this.pair}, request: ${_this.request}, device: ${_this.device}, material: ${_this.material})';
}


}

/// @nodoc
abstract mixin class $NewAccountCopyWith<$Res>  {
  factory $NewAccountCopyWith(NewAccount value, $Res Function(NewAccount) _then) = _$NewAccountCopyWithImpl;
@useResult
$Res call({
 AddressPair pair, CreateAccountRequest request, DeviceSecrets device, KeyMaterial material
});


$AddressPairCopyWith<$Res> get pair;$DeviceSecretsCopyWith<$Res> get device;$KeyMaterialCopyWith<$Res> get material;

}
/// @nodoc
class _$NewAccountCopyWithImpl<$Res>
    implements $NewAccountCopyWith<$Res> {
  _$NewAccountCopyWithImpl(this._self, this._then);

  final NewAccount _self;
  final $Res Function(NewAccount) _then;

/// Create a copy of NewAccount
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pair = null,Object? request = null,Object? device = null,Object? material = null,}) {
  return _then(NewAccount(
pair: null == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as AddressPair,request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as CreateAccountRequest,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as DeviceSecrets,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as KeyMaterial,
  ));
}
/// Create a copy of NewAccount
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressPairCopyWith<$Res> get pair {
  
  return $AddressPairCopyWith<$Res>(_self.pair, (value) {
    return _then(_self.copyWith(pair: value));
  });
}/// Create a copy of NewAccount
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceSecretsCopyWith<$Res> get device {
  
  return $DeviceSecretsCopyWith<$Res>(_self.device, (value) {
    return _then(_self.copyWith(device: value));
  });
}/// Create a copy of NewAccount
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KeyMaterialCopyWith<$Res> get material {
  
  return $KeyMaterialCopyWith<$Res>(_self.material, (value) {
    return _then(_self.copyWith(material: value));
  });
}
}


/// Adds pattern-matching-related methods to [NewAccount].
extension NewAccountPatterns on NewAccount {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewAccount value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewAccount() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewAccount value)  $default,){
final _that = this;
switch (_that) {
case _NewAccount():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewAccount value)?  $default,){
final _that = this;
switch (_that) {
case _NewAccount() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AddressPair pair,  CreateAccountRequest request,  DeviceSecrets device,  KeyMaterial material)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewAccount() when $default != null:
return $default(_that.pair,_that.request,_that.device,_that.material);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AddressPair pair,  CreateAccountRequest request,  DeviceSecrets device,  KeyMaterial material)  $default,) {final _that = this;
switch (_that) {
case _NewAccount():
return $default(_that.pair,_that.request,_that.device,_that.material);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AddressPair pair,  CreateAccountRequest request,  DeviceSecrets device,  KeyMaterial material)?  $default,) {final _that = this;
switch (_that) {
case _NewAccount() when $default != null:
return $default(_that.pair,_that.request,_that.device,_that.material);case _:
  return null;

}
}

}

/// @nodoc


class _NewAccount implements NewAccount {
  const _NewAccount({required this.pair, required this.request, required this.device, required this.material});
  

@override final  AddressPair pair;
@override final  CreateAccountRequest request;
@override final  DeviceSecrets device;
@override final  KeyMaterial material;

/// Create a copy of NewAccount
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewAccountCopyWith<_NewAccount> get copyWith => __$NewAccountCopyWithImpl<_NewAccount>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewAccount&&(identical(other.pair, pair) || other.pair == pair)&&(identical(other.request, request) || other.request == request)&&(identical(other.device, device) || other.device == device)&&(identical(other.material, material) || other.material == material));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pair,request,device,material);
}

@override
String toString() {
    return 'NewAccount(pair: $pair, request: $request, device: $device, material: $material)';
}


}

/// @nodoc
abstract mixin class _$NewAccountCopyWith<$Res> implements $NewAccountCopyWith<$Res> {
  factory _$NewAccountCopyWith(_NewAccount value, $Res Function(_NewAccount) _then) = __$NewAccountCopyWithImpl;
@override @useResult
$Res call({
 AddressPair pair, CreateAccountRequest request, DeviceSecrets device, KeyMaterial material
});


@override $AddressPairCopyWith<$Res> get pair;@override $DeviceSecretsCopyWith<$Res> get device;@override $KeyMaterialCopyWith<$Res> get material;

}
/// @nodoc
class __$NewAccountCopyWithImpl<$Res>
    implements _$NewAccountCopyWith<$Res> {
  __$NewAccountCopyWithImpl(this._self, this._then);

  final _NewAccount _self;
  final $Res Function(_NewAccount) _then;

/// Create a copy of NewAccount
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pair = null,Object? request = null,Object? device = null,Object? material = null,}) {
  return _then(_NewAccount(
pair: null == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as AddressPair,request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as CreateAccountRequest,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as DeviceSecrets,material: null == material ? _self.material : material // ignore: cast_nullable_to_non_nullable
as KeyMaterial,
  ));
}

/// Create a copy of NewAccount
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddressPairCopyWith<$Res> get pair {
  
  return $AddressPairCopyWith<$Res>(_self.pair, (value) {
    return _then(_self.copyWith(pair: value));
  });
}/// Create a copy of NewAccount
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceSecretsCopyWith<$Res> get device {
  
  return $DeviceSecretsCopyWith<$Res>(_self.device, (value) {
    return _then(_self.copyWith(device: value));
  });
}/// Create a copy of NewAccount
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KeyMaterialCopyWith<$Res> get material {
  
  return $KeyMaterialCopyWith<$Res>(_self.material, (value) {
    return _then(_self.copyWith(material: value));
  });
}
}

// dart format on
