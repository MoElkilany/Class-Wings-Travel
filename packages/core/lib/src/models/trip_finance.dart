import 'package:freezed_annotation/freezed_annotation.dart';

import 'converters.dart';

part 'trip_finance.freezed.dart';
part 'trip_finance.g.dart';

/// `tripFinance/{tripId}` — owner + accountant only.
@freezed
abstract class TripFinance with _$TripFinance {
  const factory TripFinance({
    @JsonKey(includeToJson: false) @Default('') String id,
    required TripCosts costs,
    FinanceSummary? summary,
    @NullableTimestampConverter() DateTime? createdAt,
    String? createdBy,
    @NullableTimestampConverter() DateTime? updatedAt,
    String? updatedBy,
  }) = _TripFinance;

  factory TripFinance.fromJson(Map<String, dynamic> json) =>
      _$TripFinanceFromJson(json);
}

@freezed
abstract class TripCosts with _$TripCosts {
  const factory TripCosts({
    @Default(0) int flightPerPerson,
    @Default(HotelCosts()) HotelCosts hotelPerPerson,
    @Default(0) int visaPerPerson,
    @Default(0) int transportTotal,
    @Default(0) int mealsPerPerson,
    @Default(0) int supervisorTotal,
    @Default(<OtherCost>[]) List<OtherCost> other,
  }) = _TripCosts;

  factory TripCosts.fromJson(Map<String, dynamic> json) =>
      _$TripCostsFromJson(json);
}

@freezed
abstract class HotelCosts with _$HotelCosts {
  const factory HotelCosts({
    @Default(0) int quad,
    @Default(0) int triple,
    @Default(0) int double,
  }) = _HotelCosts;

  factory HotelCosts.fromJson(Map<String, dynamic> json) =>
      _$HotelCostsFromJson(json);
}

@freezed
abstract class OtherCost with _$OtherCost {
  const factory OtherCost({required String label, required int amount}) =
      _OtherCost;

  factory OtherCost.fromJson(Map<String, dynamic> json) =>
      _$OtherCostFromJson(json);
}

@freezed
abstract class FinanceSummary with _$FinanceSummary {
  const factory FinanceSummary({
    required int revenue,
    required int totalCost,
    required int profit,
    required int profitPerPerson,
    @TimestampConverter() required DateTime computedAt,
  }) = _FinanceSummary;

  factory FinanceSummary.fromJson(Map<String, dynamic> json) =>
      _$FinanceSummaryFromJson(json);
}
