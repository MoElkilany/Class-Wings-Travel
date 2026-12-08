import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';
import 'enums.dart';

part 'pilgrim.freezed.dart';
part 'pilgrim.g.dart';

/// `pilgrims/{pilgrimId}`. [phone] and [nationalId] are sensitive.
@freezed
abstract class Pilgrim with _$Pilgrim {
  const factory Pilgrim({
    @JsonKey(includeToJson: false) @Default('') String id,
    required String bookingId,
    required String tripId,
    required String fullNameAr,
    required String fullNameEn,
    required Gender gender,
    @TimestampConverter() required DateTime birthDate,
    String? phone,
    String? nationalId,
    required String passportNumber,
    @TimestampConverter() required DateTime passportExpiry,
    String? photoPath,
    EmergencyContact? emergencyContact,
    @Default(<String>[]) List<String> requiredDocumentTypes,
    @NullableTimestampConverter() DateTime? createdAt,
    String? createdBy,
    @NullableTimestampConverter() DateTime? updatedAt,
    String? updatedBy,
  }) = _Pilgrim;

  factory Pilgrim.fromJson(Map<String, dynamic> json) => _$PilgrimFromJson(json);
}

@freezed
abstract class EmergencyContact with _$EmergencyContact {
  const factory EmergencyContact({
    required String name,
    required String phone,
    required String relation,
  }) = _EmergencyContact;

  factory EmergencyContact.fromJson(Map<String, dynamic> json) =>
      _$EmergencyContactFromJson(json);
}

/// `pilgrims/{pilgrimId}/documents/{docId}`. The visa is `type: 'visa'`.
@freezed
abstract class PilgrimDocument with _$PilgrimDocument {
  const factory PilgrimDocument({
    @JsonKey(includeToJson: false) @Default('') String id,
    required String type,
    String? filePath,
    @Default(DocumentStatus.missing) DocumentStatus status,
    String? rejectReason,
    UploadedBy? uploadedBy,
    @NullableTimestampConverter() DateTime? uploadedAt,
    @NullableTimestampConverter() DateTime? createdAt,
    String? createdBy,
    @NullableTimestampConverter() DateTime? updatedAt,
    String? updatedBy,
  }) = _PilgrimDocument;

  factory PilgrimDocument.fromJson(Map<String, dynamic> json) =>
      _$PilgrimDocumentFromJson(json);
}

/// `documentTypes/{typeId}`.
@freezed
abstract class DocumentType with _$DocumentType {
  const factory DocumentType({
    @JsonKey(includeToJson: false) @Default('') String id,
    required String key,
    required String nameAr,
    @Default('') String descriptionAr,
    @Default(true) bool acceptsPdf,
    @Default(true) bool acceptsImage,
    @Default(0) int order,
    @NullableTimestampConverter() DateTime? createdAt,
    String? createdBy,
    @NullableTimestampConverter() DateTime? updatedAt,
    String? updatedBy,
  }) = _DocumentType;

  factory DocumentType.fromJson(Map<String, dynamic> json) =>
      _$DocumentTypeFromJson(json);
}
