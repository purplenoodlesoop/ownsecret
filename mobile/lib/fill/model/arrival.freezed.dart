// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'arrival.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Arrival {

 String get id; String get place; String get username; String get password; String? get host; App? get app; IList<String> get picked;
/// Create a copy of Arrival
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArrivalCopyWith<Arrival> get copyWith => _$ArrivalCopyWithImpl<Arrival>(this as Arrival, _$identity);

  /// Serializes this Arrival to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Arrival;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Arrival&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.host, _this.host) || other.host == _this.host)&&(identical(other.app, _this.app) || other.app == _this.app)&&const DeepCollectionEquality().equals(other.picked, _this.picked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Arrival;
  return Object.hash(runtimeType,_this.id,_this.place,_this.username,_this.password,_this.host,_this.app,const DeepCollectionEquality().hash(_this.picked));
}



}

/// @nodoc
abstract mixin class $ArrivalCopyWith<$Res>  {
  factory $ArrivalCopyWith(Arrival value, $Res Function(Arrival) _then) = _$ArrivalCopyWithImpl;
@useResult
$Res call({
 String id, String place, String username, String password, String? host, App? app, IList<String> picked
});


$AppCopyWith<$Res>? get app;

}
/// @nodoc
class _$ArrivalCopyWithImpl<$Res>
    implements $ArrivalCopyWith<$Res> {
  _$ArrivalCopyWithImpl(this._self, this._then);

  final Arrival _self;
  final $Res Function(Arrival) _then;

/// Create a copy of Arrival
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? place = null,Object? username = null,Object? password = null,Object? host = freezed,Object? app = freezed,Object? picked = null,}) {
  return _then(Arrival(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,host: freezed == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String?,app: freezed == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as App?,picked: null == picked ? _self.picked : picked // ignore: cast_nullable_to_non_nullable
as IList<String>,
  ));
}
/// Create a copy of Arrival
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppCopyWith<$Res>? get app {
    if (_self.app == null) {
    return null;
  }

  return $AppCopyWith<$Res>(_self.app!, (value) {
    return _then(_self.copyWith(app: value));
  });
}
}


