import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';

part 'access_code.freezed.dart';
part 'access_code.g.dart';

/// Who an access code logs in as.
@JsonEnum(fieldRename: FieldRename.snake)
enum AccessSubjectType { booking, supervisor }

/// `accessCodeStatus/{subjectType}_{subjectId}` — written only by the
/// issue/revoke functions, read by staff. Holds no secret: the code itself is
/// shown once and only its hash lives in `authCodes/{phone}`.
@freezed
abstract class AccessCodeStatus with _$AccessCodeStatus {
  const factory AccessCodeStatus({
    @JsonKey(includeToJson: false) @Default('') String id,
    required AccessSubjectType subjectType,
    required String subjectId,
    required String phone,
    @Default(false) bool revoked,
    @NullableTimestampConverter() DateTime? issuedAt,
    String? issuedBy,
    @NullableTimestampConverter() DateTime? revokedAt,
    String? revokedBy,
  }) = _AccessCodeStatus;

  factory AccessCodeStatus.fromJson(Map<String, dynamic> json) =>
      _$AccessCodeStatusFromJson(json);

  static String docId(AccessSubjectType type, String subjectId) => '${type.name}_$subjectId';
}
