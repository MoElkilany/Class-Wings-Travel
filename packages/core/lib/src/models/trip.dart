import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';
import 'enums.dart';

part 'trip.freezed.dart';
part 'trip.g.dart';

/// `trips/{tripId}`. Never holds cost fields (those live in tripFinance).
@freezed
abstract class Trip with _$Trip {
  const factory Trip({
    @JsonKey(includeToJson: false) @Default('') String id,
    required TripType type,
    required String name,
    @Default(TripStatus.draft) TripStatus status,
    @TimestampConverter() required DateTime startDate,
    @TimestampConverter() required DateTime endDate,
    required int seats,
    @Default('') String description,
    String? coverImageUrl,
    required RoomPrices prices,
    @Default(<Flight>[]) List<Flight> flights,
    @Default(<Hotel>[]) List<Hotel> hotels,
    @Default(<ProgramDay>[]) List<ProgramDay> program,
    required TripSupervisors supervisorIds,
    String? assemblyPoint,
    @NullableTimestampConverter() DateTime? createdAt,
    String? createdBy,
    @NullableTimestampConverter() DateTime? updatedAt,
    String? updatedBy,
  }) = _Trip;

  factory Trip.fromJson(Map<String, dynamic> json) => _$TripFromJson(json);
}

/// Selling price per person, whole EGP.
@freezed
abstract class RoomPrices with _$RoomPrices {
  const factory RoomPrices({
    required int quad,
    required int triple,
    required int double,
  }) = _RoomPrices;

  factory RoomPrices.fromJson(Map<String, dynamic> json) =>
      _$RoomPricesFromJson(json);
}

@freezed
abstract class Flight with _$Flight {
  const factory Flight({
    required FlightDirection direction,
    required String airline,
    required String flightNumber,
    @TimestampConverter() required DateTime departAt,
    @TimestampConverter() required DateTime arriveAt,
    required String fromAirport,
    required String toAirport,
    String? terminal,
  }) = _Flight;

  factory Flight.fromJson(Map<String, dynamic> json) => _$FlightFromJson(json);
}

@freezed
abstract class Hotel with _$Hotel {
  const factory Hotel({
    required HolyCity city,
    required String name,
    required String addressAr,
    required double lat,
    required double lng,
    @TimestampConverter() required DateTime checkIn,
    @TimestampConverter() required DateTime checkOut,
    String? mapsUrl,
  }) = _Hotel;

  factory Hotel.fromJson(Map<String, dynamic> json) => _$HotelFromJson(json);
}

@freezed
abstract class ProgramDay with _$ProgramDay {
  const factory ProgramDay({
    required int day,
    @NullableTimestampConverter() DateTime? date,
    required String title,
    @Default('') String details,
  }) = _ProgramDay;

  factory ProgramDay.fromJson(Map<String, dynamic> json) =>
      _$ProgramDayFromJson(json);
}

@freezed
abstract class TripSupervisors with _$TripSupervisors {
  const factory TripSupervisors({
    required String primary,
    String? backup,
  }) = _TripSupervisors;

  factory TripSupervisors.fromJson(Map<String, dynamic> json) =>
      _$TripSupervisorsFromJson(json);
}
