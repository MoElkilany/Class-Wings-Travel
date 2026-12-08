import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';
import 'enums.dart';

part 'trip_activity.freezed.dart';
part 'trip_activity.g.dart';

/// `trips/{tripId}/gatherings/{gatheringId}`.
@freezed
abstract class Gathering with _$Gathering {
  const factory Gathering({
    @JsonKey(includeToJson: false) @Default('') String id,
    required String title,
    required GatheringType type,
    @TimestampConverter() required DateTime scheduledAt,
    @Default('') String locationText,
    @Default(GatheringStatus.open) GatheringStatus status,
    required String createdBy,
    @NullableTimestampConverter() DateTime? closedAt,
  }) = _Gathering;

  factory Gathering.fromJson(Map<String, dynamic> json) =>
      _$GatheringFromJson(json);
}

/// `trips/{tripId}/gatherings/{gatheringId}/attendance/{pilgrimId}`.
/// One doc per pilgrim, so two supervisors never conflict.
@freezed
abstract class Attendance with _$Attendance {
  const factory Attendance({
    @JsonKey(includeToJson: false) @Default('') String pilgrimId,
    required AttendanceStatus status,
    required String markedBy,
    @TimestampConverter() required DateTime markedAt,
  }) = _Attendance;

  factory Attendance.fromJson(Map<String, dynamic> json) =>
      _$AttendanceFromJson(json);
}

/// `trips/{tripId}/milestones/{milestoneId}`.
@freezed
abstract class Milestone with _$Milestone {
  const factory Milestone({
    @JsonKey(includeToJson: false) @Default('') String id,
    required MilestoneKey key,
    required String labelAr,
    @TimestampConverter() required DateTime at,
    required String createdBy,
  }) = _Milestone;

  factory Milestone.fromJson(Map<String, dynamic> json) =>
      _$MilestoneFromJson(json);
}

/// `trips/{tripId}/photos/{photoId}`.
@freezed
abstract class TripPhoto with _$TripPhoto {
  const factory TripPhoto({
    @JsonKey(includeToJson: false) @Default('') String id,
    required String path,
    String? thumbPath,
    required String uploadedBy,
    @TimestampConverter() required DateTime uploadedAt,
    String? caption,
  }) = _TripPhoto;

  factory TripPhoto.fromJson(Map<String, dynamic> json) =>
      _$TripPhotoFromJson(json);
}
