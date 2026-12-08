import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_dashboard/core/session.dart';
import 'package:class_wings_dashboard/features/supervisors/data/supervisor_providers.dart';
import 'package:class_wings_dashboard/features/trips/data/trip_providers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

StaffSession sessionFor(StaffRole role) =>
    StaffSession(uid: 'u_${role.name}', email: '${role.name}@t.test', role: role);

final sampleTrips = [
  Trip(
    id: 't1',
    type: TripType.umrah,
    name: 'عمرة رجب',
    status: TripStatus.published,
    startDate: DateTime(2027, 1, 10),
    endDate: DateTime(2027, 1, 25),
    seats: 40,
    prices: const RoomPrices(quad: 45000, triple: 50000, double: 58000),
    supervisorIds: const TripSupervisors(primary: 'sup1'),
  ),
  Trip(
    id: 't2',
    type: TripType.umrah,
    name: 'عمرة شعبان',
    startDate: DateTime(2027, 2, 5),
    endDate: DateTime(2027, 2, 15),
    seats: 30,
    prices: const RoomPrices(quad: 40000, triple: 44000, double: 52000),
    supervisorIds: const TripSupervisors(primary: 'sup1'),
  ),
];

const sampleSupervisors = [
  Supervisor(id: 'sup1', name: 'الشيخ محمود', egyptPhone: '+201001112233', saudiPhone: '+966501112233'),
];

/// Pumps [child] inside the real app shell config with faked data.
Future<void> pumpScreen(
  WidgetTester tester,
  Widget child, {
  required StaffRole role,
  List<Override> overrides = const [],
}) async {
  tester.view.physicalSize = const Size(1400, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(routes: [GoRoute(path: '/', builder: (_, _) => child)]);
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sessionProvider.overrideWith((ref) async => sessionFor(role)),
        tripsProvider.overrideWith((ref) => Stream.value(sampleTrips)),
        supervisorsProvider.overrideWith((ref) => Stream.value(sampleSupervisors)),
        ...overrides,
      ],
      child: ClassWingsCupertinoApp(title: 'test', routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
}
