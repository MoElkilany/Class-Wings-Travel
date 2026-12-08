// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Guide _$GuideFromJson(Map<String, dynamic> json) => _Guide(
  id: json['id'] as String? ?? '',
  titleAr: json['titleAr'] as String,
  coverPath: json['coverPath'] as String?,
  contentType: $enumDecode(_$GuideContentTypeEnumMap, json['contentType']),
  files:
      (json['files'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  order: (json['order'] as num?)?.toInt() ?? 0,
  published: json['published'] as bool? ?? false,
  createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
  createdBy: json['createdBy'] as String?,
  updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
  updatedBy: json['updatedBy'] as String?,
);

Map<String, dynamic> _$GuideToJson(_Guide instance) => <String, dynamic>{
  'titleAr': instance.titleAr,
  'coverPath': ?instance.coverPath,
  'contentType': _$GuideContentTypeEnumMap[instance.contentType]!,
  'files': instance.files,
  'order': instance.order,
  'published': instance.published,
  'createdAt': ?const NullableTimestampConverter().toJson(instance.createdAt),
  'createdBy': ?instance.createdBy,
  'updatedAt': ?const NullableTimestampConverter().toJson(instance.updatedAt),
  'updatedBy': ?instance.updatedBy,
};

const _$GuideContentTypeEnumMap = {
  GuideContentType.images: 'images',
  GuideContentType.pdf: 'pdf',
};

_Offer _$OfferFromJson(Map<String, dynamic> json) => _Offer(
  id: json['id'] as String? ?? '',
  titleAr: json['titleAr'] as String,
  body: json['body'] as String? ?? '',
  imagePath: json['imagePath'] as String?,
  tripId: json['tripId'] as String?,
  validUntil: const NullableTimestampConverter().fromJson(json['validUntil']),
  published: json['published'] as bool? ?? false,
  order: (json['order'] as num?)?.toInt() ?? 0,
  createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
  createdBy: json['createdBy'] as String?,
  updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
  updatedBy: json['updatedBy'] as String?,
);

Map<String, dynamic> _$OfferToJson(_Offer instance) => <String, dynamic>{
  'titleAr': instance.titleAr,
  'body': instance.body,
  'imagePath': ?instance.imagePath,
  'tripId': ?instance.tripId,
  'validUntil': ?const NullableTimestampConverter().toJson(instance.validUntil),
  'published': instance.published,
  'order': instance.order,
  'createdAt': ?const NullableTimestampConverter().toJson(instance.createdAt),
  'createdBy': ?instance.createdBy,
  'updatedAt': ?const NullableTimestampConverter().toJson(instance.updatedAt),
  'updatedBy': ?instance.updatedBy,
};

_AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => _AppSettings(
  salesWhatsapp: json['salesWhatsapp'] as String? ?? '',
  embassyPhone: json['embassyPhone'] as String? ?? '',
  ambulancePhone: json['ambulancePhone'] as String? ?? '',
  certificateTemplate: json['certificateTemplate'] == null
      ? const CertificateTemplate()
      : CertificateTemplate.fromJson(
          json['certificateTemplate'] as Map<String, dynamic>,
        ),
  createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
  createdBy: json['createdBy'] as String?,
  updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
  updatedBy: json['updatedBy'] as String?,
);

Map<String, dynamic> _$AppSettingsToJson(
  _AppSettings instance,
) => <String, dynamic>{
  'salesWhatsapp': instance.salesWhatsapp,
  'embassyPhone': instance.embassyPhone,
  'ambulancePhone': instance.ambulancePhone,
  'certificateTemplate': instance.certificateTemplate.toJson(),
  'createdAt': ?const NullableTimestampConverter().toJson(instance.createdAt),
  'createdBy': ?instance.createdBy,
  'updatedAt': ?const NullableTimestampConverter().toJson(instance.updatedAt),
  'updatedBy': ?instance.updatedBy,
};

_CertificateTemplate _$CertificateTemplateFromJson(Map<String, dynamic> json) =>
    _CertificateTemplate(
      titleAr: json['titleAr'] as String? ?? '',
      bodyAr: json['bodyAr'] as String? ?? '',
    );

Map<String, dynamic> _$CertificateTemplateToJson(
  _CertificateTemplate instance,
) => <String, dynamic>{'titleAr': instance.titleAr, 'bodyAr': instance.bodyAr};

_StaffUser _$StaffUserFromJson(Map<String, dynamic> json) => _StaffUser(
  id: json['id'] as String? ?? '',
  name: json['name'] as String,
  email: json['email'] as String,
  role: $enumDecode(_$StaffRoleEnumMap, json['role']),
  active: json['active'] as bool? ?? true,
  createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
  createdBy: json['createdBy'] as String?,
  updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
  updatedBy: json['updatedBy'] as String?,
);

Map<String, dynamic> _$StaffUserToJson(
  _StaffUser instance,
) => <String, dynamic>{
  'name': instance.name,
  'email': instance.email,
  'role': _$StaffRoleEnumMap[instance.role]!,
  'active': instance.active,
  'createdAt': ?const NullableTimestampConverter().toJson(instance.createdAt),
  'createdBy': ?instance.createdBy,
  'updatedAt': ?const NullableTimestampConverter().toJson(instance.updatedAt),
  'updatedBy': ?instance.updatedBy,
};

const _$StaffRoleEnumMap = {
  StaffRole.owner: 'owner',
  StaffRole.accountant: 'accountant',
  StaffRole.sales: 'sales',
};

_FcmToken _$FcmTokenFromJson(Map<String, dynamic> json) => _FcmToken(
  token: json['token'] as String? ?? '',
  platform: json['platform'] as String,
  updatedAt: const TimestampConverter().fromJson(json['updatedAt'] as Object),
);

Map<String, dynamic> _$FcmTokenToJson(_FcmToken instance) => <String, dynamic>{
  'platform': instance.platform,
  'updatedAt': const TimestampConverter().toJson(instance.updatedAt),
};
