// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_activity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Gathering _$GatheringFromJson(Map<String, dynamic> json) => _Gathering(
  id: json['id'] as String? ?? '',
  title: json['title'] as String,
  type: $enumDecode(_$GatheringTypeEnumMap, json['type']),
  scheduledAt: const TimestampConverter().fromJson(
    json['scheduledAt'] as Object,
  ),
  locationText: json['locationText'] as String? ?? '',
  status:
      $enumDecodeNullable(_$GatheringStatusEnumMap, json['status']) ??
      GatheringStatus.open,
  createdBy: json['createdBy'] as String,
  closedAt: const NullableTimestampConverter().fromJson(json['closedAt']),
);

Map<String, dynamic> _$GatheringToJson(_Gathering instance) =>
    <String, dynamic>{
      'title': instance.title,
      'type': _$GatheringTypeEnumMap[instance.type]!,
      'scheduledAt': const TimestampConverter().toJson(instance.scheduledAt),
      'locationText': instance.locationText,
      'status': _$GatheringStatusEnumMap[instance.status]!,
      'createdBy': instance.createdBy,
      'closedAt': ?const NullableTimestampConverter().toJson(instance.closedAt),
    };

const _$GatheringTypeEnumMap = {
  GatheringType.visit: 'visit',
  GatheringType.bus: 'bus',
  GatheringType.airport: 'airport',
  GatheringType.hotelReturn: 'hotel_return',
  GatheringType.other: 'other',
};

const _$GatheringStatusEnumMap = {
  GatheringStatus.open: 'open',
  GatheringStatus.closed: 'closed',
};

_Attendance _$AttendanceFromJson(Map<String, dynamic> json) => _Attendance(
  pilgrimId: json['pilgrimId'] as String? ?? '',
  status: $enumDecode(_$AttendanceStatusEnumMap, json['status']),
  markedBy: json['markedBy'] as String,
  markedAt: const TimestampConverter().fromJson(json['markedAt'] as Object),
);

Map<String, dynamic> _$AttendanceToJson(_Attendance instance) =>
    <String, dynamic>{
      'status': _$AttendanceStatusEnumMap[instance.status]!,
      'markedBy': instance.markedBy,
      'markedAt': const TimestampConverter().toJson(instance.markedAt),
    };

const _$AttendanceStatusEnumMap = {
  AttendanceStatus.present: 'present',
  AttendanceStatus.absent: 'absent',
  AttendanceStatus.excused: 'excused',
};

_Milestone _$MilestoneFromJson(Map<String, dynamic> json) => _Milestone(
  id: json['id'] as String? ?? '',
  key: $enumDecode(_$MilestoneKeyEnumMap, json['key']),
  labelAr: json['labelAr'] as String,
  at: const TimestampConverter().fromJson(json['at'] as Object),
  createdBy: json['createdBy'] as String,
);

Map<String, dynamic> _$MilestoneToJson(_Milestone instance) =>
    <String, dynamic>{
      'key': _$MilestoneKeyEnumMap[instance.key]!,
      'labelAr': instance.labelAr,
      'at': const TimestampConverter().toJson(instance.at),
      'createdBy': instance.createdBy,
    };

const _$MilestoneKeyEnumMap = {
  MilestoneKey.airport: 'airport',
  MilestoneKey.arrivedJeddah: 'arrived_jeddah',
  MilestoneKey.hotelMakkah: 'hotel_makkah',
  MilestoneKey.umrahDone: 'umrah_done',
  MilestoneKey.toMadinah: 'to_madinah',
  MilestoneKey.hotelMadinah: 'hotel_madinah',
  MilestoneKey.return_: 'return',
  MilestoneKey.custom: 'custom',
};

_TripPhoto _$TripPhotoFromJson(Map<String, dynamic> json) => _TripPhoto(
  id: json['id'] as String? ?? '',
  path: json['path'] as String,
  thumbPath: json['thumbPath'] as String?,
  uploadedBy: json['uploadedBy'] as String,
  uploadedAt: const TimestampConverter().fromJson(json['uploadedAt'] as Object),
  caption: json['caption'] as String?,
);

Map<String, dynamic> _$TripPhotoToJson(_TripPhoto instance) =>
    <String, dynamic>{
      'path': instance.path,
      'thumbPath': ?instance.thumbPath,
      'uploadedBy': instance.uploadedBy,
      'uploadedAt': const TimestampConverter().toJson(instance.uploadedAt),
      'caption': ?instance.caption,
    };
