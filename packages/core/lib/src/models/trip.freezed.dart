// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Trip {

@JsonKey(includeToJson: false) String get id; TripType get type; String get name; TripStatus get status;@TimestampConverter() DateTime get startDate;@TimestampConverter() DateTime get endDate; int get seats; String get description; String? get coverImageUrl; RoomPrices get prices; List<Flight> get flights; List<Hotel> get hotels; List<ProgramDay> get program; TripSupervisors get supervisorIds; String? get assemblyPoint;@NullableTimestampConverter() DateTime? get createdAt; String? get createdBy;@NullableTimestampConverter() DateTime? get updatedAt; String? get updatedBy;
/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripCopyWith<Trip> get copyWith => _$TripCopyWithImpl<Trip>(this as Trip, _$identity);

  /// Serializes this Trip to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Trip&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.seats, seats) || other.seats == seats)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.prices, prices) || other.prices == prices)&&const DeepCollectionEquality().equals(other.flights, flights)&&const DeepCollectionEquality().equals(other.hotels, hotels)&&const DeepCollectionEquality().equals(other.program, program)&&(identical(other.supervisorIds, supervisorIds) || other.supervisorIds == supervisorIds)&&(identical(other.assemblyPoint, assemblyPoint) || other.assemblyPoint == assemblyPoint)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,type,name,status,startDate,endDate,seats,description,coverImageUrl,prices,const DeepCollectionEquality().hash(flights),const DeepCollectionEquality().hash(hotels),const DeepCollectionEquality().hash(program),supervisorIds,assemblyPoint,createdAt,createdBy,updatedAt,updatedBy]);

@override
String toString() {
  return 'Trip(id: $id, type: $type, name: $name, status: $status, startDate: $startDate, endDate: $endDate, seats: $seats, description: $description, coverImageUrl: $coverImageUrl, prices: $prices, flights: $flights, hotels: $hotels, program: $program, supervisorIds: $supervisorIds, assemblyPoint: $assemblyPoint, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class $TripCopyWith<$Res>  {
  factory $TripCopyWith(Trip value, $Res Function(Trip) _then) = _$TripCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, TripType type, String name, TripStatus status,@TimestampConverter() DateTime startDate,@TimestampConverter() DateTime endDate, int seats, String description, String? coverImageUrl, RoomPrices prices, List<Flight> flights, List<Hotel> hotels, List<ProgramDay> program, TripSupervisors supervisorIds, String? assemblyPoint,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});


$RoomPricesCopyWith<$Res> get prices;$TripSupervisorsCopyWith<$Res> get supervisorIds;

}
/// @nodoc
class _$TripCopyWithImpl<$Res>
    implements $TripCopyWith<$Res> {
  _$TripCopyWithImpl(this._self, this._then);

  final Trip _self;
  final $Res Function(Trip) _then;

/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? name = null,Object? status = null,Object? startDate = null,Object? endDate = null,Object? seats = null,Object? description = null,Object? coverImageUrl = freezed,Object? prices = null,Object? flights = null,Object? hotels = null,Object? program = null,Object? supervisorIds = null,Object? assemblyPoint = freezed,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TripType,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TripStatus,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,seats: null == seats ? _self.seats : seats // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,prices: null == prices ? _self.prices : prices // ignore: cast_nullable_to_non_nullable
as RoomPrices,flights: null == flights ? _self.flights : flights // ignore: cast_nullable_to_non_nullable
as List<Flight>,hotels: null == hotels ? _self.hotels : hotels // ignore: cast_nullable_to_non_nullable
as List<Hotel>,program: null == program ? _self.program : program // ignore: cast_nullable_to_non_nullable
as List<ProgramDay>,supervisorIds: null == supervisorIds ? _self.supervisorIds : supervisorIds // ignore: cast_nullable_to_non_nullable
as TripSupervisors,assemblyPoint: freezed == assemblyPoint ? _self.assemblyPoint : assemblyPoint // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoomPricesCopyWith<$Res> get prices {
  
  return $RoomPricesCopyWith<$Res>(_self.prices, (value) {
    return _then(_self.copyWith(prices: value));
  });
}/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripSupervisorsCopyWith<$Res> get supervisorIds {
  
  return $TripSupervisorsCopyWith<$Res>(_self.supervisorIds, (value) {
    return _then(_self.copyWith(supervisorIds: value));
  });
}
}


