import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';
import 'enums.dart';

part 'booking.freezed.dart';
part 'booking.g.dart';

/// `bookings/{bookingId}`. [paid] and [remaining] are written only by
/// Cloud Functions from approved payments — never by clients.
@freezed
abstract class Booking with _$Booking {
  const Booking._();

  const factory Booking({
    @JsonKey(includeToJson: false) @Default('') String id,
    required String tripId,
    required RoomType roomType,
    required String payerName,
    required String payerPhone,
    @Default(<String>[]) List<String> pilgrimIds,
    required int total,
    @JsonKey(includeToJson: false) @Default(0) int paid,
    @JsonKey(includeToJson: false) int? remaining,
    required String familyToken,
    @Default(BookingStatus.active) BookingStatus status,
    @NullableTimestampConverter() DateTime? createdAt,
    String? createdBy,
    @NullableTimestampConverter() DateTime? updatedAt,
    String? updatedBy,
  }) = _Booking;

  factory Booking.fromJson(Map<String, dynamic> json) => _$BookingFromJson(json);

  /// Server value when present; otherwise derived (before the first payment).
  int get remainingAmount => remaining ?? (total - paid);
}

/// `bookings/{bookingId}/payments/{paymentId}`.
@freezed
abstract class Payment with _$Payment {
  const factory Payment({
    @JsonKey(includeToJson: false) @Default('') String id,
    required int amount,
    @TimestampConverter() required DateTime paidAt,
    required PaymentMethod method,
    String? note,
    required String receiptPath,
    @Default(PaymentStatus.pending) PaymentStatus status,
    String? rejectReason,
    required String recordedBy,
    String? reviewedBy,
    @NullableTimestampConverter() DateTime? reviewedAt,
    @NullableTimestampConverter() DateTime? createdAt,
    String? createdBy,
    @NullableTimestampConverter() DateTime? updatedAt,
    String? updatedBy,
  }) = _Payment;

  factory Payment.fromJson(Map<String, dynamic> json) => _$PaymentFromJson(json);
}
