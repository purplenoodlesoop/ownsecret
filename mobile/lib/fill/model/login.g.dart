// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Login _$LoginFromJson(Map<String, dynamic> json) => _Login(
  id: json['id'] as String,
  name: json['name'] as String,
  username: json['username'] as String,
  password: json['password'] as String,
  sites: IList<Site>.fromJson(
    json['sites'],
    (value) => Site.fromJson(value as Map<String, dynamic>),
  ),
);

Map<String, dynamic> _$LoginToJson(_Login instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'username': instance.username,
  'password': instance.password,
  'sites': instance.sites.toJson((value) => value),
};
