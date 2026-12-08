// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pilgrim.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Pilgrim _$PilgrimFromJson(Map<String, dynamic> json) => _Pilgrim(
  id: json['id'] as String? ?? '',
  bookingId: json['bookingId'] as String,
  tripId: json['tripId'] as String,
  fullNameAr: json['fullNameAr'] as String,
  fullNameEn: json['fullNameEn'] as String,
  gender: $enumDecode(_$GenderEnumMap, json['gender']),
  birthDate: const TimestampConverter().fromJson(json['birthDate'] as Object),
  phone: json['phone'] as String?,
  nationalId: json['nationalId'] as String?,
  passportNumber: json['passportNumber'] as String,
  passportExpiry: const TimestampConverter().fromJson(
    json['passportExpiry'] as Object,
  ),
  photoPath: json['photoPath'] as String?,
  emergencyContact: json['emergencyContact'] == null
      ? null
      : EmergencyContact.fromJson(
          json['emergencyContact'] as Map<String, dynamic>,
        ),
  requiredDocumentTypes:
      (json['requiredDocumentTypes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
  createdBy: json['createdBy'] as String?,
  updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
  updatedBy: json['updatedBy'] as String?,
);

Map<String, dynamic> _$PilgrimToJson(_Pilgrim instance) => <String, dynamic>{
  'bookingId': instance.bookingId,
  'tripId': instance.tripId,
  'fullNameAr': instance.fullNameAr,
  'fullNameEn': instance.fullNameEn,
  'gender': _$GenderEnumMap[instance.gender]!,
  'birthDate': const TimestampConverter().toJson(instance.birthDate),
  'phone': ?instance.phone,
  'nationalId': ?instance.nationalId,
  'passportNumber': instance.passportNumber,
  'passportExpiry': const TimestampConverter().toJson(instance.passportExpiry),
  'photoPath': ?instance.photoPath,
  'emergencyContact': ?instance.emergencyContact?.toJson(),
  'requiredDocumentTypes': instance.requiredDocumentTypes,
  'createdAt': ?const NullableTimestampConverter().toJson(instance.createdAt),
  'createdBy': ?instance.createdBy,
  'updatedAt': ?const NullableTimestampConverter().toJson(instance.updatedAt),
  'updatedBy': ?instance.updatedBy,
};

const _$GenderEnumMap = {Gender.male: 'male', Gender.female: 'female'};

_EmergencyContact _$EmergencyContactFromJson(Map<String, dynamic> json) =>
    _EmergencyContact(
      name: json['name'] as String,
      phone: json['phone'] as String,
      relation: json['relation'] as String,
    );

Map<String, dynamic> _$EmergencyContactToJson(_EmergencyContact instance) =>
    <String, dynamic>{
      'name': instance.name,
      'phone': instance.phone,
      'relation': instance.relation,
    };

_PilgrimDocument _$PilgrimDocumentFromJson(Map<String, dynamic> json) =>
    _PilgrimDocument(
      id: json['id'] as String? ?? '',
      type: json['type'] as String,
      filePath: json['filePath'] as String?,
      status:
          $enumDecodeNullable(_$DocumentStatusEnumMap, json['status']) ??
          DocumentStatus.missing,
      rejectReason: json['rejectReason'] as String?,
      uploadedBy: $enumDecodeNullable(_$UploadedByEnumMap, json['uploadedBy']),
      uploadedAt: const NullableTimestampConverter().fromJson(
        json['uploadedAt'],
      ),
      createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
      createdBy: json['createdBy'] as String?,
      updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
      updatedBy: json['updatedBy'] as String?,
    );

Map<String, dynamic> _$PilgrimDocumentToJson(
  _PilgrimDocument instance,
) => <String, dynamic>{
  'type': instance.type,
  'filePath': ?instance.filePath,
  'status': _$DocumentStatusEnumMap[instance.status]!,
  'rejectReason': ?instance.rejectReason,
  'uploadedBy': ?_$UploadedByEnumMap[instance.uploadedBy],
  'uploadedAt': ?const NullableTimestampConverter().toJson(instance.uploadedAt),
  'createdAt': ?const NullableTimestampConverter().toJson(instance.createdAt),
  'createdBy': ?instance.createdBy,
  'updatedAt': ?const NullableTimestampConverter().toJson(instance.updatedAt),
  'updatedBy': ?instance.updatedBy,
};

const _$DocumentStatusEnumMap = {
  DocumentStatus.missing: 'missing',
  DocumentStatus.pending: 'pending',
  DocumentStatus.accepted: 'accepted',
  DocumentStatus.rejected: 'rejected',
};

const _$UploadedByEnumMap = {
  UploadedBy.staff: 'staff',
  UploadedBy.pilgrim: 'pilgrim',
};

_DocumentType _$DocumentTypeFromJson(Map<String, dynamic> json) =>
    _DocumentType(
      id: json['id'] as String? ?? '',
      key: json['key'] as String,
      nameAr: json['nameAr'] as String,
      descriptionAr: json['descriptionAr'] as String? ?? '',
      acceptsPdf: json['acceptsPdf'] as bool? ?? true,
      acceptsImage: json['acceptsImage'] as bool? ?? true,
      order: (json['order'] as num?)?.toInt() ?? 0,
      createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
      createdBy: json['createdBy'] as String?,
      updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
      updatedBy: json['updatedBy'] as String?,
    );

Map<String, dynamic> _$DocumentTypeToJson(
  _DocumentType instance,
) => <String, dynamic>{
  'key': instance.key,
  'nameAr': instance.nameAr,
  'descriptionAr': instance.descriptionAr,
  'acceptsPdf': instance.acceptsPdf,
  'acceptsImage': instance.acceptsImage,
  'order': instance.order,
  'createdAt': ?const NullableTimestampConverter().toJson(instance.createdAt),
  'createdBy': ?instance.createdBy,
  'updatedAt': ?const NullableTimestampConverter().toJson(instance.updatedAt),
  'updatedBy': ?instance.updatedBy,
};