/// Adds pattern-matching-related methods to [Trip].
extension TripPatterns on Trip {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Trip value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Trip() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Trip value)  $default,){
final _that = this;
switch (_that) {
case _Trip():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Trip value)?  $default,){
final _that = this;
switch (_that) {
case _Trip() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  TripType type,  String name,  TripStatus status, @TimestampConverter()  DateTime startDate, @TimestampConverter()  DateTime endDate,  int seats,  String description,  String? coverImageUrl,  RoomPrices prices,  List<Flight> flights,  List<Hotel> hotels,  List<ProgramDay> program,  TripSupervisors supervisorIds,  String? assemblyPoint, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Trip() when $default != null:
return $default(_that.id,_that.type,_that.name,_that.status,_that.startDate,_that.endDate,_that.seats,_that.description,_that.coverImageUrl,_that.prices,_that.flights,_that.hotels,_that.program,_that.supervisorIds,_that.assemblyPoint,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  TripType type,  String name,  TripStatus status, @TimestampConverter()  DateTime startDate, @TimestampConverter()  DateTime endDate,  int seats,  String description,  String? coverImageUrl,  RoomPrices prices,  List<Flight> flights,  List<Hotel> hotels,  List<ProgramDay> program,  TripSupervisors supervisorIds,  String? assemblyPoint, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)  $default,) {final _that = this;
switch (_that) {
case _Trip():
return $default(_that.id,_that.type,_that.name,_that.status,_that.startDate,_that.endDate,_that.seats,_that.description,_that.coverImageUrl,_that.prices,_that.flights,_that.hotels,_that.program,_that.supervisorIds,_that.assemblyPoint,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  TripType type,  String name,  TripStatus status, @TimestampConverter()  DateTime startDate, @TimestampConverter()  DateTime endDate,  int seats,  String description,  String? coverImageUrl,  RoomPrices prices,  List<Flight> flights,  List<Hotel> hotels,  List<ProgramDay> program,  TripSupervisors supervisorIds,  String? assemblyPoint, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,) {final _that = this;
switch (_that) {
case _Trip() when $default != null:
return $default(_that.id,_that.type,_that.name,_that.status,_that.startDate,_that.endDate,_that.seats,_that.description,_that.coverImageUrl,_that.prices,_that.flights,_that.hotels,_that.program,_that.supervisorIds,_that.assemblyPoint,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Trip implements Trip {
  const _Trip({@JsonKey(includeToJson: false) this.id = '', required this.type, required this.name, this.status = TripStatus.draft, @TimestampConverter() required this.startDate, @TimestampConverter() required this.endDate, required this.seats, this.description = '', this.coverImageUrl, required this.prices, final  List<Flight> flights = const <Flight>[], final  List<Hotel> hotels = const <Hotel>[], final  List<ProgramDay> program = const <ProgramDay>[], required this.supervisorIds, this.assemblyPoint, @NullableTimestampConverter() this.createdAt, this.createdBy, @NullableTimestampConverter() this.updatedAt, this.updatedBy}): _flights = flights,_hotels = hotels,_program = program;
  factory _Trip.fromJson(Map<String, dynamic> json) => _$TripFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  TripType type;
@override final  String name;
@override@JsonKey() final  TripStatus status;
@override@TimestampConverter() final  DateTime startDate;
@override@TimestampConverter() final  DateTime endDate;
@override final  int seats;
@override@JsonKey() final  String description;
@override final  String? coverImageUrl;
@override final  RoomPrices prices;
 final  List<Flight> _flights;
@override@JsonKey() List<Flight> get flights {
  if (_flights is EqualUnmodifiableListView) return _flights;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_flights);
}

 final  List<Hotel> _hotels;
@override@JsonKey() List<Hotel> get hotels {
  if (_hotels is EqualUnmodifiableListView) return _hotels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hotels);
}

 final  List<ProgramDay> _program;
@override@JsonKey() List<ProgramDay> get program {
  if (_program is EqualUnmodifiableListView) return _program;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_program);
}

@override final  TripSupervisors supervisorIds;
@override final  String? assemblyPoint;
@override@NullableTimestampConverter() final  DateTime? createdAt;
@override final  String? createdBy;
@override@NullableTimestampConverter() final  DateTime? updatedAt;
@override final  String? updatedBy;

/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripCopyWith<_Trip> get copyWith => __$TripCopyWithImpl<_Trip>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Trip&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.endDate, endDate) || other.endDate == endDate)&&(identical(other.seats, seats) || other.seats == seats)&&(identical(other.description, description) || other.description == description)&&(identical(other.coverImageUrl, coverImageUrl) || other.coverImageUrl == coverImageUrl)&&(identical(other.prices, prices) || other.prices == prices)&&const DeepCollectionEquality().equals(other._flights, _flights)&&const DeepCollectionEquality().equals(other._hotels, _hotels)&&const DeepCollectionEquality().equals(other._program, _program)&&(identical(other.supervisorIds, supervisorIds) || other.supervisorIds == supervisorIds)&&(identical(other.assemblyPoint, assemblyPoint) || other.assemblyPoint == assemblyPoint)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,type,name,status,startDate,endDate,seats,description,coverImageUrl,prices,const DeepCollectionEquality().hash(_flights),const DeepCollectionEquality().hash(_hotels),const DeepCollectionEquality().hash(_program),supervisorIds,assemblyPoint,createdAt,createdBy,updatedAt,updatedBy]);

