// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'access_code.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AccessCodeStatus {

@JsonKey(includeToJson: false) String get id; AccessSubjectType get subjectType; String get subjectId; String get phone; bool get revoked;@NullableTimestampConverter() DateTime? get issuedAt; String? get issuedBy;@NullableTimestampConverter() DateTime? get revokedAt; String? get revokedBy;
/// Create a copy of AccessCodeStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccessCodeStatusCopyWith<AccessCodeStatus> get copyWith => _$AccessCodeStatusCopyWithImpl<AccessCodeStatus>(this as AccessCodeStatus, _$identity);

  /// Serializes this AccessCodeStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccessCodeStatus&&(identical(other.id, id) || other.id == id)&&(identical(other.subjectType, subjectType) || other.subjectType == subjectType)&&(identical(other.subjectId, subjectId) || other.subjectId == subjectId)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.revoked, revoked) || other.revoked == revoked)&&(identical(other.issuedAt, issuedAt) || other.issuedAt == issuedAt)&&(identical(other.issuedBy, issuedBy) || other.issuedBy == issuedBy)&&(identical(other.revokedAt, revokedAt) || other.revokedAt == revokedAt)&&(identical(other.revokedBy, revokedBy) || other.revokedBy == revokedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,subjectType,subjectId,phone,revoked,issuedAt,issuedBy,revokedAt,revokedBy);

@override
String toString() {
  return 'AccessCodeStatus(id: $id, subjectType: $subjectType, subjectId: $subjectId, phone: $phone, revoked: $revoked, issuedAt: $issuedAt, issuedBy: $issuedBy, revokedAt: $revokedAt, revokedBy: $revokedBy)';
}


}

