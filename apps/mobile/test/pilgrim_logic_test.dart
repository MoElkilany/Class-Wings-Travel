import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_mobile/app/routes.dart';
import 'package:class_wings_mobile/core/session.dart';
import 'package:class_wings_mobile/features/pilgrim/domain/pilgrim_logic.dart';
import 'package:flutter_test/flutter_test.dart';

Hotel hotel(String name, DateTime inDay, DateTime outDay, {String? mapsUrl}) => Hotel(
  city: HolyCity.makkah,
  name: name,
  addressAr: '',
  lat: 21.42,
  lng: 39.82,
  checkIn: inDay,
  checkOut: outDay,
  mapsUrl: mapsUrl,
);

Trip trip({List<ProgramDay> program = const [], List<Flight> flights = const []}) => Trip(
  id: 't',
  type: TripType.umrah,
  name: 'x',
  status: TripStatus.published,
  startDate: DateTime(2027, 1, 10, 9),
  endDate: DateTime(2027, 1, 25, 22),
  seats: 1,
  prices: const RoomPrices(quad: 1, triple: 1, double: 1),
  program: program,
  flights: flights,
  supervisorIds: const TripSupervisors(primary: 's'),
);

PilgrimDocument visa(DocumentStatus s, {String? file = 'pilgrims/p/documents/visa.pdf'}) =>
    PilgrimDocument(type: 'visa', status: s, filePath: file, uploadedAt: DateTime(2026, 12, 1));