@override
String toString() {
  return 'Trip(id: $id, type: $type, name: $name, status: $status, startDate: $startDate, endDate: $endDate, seats: $seats, description: $description, coverImageUrl: $coverImageUrl, prices: $prices, flights: $flights, hotels: $hotels, program: $program, supervisorIds: $supervisorIds, assemblyPoint: $assemblyPoint, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class _$TripCopyWith<$Res> implements $TripCopyWith<$Res> {
  factory _$TripCopyWith(_Trip value, $Res Function(_Trip) _then) = __$TripCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, TripType type, String name, TripStatus status,@TimestampConverter() DateTime startDate,@TimestampConverter() DateTime endDate, int seats, String description, String? coverImageUrl, RoomPrices prices, List<Flight> flights, List<Hotel> hotels, List<ProgramDay> program, TripSupervisors supervisorIds, String? assemblyPoint,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});


@override $RoomPricesCopyWith<$Res> get prices;@override $TripSupervisorsCopyWith<$Res> get supervisorIds;

}
/// @nodoc
class __$TripCopyWithImpl<$Res>
    implements _$TripCopyWith<$Res> {
  __$TripCopyWithImpl(this._self, this._then);

  final _Trip _self;
  final $Res Function(_Trip) _then;

/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? name = null,Object? status = null,Object? startDate = null,Object? endDate = null,Object? seats = null,Object? description = null,Object? coverImageUrl = freezed,Object? prices = null,Object? flights = null,Object? hotels = null,Object? program = null,Object? supervisorIds = null,Object? assemblyPoint = freezed,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_Trip(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TripType,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TripStatus,startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,endDate: null == endDate ? _self.endDate : endDate // ignore: cast_nullable_to_non_nullable
as DateTime,seats: null == seats ? _self.seats : seats // ignore: cast_nullable_to_non_nullable
as int,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,coverImageUrl: freezed == coverImageUrl ? _self.coverImageUrl : coverImageUrl // ignore: cast_nullable_to_non_nullable
as String?,prices: null == prices ? _self.prices : prices // ignore: cast_nullable_to_non_nullable
as RoomPrices,flights: null == flights ? _self._flights : flights // ignore: cast_nullable_to_non_nullable
as List<Flight>,hotels: null == hotels ? _self._hotels : hotels // ignore: cast_nullable_to_non_nullable
as List<Hotel>,program: null == program ? _self._program : program // ignore: cast_nullable_to_non_nullable
as List<ProgramDay>,supervisorIds: null == supervisorIds ? _self.supervisorIds : supervisorIds // ignore: cast_nullable_to_non_nullable
as TripSupervisors,assemblyPoint: freezed == assemblyPoint ? _self.assemblyPoint : assemblyPoint // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RoomPricesCopyWith<$Res> get prices {
  
  return $RoomPricesCopyWith<$Res>(_self.prices, (value) {
    return _then(_self.copyWith(prices: value));
  });
}/// Create a copy of Trip
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripSupervisorsCopyWith<$Res> get supervisorIds {
  
  return $TripSupervisorsCopyWith<$Res>(_self.supervisorIds, (value) {
    return _then(_self.copyWith(supervisorIds: value));
  });
}
}


/// @nodoc
mixin _$RoomPrices {

 int get quad; int get triple; int get double;
/// Create a copy of RoomPrices
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoomPricesCopyWith<RoomPrices> get copyWith => _$RoomPricesCopyWithImpl<RoomPrices>(this as RoomPrices, _$identity);

  /// Serializes this RoomPrices to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoomPrices&&(identical(other.quad, quad) || other.quad == quad)&&(identical(other.triple, triple) || other.triple == triple)&&(identical(other.double, double) || other.double == double));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,quad,triple,double);

@override
String toString() {
  return 'RoomPrices(quad: $quad, triple: $triple, double: $double)';
}


}

