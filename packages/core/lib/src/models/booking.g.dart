// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'booking.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Booking _$BookingFromJson(Map<String, dynamic> json) => _Booking(
  id: json['id'] as String? ?? '',
  tripId: json['tripId'] as String,
  roomType: $enumDecode(_$RoomTypeEnumMap, json['roomType']),
  payerName: json['payerName'] as String,
  payerPhone: json['payerPhone'] as String,
  pilgrimIds:
      (json['pilgrimIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  total: (json['total'] as num).toInt(),
  paid: (json['paid'] as num?)?.toInt() ?? 0,
  remaining: (json['remaining'] as num?)?.toInt(),
  familyToken: json['familyToken'] as String,
  status:
      $enumDecodeNullable(_$BookingStatusEnumMap, json['status']) ??
      BookingStatus.active,
  createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
  createdBy: json['createdBy'] as String?,
  updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
  updatedBy: json['updatedBy'] as String?,
);

Map<String, dynamic> _$BookingToJson(_Booking instance) => <String, dynamic>{
  'tripId': instance.tripId,
  'roomType': _$RoomTypeEnumMap[instance.roomType]!,
  'payerName': instance.payerName,
  'payerPhone': instance.payerPhone,
  'pilgrimIds': instance.pilgrimIds,
  'total': instance.total,
  'familyToken': instance.familyToken,
  'status': _$BookingStatusEnumMap[instance.status]!,
  'createdAt': ?const NullableTimestampConverter().toJson(instance.createdAt),
  'createdBy': ?instance.createdBy,
  'updatedAt': ?const NullableTimestampConverter().toJson(instance.updatedAt),
  'updatedBy': ?instance.updatedBy,
};

const _$RoomTypeEnumMap = {
  RoomType.quad: 'quad',
  RoomType.triple: 'triple',
  RoomType.double: 'double',
};

const _$BookingStatusEnumMap = {
  BookingStatus.active: 'active',
  BookingStatus.cancelled: 'cancelled',
};

_Payment _$PaymentFromJson(Map<String, dynamic> json) => _Payment(
  id: json['id'] as String? ?? '',
  amount: (json['amount'] as num).toInt(),
  paidAt: const TimestampConverter().fromJson(json['paidAt'] as Object),
  method: $enumDecode(_$PaymentMethodEnumMap, json['method']),
  note: json['note'] as String?,
  receiptPath: json['receiptPath'] as String,
  status:
      $enumDecodeNullable(_$PaymentStatusEnumMap, json['status']) ??
      PaymentStatus.pending,
  rejectReason: json['rejectReason'] as String?,
  recordedBy: json['recordedBy'] as String,
  reviewedBy: json['reviewedBy'] as String?,
  reviewedAt: const NullableTimestampConverter().fromJson(json['reviewedAt']),
  createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
  createdBy: json['createdBy'] as String?,
  updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
  updatedBy: json['updatedBy'] as String?,
);

Map<String, dynamic> _$PaymentToJson(_Payment instance) => <String, dynamic>{
  'amount': instance.amount,
  'paidAt': const TimestampConverter().toJson(instance.paidAt),
  'method': _$PaymentMethodEnumMap[instance.method]!,
  'note': ?instance.note,
  'receiptPath': instance.receiptPath,
  'status': _$PaymentStatusEnumMap[instance.status]!,
  'rejectReason': ?instance.rejectReason,
  'recordedBy': instance.recordedBy,
  'reviewedBy': ?instance.reviewedBy,
  'reviewedAt': ?const NullableTimestampConverter().toJson(instance.reviewedAt),
  'createdAt': ?const NullableTimestampConverter().toJson(instance.createdAt),
  'createdBy': ?instance.createdBy,
  'updatedAt': ?const NullableTimestampConverter().toJson(instance.updatedAt),
  'updatedBy': ?instance.updatedBy,
};

const _$PaymentMethodEnumMap = {
  PaymentMethod.cash: 'cash',
  PaymentMethod.transfer: 'transfer',
  PaymentMethod.other: 'other',
};

const _$PaymentStatusEnumMap = {
  PaymentStatus.pending: 'pending',
  PaymentStatus.approved: 'approved',
  PaymentStatus.rejected: 'rejected',
};
