// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'finishing.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Lingering {

 SessionSignedIn get session; Connection get connection;
/// Create a copy of Lingering
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LingeringCopyWith<Lingering> get copyWith => _$LingeringCopyWithImpl<Lingering>(this as Lingering, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Lingering;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Lingering&&const DeepCollectionEquality().equals(other.session, _this.session)&&(identical(other.connection, _this.connection) || other.connection == _this.connection));
}


@override
int get hashCode {
  final _this = this as Lingering;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.session),_this.connection);
}

@override
String toString() {
  final _this = this as Lingering;
  return 'Lingering(session: ${_this.session}, connection: ${_this.connection})';
}


}

/// @nodoc
abstract mixin class $LingeringCopyWith<$Res>  {
  factory $LingeringCopyWith(Lingering value, $Res Function(Lingering) _then) = _$LingeringCopyWithImpl;
@useResult
$Res call({
 SessionSignedIn session, Connection connection
});


$ConnectionCopyWith<$Res> get connection;

}
/// @nodoc
class _$LingeringCopyWithImpl<$Res>
    implements $LingeringCopyWith<$Res> {
  _$LingeringCopyWithImpl(this._self, this._then);

  final Lingering _self;
  final $Res Function(Lingering) _then;

/// Create a copy of Lingering
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? session = freezed,Object? connection = null,}) {
  return _then(Lingering(
session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as SessionSignedIn,connection: null == connection ? _self.connection : connection // ignore: cast_nullable_to_non_nullable
as Connection,
  ));
}
/// Create a copy of Lingering
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConnectionCopyWith<$Res> get connection {
  
  return $ConnectionCopyWith<$Res>(_self.connection, (value) {
    return _then(_self.copyWith(connection: value));
  });
}
}


/// Adds pattern-matching-related methods to [Lingering].
extension LingeringPatterns on Lingering {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Lingering value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Lingering() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Lingering value)  $default,){
final _that = this;
switch (_that) {
case _Lingering():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Lingering value)?  $default,){
final _that = this;
switch (_that) {
case _Lingering() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SessionSignedIn session,  Connection connection)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Lingering() when $default != null:
return $default(_that.session,_that.connection);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SessionSignedIn session,  Connection connection)  $default,) {final _that = this;
switch (_that) {
case _Lingering():
return $default(_that.session,_that.connection);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SessionSignedIn session,  Connection connection)?  $default,) {final _that = this;
switch (_that) {
case _Lingering() when $default != null:
return $default(_that.session,_that.connection);case _:
  return null;

}
}

}

/// @nodoc


class _Lingering implements Lingering {
  const _Lingering({required this.session, required this.connection});
  

@override final  SessionSignedIn session;
@override final  Connection connection;

/// Create a copy of Lingering
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LingeringCopyWith<_Lingering> get copyWith => __$LingeringCopyWithImpl<_Lingering>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Lingering&&const DeepCollectionEquality().equals(other.session, session)&&(identical(other.connection, connection) || other.connection == connection));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(session),connection);
}

@override
String toString() {
    return 'Lingering(session: $session, connection: $connection)';
}


}

/// @nodoc
abstract mixin class _$LingeringCopyWith<$Res> implements $LingeringCopyWith<$Res> {
  factory _$LingeringCopyWith(_Lingering value, $Res Function(_Lingering) _then) = __$LingeringCopyWithImpl;
@override @useResult
$Res call({
 SessionSignedIn session, Connection connection
});


@override $ConnectionCopyWith<$Res> get connection;

}
/// @nodoc
class __$LingeringCopyWithImpl<$Res>
    implements _$LingeringCopyWith<$Res> {
  __$LingeringCopyWithImpl(this._self, this._then);

  final _Lingering _self;
  final $Res Function(_Lingering) _then;

/// Create a copy of Lingering
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? session = freezed,Object? connection = null,}) {
  return _then(_Lingering(
session: freezed == session ? _self.session : session // ignore: cast_nullable_to_non_nullable
as SessionSignedIn,connection: null == connection ? _self.connection : connection // ignore: cast_nullable_to_non_nullable
as Connection,
  ));
}

/// Create a copy of Lingering
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConnectionCopyWith<$Res> get connection {
  
  return $ConnectionCopyWith<$Res>(_self.connection, (value) {
    return _then(_self.copyWith(connection: value));
  });
}
}

