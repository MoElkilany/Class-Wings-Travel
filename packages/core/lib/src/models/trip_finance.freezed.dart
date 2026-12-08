// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_finance.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TripFinance {

@JsonKey(includeToJson: false) String get id; TripCosts get costs; FinanceSummary? get summary;@NullableTimestampConverter() DateTime? get createdAt; String? get createdBy;@NullableTimestampConverter() DateTime? get updatedAt; String? get updatedBy;
/// Create a copy of TripFinance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripFinanceCopyWith<TripFinance> get copyWith => _$TripFinanceCopyWithImpl<TripFinance>(this as TripFinance, _$identity);

  /// Serializes this TripFinance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripFinance&&(identical(other.id, id) || other.id == id)&&(identical(other.costs, costs) || other.costs == costs)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,costs,summary,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'TripFinance(id: $id, costs: $costs, summary: $summary, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class $TripFinanceCopyWith<$Res>  {
  factory $TripFinanceCopyWith(TripFinance value, $Res Function(TripFinance) _then) = _$TripFinanceCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, TripCosts costs, FinanceSummary? summary,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});


$TripCostsCopyWith<$Res> get costs;$FinanceSummaryCopyWith<$Res>? get summary;

}
/// @nodoc
class _$TripFinanceCopyWithImpl<$Res>
    implements $TripFinanceCopyWith<$Res> {
  _$TripFinanceCopyWithImpl(this._self, this._then);

  final TripFinance _self;
  final $Res Function(TripFinance) _then;

/// Create a copy of TripFinance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? costs = null,Object? summary = freezed,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,costs: null == costs ? _self.costs : costs // ignore: cast_nullable_to_non_nullable
as TripCosts,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as FinanceSummary?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of TripFinance
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripCostsCopyWith<$Res> get costs {
  
  return $TripCostsCopyWith<$Res>(_self.costs, (value) {
    return _then(_self.copyWith(costs: value));
  });
}/// Create a copy of TripFinance
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinanceSummaryCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $FinanceSummaryCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [TripFinance].
extension TripFinancePatterns on TripFinance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripFinance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripFinance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripFinance value)  $default,){
final _that = this;
switch (_that) {
case _TripFinance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripFinance value)?  $default,){
final _that = this;
switch (_that) {
case _TripFinance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  TripCosts costs,  FinanceSummary? summary, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripFinance() when $default != null:
return $default(_that.id,_that.costs,_that.summary,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  TripCosts costs,  FinanceSummary? summary, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)  $default,) {final _that = this;
switch (_that) {
case _TripFinance():
return $default(_that.id,_that.costs,_that.summary,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  TripCosts costs,  FinanceSummary? summary, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,) {final _that = this;
switch (_that) {
case _TripFinance() when $default != null:
return $default(_that.id,_that.costs,_that.summary,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripFinance implements TripFinance {
  const _TripFinance({@JsonKey(includeToJson: false) this.id = '', required this.costs, this.summary, @NullableTimestampConverter() this.createdAt, this.createdBy, @NullableTimestampConverter() this.updatedAt, this.updatedBy});
  factory _TripFinance.fromJson(Map<String, dynamic> json) => _$TripFinanceFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  TripCosts costs;
@override final  FinanceSummary? summary;
@override@NullableTimestampConverter() final  DateTime? createdAt;
@override final  String? createdBy;
@override@NullableTimestampConverter() final  DateTime? updatedAt;
@override final  String? updatedBy;

/// Create a copy of TripFinance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripFinanceCopyWith<_TripFinance> get copyWith => __$TripFinanceCopyWithImpl<_TripFinance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripFinanceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripFinance&&(identical(other.id, id) || other.id == id)&&(identical(other.costs, costs) || other.costs == costs)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,costs,summary,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'TripFinance(id: $id, costs: $costs, summary: $summary, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class _$TripFinanceCopyWith<$Res> implements $TripFinanceCopyWith<$Res> {
  factory _$TripFinanceCopyWith(_TripFinance value, $Res Function(_TripFinance) _then) = __$TripFinanceCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, TripCosts costs, FinanceSummary? summary,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});


@override $TripCostsCopyWith<$Res> get costs;@override $FinanceSummaryCopyWith<$Res>? get summary;

}
/// @nodoc
class __$TripFinanceCopyWithImpl<$Res>
    implements _$TripFinanceCopyWith<$Res> {
  __$TripFinanceCopyWithImpl(this._self, this._then);

  final _TripFinance _self;
  final $Res Function(_TripFinance) _then;

/// Create a copy of TripFinance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? costs = null,Object? summary = freezed,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_TripFinance(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,costs: null == costs ? _self.costs : costs // ignore: cast_nullable_to_non_nullable
as TripCosts,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as FinanceSummary?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of TripFinance
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TripCostsCopyWith<$Res> get costs {
  
  return $TripCostsCopyWith<$Res>(_self.costs, (value) {
    return _then(_self.copyWith(costs: value));
  });
}/// Create a copy of TripFinance
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinanceSummaryCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $FinanceSummaryCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// @nodoc
mixin _$TripCosts {

 int get flightPerPerson; HotelCosts get hotelPerPerson; int get visaPerPerson; int get transportTotal; int get mealsPerPerson; int get supervisorTotal; List<OtherCost> get other;
/// Create a copy of TripCosts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripCostsCopyWith<TripCosts> get copyWith => _$TripCostsCopyWithImpl<TripCosts>(this as TripCosts, _$identity);

  /// Serializes this TripCosts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripCosts&&(identical(other.flightPerPerson, flightPerPerson) || other.flightPerPerson == flightPerPerson)&&(identical(other.hotelPerPerson, hotelPerPerson) || other.hotelPerPerson == hotelPerPerson)&&(identical(other.visaPerPerson, visaPerPerson) || other.visaPerPerson == visaPerPerson)&&(identical(other.transportTotal, transportTotal) || other.transportTotal == transportTotal)&&(identical(other.mealsPerPerson, mealsPerPerson) || other.mealsPerPerson == mealsPerPerson)&&(identical(other.supervisorTotal, supervisorTotal) || other.supervisorTotal == supervisorTotal)&&const DeepCollectionEquality().equals(other.other, this.other));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,flightPerPerson,hotelPerPerson,visaPerPerson,transportTotal,mealsPerPerson,supervisorTotal,const DeepCollectionEquality().hash(other));

@override
String toString() {
  return 'TripCosts(flightPerPerson: $flightPerPerson, hotelPerPerson: $hotelPerPerson, visaPerPerson: $visaPerPerson, transportTotal: $transportTotal, mealsPerPerson: $mealsPerPerson, supervisorTotal: $supervisorTotal, other: $other)';
}


}

/// @nodoc
abstract mixin class $TripCostsCopyWith<$Res>  {
  factory $TripCostsCopyWith(TripCosts value, $Res Function(TripCosts) _then) = _$TripCostsCopyWithImpl;
@useResult
$Res call({
 int flightPerPerson, HotelCosts hotelPerPerson, int visaPerPerson, int transportTotal, int mealsPerPerson, int supervisorTotal, List<OtherCost> other
});


$HotelCostsCopyWith<$Res> get hotelPerPerson;

}
/// @nodoc
class _$TripCostsCopyWithImpl<$Res>
    implements $TripCostsCopyWith<$Res> {
  _$TripCostsCopyWithImpl(this._self, this._then);

  final TripCosts _self;
  final $Res Function(TripCosts) _then;

/// Create a copy of TripCosts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flightPerPerson = null,Object? hotelPerPerson = null,Object? visaPerPerson = null,Object? transportTotal = null,Object? mealsPerPerson = null,Object? supervisorTotal = null,Object? other = null,}) {
  return _then(_self.copyWith(
flightPerPerson: null == flightPerPerson ? _self.flightPerPerson : flightPerPerson // ignore: cast_nullable_to_non_nullable
as int,hotelPerPerson: null == hotelPerPerson ? _self.hotelPerPerson : hotelPerPerson // ignore: cast_nullable_to_non_nullable
as HotelCosts,visaPerPerson: null == visaPerPerson ? _self.visaPerPerson : visaPerPerson // ignore: cast_nullable_to_non_nullable
as int,transportTotal: null == transportTotal ? _self.transportTotal : transportTotal // ignore: cast_nullable_to_non_nullable
as int,mealsPerPerson: null == mealsPerPerson ? _self.mealsPerPerson : mealsPerPerson // ignore: cast_nullable_to_non_nullable
as int,supervisorTotal: null == supervisorTotal ? _self.supervisorTotal : supervisorTotal // ignore: cast_nullable_to_non_nullable
as int,other: null == other ? _self.other : other // ignore: cast_nullable_to_non_nullable
as List<OtherCost>,
  ));
}
/// Create a copy of TripCosts
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HotelCostsCopyWith<$Res> get hotelPerPerson {
  
  return $HotelCostsCopyWith<$Res>(_self.hotelPerPerson, (value) {
    return _then(_self.copyWith(hotelPerPerson: value));
  });
}
}


/// Adds pattern-matching-related methods to [TripCosts].
extension TripCostsPatterns on TripCosts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripCosts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripCosts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripCosts value)  $default,){
final _that = this;
switch (_that) {
case _TripCosts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripCosts value)?  $default,){
final _that = this;
switch (_that) {
case _TripCosts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int flightPerPerson,  HotelCosts hotelPerPerson,  int visaPerPerson,  int transportTotal,  int mealsPerPerson,  int supervisorTotal,  List<OtherCost> other)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripCosts() when $default != null:
return $default(_that.flightPerPerson,_that.hotelPerPerson,_that.visaPerPerson,_that.transportTotal,_that.mealsPerPerson,_that.supervisorTotal,_that.other);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int flightPerPerson,  HotelCosts hotelPerPerson,  int visaPerPerson,  int transportTotal,  int mealsPerPerson,  int supervisorTotal,  List<OtherCost> other)  $default,) {final _that = this;
switch (_that) {
case _TripCosts():
return $default(_that.flightPerPerson,_that.hotelPerPerson,_that.visaPerPerson,_that.transportTotal,_that.mealsPerPerson,_that.supervisorTotal,_that.other);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int flightPerPerson,  HotelCosts hotelPerPerson,  int visaPerPerson,  int transportTotal,  int mealsPerPerson,  int supervisorTotal,  List<OtherCost> other)?  $default,) {final _that = this;
switch (_that) {
case _TripCosts() when $default != null:
return $default(_that.flightPerPerson,_that.hotelPerPerson,_that.visaPerPerson,_that.transportTotal,_that.mealsPerPerson,_that.supervisorTotal,_that.other);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripCosts implements TripCosts {
  const _TripCosts({this.flightPerPerson = 0, this.hotelPerPerson = const HotelCosts(), this.visaPerPerson = 0, this.transportTotal = 0, this.mealsPerPerson = 0, this.supervisorTotal = 0, final  List<OtherCost> other = const <OtherCost>[]}): _other = other;
  factory _TripCosts.fromJson(Map<String, dynamic> json) => _$TripCostsFromJson(json);

@override@JsonKey() final  int flightPerPerson;
@override@JsonKey() final  HotelCosts hotelPerPerson;
@override@JsonKey() final  int visaPerPerson;
@override@JsonKey() final  int transportTotal;
@override@JsonKey() final  int mealsPerPerson;
@override@JsonKey() final  int supervisorTotal;
 final  List<OtherCost> _other;
@override@JsonKey() List<OtherCost> get other {
  if (_other is EqualUnmodifiableListView) return _other;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_other);
}


/// Create a copy of TripCosts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripCostsCopyWith<_TripCosts> get copyWith => __$TripCostsCopyWithImpl<_TripCosts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripCostsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripCosts&&(identical(other.flightPerPerson, flightPerPerson) || other.flightPerPerson == flightPerPerson)&&(identical(other.hotelPerPerson, hotelPerPerson) || other.hotelPerPerson == hotelPerPerson)&&(identical(other.visaPerPerson, visaPerPerson) || other.visaPerPerson == visaPerPerson)&&(identical(other.transportTotal, transportTotal) || other.transportTotal == transportTotal)&&(identical(other.mealsPerPerson, mealsPerPerson) || other.mealsPerPerson == mealsPerPerson)&&(identical(other.supervisorTotal, supervisorTotal) || other.supervisorTotal == supervisorTotal)&&const DeepCollectionEquality().equals(other._other, this._other));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,flightPerPerson,hotelPerPerson,visaPerPerson,transportTotal,mealsPerPerson,supervisorTotal,const DeepCollectionEquality().hash(_other));

@override
String toString() {
  return 'TripCosts(flightPerPerson: $flightPerPerson, hotelPerPerson: $hotelPerPerson, visaPerPerson: $visaPerPerson, transportTotal: $transportTotal, mealsPerPerson: $mealsPerPerson, supervisorTotal: $supervisorTotal, other: $other)';
}


}

/// @nodoc
abstract mixin class _$TripCostsCopyWith<$Res> implements $TripCostsCopyWith<$Res> {
  factory _$TripCostsCopyWith(_TripCosts value, $Res Function(_TripCosts) _then) = __$TripCostsCopyWithImpl;
@override @useResult
$Res call({
 int flightPerPerson, HotelCosts hotelPerPerson, int visaPerPerson, int transportTotal, int mealsPerPerson, int supervisorTotal, List<OtherCost> other
});


@override $HotelCostsCopyWith<$Res> get hotelPerPerson;

}
/// @nodoc
class __$TripCostsCopyWithImpl<$Res>
    implements _$TripCostsCopyWith<$Res> {
  __$TripCostsCopyWithImpl(this._self, this._then);

  final _TripCosts _self;
  final $Res Function(_TripCosts) _then;

/// Create a copy of TripCosts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flightPerPerson = null,Object? hotelPerPerson = null,Object? visaPerPerson = null,Object? transportTotal = null,Object? mealsPerPerson = null,Object? supervisorTotal = null,Object? other = null,}) {
  return _then(_TripCosts(
flightPerPerson: null == flightPerPerson ? _self.flightPerPerson : flightPerPerson // ignore: cast_nullable_to_non_nullable
as int,hotelPerPerson: null == hotelPerPerson ? _self.hotelPerPerson : hotelPerPerson // ignore: cast_nullable_to_non_nullable
as HotelCosts,visaPerPerson: null == visaPerPerson ? _self.visaPerPerson : visaPerPerson // ignore: cast_nullable_to_non_nullable
as int,transportTotal: null == transportTotal ? _self.transportTotal : transportTotal // ignore: cast_nullable_to_non_nullable
as int,mealsPerPerson: null == mealsPerPerson ? _self.mealsPerPerson : mealsPerPerson // ignore: cast_nullable_to_non_nullable
as int,supervisorTotal: null == supervisorTotal ? _self.supervisorTotal : supervisorTotal // ignore: cast_nullable_to_non_nullable
as int,other: null == other ? _self._other : other // ignore: cast_nullable_to_non_nullable
as List<OtherCost>,
  ));
}

/// Create a copy of TripCosts
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HotelCostsCopyWith<$Res> get hotelPerPerson {
  
  return $HotelCostsCopyWith<$Res>(_self.hotelPerPerson, (value) {
    return _then(_self.copyWith(hotelPerPerson: value));
  });
}
}


/// @nodoc
mixin _$HotelCosts {

 int get quad; int get triple; int get double;
/// Create a copy of HotelCosts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HotelCostsCopyWith<HotelCosts> get copyWith => _$HotelCostsCopyWithImpl<HotelCosts>(this as HotelCosts, _$identity);

  /// Serializes this HotelCosts to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HotelCosts&&(identical(other.quad, quad) || other.quad == quad)&&(identical(other.triple, triple) || other.triple == triple)&&(identical(other.double, double) || other.double == double));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,quad,triple,double);

@override
String toString() {
  return 'HotelCosts(quad: $quad, triple: $triple, double: $double)';
}


}

/// @nodoc
abstract mixin class $HotelCostsCopyWith<$Res>  {
  factory $HotelCostsCopyWith(HotelCosts value, $Res Function(HotelCosts) _then) = _$HotelCostsCopyWithImpl;
@useResult
$Res call({
 int quad, int triple, int double
});




}
/// @nodoc
class _$HotelCostsCopyWithImpl<$Res>
    implements $HotelCostsCopyWith<$Res> {
  _$HotelCostsCopyWithImpl(this._self, this._then);

  final HotelCosts _self;
  final $Res Function(HotelCosts) _then;

/// Create a copy of HotelCosts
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


/// Adds pattern-matching-related methods to [HotelCosts].
extension HotelCostsPatterns on HotelCosts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HotelCosts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HotelCosts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HotelCosts value)  $default,){
final _that = this;
switch (_that) {
case _HotelCosts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HotelCosts value)?  $default,){
final _that = this;
switch (_that) {
case _HotelCosts() when $default != null:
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
case _HotelCosts() when $default != null:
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
case _HotelCosts():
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
case _HotelCosts() when $default != null:
return $default(_that.quad,_that.triple,_that.double);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _HotelCosts implements HotelCosts {
  const _HotelCosts({this.quad = 0, this.triple = 0, this.double = 0});
  factory _HotelCosts.fromJson(Map<String, dynamic> json) => _$HotelCostsFromJson(json);

@override@JsonKey() final  int quad;
@override@JsonKey() final  int triple;
@override@JsonKey() final  int double;

/// Create a copy of HotelCosts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HotelCostsCopyWith<_HotelCosts> get copyWith => __$HotelCostsCopyWithImpl<_HotelCosts>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HotelCostsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HotelCosts&&(identical(other.quad, quad) || other.quad == quad)&&(identical(other.triple, triple) || other.triple == triple)&&(identical(other.double, double) || other.double == double));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,quad,triple,double);

@override
String toString() {
  return 'HotelCosts(quad: $quad, triple: $triple, double: $double)';
}


}

/// @nodoc
abstract mixin class _$HotelCostsCopyWith<$Res> implements $HotelCostsCopyWith<$Res> {
  factory _$HotelCostsCopyWith(_HotelCosts value, $Res Function(_HotelCosts) _then) = __$HotelCostsCopyWithImpl;
@override @useResult
$Res call({
 int quad, int triple, int double
});




}
/// @nodoc
class __$HotelCostsCopyWithImpl<$Res>
    implements _$HotelCostsCopyWith<$Res> {
  __$HotelCostsCopyWithImpl(this._self, this._then);

  final _HotelCosts _self;
  final $Res Function(_HotelCosts) _then;

/// Create a copy of HotelCosts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? quad = null,Object? triple = null,Object? double = null,}) {
  return _then(_HotelCosts(
quad: null == quad ? _self.quad : quad // ignore: cast_nullable_to_non_nullable
as int,triple: null == triple ? _self.triple : triple // ignore: cast_nullable_to_non_nullable
as int,double: null == double ? _self.double : double // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$OtherCost {

 String get label; int get amount;
/// Create a copy of OtherCost
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OtherCostCopyWith<OtherCost> get copyWith => _$OtherCostCopyWithImpl<OtherCost>(this as OtherCost, _$identity);

  /// Serializes this OtherCost to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OtherCost&&(identical(other.label, label) || other.label == label)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,amount);

@override
String toString() {
  return 'OtherCost(label: $label, amount: $amount)';
}


}

/// @nodoc
abstract mixin class $OtherCostCopyWith<$Res>  {
  factory $OtherCostCopyWith(OtherCost value, $Res Function(OtherCost) _then) = _$OtherCostCopyWithImpl;
@useResult
$Res call({
 String label, int amount
});




}
/// @nodoc
class _$OtherCostCopyWithImpl<$Res>
    implements $OtherCostCopyWith<$Res> {
  _$OtherCostCopyWithImpl(this._self, this._then);

  final OtherCost _self;
  final $Res Function(OtherCost) _then;

/// Create a copy of OtherCost
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? amount = null,}) {
  return _then(_self.copyWith(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [OtherCost].
extension OtherCostPatterns on OtherCost {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OtherCost value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OtherCost() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OtherCost value)  $default,){
final _that = this;
switch (_that) {
case _OtherCost():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OtherCost value)?  $default,){
final _that = this;
switch (_that) {
case _OtherCost() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  int amount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OtherCost() when $default != null:
return $default(_that.label,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  int amount)  $default,) {final _that = this;
switch (_that) {
case _OtherCost():
return $default(_that.label,_that.amount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  int amount)?  $default,) {final _that = this;
switch (_that) {
case _OtherCost() when $default != null:
return $default(_that.label,_that.amount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _OtherCost implements OtherCost {
  const _OtherCost({required this.label, required this.amount});
  factory _OtherCost.fromJson(Map<String, dynamic> json) => _$OtherCostFromJson(json);

@override final  String label;
@override final  int amount;

/// Create a copy of OtherCost
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OtherCostCopyWith<_OtherCost> get copyWith => __$OtherCostCopyWithImpl<_OtherCost>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OtherCostToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OtherCost&&(identical(other.label, label) || other.label == label)&&(identical(other.amount, amount) || other.amount == amount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,label,amount);

@override
String toString() {
  return 'OtherCost(label: $label, amount: $amount)';
}


}

/// @nodoc
abstract mixin class _$OtherCostCopyWith<$Res> implements $OtherCostCopyWith<$Res> {
  factory _$OtherCostCopyWith(_OtherCost value, $Res Function(_OtherCost) _then) = __$OtherCostCopyWithImpl;
@override @useResult
$Res call({
 String label, int amount
});




}
/// @nodoc
class __$OtherCostCopyWithImpl<$Res>
    implements _$OtherCostCopyWith<$Res> {
  __$OtherCostCopyWithImpl(this._self, this._then);

  final _OtherCost _self;
  final $Res Function(_OtherCost) _then;

/// Create a copy of OtherCost
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? amount = null,}) {
  return _then(_OtherCost(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FinanceSummary {

 int get revenue; int get totalCost; int get profit; int get profitPerPerson;@TimestampConverter() DateTime get computedAt;
/// Create a copy of FinanceSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinanceSummaryCopyWith<FinanceSummary> get copyWith => _$FinanceSummaryCopyWithImpl<FinanceSummary>(this as FinanceSummary, _$identity);

  /// Serializes this FinanceSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinanceSummary&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.totalCost, totalCost) || other.totalCost == totalCost)&&(identical(other.profit, profit) || other.profit == profit)&&(identical(other.profitPerPerson, profitPerPerson) || other.profitPerPerson == profitPerPerson)&&(identical(other.computedAt, computedAt) || other.computedAt == computedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,revenue,totalCost,profit,profitPerPerson,computedAt);

@override
String toString() {
  return 'FinanceSummary(revenue: $revenue, totalCost: $totalCost, profit: $profit, profitPerPerson: $profitPerPerson, computedAt: $computedAt)';
}


}

/// @nodoc
abstract mixin class $FinanceSummaryCopyWith<$Res>  {
  factory $FinanceSummaryCopyWith(FinanceSummary value, $Res Function(FinanceSummary) _then) = _$FinanceSummaryCopyWithImpl;
@useResult
$Res call({
 int revenue, int totalCost, int profit, int profitPerPerson,@TimestampConverter() DateTime computedAt
});




}
/// @nodoc
class _$FinanceSummaryCopyWithImpl<$Res>
    implements $FinanceSummaryCopyWith<$Res> {
  _$FinanceSummaryCopyWithImpl(this._self, this._then);

  final FinanceSummary _self;
  final $Res Function(FinanceSummary) _then;

/// Create a copy of FinanceSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? revenue = null,Object? totalCost = null,Object? profit = null,Object? profitPerPerson = null,Object? computedAt = null,}) {
  return _then(_self.copyWith(
revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as int,totalCost: null == totalCost ? _self.totalCost : totalCost // ignore: cast_nullable_to_non_nullable
as int,profit: null == profit ? _self.profit : profit // ignore: cast_nullable_to_non_nullable
as int,profitPerPerson: null == profitPerPerson ? _self.profitPerPerson : profitPerPerson // ignore: cast_nullable_to_non_nullable
as int,computedAt: null == computedAt ? _self.computedAt : computedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [FinanceSummary].
extension FinanceSummaryPatterns on FinanceSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinanceSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinanceSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinanceSummary value)  $default,){
final _that = this;
switch (_that) {
case _FinanceSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinanceSummary value)?  $default,){
final _that = this;
switch (_that) {
case _FinanceSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int revenue,  int totalCost,  int profit,  int profitPerPerson, @TimestampConverter()  DateTime computedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinanceSummary() when $default != null:
return $default(_that.revenue,_that.totalCost,_that.profit,_that.profitPerPerson,_that.computedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int revenue,  int totalCost,  int profit,  int profitPerPerson, @TimestampConverter()  DateTime computedAt)  $default,) {final _that = this;
switch (_that) {
case _FinanceSummary():
return $default(_that.revenue,_that.totalCost,_that.profit,_that.profitPerPerson,_that.computedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int revenue,  int totalCost,  int profit,  int profitPerPerson, @TimestampConverter()  DateTime computedAt)?  $default,) {final _that = this;
switch (_that) {
case _FinanceSummary() when $default != null:
return $default(_that.revenue,_that.totalCost,_that.profit,_that.profitPerPerson,_that.computedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FinanceSummary implements FinanceSummary {
  const _FinanceSummary({required this.revenue, required this.totalCost, required this.profit, required this.profitPerPerson, @TimestampConverter() required this.computedAt});
  factory _FinanceSummary.fromJson(Map<String, dynamic> json) => _$FinanceSummaryFromJson(json);

@override final  int revenue;
@override final  int totalCost;
@override final  int profit;
@override final  int profitPerPerson;
@override@TimestampConverter() final  DateTime computedAt;

/// Create a copy of FinanceSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinanceSummaryCopyWith<_FinanceSummary> get copyWith => __$FinanceSummaryCopyWithImpl<_FinanceSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FinanceSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinanceSummary&&(identical(other.revenue, revenue) || other.revenue == revenue)&&(identical(other.totalCost, totalCost) || other.totalCost == totalCost)&&(identical(other.profit, profit) || other.profit == profit)&&(identical(other.profitPerPerson, profitPerPerson) || other.profitPerPerson == profitPerPerson)&&(identical(other.computedAt, computedAt) || other.computedAt == computedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,revenue,totalCost,profit,profitPerPerson,computedAt);

@override
String toString() {
  return 'FinanceSummary(revenue: $revenue, totalCost: $totalCost, profit: $profit, profitPerPerson: $profitPerPerson, computedAt: $computedAt)';
}


}

/// @nodoc
abstract mixin class _$FinanceSummaryCopyWith<$Res> implements $FinanceSummaryCopyWith<$Res> {
  factory _$FinanceSummaryCopyWith(_FinanceSummary value, $Res Function(_FinanceSummary) _then) = __$FinanceSummaryCopyWithImpl;
@override @useResult
$Res call({
 int revenue, int totalCost, int profit, int profitPerPerson,@TimestampConverter() DateTime computedAt
});




}
/// @nodoc
class __$FinanceSummaryCopyWithImpl<$Res>
    implements _$FinanceSummaryCopyWith<$Res> {
  __$FinanceSummaryCopyWithImpl(this._self, this._then);

  final _FinanceSummary _self;
  final $Res Function(_FinanceSummary) _then;

/// Create a copy of FinanceSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? revenue = null,Object? totalCost = null,Object? profit = null,Object? profitPerPerson = null,Object? computedAt = null,}) {
  return _then(_FinanceSummary(
revenue: null == revenue ? _self.revenue : revenue // ignore: cast_nullable_to_non_nullable
as int,totalCost: null == totalCost ? _self.totalCost : totalCost // ignore: cast_nullable_to_non_nullable
as int,profit: null == profit ? _self.profit : profit // ignore: cast_nullable_to_non_nullable
as int,profitPerPerson: null == profitPerPerson ? _self.profitPerPerson : profitPerPerson // ignore: cast_nullable_to_non_nullable
as int,computedAt: null == computedAt ? _self.computedAt : computedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
