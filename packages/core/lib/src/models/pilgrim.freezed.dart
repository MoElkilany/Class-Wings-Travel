// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pilgrim.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Pilgrim {

@JsonKey(includeToJson: false) String get id; String get bookingId; String get tripId; String get fullNameAr; String get fullNameEn; Gender get gender;@TimestampConverter() DateTime get birthDate; String? get phone; String? get nationalId; String get passportNumber;@TimestampConverter() DateTime get passportExpiry; String? get photoPath; EmergencyContact? get emergencyContact; List<String> get requiredDocumentTypes;@NullableTimestampConverter() DateTime? get createdAt; String? get createdBy;@NullableTimestampConverter() DateTime? get updatedAt; String? get updatedBy;
/// Create a copy of Pilgrim
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PilgrimCopyWith<Pilgrim> get copyWith => _$PilgrimCopyWithImpl<Pilgrim>(this as Pilgrim, _$identity);

  /// Serializes this Pilgrim to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pilgrim&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.nationalId, nationalId) || other.nationalId == nationalId)&&(identical(other.passportNumber, passportNumber) || other.passportNumber == passportNumber)&&(identical(other.passportExpiry, passportExpiry) || other.passportExpiry == passportExpiry)&&(identical(other.photoPath, photoPath) || other.photoPath == photoPath)&&(identical(other.emergencyContact, emergencyContact) || other.emergencyContact == emergencyContact)&&const DeepCollectionEquality().equals(other.requiredDocumentTypes, requiredDocumentTypes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,bookingId,tripId,fullNameAr,fullNameEn,gender,birthDate,phone,nationalId,passportNumber,passportExpiry,photoPath,emergencyContact,const DeepCollectionEquality().hash(requiredDocumentTypes),createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'Pilgrim(id: $id, bookingId: $bookingId, tripId: $tripId, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn, gender: $gender, birthDate: $birthDate, phone: $phone, nationalId: $nationalId, passportNumber: $passportNumber, passportExpiry: $passportExpiry, photoPath: $photoPath, emergencyContact: $emergencyContact, requiredDocumentTypes: $requiredDocumentTypes, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class $PilgrimCopyWith<$Res>  {
  factory $PilgrimCopyWith(Pilgrim value, $Res Function(Pilgrim) _then) = _$PilgrimCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, String bookingId, String tripId, String fullNameAr, String fullNameEn, Gender gender,@TimestampConverter() DateTime birthDate, String? phone, String? nationalId, String passportNumber,@TimestampConverter() DateTime passportExpiry, String? photoPath, EmergencyContact? emergencyContact, List<String> requiredDocumentTypes,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});


$EmergencyContactCopyWith<$Res>? get emergencyContact;

}
/// @nodoc
class _$PilgrimCopyWithImpl<$Res>
    implements $PilgrimCopyWith<$Res> {
  _$PilgrimCopyWithImpl(this._self, this._then);

  final Pilgrim _self;
  final $Res Function(Pilgrim) _then;

/// Create a copy of Pilgrim
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? bookingId = null,Object? tripId = null,Object? fullNameAr = null,Object? fullNameEn = null,Object? gender = null,Object? birthDate = null,Object? phone = freezed,Object? nationalId = freezed,Object? passportNumber = null,Object? passportExpiry = null,Object? photoPath = freezed,Object? emergencyContact = freezed,Object? requiredDocumentTypes = null,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,fullNameAr: null == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String,fullNameEn: null == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as Gender,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,nationalId: freezed == nationalId ? _self.nationalId : nationalId // ignore: cast_nullable_to_non_nullable
as String?,passportNumber: null == passportNumber ? _self.passportNumber : passportNumber // ignore: cast_nullable_to_non_nullable
as String,passportExpiry: null == passportExpiry ? _self.passportExpiry : passportExpiry // ignore: cast_nullable_to_non_nullable
as DateTime,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,emergencyContact: freezed == emergencyContact ? _self.emergencyContact : emergencyContact // ignore: cast_nullable_to_non_nullable
as EmergencyContact?,requiredDocumentTypes: null == requiredDocumentTypes ? _self.requiredDocumentTypes : requiredDocumentTypes // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of Pilgrim
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmergencyContactCopyWith<$Res>? get emergencyContact {
    if (_self.emergencyContact == null) {
    return null;
  }

  return $EmergencyContactCopyWith<$Res>(_self.emergencyContact!, (value) {
    return _then(_self.copyWith(emergencyContact: value));
  });
}
}


