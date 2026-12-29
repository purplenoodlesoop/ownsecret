// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moving.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Moving {

 String get server; String get links;
/// Create a copy of Moving
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MovingCopyWith<Moving> get copyWith => _$MovingCopyWithImpl<Moving>(this as Moving, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Moving;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Moving&&(identical(other.server, _this.server) || other.server == _this.server)&&(identical(other.links, _this.links) || other.links == _this.links));
}


@override
int get hashCode {
  final _this = this as Moving;
  return Object.hash(runtimeType,_this.server,_this.links);
}

@override
String toString() {
  final _this = this as Moving;
  return 'Moving(server: ${_this.server}, links: ${_this.links})';
}


}

/// @nodoc
abstract mixin class $MovingCopyWith<$Res>  {
  factory $MovingCopyWith(Moving value, $Res Function(Moving) _then) = _$MovingCopyWithImpl;
@useResult
$Res call({
 String server, String links
});




}
/// @nodoc
class _$MovingCopyWithImpl<$Res>
    implements $MovingCopyWith<$Res> {
  _$MovingCopyWithImpl(this._self, this._then);

  final Moving _self;
  final $Res Function(Moving) _then;

/// Create a copy of Moving
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? server = null,Object? links = null,}) {
  return _then(_self.copyWith(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as String,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Moving].
extension MovingPatterns on Moving {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MovingTyping value)?  typing,TResult Function( MovingWorking value)?  working,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MovingTyping() when typing != null:
return typing(_that);case MovingWorking() when working != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MovingTyping value)  typing,required TResult Function( MovingWorking value)  working,}){
final _that = this;
switch (_that) {
case MovingTyping():
return typing(_that);case MovingWorking():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MovingTyping value)?  typing,TResult? Function( MovingWorking value)?  working,}){
final _that = this;
switch (_that) {
case MovingTyping() when typing != null:
return typing(_that);case MovingWorking() when working != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String server,  String links,  String? error,  bool moved)?  typing,TResult Function( String server,  String links)?  working,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MovingTyping() when typing != null:
return typing(_that.server,_that.links,_that.error,_that.moved);case MovingWorking() when working != null:
return working(_that.server,_that.links);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String server,  String links,  String? error,  bool moved)  typing,required TResult Function( String server,  String links)  working,}) {final _that = this;
switch (_that) {
case MovingTyping():
return typing(_that.server,_that.links,_that.error,_that.moved);case MovingWorking():
return working(_that.server,_that.links);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String server,  String links,  String? error,  bool moved)?  typing,TResult? Function( String server,  String links)?  working,}) {final _that = this;
switch (_that) {
case MovingTyping() when typing != null:
return typing(_that.server,_that.links,_that.error,_that.moved);case MovingWorking() when working != null:
return working(_that.server,_that.links);case _:
  return null;

}
}

}

/// @nodoc


class MovingTyping extends Moving {
  const MovingTyping({required this.server, required this.links, this.error, this.moved = false}): super._();
  

@override final  String server;
@override final  String links;
 final  String? error;
@JsonKey() final  bool moved;

/// Create a copy of Moving
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MovingTypingCopyWith<MovingTyping> get copyWith => _$MovingTypingCopyWithImpl<MovingTyping>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MovingTyping&&(identical(other.server, server) || other.server == server)&&(identical(other.links, links) || other.links == links)&&(identical(other.error, error) || other.error == error)&&(identical(other.moved, moved) || other.moved == moved));
}


@override
int get hashCode {
    return Object.hash(runtimeType,server,links,error,moved);
}

@override
String toString() {
    return 'Moving.typing(server: $server, links: $links, error: $error, moved: $moved)';
}


}

/// @nodoc
abstract mixin class $MovingTypingCopyWith<$Res> implements $MovingCopyWith<$Res> {
  factory $MovingTypingCopyWith(MovingTyping value, $Res Function(MovingTyping) _then) = _$MovingTypingCopyWithImpl;
@override @useResult
$Res call({
 String server, String links, String? error, bool moved
});




}
/// @nodoc
class _$MovingTypingCopyWithImpl<$Res>
    implements $MovingTypingCopyWith<$Res> {
  _$MovingTypingCopyWithImpl(this._self, this._then);

  final MovingTyping _self;
  final $Res Function(MovingTyping) _then;

/// Create a copy of Moving
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? server = null,Object? links = null,Object? error = freezed,Object? moved = null,}) {
  return _then(MovingTyping(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as String,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,moved: null == moved ? _self.moved : moved // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class MovingWorking extends Moving {
  const MovingWorking({required this.server, required this.links}): super._();
  

@override final  String server;
@override final  String links;

/// Create a copy of Moving
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MovingWorkingCopyWith<MovingWorking> get copyWith => _$MovingWorkingCopyWithImpl<MovingWorking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MovingWorking&&(identical(other.server, server) || other.server == server)&&(identical(other.links, links) || other.links == links));
}


@override
int get hashCode {
    return Object.hash(runtimeType,server,links);
}

@override
String toString() {
    return 'Moving.working(server: $server, links: $links)';
}


}

/// @nodoc
abstract mixin class $MovingWorkingCopyWith<$Res> implements $MovingCopyWith<$Res> {
  factory $MovingWorkingCopyWith(MovingWorking value, $Res Function(MovingWorking) _then) = _$MovingWorkingCopyWithImpl;
@override @useResult
$Res call({
 String server, String links
});




}
/// @nodoc
class _$MovingWorkingCopyWithImpl<$Res>
    implements $MovingWorkingCopyWith<$Res> {
  _$MovingWorkingCopyWithImpl(this._self, this._then);

  final MovingWorking _self;
  final $Res Function(MovingWorking) _then;

/// Create a copy of Moving
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? server = null,Object? links = null,}) {
  return _then(MovingWorking(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as String,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
