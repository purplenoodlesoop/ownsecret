// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transfer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Picked {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Picked);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Picked()';
}


}

/// @nodoc
class $PickedCopyWith<$Res>  {
$PickedCopyWith(Picked _, $Res Function(Picked) __);
}


/// Adds pattern-matching-related methods to [Picked].
extension PickedPatterns on Picked {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( PickedExport value)?  export,TResult Function( PickedKeepass value)?  keepass,required TResult orElse(),}){
final _that = this;
switch (_that) {
case PickedExport() when export != null:
return export(_that);case PickedKeepass() when keepass != null:
return keepass(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( PickedExport value)  export,required TResult Function( PickedKeepass value)  keepass,}){
final _that = this;
switch (_that) {
case PickedExport():
return export(_that);case PickedKeepass():
return keepass(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( PickedExport value)?  export,TResult? Function( PickedKeepass value)?  keepass,}){
final _that = this;
switch (_that) {
case PickedExport() when export != null:
return export(_that);case PickedKeepass() when keepass != null:
return keepass(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ExportFile file)?  export,TResult Function( KeepassKind kind,  Bytes bytes)?  keepass,required TResult orElse(),}) {final _that = this;
switch (_that) {
case PickedExport() when export != null:
return export(_that.file);case PickedKeepass() when keepass != null:
return keepass(_that.kind,_that.bytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ExportFile file)  export,required TResult Function( KeepassKind kind,  Bytes bytes)  keepass,}) {final _that = this;
switch (_that) {
case PickedExport():
return export(_that.file);case PickedKeepass():
return keepass(_that.kind,_that.bytes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ExportFile file)?  export,TResult? Function( KeepassKind kind,  Bytes bytes)?  keepass,}) {final _that = this;
switch (_that) {
case PickedExport() when export != null:
return export(_that.file);case PickedKeepass() when keepass != null:
return keepass(_that.kind,_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class PickedExport implements Picked {
  const PickedExport(this.file);
  

 final  ExportFile file;

/// Create a copy of Picked
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickedExportCopyWith<PickedExport> get copyWith => _$PickedExportCopyWithImpl<PickedExport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PickedExport&&(identical(other.file, file) || other.file == file));
}


@override
int get hashCode {
    return Object.hash(runtimeType,file);
}

@override
String toString() {
    return 'Picked.export(file: $file)';
}


}

/// @nodoc
abstract mixin class $PickedExportCopyWith<$Res> implements $PickedCopyWith<$Res> {
  factory $PickedExportCopyWith(PickedExport value, $Res Function(PickedExport) _then) = _$PickedExportCopyWithImpl;
@useResult
$Res call({
 ExportFile file
});


$ExportFileCopyWith<$Res> get file;

}
/// @nodoc
class _$PickedExportCopyWithImpl<$Res>
    implements $PickedExportCopyWith<$Res> {
  _$PickedExportCopyWithImpl(this._self, this._then);

  final PickedExport _self;
  final $Res Function(PickedExport) _then;

/// Create a copy of Picked
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? file = null,}) {
  return _then(PickedExport(
null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as ExportFile,
  ));
}

/// Create a copy of Picked
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExportFileCopyWith<$Res> get file {
  
  return $ExportFileCopyWith<$Res>(_self.file, (value) {
    return _then(_self.copyWith(file: value));
  });
}
}

/// @nodoc


class PickedKeepass implements Picked {
  const PickedKeepass(this.kind, this.bytes);
  

 final  KeepassKind kind;
 final  Bytes bytes;

/// Create a copy of Picked
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickedKeepassCopyWith<PickedKeepass> get copyWith => _$PickedKeepassCopyWithImpl<PickedKeepass>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PickedKeepass&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.bytes, bytes) || other.bytes == bytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,bytes);
}

@override
String toString() {
    return 'Picked.keepass(kind: $kind, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class $PickedKeepassCopyWith<$Res> implements $PickedCopyWith<$Res> {
  factory $PickedKeepassCopyWith(PickedKeepass value, $Res Function(PickedKeepass) _then) = _$PickedKeepassCopyWithImpl;
@useResult
$Res call({
 KeepassKind kind, Bytes bytes
});




}
/// @nodoc
class _$PickedKeepassCopyWithImpl<$Res>
    implements $PickedKeepassCopyWith<$Res> {
  _$PickedKeepassCopyWithImpl(this._self, this._then);

  final PickedKeepass _self;
  final $Res Function(PickedKeepass) _then;

/// Create a copy of Picked
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? bytes = null,}) {
  return _then(PickedKeepass(
null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as KeepassKind,null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as Bytes,
  ));
}


}

/// @nodoc
mixin _$Transfer {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Transfer);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Transfer()';
}


}

/// @nodoc
class $TransferCopyWith<$Res>  {
$TransferCopyWith(Transfer _, $Res Function(Transfer) __);
}


