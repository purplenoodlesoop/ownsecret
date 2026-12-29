// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contacts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Contacts _$ContactsFromJson(Map<String, dynamic> json) => _Contacts(
  invited: json['invited'] == null
      ? const ISetConst<String>({})
      : ISet<String>.fromJson(json['invited'], (value) => value as String),
  known: json['known'] == null
      ? const IListConst<Known>([])
      : IList<Known>.fromJson(
          json['known'],
          (value) => Known.fromJson(value as Map<String, dynamic>),
        ),
  sent: json['sent'] == null
      ? const IListConst<Sent>([])
      : IList<Sent>.fromJson(
          json['sent'],
          (value) => Sent.fromJson(value as Map<String, dynamic>),
        ),
  taken: json['taken'] == null
      ? const IListConst<Taken>([])
      : IList<Taken>.fromJson(
          json['taken'],
          (value) => Taken.fromJson(value as Map<String, dynamic>),
        ),
  met: json['met'] == null
      ? const IListConst<Known>([])
      : IList<Known>.fromJson(
          json['met'],
          (value) => Known.fromJson(value as Map<String, dynamic>),
        ),
);

Map<String, dynamic> _$ContactsToJson(_Contacts instance) => <String, dynamic>{
  'invited': instance.invited.toJson((value) => value),
  'known': instance.known.toJson((value) => value),
  'sent': instance.sent.toJson((value) => value),
  'taken': instance.taken.toJson((value) => value),
  'met': instance.met.toJson((value) => value),
};
