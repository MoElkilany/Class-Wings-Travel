import 'dart:async';
import 'dart:io';

import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_mobile/app/router.dart';
import 'package:class_wings_mobile/core/providers.dart';
import 'package:class_wings_mobile/core/session.dart';
import 'package:class_wings_mobile/core/file_cache.dart';
import 'package:class_wings_mobile/features/auth/access_code_login.dart';
import 'package:class_wings_mobile/features/guest/guest_providers.dart';
import 'package:class_wings_mobile/features/pilgrim/data/document_picker.dart';
import 'package:class_wings_mobile/features/pilgrim/data/document_uploader.dart';
import 'package:class_wings_mobile/features/pilgrim/pilgrim_providers.dart';
import 'package:class_wings_mobile/features/pilgrim/presentation/home_screen.dart';
import 'package:class_wings_mobile/features/pilgrim/presentation/pilgrim_widgets.dart';
import 'package:class_wings_mobile/features/push/push_service.dart';
import 'package:class_wings_mobile/features/update/update_checker.dart';
import 'package:class_wings_mobile/features/update/version_policy.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:share_plus/share_plus.dart';

final trip = Trip(
  id: 't1',
  type: TripType.umrah,
  name: 'عمرة رجب ١٥ يوم',
  status: TripStatus.published,
  startDate: DateTime(2027, 1, 10),
  endDate: DateTime(2027, 1, 24),
  seats: 40,
  description: 'رحلة مميزة',
  prices: const RoomPrices(quad: 45000, triple: 50000, double: 58000),
  hotels: [
    Hotel(
      city: HolyCity.makkah,
      name: 'فندق الصفوة',
      addressAr: 'العزيزية',
      lat: 21.4,
      lng: 39.8,
      checkIn: DateTime(2027, 1, 11),
      checkOut: DateTime(2027, 1, 18),
    ),
  ],
  program: const [
    ProgramDay(day: 2, title: 'أداء العمرة'),
    ProgramDay(day: 1, title: 'السفر إلى جدة'),
  ],
  flights: [
    Flight(
      direction: FlightDirection.outbound,
      airline: 'مصر للطيران',
      flightNumber: 'MS671',
      departAt: DateTime(2027, 1, 10, 9),
      arriveAt: DateTime(2027, 1, 10, 11),
      fromAirport: 'CAI',
      toAirport: 'JED',
    ),
  ],
  supervisorIds: const TripSupervisors(primary: 's1', backup: 's2'),
  assemblyPoint: 'صالة ٣',
);

final booking = Booking(
  id: 'b1',
  tripId: 't1',
  roomType: RoomType.double,
  payerName: 'أحمد محمد',
  payerPhone: '+201011111111',
  pilgrimIds: const ['p2', 'p1'],
  total: 116000,
  paid: 50000,
  remaining: 66000,
  familyToken: 'fam123',
);

final pilgrimA = Pilgrim(
  id: 'p1',
  bookingId: 'b1',
  tripId: 't1',
  fullNameAr: 'أحمد محمد',
  fullNameEn: 'Ahmed Mohamed',
  gender: Gender.male,
  birthDate: DateTime(1960, 5, 1),
  passportNumber: 'A111',
  passportExpiry: DateTime(2030, 1, 1),
  requiredDocumentTypes: const ['passport', 'photo'],
);

final pilgrimB = Pilgrim(
  id: 'p2',
  bookingId: 'b1',
  tripId: 't1',
  fullNameAr: 'منى علي',
  fullNameEn: 'Mona Ali',
  gender: Gender.female,
  birthDate: DateTime(1962, 3, 1),
  passportNumber: 'B222',
  passportExpiry: DateTime(2027, 3, 1), // < trip end + 6 months
  requiredDocumentTypes: const ['passport'],
);

const documentTypes = [
  DocumentType(id: 'passport', key: 'passport', nameAr: 'جواز السفر', order: 1),
  DocumentType(id: 'photo', key: 'photo', nameAr: 'صورة شخصية', acceptsPdf: false, order: 2),
];

const supervisor1 = Supervisor(id: 's1', name: 'الشيخ خالد', egyptPhone: '+201001112233', saudiPhone: '+966501112233');
const supervisor2 = Supervisor(id: 's2', name: 'أستاذ سامي', egyptPhone: '+201002223344');

final payments = [
  Payment(
    id: 'pay1',
    amount: 50000,
    paidAt: DateTime(2026, 11, 1),
    method: PaymentMethod.cash,
    receiptPath: 'bookings/b1/receipts/pay1.jpg',
    status: PaymentStatus.approved,
    recordedBy: 'sales',
  ),
  Payment(
    id: 'pay2',
    amount: 10000,
    paidAt: DateTime(2026, 12, 1),
    method: PaymentMethod.transfer,
    receiptPath: 'bookings/b1/receipts/pay2.jpg',
    status: PaymentStatus.rejected,
    rejectReason: 'الإيصال مش واضح',
    recordedBy: 'sales',
  ),
];

const pilgrimSession = MobileSession(role: MobileRole.pilgrim, uid: 'pilgrim_b1', bookingId: 'b1', tripId: 't1');

final offers = [
  Offer(id: 'o1', titleAr: 'خصم الحجز المبكر', body: 'خصم ٢٠٠٠ جنيه', tripId: 't1', published: true),
  Offer(id: 'old', titleAr: 'عرض منتهي', published: true, validUntil: DateTime(2020, 1, 1)),
];