void main() {
  final t = trip();

  group('phase / countdown', () {
    test('before, during (both end days included) and after, by calendar day', () {
      expect(PilgrimLogic.phase(t, DateTime(2027, 1, 9, 23, 59)), TripPhase.before);
      expect(PilgrimLogic.phase(t, DateTime(2027, 1, 10, 1)), TripPhase.during);
      expect(PilgrimLogic.phase(t, DateTime(2027, 1, 25, 23)), TripPhase.during);
      expect(PilgrimLogic.phase(t, DateTime(2027, 1, 26)), TripPhase.after);
    });

    test('days until departure ignore the time of day', () {
      expect(PilgrimLogic.daysUntil(t, DateTime(2027, 1, 1, 23)), 9);
      expect(PilgrimLogic.daysUntil(t, DateTime(2027, 1, 10, 20)), 0);
    });

    test('day X of Y matches how the agency counts the trip, and never runs past it', () {
      expect(PilgrimLogic.totalDays(t), 15);
      expect(PilgrimLogic.dayOfTrip(t, DateTime(2027, 1, 10)), 1);
      expect(PilgrimLogic.dayOfTrip(t, DateTime(2027, 1, 12)), 3);
      expect(PilgrimLogic.dayOfTrip(t, DateTime(2027, 1, 25)), 15);
    });
  });

  group('currentHotel', () {
    final makkah = hotel('makkah', DateTime(2027, 1, 10), DateTime(2027, 1, 17));
    final madinah = hotel('madinah', DateTime(2027, 1, 17), DateTime(2027, 1, 25));

    test('the hotel covering today, the new one on a transfer day', () {
      expect(PilgrimLogic.currentHotel([madinah, makkah], DateTime(2027, 1, 12))?.name, 'makkah');
      expect(PilgrimLogic.currentHotel([madinah, makkah], DateTime(2027, 1, 17, 8))?.name, 'madinah');
    });

    test('before the trip the first hotel, after it the last; none without hotels', () {
      expect(PilgrimLogic.currentHotel([madinah, makkah], DateTime(2027, 1, 1))?.name, 'makkah');
      expect(PilgrimLogic.currentHotel([madinah, makkah], DateTime(2027, 2, 1))?.name, 'madinah');
      expect(PilgrimLogic.currentHotel([], DateTime(2027, 1, 12)), isNull);
    });
  });

  test('todayProgram prefers an explicit date, else the day number', () {
    final p = trip(
      program: [
        const ProgramDay(day: 1, title: 'سفر'),
        ProgramDay(day: 2, title: 'عمرة', date: DateTime(2027, 1, 12)),
        const ProgramDay(day: 4, title: 'زيارات'),
      ],
    );
    expect(PilgrimLogic.todayProgram(p, DateTime(2027, 1, 10))?.title, 'سفر');
    expect(PilgrimLogic.todayProgram(p, DateTime(2027, 1, 12))?.title, 'عمرة');
    expect(PilgrimLogic.todayProgram(p, DateTime(2027, 1, 13, 15))?.title, 'زيارات');
    expect(PilgrimLogic.todayProgram(p, DateTime(2027, 1, 14)), isNull);
  });

  group('sosNumber', () {
    const both = Supervisor(id: 'a', name: 'a', egyptPhone: '+2010', saudiPhone: '+9665');
    const egyptOnly = Supervisor(id: 'b', name: 'b', egyptPhone: '+2011');
    const blank = Supervisor(id: 'c', name: 'c', egyptPhone: ' ', saudiPhone: '');

    test("primary's Saudi number, then their Egyptian one, then the backup's", () {
      expect(PilgrimLogic.sosNumber(both, egyptOnly), '+9665');
      expect(PilgrimLogic.sosNumber(egyptOnly, both), '+2011');
      expect(PilgrimLogic.sosNumber(null, both), '+9665');
      expect(PilgrimLogic.sosNumber(blank, egyptOnly), '+2011');
      expect(PilgrimLogic.sosNumber(blank, null), isNull);
    });
  });

  test('mapsLink uses the hotel link when valid, else a search on its location', () {
    expect(
      PilgrimLogic.mapsLink(
        hotel('h', DateTime(2027), DateTime(2027), mapsUrl: 'https://maps.app.goo.gl/x'),
      ).toString(),
      'https://maps.app.goo.gl/x',
    );
    final fallback = PilgrimLogic.mapsLink(hotel('h', DateTime(2027), DateTime(2027), mapsUrl: 'not a link'));
    expect(fallback.host, 'www.google.com');
    expect(fallback.queryParameters['query'], '21.42,39.82');
  });

  test('visasReady needs every pilgrim to have an accepted visa file', () {
    expect(PilgrimLogic.visasReady([]), isFalse);
    expect(PilgrimLogic.visasReady([visa(DocumentStatus.accepted)]), isTrue);
    expect(PilgrimLogic.visasReady([visa(DocumentStatus.accepted), null]), isFalse);
    expect(PilgrimLogic.visasReady([visa(DocumentStatus.accepted, file: null)]), isFalse);
    expect(PilgrimLogic.visasReady([visa(DocumentStatus.pending)]), isFalse);
  });

  group('nextStep', () {
    final flight = Flight(
      direction: FlightDirection.outbound,
      airline: 'a',
      flightNumber: '1',
      departAt: DateTime(2027, 1, 10, 9),
      arriveAt: DateTime(2027, 1, 10, 11),
      fromAirport: 'CAI',
      toAirport: 'JED',
    );
    final tf = trip(
      flights: [flight],
      program: const [ProgramDay(day: 2, title: 'عمرة')],
    );
    NextStep step(DateTime now, {int docs = 0, int remaining = 0, bool visas = true}) =>
        PilgrimLogic.nextStep(trip: tf, now: now, docsNeeded: docs, remaining: remaining, visasReady: visas);
    final early = DateTime(2026, 12, 1);

    test('before the trip: documents, then balance, then visa, then airport', () {
      expect(step(early, docs: 2, remaining: 5, visas: false).kind, NextStepKind.documents);
      expect(step(early, docs: 2).count, 2);
      expect(step(early, remaining: 5, visas: false).kind, NextStepKind.payment);
      expect(step(early, remaining: 5).count, 5);
      expect(step(early, visas: false).kind, NextStepKind.visaPending);
      expect(step(early).kind, NextStepKind.visaReady);
      final airport = step(DateTime(2027, 1, 7));
      expect(airport.kind, NextStepKind.airport);
      expect(airport.flight, flight);
    });

    test("during the trip: today's program; after it: the closing message", () {
      final today = step(DateTime(2027, 1, 11), docs: 1, remaining: 9);
      expect(today.kind, NextStepKind.today);
      expect(today.program?.title, 'عمرة');
      expect(step(DateTime(2027, 2, 1)).kind, NextStepKind.ended);
    });
  });

  group('routeForPush', () {
    const pilgrim = MobileSession(role: MobileRole.pilgrim, uid: 'pilgrim_b', bookingId: 'b', tripId: 't');
    const supervisor = MobileSession(role: MobileRole.supervisor, uid: 'supervisor_s', supervisorId: 's');

    test('pilgrim pushes open the matching tab or screen', () {
      expect(PilgrimLogic.routeForPush({'screen': 'payments'}, pilgrim), Routes.pilgrimPayments);
      expect(PilgrimLogic.routeForPush({'screen': 'documents', 'pilgrimId': 'p'}, pilgrim), Routes.pilgrimDocuments);
      expect(PilgrimLogic.routeForPush({'screen': 'visa', 'pilgrimId': 'p1'}, pilgrim), Routes.pilgrimVisa('p1'));
      expect(PilgrimLogic.routeForPush({'screen': 'visa'}, pilgrim), Routes.pilgrimDocuments);
      expect(PilgrimLogic.routeForPush({'screen': 'trip'}, pilgrim), Routes.pilgrimTrip);
      expect(PilgrimLogic.routeForPush({}, pilgrim), Routes.pilgrimHome);
    });

    test('guests only follow offer pushes; supervisors land on their home', () {
      expect(PilgrimLogic.routeForPush({'screen': 'offers'}, MobileSession.guest), Routes.guestOffers);
      expect(PilgrimLogic.routeForPush({'screen': 'payments'}, MobileSession.guest), isNull);
      expect(PilgrimLogic.routeForPush({'screen': 'payments'}, supervisor), Routes.supervisorHome);
    });
  });
}