/// Adds pattern-matching-related methods to [Transfer].
extension TransferPatterns on Transfer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TransferIdle value)?  idle,TResult Function( TransferWorking value)?  working,TResult Function( TransferNeeding value)?  needing,TResult Function( TransferDone value)?  done,TResult Function( TransferFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransferIdle() when idle != null:
return idle(_that);case TransferWorking() when working != null:
return working(_that);case TransferNeeding() when needing != null:
return needing(_that);case TransferDone() when done != null:
return done(_that);case TransferFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TransferIdle value)  idle,required TResult Function( TransferWorking value)  working,required TResult Function( TransferNeeding value)  needing,required TResult Function( TransferDone value)  done,required TResult Function( TransferFailed value)  failed,}){
final _that = this;
switch (_that) {
case TransferIdle():
return idle(_that);case TransferWorking():
return working(_that);case TransferNeeding():
return needing(_that);case TransferDone():
return done(_that);case TransferFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TransferIdle value)?  idle,TResult? Function( TransferWorking value)?  working,TResult? Function( TransferNeeding value)?  needing,TResult? Function( TransferDone value)?  done,TResult? Function( TransferFailed value)?  failed,}){
final _that = this;
switch (_that) {
case TransferIdle() when idle != null:
return idle(_that);case TransferWorking() when working != null:
return working(_that);case TransferNeeding() when needing != null:
return needing(_that);case TransferDone() when done != null:
return done(_that);case TransferFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  working,TResult Function( Picked picked)?  needing,TResult Function( String outcome)?  done,TResult Function( String reason)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransferIdle() when idle != null:
return idle();case TransferWorking() when working != null:
return working();case TransferNeeding() when needing != null:
return needing(_that.picked);case TransferDone() when done != null:
return done(_that.outcome);case TransferFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  working,required TResult Function( Picked picked)  needing,required TResult Function( String outcome)  done,required TResult Function( String reason)  failed,}) {final _that = this;
switch (_that) {
case TransferIdle():
return idle();case TransferWorking():
return working();case TransferNeeding():
return needing(_that.picked);case TransferDone():
return done(_that.outcome);case TransferFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  working,TResult? Function( Picked picked)?  needing,TResult? Function( String outcome)?  done,TResult? Function( String reason)?  failed,}) {final _that = this;
switch (_that) {
case TransferIdle() when idle != null:
return idle();case TransferWorking() when working != null:
return working();case TransferNeeding() when needing != null:
return needing(_that.picked);case TransferDone() when done != null:
return done(_that.outcome);case TransferFailed() when failed != null:
return failed(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class TransferIdle implements Transfer {
  const TransferIdle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransferIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Transfer.idle()';
}


}




/// @nodoc


class TransferWorking implements Transfer {
  const TransferWorking();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransferWorking);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Transfer.working()';
}


}




/// @nodoc


class TransferNeeding implements Transfer {
  const TransferNeeding(this.picked);
  

 final  Picked picked;

/// Create a copy of Transfer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransferNeedingCopyWith<TransferNeeding> get copyWith => _$TransferNeedingCopyWithImpl<TransferNeeding>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransferNeeding&&(identical(other.picked, picked) || other.picked == picked));
}


@override
int get hashCode {
    return Object.hash(runtimeType,picked);
}

@override
String toString() {
    return 'Transfer.needing(picked: $picked)';
}


}

/// @nodoc
abstract mixin class $TransferNeedingCopyWith<$Res> implements $TransferCopyWith<$Res> {
  factory $TransferNeedingCopyWith(TransferNeeding value, $Res Function(TransferNeeding) _then) = _$TransferNeedingCopyWithImpl;
@useResult
$Res call({
 Picked picked
});


$PickedCopyWith<$Res> get picked;

}
/// @nodoc
class _$TransferNeedingCopyWithImpl<$Res>
    implements $TransferNeedingCopyWith<$Res> {
  _$TransferNeedingCopyWithImpl(this._self, this._then);

  final TransferNeeding _self;
  final $Res Function(TransferNeeding) _then;

/// Create a copy of Transfer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? picked = null,}) {
  return _then(TransferNeeding(
null == picked ? _self.picked : picked // ignore: cast_nullable_to_non_nullable
as Picked,
  ));
}

/// Create a copy of Transfer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PickedCopyWith<$Res> get picked {
  
  return $PickedCopyWith<$Res>(_self.picked, (value) {
    return _then(_self.copyWith(picked: value));
  });
}
}

/// @nodoc


class TransferDone implements Transfer {
  const TransferDone(this.outcome);
  

 final  String outcome;

/// Create a copy of Transfer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransferDoneCopyWith<TransferDone> get copyWith => _$TransferDoneCopyWithImpl<TransferDone>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransferDone&&(identical(other.outcome, outcome) || other.outcome == outcome));
}


@override
int get hashCode {
    return Object.hash(runtimeType,outcome);
}

@override
String toString() {
    return 'Transfer.done(outcome: $outcome)';
}


}

/// @nodoc
abstract mixin class $TransferDoneCopyWith<$Res> implements $TransferCopyWith<$Res> {
  factory $TransferDoneCopyWith(TransferDone value, $Res Function(TransferDone) _then) = _$TransferDoneCopyWithImpl;
@useResult
$Res call({
 String outcome
});




}
/// @nodoc
class _$TransferDoneCopyWithImpl<$Res>
    implements $TransferDoneCopyWith<$Res> {
  _$TransferDoneCopyWithImpl(this._self, this._then);

  final TransferDone _self;
  final $Res Function(TransferDone) _then;

/// Create a copy of Transfer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? outcome = null,}) {
  return _then(TransferDone(
null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class TransferFailed implements Transfer {
  const TransferFailed(this.reason);
  

 final  String reason;

/// Create a copy of Transfer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransferFailedCopyWith<TransferFailed> get copyWith => _$TransferFailedCopyWithImpl<TransferFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransferFailed&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'Transfer.failed(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $TransferFailedCopyWith<$Res> implements $TransferCopyWith<$Res> {
  factory $TransferFailedCopyWith(TransferFailed value, $Res Function(TransferFailed) _then) = _$TransferFailedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$TransferFailedCopyWithImpl<$Res>
    implements $TransferFailedCopyWith<$Res> {
  _$TransferFailedCopyWithImpl(this._self, this._then);

  final TransferFailed _self;
  final $Res Function(TransferFailed) _then;

/// Create a copy of Transfer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(TransferFailed(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