const guides = [
  Guide(
    id: 'g1',
    titleAr: 'خطوات العمرة',
    contentType: GuideContentType.images,
    files: ['guides/g1/1.jpg'],
    published: true,
  ),
  Guide(id: 'g2', titleAr: 'دليل فاضي', contentType: GuideContentType.images, published: true),
];

class FakeLogin implements AccessCodeLogin {
  FakeLogin(this.sessions);

  final StreamController<MobileSession> sessions;
  final calls = <(String, String)>[];
  String? failWith;

  @override
  Future<void> signIn({required String phone, required String code}) async {
    calls.add((phone, code));
    if (failWith != null) throw LoginException(failWith!);
    sessions.add(
      code.startsWith('S')
          ? const MobileSession(role: MobileRole.supervisor, uid: 'supervisor_s1', supervisorId: 's1')
          : const MobileSession(role: MobileRole.pilgrim, uid: 'pilgrim_b1', bookingId: 'b1', tripId: 't1'),
    );
  }

  @override
  Future<void> signOut() async => sessions.add(MobileSession.guest);
}

/// No files on the device and no network: every cached file fails.
class OfflineFileCache implements FileCache {
  final requested = <String>[];

  @override
  Future<File> get(String path, {String version = ''}) async {
    requested.add(path);
    throw StateError('offline');
  }

  @override
  Future<File?> peek(String path, {String version = ''}) async => null;
}

class FakeUploader implements DocumentUploader {
  final calls = <(String, String, String, int, bool)>[];

  @override
  Future<void> upload({
    required String pilgrimId,
    required String type,
    required Uint8List bytes,
    required String ext,
    required bool exists,
  }) async => calls.add((pilgrimId, type, ext, bytes.length, exists));
}

class FakePush implements PushService {
  final started = <MobileSession>[];
  var ended = 0;

  @override
  Future<void> subscribeToOffers() async {}

  @override
  Future<void> startSession(MobileSession session) async => started.add(session);

  @override
  Future<void> endSession() async => ended++;

  @override
  Stream<Map<String, Object?>> get taps => const Stream.empty();

  @override
  Future<Map<String, Object?>?> initialTap() async => null;
}

class Harness {
  Harness({this.initialSession = MobileSession.guest});

  final MobileSession initialSession;
  final sessions = StreamController<MobileSession>.broadcast();
  late final login = FakeLogin(sessions);
  final launched = <Uri>[];
  final shared = <ShareParams>[];
  final files = OfflineFileCache();
  final uploader = FakeUploader();
  final push = FakePush();
  UpdateDecision decision = UpdateDecision.none;
  String salesWhatsapp = '+201001234567';
  DateTime now = DateTime(2027, 1, 1, 10);
  Map<String, Map<String, PilgrimDocument>> docs = {};
  PickedDocument? picked;

  Future<void> pump(WidgetTester tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    addTearDown(sessions.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          startupProvider.overrideWith((ref) async => decision),
          sessionProvider.overrideWith((ref) async* {
            yield initialSession;
            yield* sessions.stream;
          }),
          accessCodeLoginProvider.overrideWithValue(login),
          publishedTripsProvider.overrideWith((ref) => Stream.value([trip])),
          tripProvider.overrideWith((ref, id) => Stream.value(id == trip.id ? trip : null)),
          liveOffersProvider.overrideWith(
            (ref) => Stream.value(offers.where((o) => o.isLive(DateTime.now())).toList()),
          ),
          publishedGuidesProvider.overrideWith((ref) => Stream.value(guides.where((g) => g.hasContent).toList())),
          appSettingsProvider.overrideWith((ref) => Stream.value(AppSettings(salesWhatsapp: salesWhatsapp))),
          urlLauncherProvider.overrideWithValue((uri) async {
            launched.add(uri);
            return true;
          }),
          // Pilgrim mode.
          myBookingProvider.overrideWith((ref) => Stream.value(booking)),
          myTripProvider.overrideWith((ref) => Stream.value(trip)),
          myPilgrimsProvider.overrideWith((ref) => Stream.value([pilgrimB, pilgrimA])),
          supervisorProvider.overrideWith(
            (ref, id) => Stream.value(switch (id) {
              's1' => supervisor1,
              's2' => supervisor2,
              _ => null,
            }),
          ),
          documentTypesProvider.overrideWith((ref) => Stream.value(documentTypes)),
          pilgrimDocumentsProvider.overrideWith((ref, id) => Stream.value(docs[id] ?? const {})),
          myPaymentsProvider.overrideWith((ref) => Stream.value(payments)),
          tripPhotosProvider.overrideWith((ref) => Stream.value(const [])),
          fileCacheProvider.overrideWithValue(files),
          documentUploaderProvider.overrideWithValue(uploader),
          documentPickerProvider.overrideWithValue((source, {required allowImages}) async => picked),
          shareProvider.overrideWithValue((p) async => shared.add(p)),
          clockProvider.overrideWithValue(() => now),
          pushServiceProvider.overrideWithValue(push),
        ],
        child: Consumer(
          builder: (context, ref, _) => ClassWingsCupertinoApp(title: 'test', routerConfig: ref.watch(routerProvider)),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }
}

Future<void> tapText(WidgetTester tester, String text, {bool contains = false}) async {
  final f = contains ? find.textContaining(text) : find.text(text);
  await tester.ensureVisible(f.first);
  await tester.pumpAndSettle();
  await tester.tap(f.first);
  await tester.pumpAndSettle();
}

/// Tab bar label (the tab bar is the last place the label appears).
Future<void> tapTab(WidgetTester tester, String label) async {
  await tester.tap(find.descendant(of: find.byType(CupertinoTabBar), matching: find.text(label)));
  await tester.pumpAndSettle();
}
