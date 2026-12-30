// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'write.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Write {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Write);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Write()';
}


}

/// @nodoc
class $WriteCopyWith<$Res>  {
$WriteCopyWith(Write _, $Res Function(Write) __);
}


/// Adds pattern-matching-related methods to [Write].
extension WritePatterns on Write {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( WriteIdle value)?  idle,TResult Function( WriteWorking value)?  working,TResult Function( WriteFailed value)?  failed,TResult Function( WriteListed value)?  listed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case WriteIdle() when idle != null:
return idle(_that);case WriteWorking() when working != null:
return working(_that);case WriteFailed() when failed != null:
return failed(_that);case WriteListed() when listed != null:
return listed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( WriteIdle value)  idle,required TResult Function( WriteWorking value)  working,required TResult Function( WriteFailed value)  failed,required TResult Function( WriteListed value)  listed,}){
final _that = this;
switch (_that) {
case WriteIdle():
return idle(_that);case WriteWorking():
return working(_that);case WriteFailed():
return failed(_that);case WriteListed():
return listed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( WriteIdle value)?  idle,TResult? Function( WriteWorking value)?  working,TResult? Function( WriteFailed value)?  failed,TResult? Function( WriteListed value)?  listed,}){
final _that = this;
switch (_that) {
case WriteIdle() when idle != null:
return idle(_that);case WriteWorking() when working != null:
return working(_that);case WriteFailed() when failed != null:
return failed(_that);case WriteListed() when listed != null:
return listed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  working,TResult Function( String reason)?  failed,TResult Function( int saved,  ISet<String> unsaved,  String reason)?  listed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case WriteIdle() when idle != null:
return idle();case WriteWorking() when working != null:
return working();case WriteFailed() when failed != null:
return failed(_that.reason);case WriteListed() when listed != null:
return listed(_that.saved,_that.unsaved,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  working,required TResult Function( String reason)  failed,required TResult Function( int saved,  ISet<String> unsaved,  String reason)  listed,}) {final _that = this;
switch (_that) {
case WriteIdle():
return idle();case WriteWorking():
return working();case WriteFailed():
return failed(_that.reason);case WriteListed():
return listed(_that.saved,_that.unsaved,_that.reason);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  working,TResult? Function( String reason)?  failed,TResult? Function( int saved,  ISet<String> unsaved,  String reason)?  listed,}) {final _that = this;
switch (_that) {
case WriteIdle() when idle != null:
return idle();case WriteWorking() when working != null:
return working();case WriteFailed() when failed != null:
return failed(_that.reason);case WriteListed() when listed != null:
return listed(_that.saved,_that.unsaved,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class WriteIdle extends Write {
  const WriteIdle(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WriteIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Write.idle()';
}


}




/// @nodoc


class WriteWorking extends Write {
  const WriteWorking(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WriteWorking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Write.working()';
}


}




/// @nodoc


class WriteFailed extends Write {
  const WriteFailed(this.reason): super._();
  

 final  String reason;

/// Create a copy of Write
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WriteFailedCopyWith<WriteFailed> get copyWith => _$WriteFailedCopyWithImpl<WriteFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WriteFailed&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Write.failed(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $WriteFailedCopyWith<$Res> implements $WriteCopyWith<$Res> {
  factory $WriteFailedCopyWith(WriteFailed value, $Res Function(WriteFailed) _then) = _$WriteFailedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$WriteFailedCopyWithImpl<$Res>
    implements $WriteFailedCopyWith<$Res> {
  _$WriteFailedCopyWithImpl(this._self, this._then);

  final WriteFailed _self;
  final $Res Function(WriteFailed) _then;

/// Create a copy of Write
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(WriteFailed(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WriteListed extends Write {
  const WriteListed({required this.saved, this.unsaved = const ISetConst<String>({}), this.reason = ""}): super._();
  

 final  int saved;
@JsonKey() final  ISet<String> unsaved;
@JsonKey() final  String reason;

/// Create a copy of Write
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WriteListedCopyWith<WriteListed> get copyWith => _$WriteListedCopyWithImpl<WriteListed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WriteListed&&(identical(other.saved, saved) || other.saved == saved)&&const DeepCollectionEquality().equals(other.unsaved, unsaved)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,saved,const DeepCollectionEquality().hash(unsaved),reason);
}

@override
String toString() {
    return 'Write.listed(saved: $saved, unsaved: $unsaved, reason: $reason)';
}


}

/// @nodoc
abstract mixin class $WriteListedCopyWith<$Res> implements $WriteCopyWith<$Res> {
  factory $WriteListedCopyWith(WriteListed value, $Res Function(WriteListed) _then) = _$WriteListedCopyWithImpl;
@useResult
$Res call({
 int saved, ISet<String> unsaved, String reason
});




}
/// @nodoc
class _$WriteListedCopyWithImpl<$Res>
    implements $WriteListedCopyWith<$Res> {
  _$WriteListedCopyWithImpl(this._self, this._then);

  final WriteListed _self;
  final $Res Function(WriteListed) _then;

/// Create a copy of Write
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? saved = null,Object? unsaved = null,Object? reason = null,}) {
  return _then(WriteListed(
saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as int,unsaved: null == unsaved ? _self.unsaved : unsaved // ignore: cast_nullable_to_non_nullable
as ISet<String>,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
