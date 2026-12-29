// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'keepass_asked.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KeepassAsked {

 KeepassKind get kind; List<int> get bytes; String get password; DateTime get now;
/// Create a copy of KeepassAsked
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeepassAskedCopyWith<KeepassAsked> get copyWith => _$KeepassAskedCopyWithImpl<KeepassAsked>(this as KeepassAsked, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KeepassAsked;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KeepassAsked&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&const DeepCollectionEquality().equals(other.bytes, _this.bytes)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.now, _this.now) || other.now == _this.now));
}


@override
int get hashCode {
  final _this = this as KeepassAsked;
  return Object.hash(runtimeType,_this.kind,const DeepCollectionEquality().hash(_this.bytes),_this.password,_this.now);
}

@override
String toString() {
  final _this = this as KeepassAsked;
  return 'KeepassAsked(kind: ${_this.kind}, bytes: ${_this.bytes}, password: ${_this.password}, now: ${_this.now})';
}


}

/// @nodoc
abstract mixin class $KeepassAskedCopyWith<$Res>  {
  factory $KeepassAskedCopyWith(KeepassAsked value, $Res Function(KeepassAsked) _then) = _$KeepassAskedCopyWithImpl;
@useResult
$Res call({
 KeepassKind kind, List<int> bytes, String password, DateTime now
});




}
/// @nodoc
class _$KeepassAskedCopyWithImpl<$Res>
    implements $KeepassAskedCopyWith<$Res> {
  _$KeepassAskedCopyWithImpl(this._self, this._then);

  final KeepassAsked _self;
  final $Res Function(KeepassAsked) _then;

/// Create a copy of KeepassAsked
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? bytes = null,Object? password = null,Object? now = null,}) {
  return _then(KeepassAsked(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as KeepassKind,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,now: null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [KeepassAsked].
extension KeepassAskedPatterns on KeepassAsked {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KeepassAsked value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KeepassAsked() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KeepassAsked value)  $default,){
final _that = this;
switch (_that) {
case _KeepassAsked():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KeepassAsked value)?  $default,){
final _that = this;
switch (_that) {
case _KeepassAsked() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( KeepassKind kind,  List<int> bytes,  String password,  DateTime now)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KeepassAsked() when $default != null:
return $default(_that.kind,_that.bytes,_that.password,_that.now);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( KeepassKind kind,  List<int> bytes,  String password,  DateTime now)  $default,) {final _that = this;
switch (_that) {
case _KeepassAsked():
return $default(_that.kind,_that.bytes,_that.password,_that.now);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( KeepassKind kind,  List<int> bytes,  String password,  DateTime now)?  $default,) {final _that = this;
switch (_that) {
case _KeepassAsked() when $default != null:
return $default(_that.kind,_that.bytes,_that.password,_that.now);case _:
  return null;

}
}

}

/// @nodoc


class _KeepassAsked implements KeepassAsked {
  const _KeepassAsked({required this.kind, required  List<int> bytes, required this.password, required this.now}): _bytes = bytes;
  

@override final  KeepassKind kind;
 final  List<int> _bytes;
@override List<int> get bytes {
  if (_bytes is EqualUnmodifiableListView) return _bytes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bytes);
}

@override final  String password;
@override final  DateTime now;

/// Create a copy of KeepassAsked
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KeepassAskedCopyWith<_KeepassAsked> get copyWith => __$KeepassAskedCopyWithImpl<_KeepassAsked>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KeepassAsked&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.bytes, _bytes)&&(identical(other.password, password) || other.password == password)&&(identical(other.now, now) || other.now == now));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,const DeepCollectionEquality().hash(_bytes),password,now);
}

@override
String toString() {
    return 'KeepassAsked(kind: $kind, bytes: $bytes, password: $password, now: $now)';
}


}

/// @nodoc
abstract mixin class _$KeepassAskedCopyWith<$Res> implements $KeepassAskedCopyWith<$Res> {
  factory _$KeepassAskedCopyWith(_KeepassAsked value, $Res Function(_KeepassAsked) _then) = __$KeepassAskedCopyWithImpl;
@override @useResult
$Res call({
 KeepassKind kind, List<int> bytes, String password, DateTime now
});




}
/// @nodoc
class __$KeepassAskedCopyWithImpl<$Res>
    implements _$KeepassAskedCopyWith<$Res> {
  __$KeepassAskedCopyWithImpl(this._self, this._then);

  final _KeepassAsked _self;
  final $Res Function(_KeepassAsked) _then;

/// Create a copy of KeepassAsked
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? bytes = null,Object? password = null,Object? now = null,}) {
  return _then(_KeepassAsked(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as KeepassKind,bytes: null == bytes ? _self._bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,now: null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
