import 'package:class_wings_core/class_wings_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';

final _t1 = DateTime(2027, 1, 10, 8);
final _t2 = DateTime(2027, 1, 25, 20);

/// toJson -> fromJson must give back an equal object. The id is not written,
/// so the round trip re-injects it like the repositories do.
void expectRoundTrip<T>(
  T value,
  Map<String, dynamic> Function(T) toJson,
  T Function(Map<String, dynamic>) fromJson, {
  String idField = 'id',
  String id = '',
}) {
  final json = toJson(value);
  expect(json.containsKey(idField), isFalse, reason: '$idField must not be written');
  expect(fromJson({...json, if (id.isNotEmpty) idField: id}), value);
}

void main() {
  final trip = Trip(
    id: 'trip1',
    type: TripType.umrah,
    name: 'عمرة رجب 15 يوم',
    status: TripStatus.published,
    startDate: _t1,
    endDate: _t2,
    seats: 40,
    prices: const RoomPrices(quad: 45000, triple: 50000, double: 58000),
    flights: [
      Flight(
        direction: FlightDirection.return_,
        airline: 'EgyptAir',
        flightNumber: 'MS 640',
        departAt: _t1,
        arriveAt: _t1.add(const Duration(hours: 2)),
        fromAirport: 'CAI',
        toAirport: 'JED',
      ),
    ],
    hotels: [
      Hotel(
        city: HolyCity.makkah,
        name: 'فندق',
        addressAr: 'العزيزية',
        lat: 21.42,
        lng: 39.82,
        checkIn: _t1,
        checkOut: _t2,
      ),
    ],
    program: [const ProgramDay(day: 1, title: 'الوصول')],
    supervisorIds: const TripSupervisors(primary: 'sup1', backup: 'sup2'),
    updatedBy: 'u1',
    updatedAt: _t1,
  );

  test('Trip round-trips and stores enums as plan strings', () {
    final json = trip.toJson();
    expect(json['type'], 'umrah');
    expect(json['status'], 'published');
    expect(json['startDate'], isA<Timestamp>());
    expect((json['flights'] as List).first['direction'], 'return');
    expect(json.containsKey('costs'), isFalse);
    expectRoundTrip(trip, (t) => t.toJson(), Trip.fromJson, id: 'trip1');
  });

  test('TripFinance round-trips', () {
    final f = TripFinance(
      id: 'trip1',
      costs: const TripCosts(
        flightPerPerson: 12000,
        hotelPerPerson: HotelCosts(quad: 9000, triple: 11000, double: 15000),
        other: [OtherCost(label: 'هدايا', amount: 2000)],
      ),
      summary: FinanceSummary(
        revenue: 1,
        totalCost: 1,
        profit: 0,
        profitPerPerson: 0,
        computedAt: _t1,
      ),
    );
    expectRoundTrip(f, (v) => v.toJson(), TripFinance.fromJson, id: 'trip1');
  });

  test('Booking never writes paid/remaining', () {
    final b = Booking.fromJson({
      'id': 'b1',
      'tripId': 'trip1',
      'roomType': 'triple',
      'payerName': 'أحمد',
      'payerPhone': '+201000000001',
      'pilgrimIds': ['p1'],
      'total': 100000,
      'paid': 40000,
      'remaining': 60000,
      'familyToken': 'tok',
    });
    expect(b.paid, 40000);
    expect(b.remainingAmount, 60000);
    final json = b.toJson();
    expect(json.containsKey('paid'), isFalse);
    expect(json.containsKey('remaining'), isFalse);
    expect(b.copyWith(remaining: null, paid: 0).remainingAmount, 100000);
  });

  test('Payment, Pilgrim, documents and types round-trip', () {
    expectRoundTrip(
      Payment(
        amount: 5000,
        paidAt: _t1,
        method: PaymentMethod.transfer,
        receiptPath: 'bookings/b1/receipts/pay1.jpg',
        recordedBy: 'sales1',
        status: PaymentStatus.rejected,
        rejectReason: 'غير واضح',
        reviewedAt: _t2,
      ),
      (v) => v.toJson(),
      Payment.fromJson,
    );
    expectRoundTrip(
      Pilgrim(
        bookingId: 'b1',
        tripId: 'trip1',
        fullNameAr: 'محمد',
        fullNameEn: 'Mohamed',
        gender: Gender.male,
        birthDate: DateTime(1960),
        passportNumber: 'A1',
        passportExpiry: DateTime(2030),
        emergencyContact: const EmergencyContact(name: 'x', phone: 'y', relation: 'ابن'),
        requiredDocumentTypes: const ['passport', 'photo'],
      ),
      (v) => v.toJson(),
      Pilgrim.fromJson,
    );
    expectRoundTrip(
      PilgrimDocument(
        type: 'visa',
        filePath: 'pilgrims/p1/documents/d1.pdf',
        status: DocumentStatus.accepted,
        uploadedBy: UploadedBy.staff,
        uploadedAt: _t1,
      ),
      (v) => v.toJson(),
      PilgrimDocument.fromJson,
    );
    expectRoundTrip(
      const DocumentType(key: 'passport', nameAr: 'جواز السفر', order: 1),
      (v) => v.toJson(),
      DocumentType.fromJson,
    );
  });

  test('Trip activity models round-trip', () {
    final g = Gathering(
      title: 'تجمع',
      type: GatheringType.hotelReturn,
      scheduledAt: _t1,
      createdBy: 'sup1',
    );
    expect(g.toJson()['type'], 'hotel_return');
    expectRoundTrip(g, (v) => v.toJson(), Gathering.fromJson);
    expectRoundTrip(
      Attendance(status: AttendanceStatus.excused, markedBy: 'sup1', markedAt: _t1),
      (v) => v.toJson(),
      Attendance.fromJson,
      idField: 'pilgrimId',
    );
    final m = Milestone(
      key: MilestoneKey.arrivedJeddah,
      labelAr: 'وصلنا جدة',
      at: _t1,
      createdBy: 'sup1',
    );
    expect(m.toJson()['key'], 'arrived_jeddah');
    expectRoundTrip(m, (v) => v.toJson(), Milestone.fromJson);
    expectRoundTrip(
      TripPhoto(path: 'trips/t/photos/1.jpg', uploadedBy: 'sup1', uploadedAt: _t1),
      (v) => v.toJson(),
      TripPhoto.fromJson,
    );
  });

  test('Content, settings, staff and tokens round-trip', () {
    expectRoundTrip(
      const Guide(titleAr: 'دليل', contentType: GuideContentType.pdf, files: ['guides/g/1.pdf']),
      (v) => v.toJson(),
      Guide.fromJson,
    );
    expectRoundTrip(
      Offer(titleAr: 'عرض', validUntil: _t2, published: true),
      (v) => v.toJson(),
      Offer.fromJson,
    );
    expectRoundTrip(
      const AppSettings(
        salesWhatsapp: '+201000000000',
        certificateTemplate: CertificateTemplate(titleAr: 'شهادة'),
      ),
      (v) => v.toJson(),
      AppSettings.fromJson,
    );
    expectRoundTrip(
      const StaffUser(name: 'x', email: 'x@y.z', role: StaffRole.accountant),
      (v) => v.toJson(),
      StaffUser.fromJson,
    );
    expectRoundTrip(
      const Supervisor(name: 's', egyptPhone: '+20', whatsappPhone: WhatsappPhone.saudi),
      (v) => v.toJson(),
      Supervisor.fromJson,
    );
    expectRoundTrip(
      FcmToken(platform: 'ios', updatedAt: _t1),
      (v) => v.toJson(),
      FcmToken.fromJson,
      idField: 'token',
    );
  });

  test('timestamps accept ISO strings (seed data)', () {
    final p = TripPhoto.fromJson({
      'path': 'p',
      'uploadedBy': 'u',
      'uploadedAt': '2027-01-10T08:00:00.000Z',
    });
    expect(p.uploadedAt.isAtSameMomentAs(DateTime.utc(2027, 1, 10, 8)), isTrue);
  });
}
