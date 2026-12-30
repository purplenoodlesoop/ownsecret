// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Account _$AccountFromJson(Map<String, dynamic> json) => _Account(
  server: ServerAddress.fromJson(json['server'] as Map<String, dynamic>),
  accountId: json['accountId'] as String,
  deviceId: json['deviceId'] as String,
  email: EmailAddress.fromJson(json['email'] as Map<String, dynamic>),
  unsettled: json['links'] == null
      ? null
      : ServerAddress.fromJson(json['links'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AccountToJson(_Account instance) => <String, dynamic>{
  'server': instance.server,
  'accountId': instance.accountId,
  'deviceId': instance.deviceId,
  'email': instance.email,
  'links': ?instance.unsettled,
};
