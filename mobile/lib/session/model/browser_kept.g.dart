// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'browser_kept.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BrowserKept _$BrowserKeptFromJson(Map<String, dynamic> json) => _BrowserKept(
  credential: json['credential'] as String,
  salt: json['salt'] as String,
  wrappedSeed: json['wrappedSeed'] as String,
  sealingKey: json['sealingKey'] as String,
  session: json['session'] as String?,
  begun: json['begun'] as String?,
  device: json['device'] as String?,
);

Map<String, dynamic> _$BrowserKeptToJson(_BrowserKept instance) =>
    <String, dynamic>{
      'credential': instance.credential,
      'salt': instance.salt,
      'wrappedSeed': instance.wrappedSeed,
      'sealingKey': instance.sealingKey,
      'session': instance.session,
      'begun': instance.begun,
      'device': instance.device,
    };
