// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'link_address.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LinkAddress {

 Uri get page; String get linkId; Bytes get secret;
/// Create a copy of LinkAddress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkAddressCopyWith<LinkAddress> get copyWith => _$LinkAddressCopyWithImpl<LinkAddress>(this as LinkAddress, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LinkAddress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkAddress&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.linkId, _this.linkId) || other.linkId == _this.linkId)&&(identical(other.secret, _this.secret) || other.secret == _this.secret));
}


@override
int get hashCode {
  final _this = this as LinkAddress;
  return Object.hash(runtimeType,_this.page,_this.linkId,_this.secret);
}

@override
String toString() {
  final _this = this as LinkAddress;
  return 'LinkAddress(page: ${_this.page}, linkId: ${_this.linkId}, secret: ${_this.secret})';
}


}

/// @nodoc
abstract mixin class $LinkAddressCopyWith<$Res>  {
  factory $LinkAddressCopyWith(LinkAddress value, $Res Function(LinkAddress) _then) = _$LinkAddressCopyWithImpl;
@useResult
$Res call({
 Uri page, String linkId, Bytes secret
});




}
/// @nodoc
class _$LinkAddressCopyWithImpl<$Res>
    implements $LinkAddressCopyWith<$Res> {
  _$LinkAddressCopyWithImpl(this._self, this._then);

  final LinkAddress _self;
  final $Res Function(LinkAddress) _then;

/// Create a copy of LinkAddress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? linkId = null,Object? secret = null,}) {
  return _then(LinkAddress(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as Uri,linkId: null == linkId ? _self.linkId : linkId // ignore: cast_nullable_to_non_nullable
as String,secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}

}


/// Adds pattern-matching-related methods to [LinkAddress].
extension LinkAddressPatterns on LinkAddress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LinkAddress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LinkAddress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LinkAddress value)  $default,){
final _that = this;
switch (_that) {
case _LinkAddress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LinkAddress value)?  $default,){
final _that = this;
switch (_that) {
case _LinkAddress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Uri page,  String linkId,  Bytes secret)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LinkAddress() when $default != null:
return $default(_that.page,_that.linkId,_that.secret);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Uri page,  String linkId,  Bytes secret)  $default,) {final _that = this;
switch (_that) {
case _LinkAddress():
return $default(_that.page,_that.linkId,_that.secret);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Uri page,  String linkId,  Bytes secret)?  $default,) {final _that = this;
switch (_that) {
case _LinkAddress() when $default != null:
return $default(_that.page,_that.linkId,_that.secret);case _:
  return null;

}
}

}

/// @nodoc


class _LinkAddress extends LinkAddress {
  const _LinkAddress({required this.page, required this.linkId, required this.secret}): super._();
  

@override final  Uri page;
@override final  String linkId;
@override final  Bytes secret;

/// Create a copy of LinkAddress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LinkAddressCopyWith<_LinkAddress> get copyWith => __$LinkAddressCopyWithImpl<_LinkAddress>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LinkAddress&&(identical(other.page, page) || other.page == page)&&(identical(other.linkId, linkId) || other.linkId == linkId)&&(identical(other.secret, secret) || other.secret == secret));
}


@override
int get hashCode {
    return Object.hash(runtimeType,page,linkId,secret);
}

@override
String toString() {
    return 'LinkAddress(page: $page, linkId: $linkId, secret: $secret)';
}


}

/// @nodoc
abstract mixin class _$LinkAddressCopyWith<$Res> implements $LinkAddressCopyWith<$Res> {
  factory _$LinkAddressCopyWith(_LinkAddress value, $Res Function(_LinkAddress) _then) = __$LinkAddressCopyWithImpl;
@override @useResult
$Res call({
 Uri page, String linkId, Bytes secret
});




}
/// @nodoc
class __$LinkAddressCopyWithImpl<$Res>
    implements _$LinkAddressCopyWith<$Res> {
  __$LinkAddressCopyWithImpl(this._self, this._then);

  final _LinkAddress _self;
  final $Res Function(_LinkAddress) _then;

/// Create a copy of LinkAddress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? linkId = null,Object? secret = null,}) {
  return _then(_LinkAddress(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as Uri,linkId: null == linkId ? _self.linkId : linkId // ignore: cast_nullable_to_non_nullable
as String,secret: null == secret ? _self.secret : secret // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}


}

// dart format on