/// @nodoc
abstract mixin class $RoomPricesCopyWith<$Res>  {
  factory $RoomPricesCopyWith(RoomPrices value, $Res Function(RoomPrices) _then) = _$RoomPricesCopyWithImpl;
@useResult
$Res call({
 int quad, int triple, int double
});




}
/// @nodoc
class _$RoomPricesCopyWithImpl<$Res>
    implements $RoomPricesCopyWith<$Res> {
  _$RoomPricesCopyWithImpl(this._self, this._then);

  final RoomPrices _self;
  final $Res Function(RoomPrices) _then;

/// Create a copy of RoomPrices
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? quad = null,Object? triple = null,Object? double = null,}) {
  return _then(_self.copyWith(
quad: null == quad ? _self.quad : quad // ignore: cast_nullable_to_non_nullable
as int,triple: null == triple ? _self.triple : triple // ignore: cast_nullable_to_non_nullable
as int,double: null == double ? _self.double : double // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RoomPrices].
extension RoomPricesPatterns on RoomPrices {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoomPrices value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoomPrices() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoomPrices value)  $default,){
final _that = this;
switch (_that) {
case _RoomPrices():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoomPrices value)?  $default,){
final _that = this;
switch (_that) {
case _RoomPrices() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int quad,  int triple,  int double)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoomPrices() when $default != null:
return $default(_that.quad,_that.triple,_that.double);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int quad,  int triple,  int double)  $default,) {final _that = this;
switch (_that) {
case _RoomPrices():
return $default(_that.quad,_that.triple,_that.double);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int quad,  int triple,  int double)?  $default,) {final _that = this;
switch (_that) {
case _RoomPrices() when $default != null:
return $default(_that.quad,_that.triple,_that.double);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RoomPrices implements RoomPrices {
  const _RoomPrices({required this.quad, required this.triple, required this.double});
  factory _RoomPrices.fromJson(Map<String, dynamic> json) => _$RoomPricesFromJson(json);

@override final  int quad;
@override final  int triple;
@override final  int double;

/// Create a copy of RoomPrices
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoomPricesCopyWith<_RoomPrices> get copyWith => __$RoomPricesCopyWithImpl<_RoomPrices>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoomPricesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoomPrices&&(identical(other.quad, quad) || other.quad == quad)&&(identical(other.triple, triple) || other.triple == triple)&&(identical(other.double, double) || other.double == double));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,quad,triple,double);

@override
String toString() {
  return 'RoomPrices(quad: $quad, triple: $triple, double: $double)';
}


}

/// @nodoc
abstract mixin class _$RoomPricesCopyWith<$Res> implements $RoomPricesCopyWith<$Res> {
  factory _$RoomPricesCopyWith(_RoomPrices value, $Res Function(_RoomPrices) _then) = __$RoomPricesCopyWithImpl;
@override @useResult
$Res call({
 int quad, int triple, int double
});




}
/// @nodoc
class __$RoomPricesCopyWithImpl<$Res>
    implements _$RoomPricesCopyWith<$Res> {
  __$RoomPricesCopyWithImpl(this._self, this._then);

  final _RoomPrices _self;
  final $Res Function(_RoomPrices) _then;

/// Create a copy of RoomPrices
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quad = null,Object? triple = null,Object? double = null,}) {
  return _then(_RoomPrices(
quad: null == quad ? _self.quad : quad // ignore: cast_nullable_to_non_nullable
as int,triple: null == triple ? _self.triple : triple // ignore: cast_nullable_to_non_nullable
as int,double: null == double ? _self.double : double // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$Flight {

 FlightDirection get direction; String get airline; String get flightNumber;@TimestampConverter() DateTime get departAt;@TimestampConverter() DateTime get arriveAt; String get fromAirport; String get toAirport; String? get terminal;
/// Create a copy of Flight
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightCopyWith<Flight> get copyWith => _$FlightCopyWithImpl<Flight>(this as Flight, _$identity);

  /// Serializes this Flight to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Flight&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.departAt, departAt) || other.departAt == departAt)&&(identical(other.arriveAt, arriveAt) || other.arriveAt == arriveAt)&&(identical(other.fromAirport, fromAirport) || other.fromAirport == fromAirport)&&(identical(other.toAirport, toAirport) || other.toAirport == toAirport)&&(identical(other.terminal, terminal) || other.terminal == terminal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,direction,airline,flightNumber,departAt,arriveAt,fromAirport,toAirport,terminal);

@override
String toString() {
  return 'Flight(direction: $direction, airline: $airline, flightNumber: $flightNumber, departAt: $departAt, arriveAt: $arriveAt, fromAirport: $fromAirport, toAirport: $toAirport, terminal: $terminal)';
}


}

/// @nodoc
abstract mixin class $FlightCopyWith<$Res>  {
  factory $FlightCopyWith(Flight value, $Res Function(Flight) _then) = _$FlightCopyWithImpl;
@useResult
$Res call({
 FlightDirection direction, String airline, String flightNumber,@TimestampConverter() DateTime departAt,@TimestampConverter() DateTime arriveAt, String fromAirport, String toAirport, String? terminal
});




}
/// @nodoc
class _$FlightCopyWithImpl<$Res>
    implements $FlightCopyWith<$Res> {
  _$FlightCopyWithImpl(this._self, this._then);

  final Flight _self;
  final $Res Function(Flight) _then;

/// Create a copy of Flight
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? direction = null,Object? airline = null,Object? flightNumber = null,Object? departAt = null,Object? arriveAt = null,Object? fromAirport = null,Object? toAirport = null,Object? terminal = freezed,}) {
  return _then(_self.copyWith(
direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as FlightDirection,airline: null == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as String,departAt: null == departAt ? _self.departAt : departAt // ignore: cast_nullable_to_non_nullable
as DateTime,arriveAt: null == arriveAt ? _self.arriveAt : arriveAt // ignore: cast_nullable_to_non_nullable
as DateTime,fromAirport: null == fromAirport ? _self.fromAirport : fromAirport // ignore: cast_nullable_to_non_nullable
as String,toAirport: null == toAirport ? _self.toAirport : toAirport // ignore: cast_nullable_to_non_nullable
as String,terminal: freezed == terminal ? _self.terminal : terminal // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Flight].
extension FlightPatterns on Flight {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Flight value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Flight() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Flight value)  $default,){
final _that = this;
switch (_that) {
case _Flight():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Flight value)?  $default,){
final _that = this;
switch (_that) {
case _Flight() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FlightDirection direction,  String airline,  String flightNumber, @TimestampConverter()  DateTime departAt, @TimestampConverter()  DateTime arriveAt,  String fromAirport,  String toAirport,  String? terminal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Flight() when $default != null:
return $default(_that.direction,_that.airline,_that.flightNumber,_that.departAt,_that.arriveAt,_that.fromAirport,_that.toAirport,_that.terminal);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FlightDirection direction,  String airline,  String flightNumber, @TimestampConverter()  DateTime departAt, @TimestampConverter()  DateTime arriveAt,  String fromAirport,  String toAirport,  String? terminal)  $default,) {final _that = this;
switch (_that) {
case _Flight():
return $default(_that.direction,_that.airline,_that.flightNumber,_that.departAt,_that.arriveAt,_that.fromAirport,_that.toAirport,_that.terminal);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FlightDirection direction,  String airline,  String flightNumber, @TimestampConverter()  DateTime departAt, @TimestampConverter()  DateTime arriveAt,  String fromAirport,  String toAirport,  String? terminal)?  $default,) {final _that = this;
switch (_that) {
case _Flight() when $default != null:
return $default(_that.direction,_that.airline,_that.flightNumber,_that.departAt,_that.arriveAt,_that.fromAirport,_that.toAirport,_that.terminal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Flight implements Flight {
  const _Flight({required this.direction, required this.airline, required this.flightNumber, @TimestampConverter() required this.departAt, @TimestampConverter() required this.arriveAt, required this.fromAirport, required this.toAirport, this.terminal});
  factory _Flight.fromJson(Map<String, dynamic> json) => _$FlightFromJson(json);

@override final  FlightDirection direction;
@override final  String airline;
@override final  String flightNumber;
@override@TimestampConverter() final  DateTime departAt;
@override@TimestampConverter() final  DateTime arriveAt;
@override final  String fromAirport;
@override final  String toAirport;
@override final  String? terminal;

/// Create a copy of Flight
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightCopyWith<_Flight> get copyWith => __$FlightCopyWithImpl<_Flight>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlightToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Flight&&(identical(other.direction, direction) || other.direction == direction)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.departAt, departAt) || other.departAt == departAt)&&(identical(other.arriveAt, arriveAt) || other.arriveAt == arriveAt)&&(identical(other.fromAirport, fromAirport) || other.fromAirport == fromAirport)&&(identical(other.toAirport, toAirport) || other.toAirport == toAirport)&&(identical(other.terminal, terminal) || other.terminal == terminal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,direction,airline,flightNumber,departAt,arriveAt,fromAirport,toAirport,terminal);

@override
String toString() {
  return 'Flight(direction: $direction, airline: $airline, flightNumber: $flightNumber, departAt: $departAt, arriveAt: $arriveAt, fromAirport: $fromAirport, toAirport: $toAirport, terminal: $terminal)';
}


}

/// @nodoc
abstract mixin class _$FlightCopyWith<$Res> implements $FlightCopyWith<$Res> {
  factory _$FlightCopyWith(_Flight value, $Res Function(_Flight) _then) = __$FlightCopyWithImpl;
@override @useResult
$Res call({
 FlightDirection direction, String airline, String flightNumber,@TimestampConverter() DateTime departAt,@TimestampConverter() DateTime arriveAt, String fromAirport, String toAirport, String? terminal
});




}
/// @nodoc
class __$FlightCopyWithImpl<$Res>
    implements _$FlightCopyWith<$Res> {
  __$FlightCopyWithImpl(this._self, this._then);

  final _Flight _self;
  final $Res Function(_Flight) _then;

/// Create a copy of Flight
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? direction = null,Object? airline = null,Object? flightNumber = null,Object? departAt = null,Object? arriveAt = null,Object? fromAirport = null,Object? toAirport = null,Object? terminal = freezed,}) {
  return _then(_Flight(
direction: null == direction ? _self.direction : direction // ignore: cast_nullable_to_non_nullable
as FlightDirection,airline: null == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as String,departAt: null == departAt ? _self.departAt : departAt // ignore: cast_nullable_to_non_nullable
as DateTime,arriveAt: null == arriveAt ? _self.arriveAt : arriveAt // ignore: cast_nullable_to_non_nullable
as DateTime,fromAirport: null == fromAirport ? _self.fromAirport : fromAirport // ignore: cast_nullable_to_non_nullable
as String,toAirport: null == toAirport ? _self.toAirport : toAirport // ignore: cast_nullable_to_non_nullable
as String,terminal: freezed == terminal ? _self.terminal : terminal // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Hotel {

 HolyCity get city; String get name; String get addressAr; double get lat; double get lng;@TimestampConverter() DateTime get checkIn;@TimestampConverter() DateTime get checkOut; String? get mapsUrl;
/// Create a copy of Hotel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HotelCopyWith<Hotel> get copyWith => _$HotelCopyWithImpl<Hotel>(this as Hotel, _$identity);

  /// Serializes this Hotel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Hotel&&(identical(other.city, city) || other.city == city)&&(identical(other.name, name) || other.name == name)&&(identical(other.addressAr, addressAr) || other.addressAr == addressAr)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.checkIn, checkIn) || other.checkIn == checkIn)&&(identical(other.checkOut, checkOut) || other.checkOut == checkOut)&&(identical(other.mapsUrl, mapsUrl) || other.mapsUrl == mapsUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,city,name,addressAr,lat,lng,checkIn,checkOut,mapsUrl);

@override
String toString() {
  return 'Hotel(city: $city, name: $name, addressAr: $addressAr, lat: $lat, lng: $lng, checkIn: $checkIn, checkOut: $checkOut, mapsUrl: $mapsUrl)';
}


}

/// @nodoc
abstract mixin class $HotelCopyWith<$Res>  {
  factory $HotelCopyWith(Hotel value, $Res Function(Hotel) _then) = _$HotelCopyWithImpl;
@useResult
$Res call({
 HolyCity city, String name, String addressAr, double lat, double lng,@TimestampConverter() DateTime checkIn,@TimestampConverter() DateTime checkOut, String? mapsUrl
});




}
/// @nodoc
class _$HotelCopyWithImpl<$Res>
    implements $HotelCopyWith<$Res> {
  _$HotelCopyWithImpl(this._self, this._then);

  final Hotel _self;
  final $Res Function(Hotel) _then;

/// Create a copy of Hotel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? city = null,Object? name = null,Object? addressAr = null,Object? lat = null,Object? lng = null,Object? checkIn = null,Object? checkOut = null,Object? mapsUrl = freezed,}) {
  return _then(_self.copyWith(
city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as HolyCity,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,addressAr: null == addressAr ? _self.addressAr : addressAr // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,checkIn: null == checkIn ? _self.checkIn : checkIn // ignore: cast_nullable_to_non_nullable
as DateTime,checkOut: null == checkOut ? _self.checkOut : checkOut // ignore: cast_nullable_to_non_nullable
as DateTime,mapsUrl: freezed == mapsUrl ? _self.mapsUrl : mapsUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Hotel].
extension HotelPatterns on Hotel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Hotel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Hotel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Hotel value)  $default,){
final _that = this;
switch (_that) {
case _Hotel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Hotel value)?  $default,){
final _that = this;
switch (_that) {
case _Hotel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HolyCity city,  String name,  String addressAr,  double lat,  double lng, @TimestampConverter()  DateTime checkIn, @TimestampConverter()  DateTime checkOut,  String? mapsUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Hotel() when $default != null:
return $default(_that.city,_that.name,_that.addressAr,_that.lat,_that.lng,_that.checkIn,_that.checkOut,_that.mapsUrl);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HolyCity city,  String name,  String addressAr,  double lat,  double lng, @TimestampConverter()  DateTime checkIn, @TimestampConverter()  DateTime checkOut,  String? mapsUrl)  $default,) {final _that = this;
switch (_that) {
case _Hotel():
return $default(_that.city,_that.name,_that.addressAr,_that.lat,_that.lng,_that.checkIn,_that.checkOut,_that.mapsUrl);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HolyCity city,  String name,  String addressAr,  double lat,  double lng, @TimestampConverter()  DateTime checkIn, @TimestampConverter()  DateTime checkOut,  String? mapsUrl)?  $default,) {final _that = this;
switch (_that) {
case _Hotel() when $default != null:
return $default(_that.city,_that.name,_that.addressAr,_that.lat,_that.lng,_that.checkIn,_that.checkOut,_that.mapsUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Hotel implements Hotel {
  const _Hotel({required this.city, required this.name, required this.addressAr, required this.lat, required this.lng, @TimestampConverter() required this.checkIn, @TimestampConverter() required this.checkOut, this.mapsUrl});
  factory _Hotel.fromJson(Map<String, dynamic> json) => _$HotelFromJson(json);

@override final  HolyCity city;
@override final  String name;
@override final  String addressAr;
@override final  double lat;
@override final  double lng;
@override@TimestampConverter() final  DateTime checkIn;
@override@TimestampConverter() final  DateTime checkOut;
@override final  String? mapsUrl;

/// Create a copy of Hotel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HotelCopyWith<_Hotel> get copyWith => __$HotelCopyWithImpl<_Hotel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HotelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Hotel&&(identical(other.city, city) || other.city == city)&&(identical(other.name, name) || other.name == name)&&(identical(other.addressAr, addressAr) || other.addressAr == addressAr)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lng, lng) || other.lng == lng)&&(identical(other.checkIn, checkIn) || other.checkIn == checkIn)&&(identical(other.checkOut, checkOut) || other.checkOut == checkOut)&&(identical(other.mapsUrl, mapsUrl) || other.mapsUrl == mapsUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,city,name,addressAr,lat,lng,checkIn,checkOut,mapsUrl);

@override
String toString() {
  return 'Hotel(city: $city, name: $name, addressAr: $addressAr, lat: $lat, lng: $lng, checkIn: $checkIn, checkOut: $checkOut, mapsUrl: $mapsUrl)';
}


}

/// @nodoc
abstract mixin class _$HotelCopyWith<$Res> implements $HotelCopyWith<$Res> {
  factory _$HotelCopyWith(_Hotel value, $Res Function(_Hotel) _then) = __$HotelCopyWithImpl;
@override @useResult
$Res call({
 HolyCity city, String name, String addressAr, double lat, double lng,@TimestampConverter() DateTime checkIn,@TimestampConverter() DateTime checkOut, String? mapsUrl
});




}
/// @nodoc
class __$HotelCopyWithImpl<$Res>
    implements _$HotelCopyWith<$Res> {
  __$HotelCopyWithImpl(this._self, this._then);

  final _Hotel _self;
  final $Res Function(_Hotel) _then;

/// Create a copy of Hotel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? city = null,Object? name = null,Object? addressAr = null,Object? lat = null,Object? lng = null,Object? checkIn = null,Object? checkOut = null,Object? mapsUrl = freezed,}) {
  return _then(_Hotel(
city: null == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as HolyCity,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,addressAr: null == addressAr ? _self.addressAr : addressAr // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lng: null == lng ? _self.lng : lng // ignore: cast_nullable_to_non_nullable
as double,checkIn: null == checkIn ? _self.checkIn : checkIn // ignore: cast_nullable_to_non_nullable
as DateTime,checkOut: null == checkOut ? _self.checkOut : checkOut // ignore: cast_nullable_to_non_nullable
as DateTime,mapsUrl: freezed == mapsUrl ? _self.mapsUrl : mapsUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ProgramDay {

 int get day;@NullableTimestampConverter() DateTime? get date; String get title; String get details;
/// Create a copy of ProgramDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgramDayCopyWith<ProgramDay> get copyWith => _$ProgramDayCopyWithImpl<ProgramDay>(this as ProgramDay, _$identity);

  /// Serializes this ProgramDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgramDay&&(identical(other.day, day) || other.day == day)&&(identical(other.date, date) || other.date == date)&&(identical(other.title, title) || other.title == title)&&(identical(other.details, details) || other.details == details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,day,date,title,details);

@override
String toString() {
  return 'ProgramDay(day: $day, date: $date, title: $title, details: $details)';
}


}

/// @nodoc
abstract mixin class $ProgramDayCopyWith<$Res>  {
  factory $ProgramDayCopyWith(ProgramDay value, $Res Function(ProgramDay) _then) = _$ProgramDayCopyWithImpl;
@useResult
$Res call({
 int day,@NullableTimestampConverter() DateTime? date, String title, String details
});




}
/// @nodoc
class _$ProgramDayCopyWithImpl<$Res>
    implements $ProgramDayCopyWith<$Res> {
  _$ProgramDayCopyWithImpl(this._self, this._then);

  final ProgramDay _self;
  final $Res Function(ProgramDay) _then;

/// Create a copy of ProgramDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? date = freezed,Object? title = null,Object? details = null,}) {
  return _then(_self.copyWith(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgramDay].
extension ProgramDayPatterns on ProgramDay {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgramDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgramDay() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgramDay value)  $default,){
final _that = this;
switch (_that) {
case _ProgramDay():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgramDay value)?  $default,){
final _that = this;
switch (_that) {
case _ProgramDay() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int day, @NullableTimestampConverter()  DateTime? date,  String title,  String details)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgramDay() when $default != null:
return $default(_that.day,_that.date,_that.title,_that.details);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int day, @NullableTimestampConverter()  DateTime? date,  String title,  String details)  $default,) {final _that = this;
switch (_that) {
case _ProgramDay():
return $default(_that.day,_that.date,_that.title,_that.details);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int day, @NullableTimestampConverter()  DateTime? date,  String title,  String details)?  $default,) {final _that = this;
switch (_that) {
case _ProgramDay() when $default != null:
return $default(_that.day,_that.date,_that.title,_that.details);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProgramDay implements ProgramDay {
  const _ProgramDay({required this.day, @NullableTimestampConverter() this.date, required this.title, this.details = ''});
  factory _ProgramDay.fromJson(Map<String, dynamic> json) => _$ProgramDayFromJson(json);

@override final  int day;
@override@NullableTimestampConverter() final  DateTime? date;
@override final  String title;
@override@JsonKey() final  String details;

/// Create a copy of ProgramDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgramDayCopyWith<_ProgramDay> get copyWith => __$ProgramDayCopyWithImpl<_ProgramDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProgramDayToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgramDay&&(identical(other.day, day) || other.day == day)&&(identical(other.date, date) || other.date == date)&&(identical(other.title, title) || other.title == title)&&(identical(other.details, details) || other.details == details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,day,date,title,details);

@override
String toString() {
  return 'ProgramDay(day: $day, date: $date, title: $title, details: $details)';
}


}

/// @nodoc
abstract mixin class _$ProgramDayCopyWith<$Res> implements $ProgramDayCopyWith<$Res> {
  factory _$ProgramDayCopyWith(_ProgramDay value, $Res Function(_ProgramDay) _then) = __$ProgramDayCopyWithImpl;
@override @useResult
$Res call({
 int day,@NullableTimestampConverter() DateTime? date, String title, String details
});




}
/// @nodoc
class __$ProgramDayCopyWithImpl<$Res>
    implements _$ProgramDayCopyWith<$Res> {
  __$ProgramDayCopyWithImpl(this._self, this._then);

  final _ProgramDay _self;
  final $Res Function(_ProgramDay) _then;

/// Create a copy of ProgramDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? date = freezed,Object? title = null,Object? details = null,}) {
  return _then(_ProgramDay(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,details: null == details ? _self.details : details // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TripSupervisors {

 String get primary; String? get backup;
/// Create a copy of TripSupervisors
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripSupervisorsCopyWith<TripSupervisors> get copyWith => _$TripSupervisorsCopyWithImpl<TripSupervisors>(this as TripSupervisors, _$identity);

  /// Serializes this TripSupervisors to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripSupervisors&&(identical(other.primary, primary) || other.primary == primary)&&(identical(other.backup, backup) || other.backup == backup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,primary,backup);

@override
String toString() {
  return 'TripSupervisors(primary: $primary, backup: $backup)';
}


}

/// @nodoc
abstract mixin class $TripSupervisorsCopyWith<$Res>  {
  factory $TripSupervisorsCopyWith(TripSupervisors value, $Res Function(TripSupervisors) _then) = _$TripSupervisorsCopyWithImpl;
@useResult
$Res call({
 String primary, String? backup
});




}
/// @nodoc
class _$TripSupervisorsCopyWithImpl<$Res>
    implements $TripSupervisorsCopyWith<$Res> {
  _$TripSupervisorsCopyWithImpl(this._self, this._then);

  final TripSupervisors _self;
  final $Res Function(TripSupervisors) _then;

/// Create a copy of TripSupervisors
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? primary = null,Object? backup = freezed,}) {
  return _then(_self.copyWith(
primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as String,backup: freezed == backup ? _self.backup : backup // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TripSupervisors].
extension TripSupervisorsPatterns on TripSupervisors {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripSupervisors value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripSupervisors() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripSupervisors value)  $default,){
final _that = this;
switch (_that) {
case _TripSupervisors():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripSupervisors value)?  $default,){
final _that = this;
switch (_that) {
case _TripSupervisors() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String primary,  String? backup)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripSupervisors() when $default != null:
return $default(_that.primary,_that.backup);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String primary,  String? backup)  $default,) {final _that = this;
switch (_that) {
case _TripSupervisors():
return $default(_that.primary,_that.backup);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String primary,  String? backup)?  $default,) {final _that = this;
switch (_that) {
case _TripSupervisors() when $default != null:
return $default(_that.primary,_that.backup);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripSupervisors implements TripSupervisors {
  const _TripSupervisors({required this.primary, this.backup});
  factory _TripSupervisors.fromJson(Map<String, dynamic> json) => _$TripSupervisorsFromJson(json);

@override final  String primary;
@override final  String? backup;

/// Create a copy of TripSupervisors
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripSupervisorsCopyWith<_TripSupervisors> get copyWith => __$TripSupervisorsCopyWithImpl<_TripSupervisors>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripSupervisorsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripSupervisors&&(identical(other.primary, primary) || other.primary == primary)&&(identical(other.backup, backup) || other.backup == backup));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,primary,backup);

@override
String toString() {
  return 'TripSupervisors(primary: $primary, backup: $backup)';
}


}

/// @nodoc
abstract mixin class _$TripSupervisorsCopyWith<$Res> implements $TripSupervisorsCopyWith<$Res> {
  factory _$TripSupervisorsCopyWith(_TripSupervisors value, $Res Function(_TripSupervisors) _then) = __$TripSupervisorsCopyWithImpl;
@override @useResult
$Res call({
 String primary, String? backup
});




}
/// @nodoc
class __$TripSupervisorsCopyWithImpl<$Res>
    implements _$TripSupervisorsCopyWith<$Res> {
  __$TripSupervisorsCopyWithImpl(this._self, this._then);

  final _TripSupervisors _self;
  final $Res Function(_TripSupervisors) _then;

/// Create a copy of TripSupervisors
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? primary = null,Object? backup = freezed,}) {
  return _then(_TripSupervisors(
primary: null == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as String,backup: freezed == backup ? _self.backup : backup // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
