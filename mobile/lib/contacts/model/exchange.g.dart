// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exchange.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Known _$KnownFromJson(Map<String, dynamic> json) => _Known(
  email: json['email'] as String,
  identityKey: const BytesText().fromJson(json['identityKey'] as String),
  fingerprint: _$JsonConverterFromJson<String, Bytes>(
    json['fingerprint'],
    const BytesText().fromJson,
  ),
);

Map<String, dynamic> _$KnownToJson(_Known instance) => <String, dynamic>{
  'email': instance.email,
  'identityKey': const BytesText().toJson(instance.identityKey),
  'fingerprint': ?_$JsonConverterToJson<String, Bytes>(
    instance.fingerprint,
    const BytesText().toJson,
  ),
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);

_Sent _$SentFromJson(Map<String, dynamic> json) => _Sent(
  entryId: json['entryId'] as String,
  email: json['email'] as String,
  identityKey: const BytesText().fromJson(json['identityKey'] as String),
  opening: const BytesText().fromJson(json['opening'] as String),
  fingerprint: _$JsonConverterFromJson<String, Bytes>(
    json['fingerprint'],
    const BytesText().fromJson,
  ),
);

Map<String, dynamic> _$SentToJson(_Sent instance) => <String, dynamic>{
  'entryId': instance.entryId,
  'email': instance.email,
  'identityKey': const BytesText().toJson(instance.identityKey),
  'opening': const BytesText().toJson(instance.opening),
  'fingerprint': ?_$JsonConverterToJson<String, Bytes>(
    instance.fingerprint,
    const BytesText().toJson,
  ),
};

_Taken _$TakenFromJson(Map<String, dynamic> json) => _Taken(
  entryId: json['entryId'] as String,
  fromEmail: json['fromEmail'] as String,
  ownerIdentityKey: const BytesText().fromJson(
    json['ownerIdentityKey'] as String,
  ),
  commitment: const BytesText().fromJson(json['commitment'] as String),
  answer: const BytesText().fromJson(json['answer'] as String),
  ownerFingerprint: _$JsonConverterFromJson<String, Bytes>(
    json['ownerFingerprint'],
    const BytesText().fromJson,
  ),
);

Map<String, dynamic> _$TakenToJson(_Taken instance) => <String, dynamic>{
  'entryId': instance.entryId,
  'fromEmail': instance.fromEmail,
  'ownerIdentityKey': const BytesText().toJson(instance.ownerIdentityKey),
  'commitment': const BytesText().toJson(instance.commitment),
  'answer': const BytesText().toJson(instance.answer),
  'ownerFingerprint': ?_$JsonConverterToJson<String, Bytes>(
    instance.ownerFingerprint,
    const BytesText().toJson,
  ),
};
