// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'linking.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Linking {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Linking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Linking()';
}


}

/// @nodoc
class $LinkingCopyWith<$Res>  {
$LinkingCopyWith(Linking _, $Res Function(Linking) __);
}


/// Adds pattern-matching-related methods to [Linking].
extension LinkingPatterns on Linking {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LinkingIdle value)?  idle,TResult Function( LinkingWorking value)?  working,TResult Function( LinkingMade value)?  made,TResult Function( LinkingFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LinkingIdle() when idle != null:
return idle(_that);case LinkingWorking() when working != null:
return working(_that);case LinkingMade() when made != null:
return made(_that);case LinkingFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LinkingIdle value)  idle,required TResult Function( LinkingWorking value)  working,required TResult Function( LinkingMade value)  made,required TResult Function( LinkingFailed value)  failed,}){
final _that = this;
switch (_that) {
case LinkingIdle():
return idle(_that);case LinkingWorking():
return working(_that);case LinkingMade():
return made(_that);case LinkingFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LinkingIdle value)?  idle,TResult? Function( LinkingWorking value)?  working,TResult? Function( LinkingMade value)?  made,TResult? Function( LinkingFailed value)?  failed,}){
final _that = this;
switch (_that) {
case LinkingIdle() when idle != null:
return idle(_that);case LinkingWorking() when working != null:
return working(_that);case LinkingMade() when made != null:
return made(_that);case LinkingFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  working,TResult Function( LinkAddress address)?  made,TResult Function( String reason)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LinkingIdle() when idle != null:
return idle();case LinkingWorking() when working != null:
return working();case LinkingMade() when made != null:
return made(_that.address);case LinkingFailed() when failed != null:
return failed(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  working,required TResult Function( LinkAddress address)  made,required TResult Function( String reason)  failed,}) {final _that = this;
switch (_that) {
case LinkingIdle():
return idle();case LinkingWorking():
return working();case LinkingMade():
return made(_that.address);case LinkingFailed():
return failed(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  working,TResult? Function( LinkAddress address)?  made,TResult? Function( String reason)?  failed,}) {final _that = this;
switch (_that) {
case LinkingIdle() when idle != null:
return idle();case LinkingWorking() when working != null:
return working();case LinkingMade() when made != null:
return made(_that.address);case LinkingFailed() when failed != null:
return failed(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class LinkingIdle implements Linking {
  const LinkingIdle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkingIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Linking.idle()';
}


}




/// @nodoc


class LinkingWorking implements Linking {
  const LinkingWorking();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkingWorking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Linking.working()';
}


}




/// @nodoc


class LinkingMade implements Linking {
  const LinkingMade(this.address);
  

 final  LinkAddress address;

/// Create a copy of Linking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkingMadeCopyWith<LinkingMade> get copyWith => _$LinkingMadeCopyWithImpl<LinkingMade>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkingMade&&(identical(other.address, address) || other.address == address));
}


@override
int get hashCode {
    return Object.hash(runtimeType,address);
}

@override
String toString() {
    return 'Linking.made(address: $address)';
}


}

/// @nodoc
abstract mixin class $LinkingMadeCopyWith<$Res> implements $LinkingCopyWith<$Res> {
  factory $LinkingMadeCopyWith(LinkingMade value, $Res Function(LinkingMade) _then) = _$LinkingMadeCopyWithImpl;
@useResult
$Res call({
 LinkAddress address
});


$LinkAddressCopyWith<$Res> get address;

}
/// @nodoc
class _$LinkingMadeCopyWithImpl<$Res>
    implements $LinkingMadeCopyWith<$Res> {
  _$LinkingMadeCopyWithImpl(this._self, this._then);

  final LinkingMade _self;
  final $Res Function(LinkingMade) _then;

/// Create a copy of Linking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? address = null,}) {
  return _then(LinkingMade(
null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as LinkAddress,
  ));
}

/// Create a copy of Linking
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkAddressCopyWith<$Res> get address {
  
  return $LinkAddressCopyWith<$Res>(_self.address, (value) {
    return _then(_self.copyWith(address: value));
  });
}
}

/// @nodoc


class LinkingFailed implements Linking {
  const LinkingFailed(this.reason);
  

 final  String reason;

/// Create a copy of Linking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkingFailedCopyWith<LinkingFailed> get copyWith => _$LinkingFailedCopyWithImpl<LinkingFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkingFailed&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Linking.failed(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $LinkingFailedCopyWith<$Res> implements $LinkingCopyWith<$Res> {
  factory $LinkingFailedCopyWith(LinkingFailed value, $Res Function(LinkingFailed) _then) = _$LinkingFailedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$LinkingFailedCopyWithImpl<$Res>
    implements $LinkingFailedCopyWith<$Res> {
  _$LinkingFailedCopyWithImpl(this._self, this._then);

  final LinkingFailed _self;
  final $Res Function(LinkingFailed) _then;

/// Create a copy of Linking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(LinkingFailed(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