/// @nodoc
abstract mixin class $AccessCodeStatusCopyWith<$Res>  {
  factory $AccessCodeStatusCopyWith(AccessCodeStatus value, $Res Function(AccessCodeStatus) _then) = _$AccessCodeStatusCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, AccessSubjectType subjectType, String subjectId, String phone, bool revoked,@NullableTimestampConverter() DateTime? issuedAt, String? issuedBy,@NullableTimestampConverter() DateTime? revokedAt, String? revokedBy
});




}
/// @nodoc
class _$AccessCodeStatusCopyWithImpl<$Res>
    implements $AccessCodeStatusCopyWith<$Res> {
  _$AccessCodeStatusCopyWithImpl(this._self, this._then);

  final AccessCodeStatus _self;
  final $Res Function(AccessCodeStatus) _then;

/// Create a copy of AccessCodeStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? subjectType = null,Object? subjectId = null,Object? phone = null,Object? revoked = null,Object? issuedAt = freezed,Object? issuedBy = freezed,Object? revokedAt = freezed,Object? revokedBy = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,subjectType: null == subjectType ? _self.subjectType : subjectType // ignore: cast_nullable_to_non_nullable
as AccessSubjectType,subjectId: null == subjectId ? _self.subjectId : subjectId // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,revoked: null == revoked ? _self.revoked : revoked // ignore: cast_nullable_to_non_nullable
as bool,issuedAt: freezed == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,issuedBy: freezed == issuedBy ? _self.issuedBy : issuedBy // ignore: cast_nullable_to_non_nullable
as String?,revokedAt: freezed == revokedAt ? _self.revokedAt : revokedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,revokedBy: freezed == revokedBy ? _self.revokedBy : revokedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AccessCodeStatus].
extension AccessCodeStatusPatterns on AccessCodeStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AccessCodeStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AccessCodeStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AccessCodeStatus value)  $default,){
final _that = this;
switch (_that) {
case _AccessCodeStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AccessCodeStatus value)?  $default,){
final _that = this;
switch (_that) {
case _AccessCodeStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  AccessSubjectType subjectType,  String subjectId,  String phone,  bool revoked, @NullableTimestampConverter()  DateTime? issuedAt,  String? issuedBy, @NullableTimestampConverter()  DateTime? revokedAt,  String? revokedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AccessCodeStatus() when $default != null:
return $default(_that.id,_that.subjectType,_that.subjectId,_that.phone,_that.revoked,_that.issuedAt,_that.issuedBy,_that.revokedAt,_that.revokedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  AccessSubjectType subjectType,  String subjectId,  String phone,  bool revoked, @NullableTimestampConverter()  DateTime? issuedAt,  String? issuedBy, @NullableTimestampConverter()  DateTime? revokedAt,  String? revokedBy)  $default,) {final _that = this;
switch (_that) {
case _AccessCodeStatus():
return $default(_that.id,_that.subjectType,_that.subjectId,_that.phone,_that.revoked,_that.issuedAt,_that.issuedBy,_that.revokedAt,_that.revokedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  AccessSubjectType subjectType,  String subjectId,  String phone,  bool revoked, @NullableTimestampConverter()  DateTime? issuedAt,  String? issuedBy, @NullableTimestampConverter()  DateTime? revokedAt,  String? revokedBy)?  $default,) {final _that = this;
switch (_that) {
case _AccessCodeStatus() when $default != null:
return $default(_that.id,_that.subjectType,_that.subjectId,_that.phone,_that.revoked,_that.issuedAt,_that.issuedBy,_that.revokedAt,_that.revokedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AccessCodeStatus implements AccessCodeStatus {
  const _AccessCodeStatus({@JsonKey(includeToJson: false) this.id = '', required this.subjectType, required this.subjectId, required this.phone, this.revoked = false, @NullableTimestampConverter() this.issuedAt, this.issuedBy, @NullableTimestampConverter() this.revokedAt, this.revokedBy});
  factory _AccessCodeStatus.fromJson(Map<String, dynamic> json) => _$AccessCodeStatusFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  AccessSubjectType subjectType;
@override final  String subjectId;
@override final  String phone;
@override@JsonKey() final  bool revoked;
@override@NullableTimestampConverter() final  DateTime? issuedAt;
@override final  String? issuedBy;
@override@NullableTimestampConverter() final  DateTime? revokedAt;
@override final  String? revokedBy;

/// Create a copy of AccessCodeStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AccessCodeStatusCopyWith<_AccessCodeStatus> get copyWith => __$AccessCodeStatusCopyWithImpl<_AccessCodeStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AccessCodeStatusToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AccessCodeStatus&&(identical(other.id, id) || other.id == id)&&(identical(other.subjectType, subjectType) || other.subjectType == subjectType)&&(identical(other.subjectId, subjectId) || other.subjectId == subjectId)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.revoked, revoked) || other.revoked == revoked)&&(identical(other.issuedAt, issuedAt) || other.issuedAt == issuedAt)&&(identical(other.issuedBy, issuedBy) || other.issuedBy == issuedBy)&&(identical(other.revokedAt, revokedAt) || other.revokedAt == revokedAt)&&(identical(other.revokedBy, revokedBy) || other.revokedBy == revokedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,subjectType,subjectId,phone,revoked,issuedAt,issuedBy,revokedAt,revokedBy);

@override
String toString() {
  return 'AccessCodeStatus(id: $id, subjectType: $subjectType, subjectId: $subjectId, phone: $phone, revoked: $revoked, issuedAt: $issuedAt, issuedBy: $issuedBy, revokedAt: $revokedAt, revokedBy: $revokedBy)';
}


}

/// @nodoc
abstract mixin class _$AccessCodeStatusCopyWith<$Res> implements $AccessCodeStatusCopyWith<$Res> {
  factory _$AccessCodeStatusCopyWith(_AccessCodeStatus value, $Res Function(_AccessCodeStatus) _then) = __$AccessCodeStatusCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, AccessSubjectType subjectType, String subjectId, String phone, bool revoked,@NullableTimestampConverter() DateTime? issuedAt, String? issuedBy,@NullableTimestampConverter() DateTime? revokedAt, String? revokedBy
});




}
/// @nodoc
class __$AccessCodeStatusCopyWithImpl<$Res>
    implements _$AccessCodeStatusCopyWith<$Res> {
  __$AccessCodeStatusCopyWithImpl(this._self, this._then);

  final _AccessCodeStatus _self;
  final $Res Function(_AccessCodeStatus) _then;

/// Create a copy of AccessCodeStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? subjectType = null,Object? subjectId = null,Object? phone = null,Object? revoked = null,Object? issuedAt = freezed,Object? issuedBy = freezed,Object? revokedAt = freezed,Object? revokedBy = freezed,}) {
  return _then(_AccessCodeStatus(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,subjectType: null == subjectType ? _self.subjectType : subjectType // ignore: cast_nullable_to_non_nullable
as AccessSubjectType,subjectId: null == subjectId ? _self.subjectId : subjectId // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,revoked: null == revoked ? _self.revoked : revoked // ignore: cast_nullable_to_non_nullable
as bool,issuedAt: freezed == issuedAt ? _self.issuedAt : issuedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,issuedBy: freezed == issuedBy ? _self.issuedBy : issuedBy // ignore: cast_nullable_to_non_nullable
as String?,revokedAt: freezed == revokedAt ? _self.revokedAt : revokedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,revokedBy: freezed == revokedBy ? _self.revokedBy : revokedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
