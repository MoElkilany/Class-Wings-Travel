// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trip.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Trip _$TripFromJson(Map<String, dynamic> json) => _Trip(
  id: json['id'] as String? ?? '',
  type: $enumDecode(_$TripTypeEnumMap, json['type']),
  name: json['name'] as String,
  status:
      $enumDecodeNullable(_$TripStatusEnumMap, json['status']) ??
      TripStatus.draft,
  startDate: const TimestampConverter().fromJson(json['startDate'] as Object),
  endDate: const TimestampConverter().fromJson(json['endDate'] as Object),
  seats: (json['seats'] as num).toInt(),
  description: json['description'] as String? ?? '',
  coverImageUrl: json['coverImageUrl'] as String?,
  prices: RoomPrices.fromJson(json['prices'] as Map<String, dynamic>),
  flights:
      (json['flights'] as List<dynamic>?)
          ?.map((e) => Flight.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Flight>[],
  hotels:
      (json['hotels'] as List<dynamic>?)
          ?.map((e) => Hotel.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <Hotel>[],
  program:
      (json['program'] as List<dynamic>?)
          ?.map((e) => ProgramDay.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ProgramDay>[],
  supervisorIds: TripSupervisors.fromJson(
    json['supervisorIds'] as Map<String, dynamic>,
  ),
  assemblyPoint: json['assemblyPoint'] as String?,
  createdAt: const NullableTimestampConverter().fromJson(json['createdAt']),
  createdBy: json['createdBy'] as String?,
  updatedAt: const NullableTimestampConverter().fromJson(json['updatedAt']),
  updatedBy: json['updatedBy'] as String?,
);

Map<String, dynamic> _$TripToJson(_Trip instance) => <String, dynamic>{
  'type': _$TripTypeEnumMap[instance.type]!,
  'name': instance.name,
  'status': _$TripStatusEnumMap[instance.status]!,
  'startDate': const TimestampConverter().toJson(instance.startDate),
  'endDate': const TimestampConverter().toJson(instance.endDate),
  'seats': instance.seats,
  'description': instance.description,
  'coverImageUrl': ?instance.coverImageUrl,
  'prices': instance.prices.toJson(),
  'flights': instance.flights.map((e) => e.toJson()).toList(),
  'hotels': instance.hotels.map((e) => e.toJson()).toList(),
  'program': instance.program.map((e) => e.toJson()).toList(),
  'supervisorIds': instance.supervisorIds.toJson(),
  'assemblyPoint': ?instance.assemblyPoint,
  'createdAt': ?const NullableTimestampConverter().toJson(instance.createdAt),
  'createdBy': ?instance.createdBy,
  'updatedAt': ?const NullableTimestampConverter().toJson(instance.updatedAt),
  'updatedBy': ?instance.updatedBy,
};

const _$TripTypeEnumMap = {TripType.umrah: 'umrah', TripType.hajj: 'hajj'};

const _$TripStatusEnumMap = {
  TripStatus.draft: 'draft',
  TripStatus.published: 'published',
  TripStatus.ongoing: 'ongoing',
  TripStatus.completed: 'completed',
};

_RoomPrices _$RoomPricesFromJson(Map<String, dynamic> json) => _RoomPrices(
  quad: (json['quad'] as num).toInt(),
  triple: (json['triple'] as num).toInt(),
  double: (json['double'] as num).toInt(),
);

Map<String, dynamic> _$RoomPricesToJson(_RoomPrices instance) =>
    <String, dynamic>{
      'quad': instance.quad,
      'triple': instance.triple,
      'double': instance.double,
    };

_Flight _$FlightFromJson(Map<String, dynamic> json) => _Flight(
  direction: $enumDecode(_$FlightDirectionEnumMap, json['direction']),
  airline: json['airline'] as String,
  flightNumber: json['flightNumber'] as String,
  departAt: const TimestampConverter().fromJson(json['departAt'] as Object),
  arriveAt: const TimestampConverter().fromJson(json['arriveAt'] as Object),
  fromAirport: json['fromAirport'] as String,
  toAirport: json['toAirport'] as String,
  terminal: json['terminal'] as String?,
);

Map<String, dynamic> _$FlightToJson(_Flight instance) => <String, dynamic>{
  'direction': _$FlightDirectionEnumMap[instance.direction]!,
  'airline': instance.airline,
  'flightNumber': instance.flightNumber,
  'departAt': const TimestampConverter().toJson(instance.departAt),
  'arriveAt': const TimestampConverter().toJson(instance.arriveAt),
  'fromAirport': instance.fromAirport,
  'toAirport': instance.toAirport,
  'terminal': ?instance.terminal,
};

const _$FlightDirectionEnumMap = {
  FlightDirection.outbound: 'outbound',
  FlightDirection.return_: 'return',
};

_Hotel _$HotelFromJson(Map<String, dynamic> json) => _Hotel(
  city: $enumDecode(_$HolyCityEnumMap, json['city']),
  name: json['name'] as String,
  addressAr: json['addressAr'] as String,
  lat: (json['lat'] as num).toDouble(),
  lng: (json['lng'] as num).toDouble(),
  checkIn: const TimestampConverter().fromJson(json['checkIn'] as Object),
  checkOut: const TimestampConverter().fromJson(json['checkOut'] as Object),
  mapsUrl: json['mapsUrl'] as String?,
);

Map<String, dynamic> _$HotelToJson(_Hotel instance) => <String, dynamic>{
  'city': _$HolyCityEnumMap[instance.city]!,
  'name': instance.name,
  'addressAr': instance.addressAr,
  'lat': instance.lat,
  'lng': instance.lng,
  'checkIn': const TimestampConverter().toJson(instance.checkIn),
  'checkOut': const TimestampConverter().toJson(instance.checkOut),
  'mapsUrl': ?instance.mapsUrl,
};

const _$HolyCityEnumMap = {
  HolyCity.makkah: 'makkah',
  HolyCity.madinah: 'madinah',
};

_ProgramDay _$ProgramDayFromJson(Map<String, dynamic> json) => _ProgramDay(
  day: (json['day'] as num).toInt(),
  date: const NullableTimestampConverter().fromJson(json['date']),
  title: json['title'] as String,
  details: json['details'] as String? ?? '',
);

Map<String, dynamic> _$ProgramDayToJson(_ProgramDay instance) =>
    <String, dynamic>{
      'day': instance.day,
      'date': ?const NullableTimestampConverter().toJson(instance.date),
      'title': instance.title,
      'details': instance.details,
    };

_TripSupervisors _$TripSupervisorsFromJson(Map<String, dynamic> json) =>
    _TripSupervisors(
      primary: json['primary'] as String,
      backup: json['backup'] as String?,
    );

Map<String, dynamic> _$TripSupervisorsToJson(_TripSupervisors instance) =>
    <String, dynamic>{'primary': instance.primary, 'backup': ?instance.backup};
