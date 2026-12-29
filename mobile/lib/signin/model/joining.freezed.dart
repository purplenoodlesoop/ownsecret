// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'joining.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Joining {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Joining);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Joining()';
}


}

/// @nodoc
class $JoiningCopyWith<$Res>  {
$JoiningCopyWith(Joining _, $Res Function(Joining) __);
}


/// Adds pattern-matching-related methods to [Joining].
extension JoiningPatterns on Joining {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( JoiningIdle value)?  idle,TResult Function( JoiningAsking value)?  asking,TResult Function( JoiningWaiting value)?  waiting,required TResult orElse(),}){
final _that = this;
switch (_that) {
case JoiningIdle() when idle != null:
return idle(_that);case JoiningAsking() when asking != null:
return asking(_that);case JoiningWaiting() when waiting != null:
return waiting(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( JoiningIdle value)  idle,required TResult Function( JoiningAsking value)  asking,required TResult Function( JoiningWaiting value)  waiting,}){
final _that = this;
switch (_that) {
case JoiningIdle():
return idle(_that);case JoiningAsking():
return asking(_that);case JoiningWaiting():
return waiting(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( JoiningIdle value)?  idle,TResult? Function( JoiningAsking value)?  asking,TResult? Function( JoiningWaiting value)?  waiting,}){
final _that = this;
switch (_that) {
case JoiningIdle() when idle != null:
return idle(_that);case JoiningAsking() when asking != null:
return asking(_that);case JoiningWaiting() when waiting != null:
return waiting(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  asking,TResult Function( String joinRequestId,  ServerAddress server,  EmailAddress email,  DeviceSecrets device,  Bytes opening,  Bytes offering,  JoinReached? reached)?  waiting,required TResult orElse(),}) {final _that = this;
switch (_that) {
case JoiningIdle() when idle != null:
return idle();case JoiningAsking() when asking != null:
return asking();case JoiningWaiting() when waiting != null:
return waiting(_that.joinRequestId,_that.server,_that.email,_that.device,_that.opening,_that.offering,_that.reached);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  asking,required TResult Function( String joinRequestId,  ServerAddress server,  EmailAddress email,  DeviceSecrets device,  Bytes opening,  Bytes offering,  JoinReached? reached)  waiting,}) {final _that = this;
switch (_that) {
case JoiningIdle():
return idle();case JoiningAsking():
return asking();case JoiningWaiting():
return waiting(_that.joinRequestId,_that.server,_that.email,_that.device,_that.opening,_that.offering,_that.reached);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  asking,TResult? Function( String joinRequestId,  ServerAddress server,  EmailAddress email,  DeviceSecrets device,  Bytes opening,  Bytes offering,  JoinReached? reached)?  waiting,}) {final _that = this;
switch (_that) {
case JoiningIdle() when idle != null:
return idle();case JoiningAsking() when asking != null:
return asking();case JoiningWaiting() when waiting != null:
return waiting(_that.joinRequestId,_that.server,_that.email,_that.device,_that.opening,_that.offering,_that.reached);case _:
  return null;

}
}

}

/// @nodoc


class JoiningIdle implements Joining {
  const JoiningIdle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JoiningIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Joining.idle()';
}


}




/// @nodoc


class JoiningAsking implements Joining {
  const JoiningAsking();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JoiningAsking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Joining.asking()';
}


}




/// @nodoc


class JoiningWaiting implements Joining {
  const JoiningWaiting({required this.joinRequestId, required this.server, required this.email, required this.device, required this.opening, required this.offering, this.reached});
  

 final  String joinRequestId;
 final  ServerAddress server;
 final  EmailAddress email;
 final  DeviceSecrets device;
 final  Bytes opening;
 final  Bytes offering;
 final  JoinReached? reached;

/// Create a copy of Joining
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoiningWaitingCopyWith<JoiningWaiting> get copyWith => _$JoiningWaitingCopyWithImpl<JoiningWaiting>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JoiningWaiting&&(identical(other.joinRequestId, joinRequestId) || other.joinRequestId == joinRequestId)&&(identical(other.server, server) || other.server == server)&&(identical(other.email, email) || other.email == email)&&(identical(other.device, device) || other.device == device)&&(identical(other.opening, opening) || other.opening == opening)&&(identical(other.offering, offering) || other.offering == offering)&&(identical(other.reached, reached) || other.reached == reached));
}


@override
int get hashCode {
    return Object.hash(runtimeType,joinRequestId,server,email,device,opening,offering,reached);
}

@override
String toString() {
    return 'Joining.waiting(joinRequestId: $joinRequestId, server: $server, email: $email, device: $device, opening: $opening, offering: $offering, reached: $reached)';
}


}

