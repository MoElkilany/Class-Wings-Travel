// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'access_code.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AccessCodeStatus _$AccessCodeStatusFromJson(Map<String, dynamic> json) =>
    _AccessCodeStatus(
      id: json['id'] as String? ?? '',
      subjectType: $enumDecode(_$AccessSubjectTypeEnumMap, json['subjectType']),
      subjectId: json['subjectId'] as String,
      phone: json['phone'] as String,
      revoked: json['revoked'] as bool? ?? false,
      issuedAt: const NullableTimestampConverter().fromJson(json['issuedAt']),
      issuedBy: json['issuedBy'] as String?,
      revokedAt: const NullableTimestampConverter().fromJson(json['revokedAt']),
      revokedBy: json['revokedBy'] as String?,
    );

Map<String, dynamic> _$AccessCodeStatusToJson(
  _AccessCodeStatus instance,
) => <String, dynamic>{
  'subjectType': _$AccessSubjectTypeEnumMap[instance.subjectType]!,
  'subjectId': instance.subjectId,
  'phone': instance.phone,
  'revoked': instance.revoked,
  'issuedAt': ?const NullableTimestampConverter().toJson(instance.issuedAt),
  'issuedBy': ?instance.issuedBy,
  'revokedAt': ?const NullableTimestampConverter().toJson(instance.revokedAt),
  'revokedBy': ?instance.revokedBy,
};

const _$AccessSubjectTypeEnumMap = {
  AccessSubjectType.booking: 'booking',
  AccessSubjectType.supervisor: 'supervisor',
};
