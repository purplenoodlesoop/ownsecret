// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'share.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Recipients {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Recipients);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Recipients()';
}


}

/// @nodoc
class $RecipientsCopyWith<$Res>  {
$RecipientsCopyWith(Recipients _, $Res Function(Recipients) __);
}


/// Adds pattern-matching-related methods to [Recipients].
extension RecipientsPatterns on Recipients {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RecipientsAsking value)?  asking,TResult Function( RecipientsKnown value)?  known,TResult Function( RecipientsUnknown value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RecipientsAsking() when asking != null:
return asking(_that);case RecipientsKnown() when known != null:
return known(_that);case RecipientsUnknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RecipientsAsking value)  asking,required TResult Function( RecipientsKnown value)  known,required TResult Function( RecipientsUnknown value)  unknown,}){
final _that = this;
switch (_that) {
case RecipientsAsking():
return asking(_that);case RecipientsKnown():
return known(_that);case RecipientsUnknown():
return unknown(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RecipientsAsking value)?  asking,TResult? Function( RecipientsKnown value)?  known,TResult? Function( RecipientsUnknown value)?  unknown,}){
final _that = this;
switch (_that) {
case RecipientsAsking() when asking != null:
return asking(_that);case RecipientsKnown() when known != null:
return known(_that);case RecipientsUnknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  asking,TResult Function( String entryId,  IList<pb.Recipient> held,  IList<pb.Link> links)?  known,TResult Function( String reason)?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RecipientsAsking() when asking != null:
return asking();case RecipientsKnown() when known != null:
return known(_that.entryId,_that.held,_that.links);case RecipientsUnknown() when unknown != null:
return unknown(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  asking,required TResult Function( String entryId,  IList<pb.Recipient> held,  IList<pb.Link> links)  known,required TResult Function( String reason)  unknown,}) {final _that = this;
switch (_that) {
case RecipientsAsking():
return asking();case RecipientsKnown():
return known(_that.entryId,_that.held,_that.links);case RecipientsUnknown():
return unknown(_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  asking,TResult? Function( String entryId,  IList<pb.Recipient> held,  IList<pb.Link> links)?  known,TResult? Function( String reason)?  unknown,}) {final _that = this;
switch (_that) {
case RecipientsAsking() when asking != null:
return asking();case RecipientsKnown() when known != null:
return known(_that.entryId,_that.held,_that.links);case RecipientsUnknown() when unknown != null:
return unknown(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class RecipientsAsking implements Recipients {
  const RecipientsAsking();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipientsAsking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Recipients.asking()';
}


}




/// @nodoc


class RecipientsKnown implements Recipients {
  const RecipientsKnown({required this.entryId, required this.held, required this.links});
  

 final  String entryId;
 final  IList<pb.Recipient> held;
 final  IList<pb.Link> links;

/// Create a copy of Recipients
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipientsKnownCopyWith<RecipientsKnown> get copyWith => _$RecipientsKnownCopyWithImpl<RecipientsKnown>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipientsKnown&&(identical(other.entryId, entryId) || other.entryId == entryId)&&const DeepCollectionEquality().equals(other.held, held)&&const DeepCollectionEquality().equals(other.links, links));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entryId,const DeepCollectionEquality().hash(held),const DeepCollectionEquality().hash(links));
}

@override
String toString() {
    return 'Recipients.known(entryId: $entryId, held: $held, links: $links)';
}


}

/// @nodoc
abstract mixin class $RecipientsKnownCopyWith<$Res> implements $RecipientsCopyWith<$Res> {
  factory $RecipientsKnownCopyWith(RecipientsKnown value, $Res Function(RecipientsKnown) _then) = _$RecipientsKnownCopyWithImpl;
@useResult
$Res call({
 String entryId, IList<pb.Recipient> held, IList<pb.Link> links
});




}
/// @nodoc
class _$RecipientsKnownCopyWithImpl<$Res>
    implements $RecipientsKnownCopyWith<$Res> {
  _$RecipientsKnownCopyWithImpl(this._self, this._then);

  final RecipientsKnown _self;
  final $Res Function(RecipientsKnown) _then;

/// Create a copy of Recipients
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entryId = null,Object? held = null,Object? links = null,}) {
  return _then(RecipientsKnown(
entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,held: null == held ? _self.held : held // ignore: cast_nullable_to_non_nullable
as IList<pb.Recipient>,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as IList<pb.Link>,
  ));
}


}

/// @nodoc


class RecipientsUnknown implements Recipients {
  const RecipientsUnknown(this.reason);
  

