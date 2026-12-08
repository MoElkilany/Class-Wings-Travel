import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

/// Firestore [Timestamp] <-> [DateTime]. Also accepts ISO strings and
/// milliseconds so seed data and tests can use plain JSON.
class TimestampConverter implements JsonConverter<DateTime, Object> {
  const TimestampConverter();

  @override
  DateTime fromJson(Object json) => _toDate(json);

  @override
  Object toJson(DateTime date) => Timestamp.fromDate(date);
}

class NullableTimestampConverter implements JsonConverter<DateTime?, Object?> {
  const NullableTimestampConverter();

  @override
  DateTime? fromJson(Object? json) => json == null ? null : _toDate(json);

  @override
  Object? toJson(DateTime? date) => date == null ? null : Timestamp.fromDate(date);
}

DateTime _toDate(Object json) {
  return switch (json) {
    Timestamp t => t.toDate(),
    DateTime d => d,
    String s => DateTime.parse(s),
    int ms => DateTime.fromMillisecondsSinceEpoch(ms),
    _ => throw ArgumentError('Unsupported timestamp value: $json'),
  };
}