/// Adds pattern-matching-related methods to [Arrival].
extension ArrivalPatterns on Arrival {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Arrival value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Arrival() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Arrival value)  $default,){
final _that = this;
switch (_that) {
case _Arrival():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Arrival value)?  $default,){
final _that = this;
switch (_that) {
case _Arrival() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String place,  String username,  String password,  String? host,  App? app,  IList<String> picked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Arrival() when $default != null:
return $default(_that.id,_that.place,_that.username,_that.password,_that.host,_that.app,_that.picked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String place,  String username,  String password,  String? host,  App? app,  IList<String> picked)  $default,) {final _that = this;
switch (_that) {
case _Arrival():
return $default(_that.id,_that.place,_that.username,_that.password,_that.host,_that.app,_that.picked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String place,  String username,  String password,  String? host,  App? app,  IList<String> picked)?  $default,) {final _that = this;
switch (_that) {
case _Arrival() when $default != null:
return $default(_that.id,_that.place,_that.username,_that.password,_that.host,_that.app,_that.picked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Arrival extends Arrival {
  const _Arrival({required this.id, required this.place, required this.username, required this.password, this.host, this.app, this.picked = const IListConst<String>([])}): super._();
  factory _Arrival.fromJson(Map<String, dynamic> json) => _$ArrivalFromJson(json);

@override final  String id;
@override final  String place;
@override final  String username;
@override final  String password;
@override final  String? host;
@override final  App? app;
@override@JsonKey() final  IList<String> picked;

/// Create a copy of Arrival
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArrivalCopyWith<_Arrival> get copyWith => __$ArrivalCopyWithImpl<_Arrival>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArrivalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Arrival&&(identical(other.id, id) || other.id == id)&&(identical(other.place, place) || other.place == place)&&(identical(other.username, username) || other.username == username)&&(identical(other.password, password) || other.password == password)&&(identical(other.host, host) || other.host == host)&&(identical(other.app, app) || other.app == app)&&const DeepCollectionEquality().equals(other.picked, picked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,place,username,password,host,app,const DeepCollectionEquality().hash(picked));
}



}

/// @nodoc
abstract mixin class _$ArrivalCopyWith<$Res> implements $ArrivalCopyWith<$Res> {
  factory _$ArrivalCopyWith(_Arrival value, $Res Function(_Arrival) _then) = __$ArrivalCopyWithImpl;
@override @useResult
$Res call({
 String id, String place, String username, String password, String? host, App? app, IList<String> picked
});


@override $AppCopyWith<$Res>? get app;

}
/// @nodoc
class __$ArrivalCopyWithImpl<$Res>
    implements _$ArrivalCopyWith<$Res> {
  __$ArrivalCopyWithImpl(this._self, this._then);

  final _Arrival _self;
  final $Res Function(_Arrival) _then;

/// Create a copy of Arrival
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? place = null,Object? username = null,Object? password = null,Object? host = freezed,Object? app = freezed,Object? picked = null,}) {
  return _then(_Arrival(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,host: freezed == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String?,app: freezed == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as App?,picked: null == picked ? _self.picked : picked // ignore: cast_nullable_to_non_nullable
as IList<String>,
  ));
}

/// Create a copy of Arrival
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppCopyWith<$Res>? get app {
    if (_self.app == null) {
    return null;
  }

  return $AppCopyWith<$Res>(_self.app!, (value) {
    return _then(_self.copyWith(app: value));
  });
}
}


/// @nodoc
mixin _$App {

 String get id; String get name;
/// Create a copy of App
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppCopyWith<App> get copyWith => _$AppCopyWithImpl<App>(this as App, _$identity);

  /// Serializes this App to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as App;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is App&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as App;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as App;
  return 'App(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $AppCopyWith<$Res>  {
  factory $AppCopyWith(App value, $Res Function(App) _then) = _$AppCopyWithImpl;
@useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class _$AppCopyWithImpl<$Res>
    implements $AppCopyWith<$Res> {
  _$AppCopyWithImpl(this._self, this._then);

  final App _self;
  final $Res Function(App) _then;

/// Create a copy of App
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,}) {
  return _then(App(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [App].
extension AppPatterns on App {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _App value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _App() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _App value)  $default,){
final _that = this;
switch (_that) {
case _App():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _App value)?  $default,){
final _that = this;
switch (_that) {
case _App() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _App() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name)  $default,) {final _that = this;
switch (_that) {
case _App():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name)?  $default,) {final _that = this;
switch (_that) {
case _App() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _App implements App {
  const _App({required this.id, required this.name});
  factory _App.fromJson(Map<String, dynamic> json) => _$AppFromJson(json);

@override final  String id;
@override final  String name;

/// Create a copy of App
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppCopyWith<_App> get copyWith => __$AppCopyWithImpl<_App>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _App&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'App(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$AppCopyWith<$Res> implements $AppCopyWith<$Res> {
  factory _$AppCopyWith(_App value, $Res Function(_App) _then) = __$AppCopyWithImpl;
@override @useResult
$Res call({
 String id, String name
});




}
/// @nodoc
class __$AppCopyWithImpl<$Res>
    implements _$AppCopyWith<$Res> {
  __$AppCopyWithImpl(this._self, this._then);

  final _App _self;
  final $Res Function(_App) _then;

/// Create a copy of App
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,}) {
  return _then(_App(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Pick {

 String get app; String get name; String get entryId;
/// Create a copy of Pick
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickCopyWith<Pick> get copyWith => _$PickCopyWithImpl<Pick>(this as Pick, _$identity);

  /// Serializes this Pick to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Pick;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pick&&(identical(other.app, _this.app) || other.app == _this.app)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.entryId, _this.entryId) || other.entryId == _this.entryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Pick;
  return Object.hash(runtimeType,_this.app,_this.name,_this.entryId);
}

@override
String toString() {
  final _this = this as Pick;
  return 'Pick(app: ${_this.app}, name: ${_this.name}, entryId: ${_this.entryId})';
}


}

/// @nodoc
abstract mixin class $PickCopyWith<$Res>  {
  factory $PickCopyWith(Pick value, $Res Function(Pick) _then) = _$PickCopyWithImpl;
@useResult
$Res call({
 String app, String name, String entryId
});




}
/// @nodoc
class _$PickCopyWithImpl<$Res>
    implements $PickCopyWith<$Res> {
  _$PickCopyWithImpl(this._self, this._then);

  final Pick _self;
  final $Res Function(Pick) _then;

/// Create a copy of Pick
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? app = null,Object? name = null,Object? entryId = null,}) {
  return _then(Pick(
app: null == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Pick].
extension PickPatterns on Pick {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Pick value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Pick() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Pick value)  $default,){
final _that = this;
switch (_that) {
case _Pick():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Pick value)?  $default,){
final _that = this;
switch (_that) {
case _Pick() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String app,  String name,  String entryId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pick() when $default != null:
return $default(_that.app,_that.name,_that.entryId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String app,  String name,  String entryId)  $default,) {final _that = this;
switch (_that) {
case _Pick():
return $default(_that.app,_that.name,_that.entryId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String app,  String name,  String entryId)?  $default,) {final _that = this;
switch (_that) {
case _Pick() when $default != null:
return $default(_that.app,_that.name,_that.entryId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Pick extends Pick {
  const _Pick({required this.app, required this.name, required this.entryId}): super._();
  factory _Pick.fromJson(Map<String, dynamic> json) => _$PickFromJson(json);

@override final  String app;
@override final  String name;
@override final  String entryId;

/// Create a copy of Pick
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickCopyWith<_Pick> get copyWith => __$PickCopyWithImpl<_Pick>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PickToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pick&&(identical(other.app, app) || other.app == app)&&(identical(other.name, name) || other.name == name)&&(identical(other.entryId, entryId) || other.entryId == entryId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,app,name,entryId);
}

@override
String toString() {
    return 'Pick(app: $app, name: $name, entryId: $entryId)';
}


}

/// @nodoc
abstract mixin class _$PickCopyWith<$Res> implements $PickCopyWith<$Res> {
  factory _$PickCopyWith(_Pick value, $Res Function(_Pick) _then) = __$PickCopyWithImpl;
@override @useResult
$Res call({
 String app, String name, String entryId
});




}
/// @nodoc
class __$PickCopyWithImpl<$Res>
    implements _$PickCopyWith<$Res> {
  __$PickCopyWithImpl(this._self, this._then);

  final _Pick _self;
  final $Res Function(_Pick) _then;

/// Create a copy of Pick
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? app = null,Object? name = null,Object? entryId = null,}) {
  return _then(_Pick(
app: null == app ? _self.app : app // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,entryId: null == entryId ? _self.entryId : entryId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