 final  String reason;

/// Create a copy of Recipients
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipientsUnknownCopyWith<RecipientsUnknown> get copyWith => _$RecipientsUnknownCopyWithImpl<RecipientsUnknown>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipientsUnknown&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Recipients.unknown(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $RecipientsUnknownCopyWith<$Res> implements $RecipientsCopyWith<$Res> {
  factory $RecipientsUnknownCopyWith(RecipientsUnknown value, $Res Function(RecipientsUnknown) _then) = _$RecipientsUnknownCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$RecipientsUnknownCopyWithImpl<$Res>
    implements $RecipientsUnknownCopyWith<$Res> {
  _$RecipientsUnknownCopyWithImpl(this._self, this._then);

  final RecipientsUnknown _self;
  final $Res Function(RecipientsUnknown) _then;

/// Create a copy of Recipients
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(RecipientsUnknown(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Invite {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Invite);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Invite()';
}


}

/// @nodoc
class $InviteCopyWith<$Res>  {
$InviteCopyWith(Invite _, $Res Function(Invite) __);
}


/// Adds pattern-matching-related methods to [Invite].
extension InvitePatterns on Invite {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InviteIdle value)?  idle,TResult Function( InviteWorking value)?  working,TResult Function( InviteFailed value)?  failed,TResult Function( InviteKeyChanged value)?  keyChanged,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InviteIdle() when idle != null:
return idle(_that);case InviteWorking() when working != null:
return working(_that);case InviteFailed() when failed != null:
return failed(_that);case InviteKeyChanged() when keyChanged != null:
return keyChanged(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InviteIdle value)  idle,required TResult Function( InviteWorking value)  working,required TResult Function( InviteFailed value)  failed,required TResult Function( InviteKeyChanged value)  keyChanged,}){
final _that = this;
switch (_that) {
case InviteIdle():
return idle(_that);case InviteWorking():
return working(_that);case InviteFailed():
return failed(_that);case InviteKeyChanged():
return keyChanged(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InviteIdle value)?  idle,TResult? Function( InviteWorking value)?  working,TResult? Function( InviteFailed value)?  failed,TResult? Function( InviteKeyChanged value)?  keyChanged,}){
final _that = this;
switch (_that) {
case InviteIdle() when idle != null:
return idle(_that);case InviteWorking() when working != null:
return working(_that);case InviteFailed() when failed != null:
return failed(_that);case InviteKeyChanged() when keyChanged != null:
return keyChanged(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  working,TResult Function( String reason)?  failed,TResult Function( String entryId,  String email)?  keyChanged,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InviteIdle() when idle != null:
return idle();case InviteWorking() when working != null:
return working();case InviteFailed() when failed != null:
return failed(_that.reason);case InviteKeyChanged() when keyChanged != null:
return keyChanged(_that.entryId,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  working,required TResult Function( String reason)  failed,required TResult Function( String entryId,  String email)  keyChanged,}) {final _that = this;
switch (_that) {
case InviteIdle():
return idle();case InviteWorking():
return working();case InviteFailed():
return failed(_that.reason);case InviteKeyChanged():
return keyChanged(_that.entryId,_that.email);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  working,TResult? Function( String reason)?  failed,TResult? Function( String entryId,  String email)?  keyChanged,}) {final _that = this;
switch (_that) {
case InviteIdle() when idle != null:
return idle();case InviteWorking() when working != null:
return working();case InviteFailed() when failed != null:
return failed(_that.reason);case InviteKeyChanged() when keyChanged != null:
return keyChanged(_that.entryId,_that.email);case _:
  return null;

}
}

}

/// @nodoc


class InviteIdle implements Invite {
  const InviteIdle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Invite.idle()';
}


}




/// @nodoc


class InviteWorking implements Invite {
  const InviteWorking();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteWorking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Invite.working()';
}


}




/// @nodoc


class InviteFailed implements Invite {
  const InviteFailed(this.reason);
  

 final  String reason;

/// Create a copy of Invite
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteFailedCopyWith<InviteFailed> get copyWith => _$InviteFailedCopyWithImpl<InviteFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteFailed&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Invite.failed(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $InviteFailedCopyWith<$Res> implements $InviteCopyWith<$Res> {
  factory $InviteFailedCopyWith(InviteFailed value, $Res Function(InviteFailed) _then) = _$InviteFailedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$InviteFailedCopyWithImpl<$Res>
    implements $InviteFailedCopyWith<$Res> {
  _$InviteFailedCopyWithImpl(this._self, this._then);

  final InviteFailed _self;
  final $Res Function(InviteFailed) _then;

/// Create a copy of Invite
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(InviteFailed(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class InviteKeyChanged implements Invite {
  const InviteKeyChanged({required this.entryId, required this.email});
  

 final  String entryId;
 final  String email;

/// Create a copy of Invite
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteKeyChangedCopyWith<InviteKeyChanged> get copyWith => _$InviteKeyChangedCopyWithImpl<InviteKeyChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteKeyChanged&&(identical(other.entryId, entryId) || other.entryId == entryId)&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entryId,email);
}

@override
String toString() {
    return 'Invite.keyChanged(entryId: $entryId, email: $email)';
}


}

/// @nodoc
abstract mixin class $InviteKeyChangedCopyWith<$Res> implements $InviteCopyWith<$Res> {
  factory $InviteKeyChangedCopyWith(InviteKeyChanged value, $Res Function(InviteKeyChanged) _then) = _$InviteKeyChangedCopyWithImpl;
@useResult
$Res call({
 String entryId, String email
});




}
/// @nodoc
class _$InviteKeyChangedCopyWithImpl<$Res>
    implements $InviteKeyChangedCopyWith<$Res> {
  _$InviteKeyChangedCopyWithImpl(this._self, this._then);

  final InviteKeyChanged _self;
  final $Res Function(InviteKeyChanged) _then;

/// Create a copy of Invite
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entryId = null,Object? email = null,}) {
  return _then(InviteKeyChanged(
entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