/// Adds pattern-matching-related methods to [Pilgrim].
extension PilgrimPatterns on Pilgrim {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Pilgrim value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Pilgrim() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Pilgrim value)  $default,){
final _that = this;
switch (_that) {
case _Pilgrim():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Pilgrim value)?  $default,){
final _that = this;
switch (_that) {
case _Pilgrim() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String bookingId,  String tripId,  String fullNameAr,  String fullNameEn,  Gender gender, @TimestampConverter()  DateTime birthDate,  String? phone,  String? nationalId,  String passportNumber, @TimestampConverter()  DateTime passportExpiry,  String? photoPath,  EmergencyContact? emergencyContact,  List<String> requiredDocumentTypes, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pilgrim() when $default != null:
return $default(_that.id,_that.bookingId,_that.tripId,_that.fullNameAr,_that.fullNameEn,_that.gender,_that.birthDate,_that.phone,_that.nationalId,_that.passportNumber,_that.passportExpiry,_that.photoPath,_that.emergencyContact,_that.requiredDocumentTypes,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String bookingId,  String tripId,  String fullNameAr,  String fullNameEn,  Gender gender, @TimestampConverter()  DateTime birthDate,  String? phone,  String? nationalId,  String passportNumber, @TimestampConverter()  DateTime passportExpiry,  String? photoPath,  EmergencyContact? emergencyContact,  List<String> requiredDocumentTypes, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)  $default,) {final _that = this;
switch (_that) {
case _Pilgrim():
return $default(_that.id,_that.bookingId,_that.tripId,_that.fullNameAr,_that.fullNameEn,_that.gender,_that.birthDate,_that.phone,_that.nationalId,_that.passportNumber,_that.passportExpiry,_that.photoPath,_that.emergencyContact,_that.requiredDocumentTypes,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  String bookingId,  String tripId,  String fullNameAr,  String fullNameEn,  Gender gender, @TimestampConverter()  DateTime birthDate,  String? phone,  String? nationalId,  String passportNumber, @TimestampConverter()  DateTime passportExpiry,  String? photoPath,  EmergencyContact? emergencyContact,  List<String> requiredDocumentTypes, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,) {final _that = this;
switch (_that) {
case _Pilgrim() when $default != null:
return $default(_that.id,_that.bookingId,_that.tripId,_that.fullNameAr,_that.fullNameEn,_that.gender,_that.birthDate,_that.phone,_that.nationalId,_that.passportNumber,_that.passportExpiry,_that.photoPath,_that.emergencyContact,_that.requiredDocumentTypes,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Pilgrim implements Pilgrim {
  const _Pilgrim({@JsonKey(includeToJson: false) this.id = '', required this.bookingId, required this.tripId, required this.fullNameAr, required this.fullNameEn, required this.gender, @TimestampConverter() required this.birthDate, this.phone, this.nationalId, required this.passportNumber, @TimestampConverter() required this.passportExpiry, this.photoPath, this.emergencyContact, final  List<String> requiredDocumentTypes = const <String>[], @NullableTimestampConverter() this.createdAt, this.createdBy, @NullableTimestampConverter() this.updatedAt, this.updatedBy}): _requiredDocumentTypes = requiredDocumentTypes;
  factory _Pilgrim.fromJson(Map<String, dynamic> json) => _$PilgrimFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  String bookingId;
@override final  String tripId;
@override final  String fullNameAr;
@override final  String fullNameEn;
@override final  Gender gender;
@override@TimestampConverter() final  DateTime birthDate;
@override final  String? phone;
@override final  String? nationalId;
@override final  String passportNumber;
@override@TimestampConverter() final  DateTime passportExpiry;
@override final  String? photoPath;
@override final  EmergencyContact? emergencyContact;
 final  List<String> _requiredDocumentTypes;
@override@JsonKey() List<String> get requiredDocumentTypes {
  if (_requiredDocumentTypes is EqualUnmodifiableListView) return _requiredDocumentTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_requiredDocumentTypes);
}

@override@NullableTimestampConverter() final  DateTime? createdAt;
@override final  String? createdBy;
@override@NullableTimestampConverter() final  DateTime? updatedAt;
@override final  String? updatedBy;

/// Create a copy of Pilgrim
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PilgrimCopyWith<_Pilgrim> get copyWith => __$PilgrimCopyWithImpl<_Pilgrim>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PilgrimToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pilgrim&&(identical(other.id, id) || other.id == id)&&(identical(other.bookingId, bookingId) || other.bookingId == bookingId)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.fullNameAr, fullNameAr) || other.fullNameAr == fullNameAr)&&(identical(other.fullNameEn, fullNameEn) || other.fullNameEn == fullNameEn)&&(identical(other.gender, gender) || other.gender == gender)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.nationalId, nationalId) || other.nationalId == nationalId)&&(identical(other.passportNumber, passportNumber) || other.passportNumber == passportNumber)&&(identical(other.passportExpiry, passportExpiry) || other.passportExpiry == passportExpiry)&&(identical(other.photoPath, photoPath) || other.photoPath == photoPath)&&(identical(other.emergencyContact, emergencyContact) || other.emergencyContact == emergencyContact)&&const DeepCollectionEquality().equals(other._requiredDocumentTypes, _requiredDocumentTypes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,bookingId,tripId,fullNameAr,fullNameEn,gender,birthDate,phone,nationalId,passportNumber,passportExpiry,photoPath,emergencyContact,const DeepCollectionEquality().hash(_requiredDocumentTypes),createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'Pilgrim(id: $id, bookingId: $bookingId, tripId: $tripId, fullNameAr: $fullNameAr, fullNameEn: $fullNameEn, gender: $gender, birthDate: $birthDate, phone: $phone, nationalId: $nationalId, passportNumber: $passportNumber, passportExpiry: $passportExpiry, photoPath: $photoPath, emergencyContact: $emergencyContact, requiredDocumentTypes: $requiredDocumentTypes, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class _$PilgrimCopyWith<$Res> implements $PilgrimCopyWith<$Res> {
  factory _$PilgrimCopyWith(_Pilgrim value, $Res Function(_Pilgrim) _then) = __$PilgrimCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, String bookingId, String tripId, String fullNameAr, String fullNameEn, Gender gender,@TimestampConverter() DateTime birthDate, String? phone, String? nationalId, String passportNumber,@TimestampConverter() DateTime passportExpiry, String? photoPath, EmergencyContact? emergencyContact, List<String> requiredDocumentTypes,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});


@override $EmergencyContactCopyWith<$Res>? get emergencyContact;

}
/// @nodoc
class __$PilgrimCopyWithImpl<$Res>
    implements _$PilgrimCopyWith<$Res> {
  __$PilgrimCopyWithImpl(this._self, this._then);

  final _Pilgrim _self;
  final $Res Function(_Pilgrim) _then;

/// Create a copy of Pilgrim
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? bookingId = null,Object? tripId = null,Object? fullNameAr = null,Object? fullNameEn = null,Object? gender = null,Object? birthDate = null,Object? phone = freezed,Object? nationalId = freezed,Object? passportNumber = null,Object? passportExpiry = null,Object? photoPath = freezed,Object? emergencyContact = freezed,Object? requiredDocumentTypes = null,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_Pilgrim(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,bookingId: null == bookingId ? _self.bookingId : bookingId // ignore: cast_nullable_to_non_nullable
as String,tripId: null == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String,fullNameAr: null == fullNameAr ? _self.fullNameAr : fullNameAr // ignore: cast_nullable_to_non_nullable
as String,fullNameEn: null == fullNameEn ? _self.fullNameEn : fullNameEn // ignore: cast_nullable_to_non_nullable
as String,gender: null == gender ? _self.gender : gender // ignore: cast_nullable_to_non_nullable
as Gender,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,nationalId: freezed == nationalId ? _self.nationalId : nationalId // ignore: cast_nullable_to_non_nullable
as String?,passportNumber: null == passportNumber ? _self.passportNumber : passportNumber // ignore: cast_nullable_to_non_nullable
as String,passportExpiry: null == passportExpiry ? _self.passportExpiry : passportExpiry // ignore: cast_nullable_to_non_nullable
as DateTime,photoPath: freezed == photoPath ? _self.photoPath : photoPath // ignore: cast_nullable_to_non_nullable
as String?,emergencyContact: freezed == emergencyContact ? _self.emergencyContact : emergencyContact // ignore: cast_nullable_to_non_nullable
as EmergencyContact?,requiredDocumentTypes: null == requiredDocumentTypes ? _self._requiredDocumentTypes : requiredDocumentTypes // ignore: cast_nullable_to_non_nullable
as List<String>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of Pilgrim
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EmergencyContactCopyWith<$Res>? get emergencyContact {
    if (_self.emergencyContact == null) {
    return null;
  }

  return $EmergencyContactCopyWith<$Res>(_self.emergencyContact!, (value) {
    return _then(_self.copyWith(emergencyContact: value));
  });
}
}


/// @nodoc
mixin _$EmergencyContact {

 String get name; String get phone; String get relation;
/// Create a copy of EmergencyContact
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EmergencyContactCopyWith<EmergencyContact> get copyWith => _$EmergencyContactCopyWithImpl<EmergencyContact>(this as EmergencyContact, _$identity);

  /// Serializes this EmergencyContact to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EmergencyContact&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.relation, relation) || other.relation == relation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,phone,relation);

@override
String toString() {
  return 'EmergencyContact(name: $name, phone: $phone, relation: $relation)';
}


}

/// @nodoc
abstract mixin class $EmergencyContactCopyWith<$Res>  {
  factory $EmergencyContactCopyWith(EmergencyContact value, $Res Function(EmergencyContact) _then) = _$EmergencyContactCopyWithImpl;
@useResult
$Res call({
 String name, String phone, String relation
});




}
/// @nodoc
class _$EmergencyContactCopyWithImpl<$Res>
    implements $EmergencyContactCopyWith<$Res> {
  _$EmergencyContactCopyWithImpl(this._self, this._then);

  final EmergencyContact _self;
  final $Res Function(EmergencyContact) _then;

/// Create a copy of EmergencyContact
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? phone = null,Object? relation = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,relation: null == relation ? _self.relation : relation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EmergencyContact].
extension EmergencyContactPatterns on EmergencyContact {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EmergencyContact value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EmergencyContact() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EmergencyContact value)  $default,){
final _that = this;
switch (_that) {
case _EmergencyContact():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EmergencyContact value)?  $default,){
final _that = this;
switch (_that) {
case _EmergencyContact() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String phone,  String relation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EmergencyContact() when $default != null:
return $default(_that.name,_that.phone,_that.relation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String phone,  String relation)  $default,) {final _that = this;
switch (_that) {
case _EmergencyContact():
return $default(_that.name,_that.phone,_that.relation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String phone,  String relation)?  $default,) {final _that = this;
switch (_that) {
case _EmergencyContact() when $default != null:
return $default(_that.name,_that.phone,_that.relation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EmergencyContact implements EmergencyContact {
  const _EmergencyContact({required this.name, required this.phone, required this.relation});
  factory _EmergencyContact.fromJson(Map<String, dynamic> json) => _$EmergencyContactFromJson(json);

@override final  String name;
@override final  String phone;
@override final  String relation;

/// Create a copy of EmergencyContact
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EmergencyContactCopyWith<_EmergencyContact> get copyWith => __$EmergencyContactCopyWithImpl<_EmergencyContact>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EmergencyContactToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EmergencyContact&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.relation, relation) || other.relation == relation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,phone,relation);

@override
String toString() {
  return 'EmergencyContact(name: $name, phone: $phone, relation: $relation)';
}


}

/// @nodoc
abstract mixin class _$EmergencyContactCopyWith<$Res> implements $EmergencyContactCopyWith<$Res> {
  factory _$EmergencyContactCopyWith(_EmergencyContact value, $Res Function(_EmergencyContact) _then) = __$EmergencyContactCopyWithImpl;
@override @useResult
$Res call({
 String name, String phone, String relation
});




}
/// @nodoc
class __$EmergencyContactCopyWithImpl<$Res>
    implements _$EmergencyContactCopyWith<$Res> {
  __$EmergencyContactCopyWithImpl(this._self, this._then);

  final _EmergencyContact _self;
  final $Res Function(_EmergencyContact) _then;

/// Create a copy of EmergencyContact
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? phone = null,Object? relation = null,}) {
  return _then(_EmergencyContact(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,relation: null == relation ? _self.relation : relation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PilgrimDocument {

@JsonKey(includeToJson: false) String get id; String get type; String? get filePath; DocumentStatus get status; String? get rejectReason; UploadedBy? get uploadedBy;@NullableTimestampConverter() DateTime? get uploadedAt;@NullableTimestampConverter() DateTime? get createdAt; String? get createdBy;@NullableTimestampConverter() DateTime? get updatedAt; String? get updatedBy;
/// Create a copy of PilgrimDocument
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PilgrimDocumentCopyWith<PilgrimDocument> get copyWith => _$PilgrimDocumentCopyWithImpl<PilgrimDocument>(this as PilgrimDocument, _$identity);

  /// Serializes this PilgrimDocument to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PilgrimDocument&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.status, status) || other.status == status)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason)&&(identical(other.uploadedBy, uploadedBy) || other.uploadedBy == uploadedBy)&&(identical(other.uploadedAt, uploadedAt) || other.uploadedAt == uploadedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,filePath,status,rejectReason,uploadedBy,uploadedAt,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'PilgrimDocument(id: $id, type: $type, filePath: $filePath, status: $status, rejectReason: $rejectReason, uploadedBy: $uploadedBy, uploadedAt: $uploadedAt, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class $PilgrimDocumentCopyWith<$Res>  {
  factory $PilgrimDocumentCopyWith(PilgrimDocument value, $Res Function(PilgrimDocument) _then) = _$PilgrimDocumentCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, String type, String? filePath, DocumentStatus status, String? rejectReason, UploadedBy? uploadedBy,@NullableTimestampConverter() DateTime? uploadedAt,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});




}
/// @nodoc
class _$PilgrimDocumentCopyWithImpl<$Res>
    implements $PilgrimDocumentCopyWith<$Res> {
  _$PilgrimDocumentCopyWithImpl(this._self, this._then);

  final PilgrimDocument _self;
  final $Res Function(PilgrimDocument) _then;

/// Create a copy of PilgrimDocument
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? filePath = freezed,Object? status = null,Object? rejectReason = freezed,Object? uploadedBy = freezed,Object? uploadedAt = freezed,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DocumentStatus,rejectReason: freezed == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String?,uploadedBy: freezed == uploadedBy ? _self.uploadedBy : uploadedBy // ignore: cast_nullable_to_non_nullable
as UploadedBy?,uploadedAt: freezed == uploadedAt ? _self.uploadedAt : uploadedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PilgrimDocument].
extension PilgrimDocumentPatterns on PilgrimDocument {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PilgrimDocument value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PilgrimDocument() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PilgrimDocument value)  $default,){
final _that = this;
switch (_that) {
case _PilgrimDocument():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PilgrimDocument value)?  $default,){
final _that = this;
switch (_that) {
case _PilgrimDocument() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String type,  String? filePath,  DocumentStatus status,  String? rejectReason,  UploadedBy? uploadedBy, @NullableTimestampConverter()  DateTime? uploadedAt, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PilgrimDocument() when $default != null:
return $default(_that.id,_that.type,_that.filePath,_that.status,_that.rejectReason,_that.uploadedBy,_that.uploadedAt,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String type,  String? filePath,  DocumentStatus status,  String? rejectReason,  UploadedBy? uploadedBy, @NullableTimestampConverter()  DateTime? uploadedAt, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)  $default,) {final _that = this;
switch (_that) {
case _PilgrimDocument():
return $default(_that.id,_that.type,_that.filePath,_that.status,_that.rejectReason,_that.uploadedBy,_that.uploadedAt,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  String type,  String? filePath,  DocumentStatus status,  String? rejectReason,  UploadedBy? uploadedBy, @NullableTimestampConverter()  DateTime? uploadedAt, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,) {final _that = this;
switch (_that) {
case _PilgrimDocument() when $default != null:
return $default(_that.id,_that.type,_that.filePath,_that.status,_that.rejectReason,_that.uploadedBy,_that.uploadedAt,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PilgrimDocument implements PilgrimDocument {
  const _PilgrimDocument({@JsonKey(includeToJson: false) this.id = '', required this.type, this.filePath, this.status = DocumentStatus.missing, this.rejectReason, this.uploadedBy, @NullableTimestampConverter() this.uploadedAt, @NullableTimestampConverter() this.createdAt, this.createdBy, @NullableTimestampConverter() this.updatedAt, this.updatedBy});
  factory _PilgrimDocument.fromJson(Map<String, dynamic> json) => _$PilgrimDocumentFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  String type;
@override final  String? filePath;
@override@JsonKey() final  DocumentStatus status;
@override final  String? rejectReason;
@override final  UploadedBy? uploadedBy;
@override@NullableTimestampConverter() final  DateTime? uploadedAt;
@override@NullableTimestampConverter() final  DateTime? createdAt;
@override final  String? createdBy;
@override@NullableTimestampConverter() final  DateTime? updatedAt;
@override final  String? updatedBy;

/// Create a copy of PilgrimDocument
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PilgrimDocumentCopyWith<_PilgrimDocument> get copyWith => __$PilgrimDocumentCopyWithImpl<_PilgrimDocument>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PilgrimDocumentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PilgrimDocument&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.filePath, filePath) || other.filePath == filePath)&&(identical(other.status, status) || other.status == status)&&(identical(other.rejectReason, rejectReason) || other.rejectReason == rejectReason)&&(identical(other.uploadedBy, uploadedBy) || other.uploadedBy == uploadedBy)&&(identical(other.uploadedAt, uploadedAt) || other.uploadedAt == uploadedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,filePath,status,rejectReason,uploadedBy,uploadedAt,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'PilgrimDocument(id: $id, type: $type, filePath: $filePath, status: $status, rejectReason: $rejectReason, uploadedBy: $uploadedBy, uploadedAt: $uploadedAt, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class _$PilgrimDocumentCopyWith<$Res> implements $PilgrimDocumentCopyWith<$Res> {
  factory _$PilgrimDocumentCopyWith(_PilgrimDocument value, $Res Function(_PilgrimDocument) _then) = __$PilgrimDocumentCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, String type, String? filePath, DocumentStatus status, String? rejectReason, UploadedBy? uploadedBy,@NullableTimestampConverter() DateTime? uploadedAt,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});




}
/// @nodoc
class __$PilgrimDocumentCopyWithImpl<$Res>
    implements _$PilgrimDocumentCopyWith<$Res> {
  __$PilgrimDocumentCopyWithImpl(this._self, this._then);

  final _PilgrimDocument _self;
  final $Res Function(_PilgrimDocument) _then;

/// Create a copy of PilgrimDocument
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? filePath = freezed,Object? status = null,Object? rejectReason = freezed,Object? uploadedBy = freezed,Object? uploadedAt = freezed,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_PilgrimDocument(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,filePath: freezed == filePath ? _self.filePath : filePath // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DocumentStatus,rejectReason: freezed == rejectReason ? _self.rejectReason : rejectReason // ignore: cast_nullable_to_non_nullable
as String?,uploadedBy: freezed == uploadedBy ? _self.uploadedBy : uploadedBy // ignore: cast_nullable_to_non_nullable
as UploadedBy?,uploadedAt: freezed == uploadedAt ? _self.uploadedAt : uploadedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$DocumentType {

@JsonKey(includeToJson: false) String get id; String get key; String get nameAr; String get descriptionAr; bool get acceptsPdf; bool get acceptsImage; int get order;@NullableTimestampConverter() DateTime? get createdAt; String? get createdBy;@NullableTimestampConverter() DateTime? get updatedAt; String? get updatedBy;
/// Create a copy of DocumentType
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DocumentTypeCopyWith<DocumentType> get copyWith => _$DocumentTypeCopyWithImpl<DocumentType>(this as DocumentType, _$identity);

  /// Serializes this DocumentType to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DocumentType&&(identical(other.id, id) || other.id == id)&&(identical(other.key, key) || other.key == key)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.descriptionAr, descriptionAr) || other.descriptionAr == descriptionAr)&&(identical(other.acceptsPdf, acceptsPdf) || other.acceptsPdf == acceptsPdf)&&(identical(other.acceptsImage, acceptsImage) || other.acceptsImage == acceptsImage)&&(identical(other.order, order) || other.order == order)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,key,nameAr,descriptionAr,acceptsPdf,acceptsImage,order,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'DocumentType(id: $id, key: $key, nameAr: $nameAr, descriptionAr: $descriptionAr, acceptsPdf: $acceptsPdf, acceptsImage: $acceptsImage, order: $order, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class $DocumentTypeCopyWith<$Res>  {
  factory $DocumentTypeCopyWith(DocumentType value, $Res Function(DocumentType) _then) = _$DocumentTypeCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, String key, String nameAr, String descriptionAr, bool acceptsPdf, bool acceptsImage, int order,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});




}
/// @nodoc
class _$DocumentTypeCopyWithImpl<$Res>
    implements $DocumentTypeCopyWith<$Res> {
  _$DocumentTypeCopyWithImpl(this._self, this._then);

  final DocumentType _self;
  final $Res Function(DocumentType) _then;

/// Create a copy of DocumentType
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? key = null,Object? nameAr = null,Object? descriptionAr = null,Object? acceptsPdf = null,Object? acceptsImage = null,Object? order = null,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,descriptionAr: null == descriptionAr ? _self.descriptionAr : descriptionAr // ignore: cast_nullable_to_non_nullable
as String,acceptsPdf: null == acceptsPdf ? _self.acceptsPdf : acceptsPdf // ignore: cast_nullable_to_non_nullable
as bool,acceptsImage: null == acceptsImage ? _self.acceptsImage : acceptsImage // ignore: cast_nullable_to_non_nullable
as bool,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DocumentType].
extension DocumentTypePatterns on DocumentType {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DocumentType value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DocumentType() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DocumentType value)  $default,){
final _that = this;
switch (_that) {
case _DocumentType():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DocumentType value)?  $default,){
final _that = this;
switch (_that) {
case _DocumentType() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String key,  String nameAr,  String descriptionAr,  bool acceptsPdf,  bool acceptsImage,  int order, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DocumentType() when $default != null:
return $default(_that.id,_that.key,_that.nameAr,_that.descriptionAr,_that.acceptsPdf,_that.acceptsImage,_that.order,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String key,  String nameAr,  String descriptionAr,  bool acceptsPdf,  bool acceptsImage,  int order, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)  $default,) {final _that = this;
switch (_that) {
case _DocumentType():
return $default(_that.id,_that.key,_that.nameAr,_that.descriptionAr,_that.acceptsPdf,_that.acceptsImage,_that.order,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  String key,  String nameAr,  String descriptionAr,  bool acceptsPdf,  bool acceptsImage,  int order, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,) {final _that = this;
switch (_that) {
case _DocumentType() when $default != null:
return $default(_that.id,_that.key,_that.nameAr,_that.descriptionAr,_that.acceptsPdf,_that.acceptsImage,_that.order,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DocumentType implements DocumentType {
  const _DocumentType({@JsonKey(includeToJson: false) this.id = '', required this.key, required this.nameAr, this.descriptionAr = '', this.acceptsPdf = true, this.acceptsImage = true, this.order = 0, @NullableTimestampConverter() this.createdAt, this.createdBy, @NullableTimestampConverter() this.updatedAt, this.updatedBy});
  factory _DocumentType.fromJson(Map<String, dynamic> json) => _$DocumentTypeFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  String key;
@override final  String nameAr;
@override@JsonKey() final  String descriptionAr;
@override@JsonKey() final  bool acceptsPdf;
@override@JsonKey() final  bool acceptsImage;
@override@JsonKey() final  int order;
@override@NullableTimestampConverter() final  DateTime? createdAt;
@override final  String? createdBy;
@override@NullableTimestampConverter() final  DateTime? updatedAt;
@override final  String? updatedBy;

/// Create a copy of DocumentType
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DocumentTypeCopyWith<_DocumentType> get copyWith => __$DocumentTypeCopyWithImpl<_DocumentType>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DocumentTypeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DocumentType&&(identical(other.id, id) || other.id == id)&&(identical(other.key, key) || other.key == key)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.descriptionAr, descriptionAr) || other.descriptionAr == descriptionAr)&&(identical(other.acceptsPdf, acceptsPdf) || other.acceptsPdf == acceptsPdf)&&(identical(other.acceptsImage, acceptsImage) || other.acceptsImage == acceptsImage)&&(identical(other.order, order) || other.order == order)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,key,nameAr,descriptionAr,acceptsPdf,acceptsImage,order,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'DocumentType(id: $id, key: $key, nameAr: $nameAr, descriptionAr: $descriptionAr, acceptsPdf: $acceptsPdf, acceptsImage: $acceptsImage, order: $order, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class _$DocumentTypeCopyWith<$Res> implements $DocumentTypeCopyWith<$Res> {
  factory _$DocumentTypeCopyWith(_DocumentType value, $Res Function(_DocumentType) _then) = __$DocumentTypeCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, String key, String nameAr, String descriptionAr, bool acceptsPdf, bool acceptsImage, int order,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});




}
/// @nodoc
class __$DocumentTypeCopyWithImpl<$Res>
    implements _$DocumentTypeCopyWith<$Res> {
  __$DocumentTypeCopyWithImpl(this._self, this._then);

  final _DocumentType _self;
  final $Res Function(_DocumentType) _then;

/// Create a copy of DocumentType
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? key = null,Object? nameAr = null,Object? descriptionAr = null,Object? acceptsPdf = null,Object? acceptsImage = null,Object? order = null,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_DocumentType(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,descriptionAr: null == descriptionAr ? _self.descriptionAr : descriptionAr // ignore: cast_nullable_to_non_nullable
as String,acceptsPdf: null == acceptsPdf ? _self.acceptsPdf : acceptsPdf // ignore: cast_nullable_to_non_nullable
as bool,acceptsImage: null == acceptsImage ? _self.acceptsImage : acceptsImage // ignore: cast_nullable_to_non_nullable
as bool,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
