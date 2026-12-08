// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trip_activity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Gathering {

@JsonKey(includeToJson: false) String get id; String get title; GatheringType get type;@TimestampConverter() DateTime get scheduledAt; String get locationText; GatheringStatus get status; String get createdBy;@NullableTimestampConverter() DateTime? get closedAt;
/// Create a copy of Gathering
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GatheringCopyWith<Gathering> get copyWith => _$GatheringCopyWithImpl<Gathering>(this as Gathering, _$identity);

  /// Serializes this Gathering to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Gathering&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.locationText, locationText) || other.locationText == locationText)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,type,scheduledAt,locationText,status,createdBy,closedAt);

@override
String toString() {
  return 'Gathering(id: $id, title: $title, type: $type, scheduledAt: $scheduledAt, locationText: $locationText, status: $status, createdBy: $createdBy, closedAt: $closedAt)';
}


}

/// @nodoc
abstract mixin class $GatheringCopyWith<$Res>  {
  factory $GatheringCopyWith(Gathering value, $Res Function(Gathering) _then) = _$GatheringCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, String title, GatheringType type,@TimestampConverter() DateTime scheduledAt, String locationText, GatheringStatus status, String createdBy,@NullableTimestampConverter() DateTime? closedAt
});




}
/// @nodoc
class _$GatheringCopyWithImpl<$Res>
    implements $GatheringCopyWith<$Res> {
  _$GatheringCopyWithImpl(this._self, this._then);

  final Gathering _self;
  final $Res Function(Gathering) _then;

/// Create a copy of Gathering
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? type = null,Object? scheduledAt = null,Object? locationText = null,Object? status = null,Object? createdBy = null,Object? closedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as GatheringType,scheduledAt: null == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime,locationText: null == locationText ? _self.locationText : locationText // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GatheringStatus,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [Gathering].
extension GatheringPatterns on Gathering {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Gathering value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Gathering() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Gathering value)  $default,){
final _that = this;
switch (_that) {
case _Gathering():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Gathering value)?  $default,){
final _that = this;
switch (_that) {
case _Gathering() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String title,  GatheringType type, @TimestampConverter()  DateTime scheduledAt,  String locationText,  GatheringStatus status,  String createdBy, @NullableTimestampConverter()  DateTime? closedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Gathering() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.scheduledAt,_that.locationText,_that.status,_that.createdBy,_that.closedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String title,  GatheringType type, @TimestampConverter()  DateTime scheduledAt,  String locationText,  GatheringStatus status,  String createdBy, @NullableTimestampConverter()  DateTime? closedAt)  $default,) {final _that = this;
switch (_that) {
case _Gathering():
return $default(_that.id,_that.title,_that.type,_that.scheduledAt,_that.locationText,_that.status,_that.createdBy,_that.closedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  String title,  GatheringType type, @TimestampConverter()  DateTime scheduledAt,  String locationText,  GatheringStatus status,  String createdBy, @NullableTimestampConverter()  DateTime? closedAt)?  $default,) {final _that = this;
switch (_that) {
case _Gathering() when $default != null:
return $default(_that.id,_that.title,_that.type,_that.scheduledAt,_that.locationText,_that.status,_that.createdBy,_that.closedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Gathering implements Gathering {
  const _Gathering({@JsonKey(includeToJson: false) this.id = '', required this.title, required this.type, @TimestampConverter() required this.scheduledAt, this.locationText = '', this.status = GatheringStatus.open, required this.createdBy, @NullableTimestampConverter() this.closedAt});
  factory _Gathering.fromJson(Map<String, dynamic> json) => _$GatheringFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  String title;
@override final  GatheringType type;
@override@TimestampConverter() final  DateTime scheduledAt;
@override@JsonKey() final  String locationText;
@override@JsonKey() final  GatheringStatus status;
@override final  String createdBy;
@override@NullableTimestampConverter() final  DateTime? closedAt;

/// Create a copy of Gathering
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GatheringCopyWith<_Gathering> get copyWith => __$GatheringCopyWithImpl<_Gathering>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GatheringToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Gathering&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type)&&(identical(other.scheduledAt, scheduledAt) || other.scheduledAt == scheduledAt)&&(identical(other.locationText, locationText) || other.locationText == locationText)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.closedAt, closedAt) || other.closedAt == closedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,title,type,scheduledAt,locationText,status,createdBy,closedAt);

@override
String toString() {
  return 'Gathering(id: $id, title: $title, type: $type, scheduledAt: $scheduledAt, locationText: $locationText, status: $status, createdBy: $createdBy, closedAt: $closedAt)';
}


}

/// @nodoc
abstract mixin class _$GatheringCopyWith<$Res> implements $GatheringCopyWith<$Res> {
  factory _$GatheringCopyWith(_Gathering value, $Res Function(_Gathering) _then) = __$GatheringCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, String title, GatheringType type,@TimestampConverter() DateTime scheduledAt, String locationText, GatheringStatus status, String createdBy,@NullableTimestampConverter() DateTime? closedAt
});




}
/// @nodoc
class __$GatheringCopyWithImpl<$Res>
    implements _$GatheringCopyWith<$Res> {
  __$GatheringCopyWithImpl(this._self, this._then);

  final _Gathering _self;
  final $Res Function(_Gathering) _then;

/// Create a copy of Gathering
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? type = null,Object? scheduledAt = null,Object? locationText = null,Object? status = null,Object? createdBy = null,Object? closedAt = freezed,}) {
  return _then(_Gathering(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as GatheringType,scheduledAt: null == scheduledAt ? _self.scheduledAt : scheduledAt // ignore: cast_nullable_to_non_nullable
as DateTime,locationText: null == locationText ? _self.locationText : locationText // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as GatheringStatus,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,closedAt: freezed == closedAt ? _self.closedAt : closedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$Attendance {

@JsonKey(includeToJson: false) String get pilgrimId; AttendanceStatus get status; String get markedBy;@TimestampConverter() DateTime get markedAt;
/// Create a copy of Attendance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AttendanceCopyWith<Attendance> get copyWith => _$AttendanceCopyWithImpl<Attendance>(this as Attendance, _$identity);

  /// Serializes this Attendance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Attendance&&(identical(other.pilgrimId, pilgrimId) || other.pilgrimId == pilgrimId)&&(identical(other.status, status) || other.status == status)&&(identical(other.markedBy, markedBy) || other.markedBy == markedBy)&&(identical(other.markedAt, markedAt) || other.markedAt == markedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pilgrimId,status,markedBy,markedAt);

@override
String toString() {
  return 'Attendance(pilgrimId: $pilgrimId, status: $status, markedBy: $markedBy, markedAt: $markedAt)';
}


}

/// @nodoc
abstract mixin class $AttendanceCopyWith<$Res>  {
  factory $AttendanceCopyWith(Attendance value, $Res Function(Attendance) _then) = _$AttendanceCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String pilgrimId, AttendanceStatus status, String markedBy,@TimestampConverter() DateTime markedAt
});




}
/// @nodoc
class _$AttendanceCopyWithImpl<$Res>
    implements $AttendanceCopyWith<$Res> {
  _$AttendanceCopyWithImpl(this._self, this._then);

  final Attendance _self;
  final $Res Function(Attendance) _then;

/// Create a copy of Attendance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pilgrimId = null,Object? status = null,Object? markedBy = null,Object? markedAt = null,}) {
  return _then(_self.copyWith(
pilgrimId: null == pilgrimId ? _self.pilgrimId : pilgrimId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AttendanceStatus,markedBy: null == markedBy ? _self.markedBy : markedBy // ignore: cast_nullable_to_non_nullable
as String,markedAt: null == markedAt ? _self.markedAt : markedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [Attendance].
extension AttendancePatterns on Attendance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Attendance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Attendance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Attendance value)  $default,){
final _that = this;
switch (_that) {
case _Attendance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Attendance value)?  $default,){
final _that = this;
switch (_that) {
case _Attendance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String pilgrimId,  AttendanceStatus status,  String markedBy, @TimestampConverter()  DateTime markedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Attendance() when $default != null:
return $default(_that.pilgrimId,_that.status,_that.markedBy,_that.markedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String pilgrimId,  AttendanceStatus status,  String markedBy, @TimestampConverter()  DateTime markedAt)  $default,) {final _that = this;
switch (_that) {
case _Attendance():
return $default(_that.pilgrimId,_that.status,_that.markedBy,_that.markedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String pilgrimId,  AttendanceStatus status,  String markedBy, @TimestampConverter()  DateTime markedAt)?  $default,) {final _that = this;
switch (_that) {
case _Attendance() when $default != null:
return $default(_that.pilgrimId,_that.status,_that.markedBy,_that.markedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Attendance implements Attendance {
  const _Attendance({@JsonKey(includeToJson: false) this.pilgrimId = '', required this.status, required this.markedBy, @TimestampConverter() required this.markedAt});
  factory _Attendance.fromJson(Map<String, dynamic> json) => _$AttendanceFromJson(json);

@override@JsonKey(includeToJson: false) final  String pilgrimId;
@override final  AttendanceStatus status;
@override final  String markedBy;
@override@TimestampConverter() final  DateTime markedAt;

/// Create a copy of Attendance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AttendanceCopyWith<_Attendance> get copyWith => __$AttendanceCopyWithImpl<_Attendance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AttendanceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Attendance&&(identical(other.pilgrimId, pilgrimId) || other.pilgrimId == pilgrimId)&&(identical(other.status, status) || other.status == status)&&(identical(other.markedBy, markedBy) || other.markedBy == markedBy)&&(identical(other.markedAt, markedAt) || other.markedAt == markedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pilgrimId,status,markedBy,markedAt);

@override
String toString() {
  return 'Attendance(pilgrimId: $pilgrimId, status: $status, markedBy: $markedBy, markedAt: $markedAt)';
}


}

/// @nodoc
abstract mixin class _$AttendanceCopyWith<$Res> implements $AttendanceCopyWith<$Res> {
  factory _$AttendanceCopyWith(_Attendance value, $Res Function(_Attendance) _then) = __$AttendanceCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String pilgrimId, AttendanceStatus status, String markedBy,@TimestampConverter() DateTime markedAt
});




}
/// @nodoc
class __$AttendanceCopyWithImpl<$Res>
    implements _$AttendanceCopyWith<$Res> {
  __$AttendanceCopyWithImpl(this._self, this._then);

  final _Attendance _self;
  final $Res Function(_Attendance) _then;

/// Create a copy of Attendance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pilgrimId = null,Object? status = null,Object? markedBy = null,Object? markedAt = null,}) {
  return _then(_Attendance(
pilgrimId: null == pilgrimId ? _self.pilgrimId : pilgrimId // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AttendanceStatus,markedBy: null == markedBy ? _self.markedBy : markedBy // ignore: cast_nullable_to_non_nullable
as String,markedAt: null == markedAt ? _self.markedAt : markedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}


/// @nodoc
mixin _$Milestone {

@JsonKey(includeToJson: false) String get id; MilestoneKey get key; String get labelAr;@TimestampConverter() DateTime get at; String get createdBy;
/// Create a copy of Milestone
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MilestoneCopyWith<Milestone> get copyWith => _$MilestoneCopyWithImpl<Milestone>(this as Milestone, _$identity);

  /// Serializes this Milestone to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Milestone&&(identical(other.id, id) || other.id == id)&&(identical(other.key, key) || other.key == key)&&(identical(other.labelAr, labelAr) || other.labelAr == labelAr)&&(identical(other.at, at) || other.at == at)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,key,labelAr,at,createdBy);

@override
String toString() {
  return 'Milestone(id: $id, key: $key, labelAr: $labelAr, at: $at, createdBy: $createdBy)';
}


}

/// @nodoc
abstract mixin class $MilestoneCopyWith<$Res>  {
  factory $MilestoneCopyWith(Milestone value, $Res Function(Milestone) _then) = _$MilestoneCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, MilestoneKey key, String labelAr,@TimestampConverter() DateTime at, String createdBy
});




}
/// @nodoc
class _$MilestoneCopyWithImpl<$Res>
    implements $MilestoneCopyWith<$Res> {
  _$MilestoneCopyWithImpl(this._self, this._then);

  final Milestone _self;
  final $Res Function(Milestone) _then;

/// Create a copy of Milestone
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? key = null,Object? labelAr = null,Object? at = null,Object? createdBy = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as MilestoneKey,labelAr: null == labelAr ? _self.labelAr : labelAr // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Milestone].
extension MilestonePatterns on Milestone {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Milestone value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Milestone() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Milestone value)  $default,){
final _that = this;
switch (_that) {
case _Milestone():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Milestone value)?  $default,){
final _that = this;
switch (_that) {
case _Milestone() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  MilestoneKey key,  String labelAr, @TimestampConverter()  DateTime at,  String createdBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Milestone() when $default != null:
return $default(_that.id,_that.key,_that.labelAr,_that.at,_that.createdBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  MilestoneKey key,  String labelAr, @TimestampConverter()  DateTime at,  String createdBy)  $default,) {final _that = this;
switch (_that) {
case _Milestone():
return $default(_that.id,_that.key,_that.labelAr,_that.at,_that.createdBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  MilestoneKey key,  String labelAr, @TimestampConverter()  DateTime at,  String createdBy)?  $default,) {final _that = this;
switch (_that) {
case _Milestone() when $default != null:
return $default(_that.id,_that.key,_that.labelAr,_that.at,_that.createdBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Milestone implements Milestone {
  const _Milestone({@JsonKey(includeToJson: false) this.id = '', required this.key, required this.labelAr, @TimestampConverter() required this.at, required this.createdBy});
  factory _Milestone.fromJson(Map<String, dynamic> json) => _$MilestoneFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  MilestoneKey key;
@override final  String labelAr;
@override@TimestampConverter() final  DateTime at;
@override final  String createdBy;

/// Create a copy of Milestone
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MilestoneCopyWith<_Milestone> get copyWith => __$MilestoneCopyWithImpl<_Milestone>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MilestoneToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Milestone&&(identical(other.id, id) || other.id == id)&&(identical(other.key, key) || other.key == key)&&(identical(other.labelAr, labelAr) || other.labelAr == labelAr)&&(identical(other.at, at) || other.at == at)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,key,labelAr,at,createdBy);

@override
String toString() {
  return 'Milestone(id: $id, key: $key, labelAr: $labelAr, at: $at, createdBy: $createdBy)';
}


}

/// @nodoc
abstract mixin class _$MilestoneCopyWith<$Res> implements $MilestoneCopyWith<$Res> {
  factory _$MilestoneCopyWith(_Milestone value, $Res Function(_Milestone) _then) = __$MilestoneCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, MilestoneKey key, String labelAr,@TimestampConverter() DateTime at, String createdBy
});




}
/// @nodoc
class __$MilestoneCopyWithImpl<$Res>
    implements _$MilestoneCopyWith<$Res> {
  __$MilestoneCopyWithImpl(this._self, this._then);

  final _Milestone _self;
  final $Res Function(_Milestone) _then;

/// Create a copy of Milestone
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? key = null,Object? labelAr = null,Object? at = null,Object? createdBy = null,}) {
  return _then(_Milestone(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as MilestoneKey,labelAr: null == labelAr ? _self.labelAr : labelAr // ignore: cast_nullable_to_non_nullable
as String,at: null == at ? _self.at : at // ignore: cast_nullable_to_non_nullable
as DateTime,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TripPhoto {

@JsonKey(includeToJson: false) String get id; String get path; String? get thumbPath; String get uploadedBy;@TimestampConverter() DateTime get uploadedAt; String? get caption;
/// Create a copy of TripPhoto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TripPhotoCopyWith<TripPhoto> get copyWith => _$TripPhotoCopyWithImpl<TripPhoto>(this as TripPhoto, _$identity);

  /// Serializes this TripPhoto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TripPhoto&&(identical(other.id, id) || other.id == id)&&(identical(other.path, path) || other.path == path)&&(identical(other.thumbPath, thumbPath) || other.thumbPath == thumbPath)&&(identical(other.uploadedBy, uploadedBy) || other.uploadedBy == uploadedBy)&&(identical(other.uploadedAt, uploadedAt) || other.uploadedAt == uploadedAt)&&(identical(other.caption, caption) || other.caption == caption));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,path,thumbPath,uploadedBy,uploadedAt,caption);

@override
String toString() {
  return 'TripPhoto(id: $id, path: $path, thumbPath: $thumbPath, uploadedBy: $uploadedBy, uploadedAt: $uploadedAt, caption: $caption)';
}


}

/// @nodoc
abstract mixin class $TripPhotoCopyWith<$Res>  {
  factory $TripPhotoCopyWith(TripPhoto value, $Res Function(TripPhoto) _then) = _$TripPhotoCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, String path, String? thumbPath, String uploadedBy,@TimestampConverter() DateTime uploadedAt, String? caption
});




}
/// @nodoc
class _$TripPhotoCopyWithImpl<$Res>
    implements $TripPhotoCopyWith<$Res> {
  _$TripPhotoCopyWithImpl(this._self, this._then);

  final TripPhoto _self;
  final $Res Function(TripPhoto) _then;

/// Create a copy of TripPhoto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? path = null,Object? thumbPath = freezed,Object? uploadedBy = null,Object? uploadedAt = null,Object? caption = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,thumbPath: freezed == thumbPath ? _self.thumbPath : thumbPath // ignore: cast_nullable_to_non_nullable
as String?,uploadedBy: null == uploadedBy ? _self.uploadedBy : uploadedBy // ignore: cast_nullable_to_non_nullable
as String,uploadedAt: null == uploadedAt ? _self.uploadedAt : uploadedAt // ignore: cast_nullable_to_non_nullable
as DateTime,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TripPhoto].
extension TripPhotoPatterns on TripPhoto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TripPhoto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TripPhoto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TripPhoto value)  $default,){
final _that = this;
switch (_that) {
case _TripPhoto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TripPhoto value)?  $default,){
final _that = this;
switch (_that) {
case _TripPhoto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String path,  String? thumbPath,  String uploadedBy, @TimestampConverter()  DateTime uploadedAt,  String? caption)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TripPhoto() when $default != null:
return $default(_that.id,_that.path,_that.thumbPath,_that.uploadedBy,_that.uploadedAt,_that.caption);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String path,  String? thumbPath,  String uploadedBy, @TimestampConverter()  DateTime uploadedAt,  String? caption)  $default,) {final _that = this;
switch (_that) {
case _TripPhoto():
return $default(_that.id,_that.path,_that.thumbPath,_that.uploadedBy,_that.uploadedAt,_that.caption);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  String path,  String? thumbPath,  String uploadedBy, @TimestampConverter()  DateTime uploadedAt,  String? caption)?  $default,) {final _that = this;
switch (_that) {
case _TripPhoto() when $default != null:
return $default(_that.id,_that.path,_that.thumbPath,_that.uploadedBy,_that.uploadedAt,_that.caption);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TripPhoto implements TripPhoto {
  const _TripPhoto({@JsonKey(includeToJson: false) this.id = '', required this.path, this.thumbPath, required this.uploadedBy, @TimestampConverter() required this.uploadedAt, this.caption});
  factory _TripPhoto.fromJson(Map<String, dynamic> json) => _$TripPhotoFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  String path;
@override final  String? thumbPath;
@override final  String uploadedBy;
@override@TimestampConverter() final  DateTime uploadedAt;
@override final  String? caption;

/// Create a copy of TripPhoto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TripPhotoCopyWith<_TripPhoto> get copyWith => __$TripPhotoCopyWithImpl<_TripPhoto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TripPhotoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TripPhoto&&(identical(other.id, id) || other.id == id)&&(identical(other.path, path) || other.path == path)&&(identical(other.thumbPath, thumbPath) || other.thumbPath == thumbPath)&&(identical(other.uploadedBy, uploadedBy) || other.uploadedBy == uploadedBy)&&(identical(other.uploadedAt, uploadedAt) || other.uploadedAt == uploadedAt)&&(identical(other.caption, caption) || other.caption == caption));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,path,thumbPath,uploadedBy,uploadedAt,caption);

@override
String toString() {
  return 'TripPhoto(id: $id, path: $path, thumbPath: $thumbPath, uploadedBy: $uploadedBy, uploadedAt: $uploadedAt, caption: $caption)';
}


}

/// @nodoc
abstract mixin class _$TripPhotoCopyWith<$Res> implements $TripPhotoCopyWith<$Res> {
  factory _$TripPhotoCopyWith(_TripPhoto value, $Res Function(_TripPhoto) _then) = __$TripPhotoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, String path, String? thumbPath, String uploadedBy,@TimestampConverter() DateTime uploadedAt, String? caption
});




}
/// @nodoc
class __$TripPhotoCopyWithImpl<$Res>
    implements _$TripPhotoCopyWith<$Res> {
  __$TripPhotoCopyWithImpl(this._self, this._then);

  final _TripPhoto _self;
  final $Res Function(_TripPhoto) _then;

/// Create a copy of TripPhoto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? path = null,Object? thumbPath = freezed,Object? uploadedBy = null,Object? uploadedAt = null,Object? caption = freezed,}) {
  return _then(_TripPhoto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,thumbPath: freezed == thumbPath ? _self.thumbPath : thumbPath // ignore: cast_nullable_to_non_nullable
as String?,uploadedBy: null == uploadedBy ? _self.uploadedBy : uploadedBy // ignore: cast_nullable_to_non_nullable
as String,uploadedAt: null == uploadedAt ? _self.uploadedAt : uploadedAt // ignore: cast_nullable_to_non_nullable
as DateTime,caption: freezed == caption ? _self.caption : caption // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
