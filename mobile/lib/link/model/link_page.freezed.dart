// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'link_page.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LinkPage {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkPage);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LinkPage()';
}


}

/// @nodoc
class $LinkPageCopyWith<$Res>  {
$LinkPageCopyWith(LinkPage _, $Res Function(LinkPage) __);
}


/// Adds pattern-matching-related methods to [LinkPage].
extension LinkPagePatterns on LinkPage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LinkPageOpening value)?  opening,TResult Function( LinkPageOpened value)?  opened,TResult Function( LinkPageNothing value)?  nothing,TResult Function( LinkPageFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LinkPageOpening() when opening != null:
return opening(_that);case LinkPageOpened() when opened != null:
return opened(_that);case LinkPageNothing() when nothing != null:
return nothing(_that);case LinkPageFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LinkPageOpening value)  opening,required TResult Function( LinkPageOpened value)  opened,required TResult Function( LinkPageNothing value)  nothing,required TResult Function( LinkPageFailed value)  failed,}){
final _that = this;
switch (_that) {
case LinkPageOpening():
return opening(_that);case LinkPageOpened():
return opened(_that);case LinkPageNothing():
return nothing(_that);case LinkPageFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LinkPageOpening value)?  opening,TResult? Function( LinkPageOpened value)?  opened,TResult? Function( LinkPageNothing value)?  nothing,TResult? Function( LinkPageFailed value)?  failed,}){
final _that = this;
switch (_that) {
case LinkPageOpening() when opening != null:
return opening(_that);case LinkPageOpened() when opened != null:
return opened(_that);case LinkPageNothing() when nothing != null:
return nothing(_that);case LinkPageFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  opening,TResult Function( EntryContent content)?  opened,TResult Function()?  nothing,TResult Function( String reason)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LinkPageOpening() when opening != null:
return opening();case LinkPageOpened() when opened != null:
return opened(_that.content);case LinkPageNothing() when nothing != null:
return nothing();case LinkPageFailed() when failed != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  opening,required TResult Function( EntryContent content)  opened,required TResult Function()  nothing,required TResult Function( String reason)  failed,}) {final _that = this;
switch (_that) {
case LinkPageOpening():
return opening();case LinkPageOpened():
return opened(_that.content);case LinkPageNothing():
return nothing();case LinkPageFailed():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  opening,TResult? Function( EntryContent content)?  opened,TResult? Function()?  nothing,TResult? Function( String reason)?  failed,}) {final _that = this;
switch (_that) {
case LinkPageOpening() when opening != null:
return opening();case LinkPageOpened() when opened != null:
return opened(_that.content);case LinkPageNothing() when nothing != null:
return nothing();case LinkPageFailed() when failed != null:
return failed(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class LinkPageOpening extends LinkPage {
  const LinkPageOpening(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkPageOpening);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LinkPage.opening()';
}


}




/// @nodoc


class LinkPageOpened extends LinkPage {
  const LinkPageOpened(this.content): super._();
  

 final  EntryContent content;

/// Create a copy of LinkPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkPageOpenedCopyWith<LinkPageOpened> get copyWith => _$LinkPageOpenedCopyWithImpl<LinkPageOpened>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkPageOpened&&(identical(other.content, content) || other.content == content));
}


@override
int get hashCode {
    return Object.hash(runtimeType,content);
}

@override
String toString() {
    return 'LinkPage.opened(content: $content)';
}


}

/// @nodoc
abstract mixin class $LinkPageOpenedCopyWith<$Res> implements $LinkPageCopyWith<$Res> {
  factory $LinkPageOpenedCopyWith(LinkPageOpened value, $Res Function(LinkPageOpened) _then) = _$LinkPageOpenedCopyWithImpl;
@useResult
$Res call({
 EntryContent content
});


$EntryContentCopyWith<$Res> get content;

}
/// @nodoc
class _$LinkPageOpenedCopyWithImpl<$Res>
    implements $LinkPageOpenedCopyWith<$Res> {
  _$LinkPageOpenedCopyWithImpl(this._self, this._then);

  final LinkPageOpened _self;
  final $Res Function(LinkPageOpened) _then;

/// Create a copy of LinkPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? content = null,}) {
  return _then(LinkPageOpened(
null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as EntryContent,
  ));
}

/// Create a copy of LinkPage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EntryContentCopyWith<$Res> get content {
  
  return $EntryContentCopyWith<$Res>(_self.content, (value) {
    return _then(_self.copyWith(content: value));
  });
}
}

/// @nodoc


class LinkPageNothing extends LinkPage {
  const LinkPageNothing(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkPageNothing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'LinkPage.nothing()';
}


}




/// @nodoc


class LinkPageFailed extends LinkPage {
  const LinkPageFailed(this.reason): super._();
  

 final  String reason;

/// Create a copy of LinkPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkPageFailedCopyWith<LinkPageFailed> get copyWith => _$LinkPageFailedCopyWithImpl<LinkPageFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkPageFailed&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'LinkPage.failed(reason: $reason)';
}


}

/// @nodoc
abstract mixin class $LinkPageFailedCopyWith<$Res> implements $LinkPageCopyWith<$Res> {
  factory $LinkPageFailedCopyWith(LinkPageFailed value, $Res Function(LinkPageFailed) _then) = _$LinkPageFailedCopyWithImpl;
@useResult
$Res call({
 String reason
});




}
/// @nodoc
class _$LinkPageFailedCopyWithImpl<$Res>
    implements $LinkPageFailedCopyWith<$Res> {
  _$LinkPageFailedCopyWithImpl(this._self, this._then);

  final LinkPageFailed _self;
  final $Res Function(LinkPageFailed) _then;

/// Create a copy of LinkPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(LinkPageFailed(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