/// @nodoc
mixin _$Finishing {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Finishing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Finishing()';
}


}

/// @nodoc
class $FinishingCopyWith<$Res>  {
$FinishingCopyWith(Finishing _, $Res Function(Finishing) __);
}


/// Adds pattern-matching-related methods to [Finishing].
extension FinishingPatterns on Finishing {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( FinishingQuiet value)?  quiet,TResult Function( FinishingWorking value)?  working,required TResult orElse(),}){
final _that = this;
switch (_that) {
case FinishingQuiet() when quiet != null:
return quiet(_that);case FinishingWorking() when working != null:
return working(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( FinishingQuiet value)  quiet,required TResult Function( FinishingWorking value)  working,}){
final _that = this;
switch (_that) {
case FinishingQuiet():
return quiet(_that);case FinishingWorking():
return working(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( FinishingQuiet value)?  quiet,TResult? Function( FinishingWorking value)?  working,}){
final _that = this;
switch (_that) {
case FinishingQuiet() when quiet != null:
return quiet(_that);case FinishingWorking() when working != null:
return working(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  quiet,TResult Function( int underWay,  Completer<void> done,  Lingering? held)?  working,required TResult orElse(),}) {final _that = this;
switch (_that) {
case FinishingQuiet() when quiet != null:
return quiet();case FinishingWorking() when working != null:
return working(_that.underWay,_that.done,_that.held);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  quiet,required TResult Function( int underWay,  Completer<void> done,  Lingering? held)  working,}) {final _that = this;
switch (_that) {
case FinishingQuiet():
return quiet();case FinishingWorking():
return working(_that.underWay,_that.done,_that.held);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  quiet,TResult? Function( int underWay,  Completer<void> done,  Lingering? held)?  working,}) {final _that = this;
switch (_that) {
case FinishingQuiet() when quiet != null:
return quiet();case FinishingWorking() when working != null:
return working(_that.underWay,_that.done,_that.held);case _:
  return null;

}
}

}

/// @nodoc


class FinishingQuiet extends Finishing {
  const FinishingQuiet(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FinishingQuiet);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Finishing.quiet()';
}


}




/// @nodoc


class FinishingWorking extends Finishing {
  const FinishingWorking({required this.underWay, required this.done, this.held}): super._();
  

 final  int underWay;
 final  Completer<void> done;
 final  Lingering? held;

/// Create a copy of Finishing
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinishingWorkingCopyWith<FinishingWorking> get copyWith => _$FinishingWorkingCopyWithImpl<FinishingWorking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FinishingWorking&&(identical(other.underWay, underWay) || other.underWay == underWay)&&(identical(other.done, done) || other.done == done)&&(identical(other.held, held) || other.held == held));
}


@override
int get hashCode {
    return Object.hash(runtimeType,underWay,done,held);
}

@override
String toString() {
    return 'Finishing.working(underWay: $underWay, done: $done, held: $held)';
}


}

/// @nodoc
abstract mixin class $FinishingWorkingCopyWith<$Res> implements $FinishingCopyWith<$Res> {
  factory $FinishingWorkingCopyWith(FinishingWorking value, $Res Function(FinishingWorking) _then) = _$FinishingWorkingCopyWithImpl;
@useResult
$Res call({
 int underWay, Completer<void> done, Lingering? held
});


$LingeringCopyWith<$Res>? get held;

}
/// @nodoc
class _$FinishingWorkingCopyWithImpl<$Res>
    implements $FinishingWorkingCopyWith<$Res> {
  _$FinishingWorkingCopyWithImpl(this._self, this._then);

  final FinishingWorking _self;
  final $Res Function(FinishingWorking) _then;

/// Create a copy of Finishing
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? underWay = null,Object? done = null,Object? held = freezed,}) {
  return _then(FinishingWorking(
underWay: null == underWay ? _self.underWay : underWay // ignore: cast_nullable_to_non_nullable
as int,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as Completer<void>,held: freezed == held ? _self.held : held // ignore: cast_nullable_to_non_nullable
as Lingering?,
  ));
}

/// Create a copy of Finishing
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LingeringCopyWith<$Res>? get held {
    if (_self.held == null) {
    return null;
  }

  return $LingeringCopyWith<$Res>(_self.held!, (value) {
    return _then(_self.copyWith(held: value));
  });
}
}

// dart format on
