// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'arrival.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Arrival _$ArrivalFromJson(Map<String, dynamic> json) => _Arrival(
  id: json['id'] as String,
  place: json['place'] as String,
  username: json['username'] as String,
  password: json['password'] as String,
  host: json['host'] as String?,
  app: json['app'] == null
      ? null
      : App.fromJson(json['app'] as Map<String, dynamic>),
  picked: json['picked'] == null
      ? const IListConst<String>([])
      : IList<String>.fromJson(json['picked'], (value) => value as String),
);

Map<String, dynamic> _$ArrivalToJson(_Arrival instance) => <String, dynamic>{
  'id': instance.id,
  'place': instance.place,
  'username': instance.username,
  'password': instance.password,
  'host': instance.host,
  'app': instance.app,
  'picked': instance.picked.toJson((value) => value),
};

_App _$AppFromJson(Map<String, dynamic> json) =>
    _App(id: json['id'] as String, name: json['name'] as String);

Map<String, dynamic> _$AppToJson(_App instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
};

_Pick _$PickFromJson(Map<String, dynamic> json) => _Pick(
  app: json['app'] as String,
  name: json['name'] as String,
  entryId: json['entryId'] as String,
);

Map<String, dynamic> _$PickToJson(_Pick instance) => <String, dynamic>{
  'app': instance.app,
  'name': instance.name,
  'entryId': instance.entryId,
};
