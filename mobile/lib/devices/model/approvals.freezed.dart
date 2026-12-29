// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'approvals.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Asking {

 JoinRequest get request; String get code;
/// Create a copy of Asking
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AskingCopyWith<Asking> get copyWith => _$AskingCopyWithImpl<Asking>(this as Asking, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Asking;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Asking&&(identical(other.request, _this.request) || other.request == _this.request)&&(identical(other.code, _this.code) || other.code == _this.code));
}


@override
int get hashCode {
  final _this = this as Asking;
  return Object.hash(runtimeType,_this.request,_this.code);
}

@override
String toString() {
  final _this = this as Asking;
  return 'Asking(request: ${_this.request}, code: ${_this.code})';
}


}

/// @nodoc
abstract mixin class $AskingCopyWith<$Res>  {
  factory $AskingCopyWith(Asking value, $Res Function(Asking) _then) = _$AskingCopyWithImpl;
@useResult
$Res call({
 JoinRequest request, String code
});




}
/// @nodoc
class _$AskingCopyWithImpl<$Res>
    implements $AskingCopyWith<$Res> {
  _$AskingCopyWithImpl(this._self, this._then);

  final Asking _self;
  final $Res Function(Asking) _then;

/// Create a copy of Asking
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? request = null,Object? code = null,}) {
  return _then(Asking(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as JoinRequest,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Asking].
extension AskingPatterns on Asking {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Asking value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Asking() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Asking value)  $default,){
final _that = this;
switch (_that) {
case _Asking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Asking value)?  $default,){
final _that = this;
switch (_that) {
case _Asking() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( JoinRequest request,  String code)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Asking() when $default != null:
return $default(_that.request,_that.code);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( JoinRequest request,  String code)  $default,) {final _that = this;
switch (_that) {
case _Asking():
return $default(_that.request,_that.code);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( JoinRequest request,  String code)?  $default,) {final _that = this;
switch (_that) {
case _Asking() when $default != null:
return $default(_that.request,_that.code);case _:
  return null;

}
}

}

/// @nodoc


class _Asking implements Asking {
  const _Asking({required this.request, required this.code});
  

@override final  JoinRequest request;
@override final  String code;

/// Create a copy of Asking
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AskingCopyWith<_Asking> get copyWith => __$AskingCopyWithImpl<_Asking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Asking&&(identical(other.request, request) || other.request == request)&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,request,code);
}

@override
String toString() {
    return 'Asking(request: $request, code: $code)';
}


}

