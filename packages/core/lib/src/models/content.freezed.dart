// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'content.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Guide {

@JsonKey(includeToJson: false) String get id; String get titleAr; String? get coverPath; GuideContentType get contentType; List<String> get files; int get order; bool get published;@NullableTimestampConverter() DateTime? get createdAt; String? get createdBy;@NullableTimestampConverter() DateTime? get updatedAt; String? get updatedBy;
/// Create a copy of Guide
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GuideCopyWith<Guide> get copyWith => _$GuideCopyWithImpl<Guide>(this as Guide, _$identity);

  /// Serializes this Guide to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Guide&&(identical(other.id, id) || other.id == id)&&(identical(other.titleAr, titleAr) || other.titleAr == titleAr)&&(identical(other.coverPath, coverPath) || other.coverPath == coverPath)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&const DeepCollectionEquality().equals(other.files, files)&&(identical(other.order, order) || other.order == order)&&(identical(other.published, published) || other.published == published)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,titleAr,coverPath,contentType,const DeepCollectionEquality().hash(files),order,published,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'Guide(id: $id, titleAr: $titleAr, coverPath: $coverPath, contentType: $contentType, files: $files, order: $order, published: $published, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class $GuideCopyWith<$Res>  {
  factory $GuideCopyWith(Guide value, $Res Function(Guide) _then) = _$GuideCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, String titleAr, String? coverPath, GuideContentType contentType, List<String> files, int order, bool published,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});




}
/// @nodoc
class _$GuideCopyWithImpl<$Res>
    implements $GuideCopyWith<$Res> {
  _$GuideCopyWithImpl(this._self, this._then);

  final Guide _self;
  final $Res Function(Guide) _then;

/// Create a copy of Guide
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? titleAr = null,Object? coverPath = freezed,Object? contentType = null,Object? files = null,Object? order = null,Object? published = null,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,coverPath: freezed == coverPath ? _self.coverPath : coverPath // ignore: cast_nullable_to_non_nullable
as String?,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as GuideContentType,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<String>,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,published: null == published ? _self.published : published // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Guide].
extension GuidePatterns on Guide {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Guide value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Guide() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Guide value)  $default,){
final _that = this;
switch (_that) {
case _Guide():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Guide value)?  $default,){
final _that = this;
switch (_that) {
case _Guide() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String titleAr,  String? coverPath,  GuideContentType contentType,  List<String> files,  int order,  bool published, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Guide() when $default != null:
return $default(_that.id,_that.titleAr,_that.coverPath,_that.contentType,_that.files,_that.order,_that.published,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String titleAr,  String? coverPath,  GuideContentType contentType,  List<String> files,  int order,  bool published, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)  $default,) {final _that = this;
switch (_that) {
case _Guide():
return $default(_that.id,_that.titleAr,_that.coverPath,_that.contentType,_that.files,_that.order,_that.published,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  String titleAr,  String? coverPath,  GuideContentType contentType,  List<String> files,  int order,  bool published, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,) {final _that = this;
switch (_that) {
case _Guide() when $default != null:
return $default(_that.id,_that.titleAr,_that.coverPath,_that.contentType,_that.files,_that.order,_that.published,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Guide implements Guide {
  const _Guide({@JsonKey(includeToJson: false) this.id = '', required this.titleAr, this.coverPath, required this.contentType, final  List<String> files = const <String>[], this.order = 0, this.published = false, @NullableTimestampConverter() this.createdAt, this.createdBy, @NullableTimestampConverter() this.updatedAt, this.updatedBy}): _files = files;
  factory _Guide.fromJson(Map<String, dynamic> json) => _$GuideFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  String titleAr;
@override final  String? coverPath;
@override final  GuideContentType contentType;
 final  List<String> _files;
@override@JsonKey() List<String> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}

@override@JsonKey() final  int order;
@override@JsonKey() final  bool published;
@override@NullableTimestampConverter() final  DateTime? createdAt;
@override final  String? createdBy;
@override@NullableTimestampConverter() final  DateTime? updatedAt;
@override final  String? updatedBy;

/// Create a copy of Guide
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GuideCopyWith<_Guide> get copyWith => __$GuideCopyWithImpl<_Guide>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GuideToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Guide&&(identical(other.id, id) || other.id == id)&&(identical(other.titleAr, titleAr) || other.titleAr == titleAr)&&(identical(other.coverPath, coverPath) || other.coverPath == coverPath)&&(identical(other.contentType, contentType) || other.contentType == contentType)&&const DeepCollectionEquality().equals(other._files, _files)&&(identical(other.order, order) || other.order == order)&&(identical(other.published, published) || other.published == published)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,titleAr,coverPath,contentType,const DeepCollectionEquality().hash(_files),order,published,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'Guide(id: $id, titleAr: $titleAr, coverPath: $coverPath, contentType: $contentType, files: $files, order: $order, published: $published, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class _$GuideCopyWith<$Res> implements $GuideCopyWith<$Res> {
  factory _$GuideCopyWith(_Guide value, $Res Function(_Guide) _then) = __$GuideCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, String titleAr, String? coverPath, GuideContentType contentType, List<String> files, int order, bool published,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});




}
/// @nodoc
class __$GuideCopyWithImpl<$Res>
    implements _$GuideCopyWith<$Res> {
  __$GuideCopyWithImpl(this._self, this._then);

  final _Guide _self;
  final $Res Function(_Guide) _then;

/// Create a copy of Guide
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? titleAr = null,Object? coverPath = freezed,Object? contentType = null,Object? files = null,Object? order = null,Object? published = null,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_Guide(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,coverPath: freezed == coverPath ? _self.coverPath : coverPath // ignore: cast_nullable_to_non_nullable
as String?,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as GuideContentType,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<String>,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,published: null == published ? _self.published : published // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Offer {

@JsonKey(includeToJson: false) String get id; String get titleAr; String get body; String? get imagePath; String? get tripId;@NullableTimestampConverter() DateTime? get validUntil; bool get published; int get order;@NullableTimestampConverter() DateTime? get createdAt; String? get createdBy;@NullableTimestampConverter() DateTime? get updatedAt; String? get updatedBy;
/// Create a copy of Offer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfferCopyWith<Offer> get copyWith => _$OfferCopyWithImpl<Offer>(this as Offer, _$identity);

  /// Serializes this Offer to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Offer&&(identical(other.id, id) || other.id == id)&&(identical(other.titleAr, titleAr) || other.titleAr == titleAr)&&(identical(other.body, body) || other.body == body)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.validUntil, validUntil) || other.validUntil == validUntil)&&(identical(other.published, published) || other.published == published)&&(identical(other.order, order) || other.order == order)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,titleAr,body,imagePath,tripId,validUntil,published,order,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'Offer(id: $id, titleAr: $titleAr, body: $body, imagePath: $imagePath, tripId: $tripId, validUntil: $validUntil, published: $published, order: $order, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class $OfferCopyWith<$Res>  {
  factory $OfferCopyWith(Offer value, $Res Function(Offer) _then) = _$OfferCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, String titleAr, String body, String? imagePath, String? tripId,@NullableTimestampConverter() DateTime? validUntil, bool published, int order,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});




}
/// @nodoc
class _$OfferCopyWithImpl<$Res>
    implements $OfferCopyWith<$Res> {
  _$OfferCopyWithImpl(this._self, this._then);

  final Offer _self;
  final $Res Function(Offer) _then;

/// Create a copy of Offer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? titleAr = null,Object? body = null,Object? imagePath = freezed,Object? tripId = freezed,Object? validUntil = freezed,Object? published = null,Object? order = null,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,tripId: freezed == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String?,validUntil: freezed == validUntil ? _self.validUntil : validUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,published: null == published ? _self.published : published // ignore: cast_nullable_to_non_nullable
as bool,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Offer].
extension OfferPatterns on Offer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Offer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Offer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Offer value)  $default,){
final _that = this;
switch (_that) {
case _Offer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Offer value)?  $default,){
final _that = this;
switch (_that) {
case _Offer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String titleAr,  String body,  String? imagePath,  String? tripId, @NullableTimestampConverter()  DateTime? validUntil,  bool published,  int order, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Offer() when $default != null:
return $default(_that.id,_that.titleAr,_that.body,_that.imagePath,_that.tripId,_that.validUntil,_that.published,_that.order,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String titleAr,  String body,  String? imagePath,  String? tripId, @NullableTimestampConverter()  DateTime? validUntil,  bool published,  int order, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)  $default,) {final _that = this;
switch (_that) {
case _Offer():
return $default(_that.id,_that.titleAr,_that.body,_that.imagePath,_that.tripId,_that.validUntil,_that.published,_that.order,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  String titleAr,  String body,  String? imagePath,  String? tripId, @NullableTimestampConverter()  DateTime? validUntil,  bool published,  int order, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,) {final _that = this;
switch (_that) {
case _Offer() when $default != null:
return $default(_that.id,_that.titleAr,_that.body,_that.imagePath,_that.tripId,_that.validUntil,_that.published,_that.order,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Offer implements Offer {
  const _Offer({@JsonKey(includeToJson: false) this.id = '', required this.titleAr, this.body = '', this.imagePath, this.tripId, @NullableTimestampConverter() this.validUntil, this.published = false, this.order = 0, @NullableTimestampConverter() this.createdAt, this.createdBy, @NullableTimestampConverter() this.updatedAt, this.updatedBy});
  factory _Offer.fromJson(Map<String, dynamic> json) => _$OfferFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  String titleAr;
@override@JsonKey() final  String body;
@override final  String? imagePath;
@override final  String? tripId;
@override@NullableTimestampConverter() final  DateTime? validUntil;
@override@JsonKey() final  bool published;
@override@JsonKey() final  int order;
@override@NullableTimestampConverter() final  DateTime? createdAt;
@override final  String? createdBy;
@override@NullableTimestampConverter() final  DateTime? updatedAt;
@override final  String? updatedBy;

/// Create a copy of Offer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfferCopyWith<_Offer> get copyWith => __$OfferCopyWithImpl<_Offer>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$OfferToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Offer&&(identical(other.id, id) || other.id == id)&&(identical(other.titleAr, titleAr) || other.titleAr == titleAr)&&(identical(other.body, body) || other.body == body)&&(identical(other.imagePath, imagePath) || other.imagePath == imagePath)&&(identical(other.tripId, tripId) || other.tripId == tripId)&&(identical(other.validUntil, validUntil) || other.validUntil == validUntil)&&(identical(other.published, published) || other.published == published)&&(identical(other.order, order) || other.order == order)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,titleAr,body,imagePath,tripId,validUntil,published,order,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'Offer(id: $id, titleAr: $titleAr, body: $body, imagePath: $imagePath, tripId: $tripId, validUntil: $validUntil, published: $published, order: $order, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class _$OfferCopyWith<$Res> implements $OfferCopyWith<$Res> {
  factory _$OfferCopyWith(_Offer value, $Res Function(_Offer) _then) = __$OfferCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, String titleAr, String body, String? imagePath, String? tripId,@NullableTimestampConverter() DateTime? validUntil, bool published, int order,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});




}
/// @nodoc
class __$OfferCopyWithImpl<$Res>
    implements _$OfferCopyWith<$Res> {
  __$OfferCopyWithImpl(this._self, this._then);

  final _Offer _self;
  final $Res Function(_Offer) _then;

/// Create a copy of Offer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? titleAr = null,Object? body = null,Object? imagePath = freezed,Object? tripId = freezed,Object? validUntil = freezed,Object? published = null,Object? order = null,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_Offer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as String,imagePath: freezed == imagePath ? _self.imagePath : imagePath // ignore: cast_nullable_to_non_nullable
as String?,tripId: freezed == tripId ? _self.tripId : tripId // ignore: cast_nullable_to_non_nullable
as String?,validUntil: freezed == validUntil ? _self.validUntil : validUntil // ignore: cast_nullable_to_non_nullable
as DateTime?,published: null == published ? _self.published : published // ignore: cast_nullable_to_non_nullable
as bool,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AppSettings {

 String get salesWhatsapp; String get embassyPhone; String get ambulancePhone; CertificateTemplate get certificateTemplate;@NullableTimestampConverter() DateTime? get createdAt; String? get createdBy;@NullableTimestampConverter() DateTime? get updatedAt; String? get updatedBy;
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<AppSettings> get copyWith => _$AppSettingsCopyWithImpl<AppSettings>(this as AppSettings, _$identity);

  /// Serializes this AppSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettings&&(identical(other.salesWhatsapp, salesWhatsapp) || other.salesWhatsapp == salesWhatsapp)&&(identical(other.embassyPhone, embassyPhone) || other.embassyPhone == embassyPhone)&&(identical(other.ambulancePhone, ambulancePhone) || other.ambulancePhone == ambulancePhone)&&(identical(other.certificateTemplate, certificateTemplate) || other.certificateTemplate == certificateTemplate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,salesWhatsapp,embassyPhone,ambulancePhone,certificateTemplate,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'AppSettings(salesWhatsapp: $salesWhatsapp, embassyPhone: $embassyPhone, ambulancePhone: $ambulancePhone, certificateTemplate: $certificateTemplate, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class $AppSettingsCopyWith<$Res>  {
  factory $AppSettingsCopyWith(AppSettings value, $Res Function(AppSettings) _then) = _$AppSettingsCopyWithImpl;
@useResult
$Res call({
 String salesWhatsapp, String embassyPhone, String ambulancePhone, CertificateTemplate certificateTemplate,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});


$CertificateTemplateCopyWith<$Res> get certificateTemplate;

}
/// @nodoc
class _$AppSettingsCopyWithImpl<$Res>
    implements $AppSettingsCopyWith<$Res> {
  _$AppSettingsCopyWithImpl(this._self, this._then);

  final AppSettings _self;
  final $Res Function(AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? salesWhatsapp = null,Object? embassyPhone = null,Object? ambulancePhone = null,Object? certificateTemplate = null,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_self.copyWith(
salesWhatsapp: null == salesWhatsapp ? _self.salesWhatsapp : salesWhatsapp // ignore: cast_nullable_to_non_nullable
as String,embassyPhone: null == embassyPhone ? _self.embassyPhone : embassyPhone // ignore: cast_nullable_to_non_nullable
as String,ambulancePhone: null == ambulancePhone ? _self.ambulancePhone : ambulancePhone // ignore: cast_nullable_to_non_nullable
as String,certificateTemplate: null == certificateTemplate ? _self.certificateTemplate : certificateTemplate // ignore: cast_nullable_to_non_nullable
as CertificateTemplate,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CertificateTemplateCopyWith<$Res> get certificateTemplate {
  
  return $CertificateTemplateCopyWith<$Res>(_self.certificateTemplate, (value) {
    return _then(_self.copyWith(certificateTemplate: value));
  });
}
}


/// Adds pattern-matching-related methods to [AppSettings].
extension AppSettingsPatterns on AppSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppSettings value)  $default,){
final _that = this;
switch (_that) {
case _AppSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String salesWhatsapp,  String embassyPhone,  String ambulancePhone,  CertificateTemplate certificateTemplate, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.salesWhatsapp,_that.embassyPhone,_that.ambulancePhone,_that.certificateTemplate,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String salesWhatsapp,  String embassyPhone,  String ambulancePhone,  CertificateTemplate certificateTemplate, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)  $default,) {final _that = this;
switch (_that) {
case _AppSettings():
return $default(_that.salesWhatsapp,_that.embassyPhone,_that.ambulancePhone,_that.certificateTemplate,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String salesWhatsapp,  String embassyPhone,  String ambulancePhone,  CertificateTemplate certificateTemplate, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.salesWhatsapp,_that.embassyPhone,_that.ambulancePhone,_that.certificateTemplate,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppSettings implements AppSettings {
  const _AppSettings({this.salesWhatsapp = '', this.embassyPhone = '', this.ambulancePhone = '', this.certificateTemplate = const CertificateTemplate(), @NullableTimestampConverter() this.createdAt, this.createdBy, @NullableTimestampConverter() this.updatedAt, this.updatedBy});
  factory _AppSettings.fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);

@override@JsonKey() final  String salesWhatsapp;
@override@JsonKey() final  String embassyPhone;
@override@JsonKey() final  String ambulancePhone;
@override@JsonKey() final  CertificateTemplate certificateTemplate;
@override@NullableTimestampConverter() final  DateTime? createdAt;
@override final  String? createdBy;
@override@NullableTimestampConverter() final  DateTime? updatedAt;
@override final  String? updatedBy;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsCopyWith<_AppSettings> get copyWith => __$AppSettingsCopyWithImpl<_AppSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettings&&(identical(other.salesWhatsapp, salesWhatsapp) || other.salesWhatsapp == salesWhatsapp)&&(identical(other.embassyPhone, embassyPhone) || other.embassyPhone == embassyPhone)&&(identical(other.ambulancePhone, ambulancePhone) || other.ambulancePhone == ambulancePhone)&&(identical(other.certificateTemplate, certificateTemplate) || other.certificateTemplate == certificateTemplate)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,salesWhatsapp,embassyPhone,ambulancePhone,certificateTemplate,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'AppSettings(salesWhatsapp: $salesWhatsapp, embassyPhone: $embassyPhone, ambulancePhone: $ambulancePhone, certificateTemplate: $certificateTemplate, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsCopyWith<$Res> implements $AppSettingsCopyWith<$Res> {
  factory _$AppSettingsCopyWith(_AppSettings value, $Res Function(_AppSettings) _then) = __$AppSettingsCopyWithImpl;
@override @useResult
$Res call({
 String salesWhatsapp, String embassyPhone, String ambulancePhone, CertificateTemplate certificateTemplate,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});


@override $CertificateTemplateCopyWith<$Res> get certificateTemplate;

}
/// @nodoc
class __$AppSettingsCopyWithImpl<$Res>
    implements _$AppSettingsCopyWith<$Res> {
  __$AppSettingsCopyWithImpl(this._self, this._then);

  final _AppSettings _self;
  final $Res Function(_AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? salesWhatsapp = null,Object? embassyPhone = null,Object? ambulancePhone = null,Object? certificateTemplate = null,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_AppSettings(
salesWhatsapp: null == salesWhatsapp ? _self.salesWhatsapp : salesWhatsapp // ignore: cast_nullable_to_non_nullable
as String,embassyPhone: null == embassyPhone ? _self.embassyPhone : embassyPhone // ignore: cast_nullable_to_non_nullable
as String,ambulancePhone: null == ambulancePhone ? _self.ambulancePhone : ambulancePhone // ignore: cast_nullable_to_non_nullable
as String,certificateTemplate: null == certificateTemplate ? _self.certificateTemplate : certificateTemplate // ignore: cast_nullable_to_non_nullable
as CertificateTemplate,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CertificateTemplateCopyWith<$Res> get certificateTemplate {
  
  return $CertificateTemplateCopyWith<$Res>(_self.certificateTemplate, (value) {
    return _then(_self.copyWith(certificateTemplate: value));
  });
}
}


/// @nodoc
mixin _$CertificateTemplate {

 String get titleAr; String get bodyAr;
/// Create a copy of CertificateTemplate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CertificateTemplateCopyWith<CertificateTemplate> get copyWith => _$CertificateTemplateCopyWithImpl<CertificateTemplate>(this as CertificateTemplate, _$identity);

  /// Serializes this CertificateTemplate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CertificateTemplate&&(identical(other.titleAr, titleAr) || other.titleAr == titleAr)&&(identical(other.bodyAr, bodyAr) || other.bodyAr == bodyAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,titleAr,bodyAr);

@override
String toString() {
  return 'CertificateTemplate(titleAr: $titleAr, bodyAr: $bodyAr)';
}


}

/// @nodoc
abstract mixin class $CertificateTemplateCopyWith<$Res>  {
  factory $CertificateTemplateCopyWith(CertificateTemplate value, $Res Function(CertificateTemplate) _then) = _$CertificateTemplateCopyWithImpl;
@useResult
$Res call({
 String titleAr, String bodyAr
});




}
/// @nodoc
class _$CertificateTemplateCopyWithImpl<$Res>
    implements $CertificateTemplateCopyWith<$Res> {
  _$CertificateTemplateCopyWithImpl(this._self, this._then);

  final CertificateTemplate _self;
  final $Res Function(CertificateTemplate) _then;

/// Create a copy of CertificateTemplate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? titleAr = null,Object? bodyAr = null,}) {
  return _then(_self.copyWith(
titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,bodyAr: null == bodyAr ? _self.bodyAr : bodyAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CertificateTemplate].
extension CertificateTemplatePatterns on CertificateTemplate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CertificateTemplate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CertificateTemplate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CertificateTemplate value)  $default,){
final _that = this;
switch (_that) {
case _CertificateTemplate():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CertificateTemplate value)?  $default,){
final _that = this;
switch (_that) {
case _CertificateTemplate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String titleAr,  String bodyAr)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CertificateTemplate() when $default != null:
return $default(_that.titleAr,_that.bodyAr);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String titleAr,  String bodyAr)  $default,) {final _that = this;
switch (_that) {
case _CertificateTemplate():
return $default(_that.titleAr,_that.bodyAr);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String titleAr,  String bodyAr)?  $default,) {final _that = this;
switch (_that) {
case _CertificateTemplate() when $default != null:
return $default(_that.titleAr,_that.bodyAr);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CertificateTemplate implements CertificateTemplate {
  const _CertificateTemplate({this.titleAr = '', this.bodyAr = ''});
  factory _CertificateTemplate.fromJson(Map<String, dynamic> json) => _$CertificateTemplateFromJson(json);

@override@JsonKey() final  String titleAr;
@override@JsonKey() final  String bodyAr;

/// Create a copy of CertificateTemplate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CertificateTemplateCopyWith<_CertificateTemplate> get copyWith => __$CertificateTemplateCopyWithImpl<_CertificateTemplate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CertificateTemplateToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CertificateTemplate&&(identical(other.titleAr, titleAr) || other.titleAr == titleAr)&&(identical(other.bodyAr, bodyAr) || other.bodyAr == bodyAr));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,titleAr,bodyAr);

@override
String toString() {
  return 'CertificateTemplate(titleAr: $titleAr, bodyAr: $bodyAr)';
}


}

/// @nodoc
abstract mixin class _$CertificateTemplateCopyWith<$Res> implements $CertificateTemplateCopyWith<$Res> {
  factory _$CertificateTemplateCopyWith(_CertificateTemplate value, $Res Function(_CertificateTemplate) _then) = __$CertificateTemplateCopyWithImpl;
@override @useResult
$Res call({
 String titleAr, String bodyAr
});




}
/// @nodoc
class __$CertificateTemplateCopyWithImpl<$Res>
    implements _$CertificateTemplateCopyWith<$Res> {
  __$CertificateTemplateCopyWithImpl(this._self, this._then);

  final _CertificateTemplate _self;
  final $Res Function(_CertificateTemplate) _then;

/// Create a copy of CertificateTemplate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? titleAr = null,Object? bodyAr = null,}) {
  return _then(_CertificateTemplate(
titleAr: null == titleAr ? _self.titleAr : titleAr // ignore: cast_nullable_to_non_nullable
as String,bodyAr: null == bodyAr ? _self.bodyAr : bodyAr // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$StaffUser {

@JsonKey(includeToJson: false) String get id; String get name; String get email; StaffRole get role; bool get active;@NullableTimestampConverter() DateTime? get createdAt; String? get createdBy;@NullableTimestampConverter() DateTime? get updatedAt; String? get updatedBy;
/// Create a copy of StaffUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffUserCopyWith<StaffUser> get copyWith => _$StaffUserCopyWithImpl<StaffUser>(this as StaffUser, _$identity);

  /// Serializes this StaffUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffUser&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.active, active) || other.active == active)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,role,active,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'StaffUser(id: $id, name: $name, email: $email, role: $role, active: $active, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class $StaffUserCopyWith<$Res>  {
  factory $StaffUserCopyWith(StaffUser value, $Res Function(StaffUser) _then) = _$StaffUserCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String id, String name, String email, StaffRole role, bool active,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});




}
/// @nodoc
class _$StaffUserCopyWithImpl<$Res>
    implements $StaffUserCopyWith<$Res> {
  _$StaffUserCopyWithImpl(this._self, this._then);

  final StaffUser _self;
  final $Res Function(StaffUser) _then;

/// Create a copy of StaffUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? email = null,Object? role = null,Object? active = null,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as StaffRole,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffUser].
extension StaffUserPatterns on StaffUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StaffUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StaffUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StaffUser value)  $default,){
final _that = this;
switch (_that) {
case _StaffUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StaffUser value)?  $default,){
final _that = this;
switch (_that) {
case _StaffUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String name,  String email,  StaffRole role,  bool active, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StaffUser() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.role,_that.active,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String id,  String name,  String email,  StaffRole role,  bool active, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)  $default,) {final _that = this;
switch (_that) {
case _StaffUser():
return $default(_that.id,_that.name,_that.email,_that.role,_that.active,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String id,  String name,  String email,  StaffRole role,  bool active, @NullableTimestampConverter()  DateTime? createdAt,  String? createdBy, @NullableTimestampConverter()  DateTime? updatedAt,  String? updatedBy)?  $default,) {final _that = this;
switch (_that) {
case _StaffUser() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.role,_that.active,_that.createdAt,_that.createdBy,_that.updatedAt,_that.updatedBy);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StaffUser implements StaffUser {
  const _StaffUser({@JsonKey(includeToJson: false) this.id = '', required this.name, required this.email, required this.role, this.active = true, @NullableTimestampConverter() this.createdAt, this.createdBy, @NullableTimestampConverter() this.updatedAt, this.updatedBy});
  factory _StaffUser.fromJson(Map<String, dynamic> json) => _$StaffUserFromJson(json);

@override@JsonKey(includeToJson: false) final  String id;
@override final  String name;
@override final  String email;
@override final  StaffRole role;
@override@JsonKey() final  bool active;
@override@NullableTimestampConverter() final  DateTime? createdAt;
@override final  String? createdBy;
@override@NullableTimestampConverter() final  DateTime? updatedAt;
@override final  String? updatedBy;

/// Create a copy of StaffUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StaffUserCopyWith<_StaffUser> get copyWith => __$StaffUserCopyWithImpl<_StaffUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StaffUserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StaffUser&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.role, role) || other.role == role)&&(identical(other.active, active) || other.active == active)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.createdBy, createdBy) || other.createdBy == createdBy)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,email,role,active,createdAt,createdBy,updatedAt,updatedBy);

@override
String toString() {
  return 'StaffUser(id: $id, name: $name, email: $email, role: $role, active: $active, createdAt: $createdAt, createdBy: $createdBy, updatedAt: $updatedAt, updatedBy: $updatedBy)';
}


}

/// @nodoc
abstract mixin class _$StaffUserCopyWith<$Res> implements $StaffUserCopyWith<$Res> {
  factory _$StaffUserCopyWith(_StaffUser value, $Res Function(_StaffUser) _then) = __$StaffUserCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String id, String name, String email, StaffRole role, bool active,@NullableTimestampConverter() DateTime? createdAt, String? createdBy,@NullableTimestampConverter() DateTime? updatedAt, String? updatedBy
});




}
/// @nodoc
class __$StaffUserCopyWithImpl<$Res>
    implements _$StaffUserCopyWith<$Res> {
  __$StaffUserCopyWithImpl(this._self, this._then);

  final _StaffUser _self;
  final $Res Function(_StaffUser) _then;

/// Create a copy of StaffUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? email = null,Object? role = null,Object? active = null,Object? createdAt = freezed,Object? createdBy = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,}) {
  return _then(_StaffUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as StaffRole,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,createdBy: freezed == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$FcmToken {

@JsonKey(includeToJson: false) String get token; String get platform;@TimestampConverter() DateTime get updatedAt;
/// Create a copy of FcmToken
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FcmTokenCopyWith<FcmToken> get copyWith => _$FcmTokenCopyWithImpl<FcmToken>(this as FcmToken, _$identity);

  /// Serializes this FcmToken to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FcmToken&&(identical(other.token, token) || other.token == token)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,platform,updatedAt);

@override
String toString() {
  return 'FcmToken(token: $token, platform: $platform, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $FcmTokenCopyWith<$Res>  {
  factory $FcmTokenCopyWith(FcmToken value, $Res Function(FcmToken) _then) = _$FcmTokenCopyWithImpl;
@useResult
$Res call({
@JsonKey(includeToJson: false) String token, String platform,@TimestampConverter() DateTime updatedAt
});




}
/// @nodoc
class _$FcmTokenCopyWithImpl<$Res>
    implements $FcmTokenCopyWith<$Res> {
  _$FcmTokenCopyWithImpl(this._self, this._then);

  final FcmToken _self;
  final $Res Function(FcmToken) _then;

/// Create a copy of FcmToken
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? platform = null,Object? updatedAt = null,}) {
  return _then(_self.copyWith(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [FcmToken].
extension FcmTokenPatterns on FcmToken {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FcmToken value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FcmToken() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FcmToken value)  $default,){
final _that = this;
switch (_that) {
case _FcmToken():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FcmToken value)?  $default,){
final _that = this;
switch (_that) {
case _FcmToken() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String token,  String platform, @TimestampConverter()  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FcmToken() when $default != null:
return $default(_that.token,_that.platform,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(includeToJson: false)  String token,  String platform, @TimestampConverter()  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _FcmToken():
return $default(_that.token,_that.platform,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(includeToJson: false)  String token,  String platform, @TimestampConverter()  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _FcmToken() when $default != null:
return $default(_that.token,_that.platform,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FcmToken implements FcmToken {
  const _FcmToken({@JsonKey(includeToJson: false) this.token = '', required this.platform, @TimestampConverter() required this.updatedAt});
  factory _FcmToken.fromJson(Map<String, dynamic> json) => _$FcmTokenFromJson(json);

@override@JsonKey(includeToJson: false) final  String token;
@override final  String platform;
@override@TimestampConverter() final  DateTime updatedAt;

/// Create a copy of FcmToken
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FcmTokenCopyWith<_FcmToken> get copyWith => __$FcmTokenCopyWithImpl<_FcmToken>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FcmTokenToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FcmToken&&(identical(other.token, token) || other.token == token)&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,platform,updatedAt);

@override
String toString() {
  return 'FcmToken(token: $token, platform: $platform, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$FcmTokenCopyWith<$Res> implements $FcmTokenCopyWith<$Res> {
  factory _$FcmTokenCopyWith(_FcmToken value, $Res Function(_FcmToken) _then) = __$FcmTokenCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(includeToJson: false) String token, String platform,@TimestampConverter() DateTime updatedAt
});




}
/// @nodoc
class __$FcmTokenCopyWithImpl<$Res>
    implements _$FcmTokenCopyWith<$Res> {
  __$FcmTokenCopyWithImpl(this._self, this._then);

  final _FcmToken _self;
  final $Res Function(_FcmToken) _then;

/// Create a copy of FcmToken
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? platform = null,Object? updatedAt = null,}) {
  return _then(_FcmToken(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as String,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