/// @nodoc
abstract mixin class $JoiningWaitingCopyWith<$Res> implements $JoiningCopyWith<$Res> {
  factory $JoiningWaitingCopyWith(JoiningWaiting value, $Res Function(JoiningWaiting) _then) = _$JoiningWaitingCopyWithImpl;
@useResult
$Res call({
 String joinRequestId, ServerAddress server, EmailAddress email, DeviceSecrets device, Bytes opening, Bytes offering, JoinReached? reached
});


$ServerAddressCopyWith<$Res> get server;$EmailAddressCopyWith<$Res> get email;$DeviceSecretsCopyWith<$Res> get device;$JoinReachedCopyWith<$Res>? get reached;

}
/// @nodoc
class _$JoiningWaitingCopyWithImpl<$Res>
    implements $JoiningWaitingCopyWith<$Res> {
  _$JoiningWaitingCopyWithImpl(this._self, this._then);

  final JoiningWaiting _self;
  final $Res Function(JoiningWaiting) _then;

/// Create a copy of Joining
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? joinRequestId = null,Object? server = null,Object? email = null,Object? device = null,Object? opening = null,Object? offering = null,Object? reached = freezed,}) {
  return _then(JoiningWaiting(
joinRequestId: null == joinRequestId ? _self.joinRequestId : joinRequestId // ignore: cast_nullable_to_non_nullable
as String,server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as ServerAddress,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as EmailAddress,device: null == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as DeviceSecrets,opening: null == opening ? _self.opening : opening // ignore: cast_nullable_to_non_nullable
as Bytes,offering: null == offering ? _self.offering : offering // ignore: cast_nullable_to_non_nullable
as Bytes,reached: freezed == reached ? _self.reached : reached // ignore: cast_nullable_to_non_nullable
as JoinReached?,
  ));
}

/// Create a copy of Joining
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ServerAddressCopyWith<$Res> get server {
  
  return $ServerAddressCopyWith<$Res>(_self.server, (value) {
    return _then(_self.copyWith(server: value));
  });
}/// Create a copy of Joining
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmailAddressCopyWith<$Res> get email {
  
  return $EmailAddressCopyWith<$Res>(_self.email, (value) {
    return _then(_self.copyWith(email: value));
  });
}/// Create a copy of Joining
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DeviceSecretsCopyWith<$Res> get device {
  
  return $DeviceSecretsCopyWith<$Res>(_self.device, (value) {
    return _then(_self.copyWith(device: value));
  });
}/// Create a copy of Joining
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JoinReachedCopyWith<$Res>? get reached {
    if (_self.reached == null) {
    return null;
  }

  return $JoinReachedCopyWith<$Res>(_self.reached!, (value) {
    return _then(_self.copyWith(reached: value));
  });
}
}

/// @nodoc
mixin _$JoinStep {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinStep);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'JoinStep()';
}


}

/// @nodoc
class $JoinStepCopyWith<$Res>  {
$JoinStepCopyWith(JoinStep _, $Res Function(JoinStep) __);
}


/// Adds pattern-matching-related methods to [JoinStep].
extension JoinStepPatterns on JoinStep {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( JoinAsked value)?  asked,TResult Function( JoinGaveUp value)?  gaveUp,required TResult orElse(),}){
final _that = this;
switch (_that) {
case JoinAsked() when asked != null:
return asked(_that);case JoinGaveUp() when gaveUp != null:
return gaveUp(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( JoinAsked value)  asked,required TResult Function( JoinGaveUp value)  gaveUp,}){
final _that = this;
switch (_that) {
case JoinAsked():
return asked(_that);case JoinGaveUp():
return gaveUp(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( JoinAsked value)?  asked,TResult? Function( JoinGaveUp value)?  gaveUp,}){
final _that = this;
switch (_that) {
case JoinAsked() when asked != null:
return asked(_that);case JoinGaveUp() when gaveUp != null:
return gaveUp(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AddressPair pair)?  asked,TResult Function()?  gaveUp,required TResult orElse(),}) {final _that = this;
switch (_that) {
case JoinAsked() when asked != null:
return asked(_that.pair);case JoinGaveUp() when gaveUp != null:
return gaveUp();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AddressPair pair)  asked,required TResult Function()  gaveUp,}) {final _that = this;
switch (_that) {
case JoinAsked():
return asked(_that.pair);case JoinGaveUp():
return gaveUp();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AddressPair pair)?  asked,TResult? Function()?  gaveUp,}) {final _that = this;
switch (_that) {
case JoinAsked() when asked != null:
return asked(_that.pair);case JoinGaveUp() when gaveUp != null:
return gaveUp();case _:
  return null;

}
}

}

/// @nodoc


class JoinAsked implements JoinStep {
  const JoinAsked(this.pair);
  

 final  AddressPair pair;

/// Create a copy of JoinStep
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinAskedCopyWith<JoinAsked> get copyWith => _$JoinAskedCopyWithImpl<JoinAsked>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinAsked&&(identical(other.pair, pair) || other.pair == pair));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pair);
}

@override
String toString() {
    return 'JoinStep.asked(pair: $pair)';
}


}

/// @nodoc
abstract mixin class $JoinAskedCopyWith<$Res> implements $JoinStepCopyWith<$Res> {
  factory $JoinAskedCopyWith(JoinAsked value, $Res Function(JoinAsked) _then) = _$JoinAskedCopyWithImpl;
@useResult
$Res call({
 AddressPair pair
});


$AddressPairCopyWith<$Res> get pair;

}
/// @nodoc
class _$JoinAskedCopyWithImpl<$Res>
    implements $JoinAskedCopyWith<$Res> {
  _$JoinAskedCopyWithImpl(this._self, this._then);

  final JoinAsked _self;
  final $Res Function(JoinAsked) _then;

/// Create a copy of JoinStep
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pair = null,}) {
  return _then(JoinAsked(
null == pair ? _self.pair : pair // ignore: cast_nullable_to_non_nullable
as AddressPair,
  ));
}

/// Create a copy of JoinStep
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


class JoinGaveUp implements JoinStep {
  const JoinGaveUp();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinGaveUp);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'JoinStep.gaveUp()';
}


}




// dart format on
