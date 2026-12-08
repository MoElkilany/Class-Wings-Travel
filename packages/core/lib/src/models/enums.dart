import 'package:json_annotation/json_annotation.dart';

// Every enum is stored in Firestore as the snake_case string from the plan.

@JsonEnum(fieldRename: FieldRename.snake)
enum TripType { umrah, hajj }

@JsonEnum(fieldRename: FieldRename.snake)
enum TripStatus { draft, published, ongoing, completed }

@JsonEnum(fieldRename: FieldRename.snake)
enum RoomType { quad, triple, double }

@JsonEnum(fieldRename: FieldRename.snake)
enum FlightDirection {
  outbound,
  @JsonValue('return')
  return_,
}

@JsonEnum(fieldRename: FieldRename.snake)
enum HolyCity { makkah, madinah }

@JsonEnum(fieldRename: FieldRename.snake)
enum WhatsappPhone { egypt, saudi }

@JsonEnum(fieldRename: FieldRename.snake)
enum BookingStatus { active, cancelled }

@JsonEnum(fieldRename: FieldRename.snake)
enum PaymentMethod { cash, transfer, other }

@JsonEnum(fieldRename: FieldRename.snake)
enum PaymentStatus { pending, approved, rejected }

@JsonEnum(fieldRename: FieldRename.snake)
enum Gender { male, female }

@JsonEnum(fieldRename: FieldRename.snake)
enum DocumentStatus { missing, pending, accepted, rejected }

@JsonEnum(fieldRename: FieldRename.snake)
enum UploadedBy { staff, pilgrim }

@JsonEnum(fieldRename: FieldRename.snake)
enum GatheringType { visit, bus, airport, hotelReturn, other }

@JsonEnum(fieldRename: FieldRename.snake)
enum GatheringStatus { open, closed }

@JsonEnum(fieldRename: FieldRename.snake)
enum AttendanceStatus { present, absent, excused }

@JsonEnum(fieldRename: FieldRename.snake)
enum MilestoneKey {
  airport,
  arrivedJeddah,
  hotelMakkah,
  umrahDone,
  toMadinah,
  hotelMadinah,
  @JsonValue('return')
  return_,
  custom,
}

@JsonEnum(fieldRename: FieldRename.snake)
enum GuideContentType { images, pdf }

/// Roles stored in Firebase Auth custom claims (`role`).
@JsonEnum(fieldRename: FieldRename.snake)
enum UserRole { owner, accountant, sales, supervisor, pilgrim }

/// Roles that can exist as dashboard staff accounts (`users/{uid}`).
@JsonEnum(fieldRename: FieldRename.snake)
enum StaffRole { owner, accountant, sales }
