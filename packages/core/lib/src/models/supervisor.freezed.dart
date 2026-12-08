// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'supervisor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Supervisor {

@JsonKey(includeToJson: false) String get id; String get name; String? get photoUrl; String get egyptPhone; String? get saudiPhone; WhatsappPhone get whatsappPhone; bool get active; String? get authUid;@NullableTimestampConverter() DateTime? get createdAt; String? get createdBy;@NullableTimestampConverter() DateTime? get updatedAt; String? get updatedBy;
/// Create a copy of Supervisor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SupervisorCopyWith<Supervisor> get copyWith => _$SupervisorCopyWithImpl<Supervisor>(this as Supervisor, _$identity);

  /// Serializes this Supervisor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Supervisor&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.egyptPhone, egyptPhone) || other.egyptPhone == egyptPhone)&&(identical(other.saudiPhone, saudiPhone) || other.saudiPhone == saudiPhone)&&(identical(other.whatsappPhone, whatsappPhone) || other.whatsappPhone == whatsappPhone)&&(identical(other.active, active) || other.active == active)&&(identical(other.authUid, authUid) || other.authUid == authUid)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,photoUrl,egyptPhone,saudiPhone,whatsappPhone,active,authUid,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'Supervisor(id: $id, name: $name, photoUrl: $photoUrl, egyptPhone: $egyptPhone, saudiPhone: $saudiPhone, whatsappPhone: $whatsappPhone, active: $active, authUid: $authUid, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class $SupervisorCopyWith<$Res>  {
  factory $SupervisorCopyWith(Supervisor value, $Res Function(Supervisor) _then) = _$SupervisorCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, String name, String? photoUrl, String egyptPhone, String? saudiPhone, WhatsappPhone whatsappPhone, bool active, String? authUid,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});




}
/// @nodoc
class _$SupervisorCopyWithImpl<$Res>
    implements $SupervisorCopyWith<$Res> {
  _$SupervisorCopyWithImpl(this._self, this._then);

  final Supervisor _self;
  final $Res Function(Supervisor) _then;

/// Create a copy of Supervisor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? photoUrl = freezed,Object? egyptPhone = null,Object? saudiPhone = freezed,Object? whatsappPhone = null,Object? active = null,Object? authUid = freezed,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,egyptPhone: null == egyptPhone ? _self.egyptPhone : egyptPhone // ignore: cast_nullable_to_non_nullable
as String,saudiPhone: freezed == saudiPhone ? _self.saudiPhone : saudiPhone // ignore: cast_nullable_to_non_nullable
as String?,whatsappPhone: null == whatsappPhone ? _self.whatsappPhone : whatsappPhone // ignore: cast_nullable_to_non_nullable
as WhatsappPhone,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,authUid: freezed == authUid ? _self.authUid : authUid // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Supervisor].
extension SupervisorPatterns on Supervisor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Supervisor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Supervisor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Supervisor value)  $default,){
final _that = this;
switch (_that) {
case _Supervisor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Supervisor value)?  $default,){
final _that = this;
switch (_that) {
case _Supervisor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String name,  String? photoUrl,  String egyptPhone,  String? saudiPhone,  WhatsappPhone whatsappPhone,  bool active,  String? authUid, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Supervisor() when $default != null:
return $default(_that.id,_that.name,_that.photoUrl,_that.egyptPhone,_that.saudiPhone,_that.whatsappPhone,_that.active,_that.authUid,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String name,  String? photoUrl,  String egyptPhone,  String? saudiPhone,  WhatsappPhone whatsappPhone,  bool active,  String? authUid, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)  $default,) {final _that = this;
switch (_that) {
case _Supervisor():
return $default(_that.id,_that.name,_that.photoUrl,_that.egyptPhone,_that.saudiPhone,_that.whatsappPhone,_that.active,_that.authUid,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  String name,  String? photoUrl,  String egyptPhone,  String? saudiPhone,  WhatsappPhone whatsappPhone,  bool active,  String? authUid, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,) {final _that = this;
switch (_that) {
case _Supervisor() when $default != null:
return $default(_that.id,_that.name,_that.photoUrl,_that.egyptPhone,_that.saudiPhone,_that.whatsappPhone,_that.active,_that.authUid,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Supervisor implements Supervisor {
  const _Supervisor({@JsonKey(includeToJson: false) this.id = '', required this.name, this.photoUrl, required this.egyptPhone, this.saudiPhone, this.whatsappPhone = WhatsappPhone.egypt, this.active = true, this.authUid, @NullableTimestampConverter() this.createdAt, this.createdBy, @NullableTimestampConverter() this.updatedAt, this.updatedBy});
  factory _Supervisor.fromJson(Map<String, dynamic> json) => _$SupervisorFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  String name;
@override final  String? photoUrl;
@override final  String egyptPhone;
@override final  String? saudiPhone;
@override@JsonKey() final  WhatsappPhone whatsappPhone;
@override@JsonKey() final  bool active;
@override final  String? authUid;
@override@NullableTimestampConverter() final  DateTime? createdAt;
@override final  String? createdBy;
@override@NullableTimestampConverter() final  DateTime? updatedAt;
@override final  String? updatedBy;

/// Create a copy of Supervisor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SupervisorCopyWith<_Supervisor> get copyWith => __$SupervisorCopyWithImpl<_Supervisor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SupervisorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Supervisor&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.photoUrl, photoUrl) || other.photoUrl == photoUrl)&&(identical(other.egyptPhone, egyptPhone) || other.egyptPhone == egyptPhone)&&(identical(other.saudiPhone, saudiPhone) || other.saudiPhone == saudiPhone)&&(identical(other.whatsappPhone, whatsappPhone) || other.whatsappPhone == whatsappPhone)&&(identical(other.active, active) || other.active == active)&&(identical(other.authUid, authUid) || other.authUid == authUid)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,photoUrl,egyptPhone,saudiPhone,whatsappPhone,active,authUid,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'Supervisor(id: $id, name: $name, photoUrl: $photoUrl, egyptPhone: $egyptPhone, saudiPhone: $saudiPhone, whatsappPhone: $whatsappPhone, active: $active, authUid: $authUid, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class _$SupervisorCopyWith<$Res> implements $SupervisorCopyWith<$Res> {
  factory _$SupervisorCopyWith(_Supervisor value, $Res Function(_Supervisor) _then) = __$SupervisorCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, String name, String? photoUrl, String egyptPhone, String? saudiPhone, WhatsappPhone whatsappPhone, bool active, String? authUid,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});




}
/// @nodoc
class __$SupervisorCopyWithImpl<$Res>
    implements _$SupervisorCopyWith<$Res> {
  __$SupervisorCopyWithImpl(this._self, this._then);

  final _Supervisor _self;
  final $Res Function(_Supervisor) _then;

/// Create a copy of Supervisor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? photoUrl = freezed,Object? egyptPhone = null,Object? saudiPhone = freezed,Object? whatsappPhone = null,Object? active = null,Object? authUid = freezed,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_Supervisor(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,photoUrl: freezed == photoUrl ? _self.photoUrl : photoUrl // ignore: cast_nullable_to_non_nullable
as String?,egyptPhone: null == egyptPhone ? _self.egyptPhone : egyptPhone // ignore: cast_nullable_to_non_nullable
as String,saudiPhone: freezed == saudiPhone ? _self.saudiPhone : saudiPhone // ignore: cast_nullable_to_non_nullable
as String?,whatsappPhone: null == whatsappPhone ? _self.whatsappPhone : whatsappPhone // ignore: cast_nullable_to_non_nullable
as WhatsappPhone,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,authUid: freezed == authUid ? _self.authUid : authUid // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
