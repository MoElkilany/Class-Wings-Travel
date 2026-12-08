import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';
import 'enums.dart';

part 'content.freezed.dart';
part 'content.g.dart';

/// `guides/{guideId}` — public read when published.
@freezed
abstract class Guide with _$Guide {
  const factory Guide({
    @JsonKey(includeToJson: false) @Default('') String id,
    required String titleAr,
    String? coverPath,
    required GuideContentType contentType,
    @Default(<String>[]) List<String> files,
    @Default(0) int order,
    @Default(false) bool published,
    @NullableTimestampConverter() DateTime? createdAt,
    String? createdBy,
    @NullableTimestampConverter() DateTime? updatedAt,
    String? updatedBy,
  }) = _Guide;

  factory Guide.fromJson(Map<String, dynamic> json) => _$GuideFromJson(json);
}

/// `offers/{offerId}` — public read when published.
@freezed
abstract class Offer with _$Offer {
  const factory Offer({
    @JsonKey(includeToJson: false) @Default('') String id,
    required String titleAr,
    @Default('') String body,
    String? imagePath,
    String? tripId,
    @NullableTimestampConverter() DateTime? validUntil,
    @Default(false) bool published,
    @Default(0) int order,
    @NullableTimestampConverter() DateTime? createdAt,
    String? createdBy,
    @NullableTimestampConverter() DateTime? updatedAt,
    String? updatedBy,
  }) = _Offer;

  factory Offer.fromJson(Map<String, dynamic> json) => _$OfferFromJson(json);
}

/// `settings/app` — public read, owner write.
@freezed
abstract class AppSettings with _$AppSettings {
  const factory AppSettings({
    @Default('') String salesWhatsapp,
    @Default('') String embassyPhone,
    @Default('') String ambulancePhone,
    @Default(CertificateTemplate()) CertificateTemplate certificateTemplate,
    @NullableTimestampConverter() DateTime? createdAt,
    String? createdBy,
    @NullableTimestampConverter() DateTime? updatedAt,
    String? updatedBy,
  }) = _AppSettings;

  factory AppSettings.fromJson(Map<String, dynamic> json) =>
      _$AppSettingsFromJson(json);
}

@freezed
abstract class CertificateTemplate with _$CertificateTemplate {
  const factory CertificateTemplate({
    @Default('') String titleAr,
    @Default('') String bodyAr,
  }) = _CertificateTemplate;

  factory CertificateTemplate.fromJson(Map<String, dynamic> json) =>
      _$CertificateTemplateFromJson(json);
}

/// `users/{uid}` — dashboard staff profiles.
@freezed
abstract class StaffUser with _$StaffUser {
  const factory StaffUser({
    @JsonKey(includeToJson: false) @Default('') String id,
    required String name,
    required String email,
    required StaffRole role,
    @Default(true) bool active,
    @NullableTimestampConverter() DateTime? createdAt,
    String? createdBy,
    @NullableTimestampConverter() DateTime? updatedAt,
    String? updatedBy,
  }) = _StaffUser;

  factory StaffUser.fromJson(Map<String, dynamic> json) =>
      _$StaffUserFromJson(json);
}

/// `fcmTokens/{uid}/tokens/{token}`.
@freezed
abstract class FcmToken with _$FcmToken {
  const factory FcmToken({
    @JsonKey(includeToJson: false) @Default('') String token,
    required String platform,
    @TimestampConverter() required DateTime updatedAt,
  }) = _FcmToken;

  factory FcmToken.fromJson(Map<String, dynamic> json) =>
      _$FcmTokenFromJson(json);
}
