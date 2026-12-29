// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kept.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Kept {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Kept);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Kept()';
}


}

/// @nodoc
class $KeptCopyWith<$Res>  {
$KeptCopyWith(Kept _, $Res Function(Kept) __);
}


/// Adds pattern-matching-related methods to [Kept].
extension KeptPatterns on Kept {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( KeptRead value)?  read,TResult Function( KeptRefused value)?  refused,required TResult orElse(),}){
final _that = this;
switch (_that) {
case KeptRead() when read != null:
return read(_that);case KeptRefused() when refused != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( KeptRead value)  read,required TResult Function( KeptRefused value)  refused,}){
final _that = this;
switch (_that) {
case KeptRead():
return read(_that);case KeptRefused():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( KeptRead value)?  read,TResult? Function( KeptRefused value)?  refused,}){
final _that = this;
switch (_that) {
case KeptRead() when read != null:
return read(_that);case KeptRefused() when refused != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Session held)?  read,TResult Function()?  refused,required TResult orElse(),}) {final _that = this;
switch (_that) {
case KeptRead() when read != null:
return read(_that.held);case KeptRefused() when refused != null:
return refused();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Session held)  read,required TResult Function()  refused,}) {final _that = this;
switch (_that) {
case KeptRead():
return read(_that.held);case KeptRefused():
return refused();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Session held)?  read,TResult? Function()?  refused,}) {final _that = this;
switch (_that) {
case KeptRead() when read != null:
return read(_that.held);case KeptRefused() when refused != null:
return refused();case _:
  return null;

}
}

}

/// @nodoc


class KeptRead implements Kept {
  const KeptRead(this.held);
  

 final  Session held;

/// Create a copy of Kept
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeptReadCopyWith<KeptRead> get copyWith => _$KeptReadCopyWithImpl<KeptRead>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is KeptRead&&(identical(other.held, held) || other.held == held));
}


@override
int get hashCode {
    return Object.hash(runtimeType,held);
}

@override
String toString() {
    return 'Kept.read(held: $held)';
}


}

/// @nodoc
abstract mixin class $KeptReadCopyWith<$Res> implements $KeptCopyWith<$Res> {
  factory $KeptReadCopyWith(KeptRead value, $Res Function(KeptRead) _then) = _$KeptReadCopyWithImpl;
@useResult
$Res call({
 Session held
});


$SessionCopyWith<$Res> get held;

}
/// @nodoc
class _$KeptReadCopyWithImpl<$Res>
    implements $KeptReadCopyWith<$Res> {
  _$KeptReadCopyWithImpl(this._self, this._then);

  final KeptRead _self;
  final $Res Function(KeptRead) _then;

/// Create a copy of Kept
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? held = null,}) {
  return _then(KeptRead(
null == held ? _self.held : held // ignore: cast_nullable_to_non_nullable
as Session,
  ));
}

/// Create a copy of Kept
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SessionCopyWith<$Res> get held {
  
  return $SessionCopyWith<$Res>(_self.held, (value) {
    return _then(_self.copyWith(held: value));
  });
}
}

/// @nodoc


class KeptRefused implements Kept {
  const KeptRefused();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is KeptRefused);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Kept.refused()';
}


}




// dart format on
