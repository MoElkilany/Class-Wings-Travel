import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';
import 'enums.dart';

part 'supervisor.freezed.dart';
part 'supervisor.g.dart';

/// `supervisors/{supervisorId}`.
@freezed
abstract class Supervisor with _$Supervisor {
  const factory Supervisor({
    @JsonKey(includeToJson: false) @Default('') String id,
    required String name,
    String? photoUrl,
    required String egyptPhone,
    String? saudiPhone,
    @Default(WhatsappPhone.egypt) WhatsappPhone whatsappPhone,
    @Default(true) bool active,
    String? authUid,
    @NullableTimestampConverter() DateTime? createdAt,
    String? createdBy,
    @NullableTimestampConverter() DateTime? updatedAt,
    String? updatedBy,
  }) = _Supervisor;

  factory Supervisor.fromJson(Map<String, dynamic> json) =>
      _$SupervisorFromJson(json);
}
