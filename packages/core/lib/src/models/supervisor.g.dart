// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supervisor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Supervisor _$SupervisorFromJson(Map<String, dynamic> json) => _Supervisor(
  id: json['id'] as String? ?? '',
  name: json['name'] as String,
  photoUrl: json['photoUrl'] as String?,
  egyptPhone: json['egyptPhone'] as String,
  saudiPhone: json['saudiPhone'] as String?,
  whatsappPhone:
      $enumDecodeNullable(_$WhatsappPhoneEnumMap, json['whatsappPhone']) ??
      WhatsappPhone.egypt,
  active: json['active'] as bool? ?? true,
  authUid: json['authUid'] as String?,
  createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
  createdBy: json['createdBy'] as String?,
  updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
  updatedBy: json['updatedBy'] as String?,
);

Map<String, dynamic> _$SupervisorToJson(
  _Supervisor instance,
) => <String, dynamic>{
  'name': instance.name,
  'photoUrl': ?instance.photoUrl,
  'egyptPhone': instance.egyptPhone,
  'saudiPhone': ?instance.saudiPhone,
  'whatsappPhone': _$WhatsappPhoneEnumMap[instance.whatsappPhone]!,
  'active': instance.active,
  'authUid': ?instance.authUid,
  'createdAt': ?const NullableTimestampConverter().toJson(instance.createdAt),
  'createdBy': ?instance.createdBy,
  'updatedAt': ?const NullableTimestampConverter().toJson(instance.updatedAt),
  'updatedBy': ?instance.updatedBy,
};

const _$WhatsappPhoneEnumMap = {
  WhatsappPhone.egypt: 'egypt',
  WhatsappPhone.saudi: 'saudi',
};