/// @nodoc
abstract mixin class _$AskingCopyWith<$Res> implements $AskingCopyWith<$Res> {
  factory _$AskingCopyWith(_Asking value, $Res Function(_Asking) _then) = __$AskingCopyWithImpl;
@override @useResult
$Res call({
 JoinRequest request, String code
});




}
/// @nodoc
class __$AskingCopyWithImpl<$Res>
    implements _$AskingCopyWith<$Res> {
  __$AskingCopyWithImpl(this._self, this._then);

  final _Asking _self;
  final $Res Function(_Asking) _then;

/// Create a copy of Asking
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? request = null,Object? code = null,}) {
  return _then(_Asking(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as JoinRequest,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Approvals {

 IList<Asking> get waiting; String? get error;
/// Create a copy of Approvals
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApprovalsCopyWith<Approvals> get copyWith => _$ApprovalsCopyWithImpl<Approvals>(this as Approvals, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Approvals;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Approvals&&const DeepCollectionEquality().equals(other.waiting, _this.waiting)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as Approvals;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.waiting),_this.error);
}

@override
String toString() {
  final _this = this as Approvals;
  return 'Approvals(waiting: ${_this.waiting}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ApprovalsCopyWith<$Res>  {
  factory $ApprovalsCopyWith(Approvals value, $Res Function(Approvals) _then) = _$ApprovalsCopyWithImpl;
@useResult
$Res call({
 IList<Asking> waiting, String? error
});




}
/// @nodoc
class _$ApprovalsCopyWithImpl<$Res>
    implements $ApprovalsCopyWith<$Res> {
  _$ApprovalsCopyWithImpl(this._self, this._then);

  final Approvals _self;
  final $Res Function(Approvals) _then;

/// Create a copy of Approvals
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? waiting = null,Object? error = freezed,}) {
  return _then(Approvals(
waiting: null == waiting ? _self.waiting : waiting // ignore: cast_nullable_to_non_nullable
as IList<Asking>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Approvals].
extension ApprovalsPatterns on Approvals {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Approvals value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Approvals() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Approvals value)  $default,){
final _that = this;
switch (_that) {
case _Approvals():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Approvals value)?  $default,){
final _that = this;
switch (_that) {
case _Approvals() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IList<Asking> waiting,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Approvals() when $default != null:
return $default(_that.waiting,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IList<Asking> waiting,  String? error)  $default,) {final _that = this;
switch (_that) {
case _Approvals():
return $default(_that.waiting,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IList<Asking> waiting,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _Approvals() when $default != null:
return $default(_that.waiting,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _Approvals extends Approvals {
  const _Approvals({this.waiting = const IListConst<Asking>([]), this.error}): super._();
  

@override@JsonKey() final  IList<Asking> waiting;
@override final  String? error;

/// Create a copy of Approvals
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApprovalsCopyWith<_Approvals> get copyWith => __$ApprovalsCopyWithImpl<_Approvals>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Approvals&&const DeepCollectionEquality().equals(other.waiting, waiting)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(waiting),error);
}

@override
String toString() {
    return 'Approvals(waiting: $waiting, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ApprovalsCopyWith<$Res> implements $ApprovalsCopyWith<$Res> {
  factory _$ApprovalsCopyWith(_Approvals value, $Res Function(_Approvals) _then) = __$ApprovalsCopyWithImpl;
@override @useResult
$Res call({
 IList<Asking> waiting, String? error
});




}
/// @nodoc
class __$ApprovalsCopyWithImpl<$Res>
    implements _$ApprovalsCopyWith<$Res> {
  __$ApprovalsCopyWithImpl(this._self, this._then);

  final _Approvals _self;
  final $Res Function(_Approvals) _then;

/// Create a copy of Approvals
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? waiting = null,Object? error = freezed,}) {
  return _then(_Approvals(
waiting: null == waiting ? _self.waiting : waiting // ignore: cast_nullable_to_non_nullable
as IList<Asking>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$JoinAnswer {

 JoinRequest get request;
/// Create a copy of JoinAnswer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinAnswerCopyWith<JoinAnswer> get copyWith => _$JoinAnswerCopyWithImpl<JoinAnswer>(this as JoinAnswer, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JoinAnswer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinAnswer&&(identical(other.request, _this.request) || other.request == _this.request));
}


@override
int get hashCode {
  final _this = this as JoinAnswer;
  return Object.hash(runtimeType,_this.request);
}

@override
String toString() {
  final _this = this as JoinAnswer;
  return 'JoinAnswer(request: ${_this.request})';
}


}

/// @nodoc
abstract mixin class $JoinAnswerCopyWith<$Res>  {
  factory $JoinAnswerCopyWith(JoinAnswer value, $Res Function(JoinAnswer) _then) = _$JoinAnswerCopyWithImpl;
@useResult
$Res call({
 JoinRequest request
});




}
/// @nodoc
class _$JoinAnswerCopyWithImpl<$Res>
    implements $JoinAnswerCopyWith<$Res> {
  _$JoinAnswerCopyWithImpl(this._self, this._then);

  final JoinAnswer _self;
  final $Res Function(JoinAnswer) _then;

/// Create a copy of JoinAnswer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? request = null,}) {
  return _then(_self.copyWith(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as JoinRequest,
  ));
}

}


/// Adds pattern-matching-related methods to [JoinAnswer].
extension JoinAnswerPatterns on JoinAnswer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( JoinApproval value)?  approved,TResult Function( JoinRefusal value)?  refused,required TResult orElse(),}){
final _that = this;
switch (_that) {
case JoinApproval() when approved != null:
return approved(_that);case JoinRefusal() when refused != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( JoinApproval value)  approved,required TResult Function( JoinRefusal value)  refused,}){
final _that = this;
switch (_that) {
case JoinApproval():
return approved(_that);case JoinRefusal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( JoinApproval value)?  approved,TResult? Function( JoinRefusal value)?  refused,}){
final _that = this;
switch (_that) {
case JoinApproval() when approved != null:
return approved(_that);case JoinRefusal() when refused != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( JoinRequest request)?  approved,TResult Function( JoinRequest request)?  refused,required TResult orElse(),}) {final _that = this;
switch (_that) {
case JoinApproval() when approved != null:
return approved(_that.request);case JoinRefusal() when refused != null:
return refused(_that.request);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( JoinRequest request)  approved,required TResult Function( JoinRequest request)  refused,}) {final _that = this;
switch (_that) {
case JoinApproval():
return approved(_that.request);case JoinRefusal():
return refused(_that.request);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( JoinRequest request)?  approved,TResult? Function( JoinRequest request)?  refused,}) {final _that = this;
switch (_that) {
case JoinApproval() when approved != null:
return approved(_that.request);case JoinRefusal() when refused != null:
return refused(_that.request);case _:
  return null;

}
}

}

/// @nodoc


class JoinApproval implements JoinAnswer {
  const JoinApproval(this.request);
  

@override final  JoinRequest request;

/// Create a copy of JoinAnswer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinApprovalCopyWith<JoinApproval> get copyWith => _$JoinApprovalCopyWithImpl<JoinApproval>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinApproval&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode {
    return Object.hash(runtimeType,request);
}

@override
String toString() {
    return 'JoinAnswer.approved(request: $request)';
}


}

/// @nodoc
abstract mixin class $JoinApprovalCopyWith<$Res> implements $JoinAnswerCopyWith<$Res> {
  factory $JoinApprovalCopyWith(JoinApproval value, $Res Function(JoinApproval) _then) = _$JoinApprovalCopyWithImpl;
@override @useResult
$Res call({
 JoinRequest request
});




}
/// @nodoc
class _$JoinApprovalCopyWithImpl<$Res>
    implements $JoinApprovalCopyWith<$Res> {
  _$JoinApprovalCopyWithImpl(this._self, this._then);

  final JoinApproval _self;
  final $Res Function(JoinApproval) _then;

/// Create a copy of JoinAnswer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(JoinApproval(
null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as JoinRequest,
  ));
}


}

/// @nodoc


class JoinRefusal implements JoinAnswer {
  const JoinRefusal(this.request);
  

@override final  JoinRequest request;

/// Create a copy of JoinAnswer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinRefusalCopyWith<JoinRefusal> get copyWith => _$JoinRefusalCopyWithImpl<JoinRefusal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinRefusal&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode {
    return Object.hash(runtimeType,request);
}

@override
String toString() {
    return 'JoinAnswer.refused(request: $request)';
}


}

/// @nodoc
abstract mixin class $JoinRefusalCopyWith<$Res> implements $JoinAnswerCopyWith<$Res> {
  factory $JoinRefusalCopyWith(JoinRefusal value, $Res Function(JoinRefusal) _then) = _$JoinRefusalCopyWithImpl;
@override @useResult
$Res call({
 JoinRequest request
});




}
/// @nodoc
class _$JoinRefusalCopyWithImpl<$Res>
    implements $JoinRefusalCopyWith<$Res> {
  _$JoinRefusalCopyWithImpl(this._self, this._then);

  final JoinRefusal _self;
  final $Res Function(JoinRefusal) _then;

/// Create a copy of JoinAnswer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(JoinRefusal(
null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as JoinRequest,
  ));
}


}

// dart format on
