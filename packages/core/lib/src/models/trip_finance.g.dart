// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip_finance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TripFinance _$TripFinanceFromJson(Map<String, dynamic> json) => _TripFinance(
  id: json['id'] as String? ?? '',
  costs: TripCosts.fromJson(json['costs'] as Map<String, dynamic>),
  summary: json['summary'] == null
      ? null
      : FinanceSummary.fromJson(json['summary'] as Map<String, dynamic>),
  createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
  createdBy: json['createdBy'] as String?,
  updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
  updatedBy: json['updatedBy'] as String?,
);

Map<String, dynamic> _$TripFinanceToJson(
  _TripFinance instance,
) => <String, dynamic>{
  'costs': instance.costs.toJson(),
  'summary': ?instance.summary?.toJson(),
  'createdAt': ?const NullableTimestampConverter().toJson(instance.createdAt),
  'createdBy': ?instance.createdBy,
  'updatedAt': ?const NullableTimestampConverter().toJson(instance.updatedAt),
  'updatedBy': ?instance.updatedBy,
};

_TripCosts _$TripCostsFromJson(Map<String, dynamic> json) => _TripCosts(
  flightPerPerson: (json['flightPerPerson'] as num?)?.toInt() ?? 0,
  hotelPerPerson: json['hotelPerPerson'] == null
      ? const HotelCosts()
      : HotelCosts.fromJson(json['hotelPerPerson'] as Map<String, dynamic>),
  visaPerPerson: (json['visaPerPerson'] as num?)?.toInt() ?? 0,
  transportTotal: (json['transportTotal'] as num?)?.toInt() ?? 0,
  mealsPerPerson: (json['mealsPerPerson'] as num?)?.toInt() ?? 0,
  supervisorTotal: (json['supervisorTotal'] as num?)?.toInt() ?? 0,
  other:
      (json['other'] as List<dynamic>?)
          ?.map((e) => OtherCost.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <OtherCost>[],
);

Map<String, dynamic> _$TripCostsToJson(_TripCosts instance) =>
    <String, dynamic>{
      'flightPerPerson': instance.flightPerPerson,
      'hotelPerPerson': instance.hotelPerPerson.toJson(),
      'visaPerPerson': instance.visaPerPerson,
      'transportTotal': instance.transportTotal,
      'mealsPerPerson': instance.mealsPerPerson,
      'supervisorTotal': instance.supervisorTotal,
      'other': instance.other.map((e) => e.toJson()).toList(),
    };

_HotelCosts _$HotelCostsFromJson(Map<String, dynamic> json) => _HotelCosts(
  quad: (json['quad'] as num?)?.toInt() ?? 0,
  triple: (json['triple'] as num?)?.toInt() ?? 0,
  double: (json['double'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$HotelCostsToJson(_HotelCosts instance) =>
    <String, dynamic>{
      'quad': instance.quad,
      'triple': instance.triple,
      'double': instance.double,
    };

_OtherCost _$OtherCostFromJson(Map<String, dynamic> json) => _OtherCost(
  label: json['label'] as String,
  amount: (json['amount'] as num).toInt(),
);

Map<String, dynamic> _$OtherCostToJson(_OtherCost instance) =>
    <String, dynamic>{'label': instance.label, 'amount': instance.amount};

_FinanceSummary _$FinanceSummaryFromJson(Map<String, dynamic> json) =>
    _FinanceSummary(
      revenue: (json['revenue'] as num).toInt(),
      totalCost: (json['totalCost'] as num).toInt(),
      profit: (json['profit'] as num).toInt(),
      profitPerPerson: (json['profitPerPerson'] as num).toInt(),
      computedAt: const TimestampConverter().fromJson(
        json['computedAt'] as Object,
      ),
    );

Map<String, dynamic> _$FinanceSummaryToJson(_FinanceSummary instance) =>
    <String, dynamic>{
      'revenue': instance.revenue,
      'totalCost': instance.totalCost,
      'profit': instance.profit,
      'profitPerPerson': instance.profitPerPerson,
      'computedAt': const TimestampConverter().toJson(instance.computedAt),
    };
