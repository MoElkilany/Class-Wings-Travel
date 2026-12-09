import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/session.dart';
import '../features/auth/login_screen.dart';
import '../features/guest/presentation/guide_screens.dart';
import '../features/guest/presentation/offers_screen.dart';
import '../features/guest/presentation/trip_details_screen.dart';
import '../features/guest/presentation/trips_screen.dart';
import '../features/pilgrim/presentation/account_screens.dart';
import '../features/pilgrim/presentation/certificate_screen.dart';
import '../features/pilgrim/presentation/documents_screen.dart';
import '../features/pilgrim/presentation/emergency_screen.dart';
import '../features/pilgrim/presentation/home_screen.dart';
import '../features/pilgrim/presentation/memories_screen.dart';
import '../features/pilgrim/presentation/pilgrim_shell.dart';
import '../features/pilgrim/presentation/trip_screen.dart';
import '../features/pilgrim/presentation/visa_screen.dart';
import '../features/shell/tab_shell.dart';
import '../features/startup/splash_screen.dart';
import '../features/supervisor/presentation/gathering_screen.dart';
import '../features/supervisor/presentation/gatherings_screen.dart';
import '../features/supervisor/presentation/group_screen.dart';
import '../features/supervisor/presentation/supervisor_account_screen.dart';
import '../features/supervisor/presentation/supervisor_shell.dart';
import '../features/supervisor/presentation/supervisor_trip_screen.dart';
import '../features/update/update_checker.dart';
import '../features/update/update_screen.dart';
import '../features/update/version_policy.dart';
import 'routes.dart';

/// Re-runs the redirect when the update check or the session changes.
class _RouterRefresh extends ChangeNotifier {
  _RouterRefresh(Ref ref) {
    ref.listen(startupProvider, (_, _) => notifyListeners());
    ref.listen(sessionProvider, (_, _) => notifyListeners());
  }
}

/// Where the redirect sends [location], given the startup check and session.
/// Splash until both are known → blocking update screen if required → the
/// session's mode (guest / pilgrim / supervisor), never another mode's pages.
String? redirectFor(String location, AsyncValue<UpdateDecision> startup, AsyncValue<MobileSession> session) {
  if (!startup.hasValue || (!session.hasValue && !session.hasError)) {
    return location == Routes.splash ? null : Routes.splash;
  }
  if (startup.requireValue.level == UpdateLevel.required) {
    return location == Routes.update ? null : Routes.update;
  }
  final s = session.value ?? MobileSession.guest;
  final (area, home) = switch (s.role) {
    MobileRole.guest => (Routes.guest, Routes.guestTrips),
    MobileRole.pilgrim => (Routes.pilgrim, Routes.pilgrimHome),
    MobileRole.supervisor => (Routes.supervisor, Routes.supervisorHome),
  };
  return location == area || location.startsWith('$area/') ? null : home;
}

GoRoute _guideRoutes(String base) => GoRoute(
  path: base,
  builder: (_, _) => GuideListScreen(basePath: base),
  routes: [
    GoRoute(
      path: ':id',
      builder: (_, state) => GuideScreen(guideId: state.pathParameters['id']!),
    ),
  ],
);

StatefulShellBranch _branch(GoRoute route) => StatefulShellBranch(routes: [route]);

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _RouterRefresh(ref);
  final router = GoRouter(
    initialLocation: Routes.splash,
    refreshListenable: refresh,
    redirect: (context, state) =>
        redirectFor(state.matchedLocation, ref.read(startupProvider), ref.read(sessionProvider)),
    routes: [
      GoRoute(path: Routes.splash, builder: (_, _) => const SplashScreen()),
      GoRoute(path: Routes.update, builder: (_, _) => const UpdateScreen()),
      GoRoute(path: Routes.guest, redirect: (_, _) => Routes.guestTrips),
      GoRoute(path: Routes.pilgrim, redirect: (_, _) => Routes.pilgrimHome),
      GoRoute(path: Routes.supervisor, redirect: (_, _) => Routes.supervisorHome),

      // ---- guest ----
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => TabShell(shell: shell, items: ModeTabs.guest),
        branches: [
          _branch(
            GoRoute(
              path: Routes.guestTrips,
              builder: (_, _) => const TripsScreen(),
              routes: [
                GoRoute(
                  path: ':id',
                  builder: (_, state) => TripDetailsScreen(tripId: state.pathParameters['id']!),
                ),
              ],
            ),
          ),
          _branch(
            GoRoute(
              path: Routes.guestOffers,
              builder: (_, _) => const OffersScreen(),
              routes: [
                GoRoute(
                  path: 'trip/:id',
                  builder: (_, state) => TripDetailsScreen(tripId: state.pathParameters['id']!),
                ),
              ],
            ),
          ),
          _branch(_guideRoutes(Routes.guestGuide)),
          _branch(GoRoute(path: Routes.guestLogin, builder: (_, _) => const LoginScreen())),
        ],
      ),

      // ---- pilgrim ----
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => PilgrimShell(
          child: TabShell(shell: shell, items: ModeTabs.pilgrim),
        ),
        branches: [
          _branch(
            GoRoute(
              path: Routes.pilgrimHome,
              builder: (_, _) => const PilgrimHomeScreen(),
              routes: [GoRoute(path: 'emergency', builder: (_, _) => const EmergencyScreen())],
            ),
          ),
          _branch(GoRoute(path: Routes.pilgrimTrip, builder: (_, _) => const PilgrimTripScreen())),
          _branch(
            GoRoute(
              path: Routes.pilgrimDocuments,
              builder: (_, _) => const DocumentsScreen(),
              routes: [
                GoRoute(
                  path: 'visa/:pilgrimId',
                  builder: (_, state) => VisaScreen(pilgrimId: state.pathParameters['pilgrimId']!),
                ),
              ],
            ),
          ),
          _branch(_guideRoutes(Routes.pilgrimGuide)),
          _branch(
            GoRoute(
              path: Routes.pilgrimAccount,
              builder: (_, _) => const PilgrimAccountScreen(),
              routes: [
                GoRoute(path: 'data', builder: (_, _) => const PilgrimDataScreen()),
                GoRoute(path: 'payments', builder: (_, _) => const PilgrimPaymentsScreen()),
                GoRoute(
                  path: 'memories',
                  builder: (_, _) => const MemoriesScreen(),
                  routes: [
                    GoRoute(
                      path: 'certificate/:pilgrimId',
                      builder: (_, state) => CertificateScreen(pilgrimId: state.pathParameters['pilgrimId']!),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),

      // ---- supervisor ----
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => SupervisorShell(
          child: TabShell(shell: shell, items: ModeTabs.supervisor),
        ),
        branches: [
          _branch(
            GoRoute(
              path: Routes.supervisorGatherings,
              builder: (_, _) => const GatheringsScreen(),
              routes: [
                GoRoute(path: 'new', builder: (_, _) => const NewGatheringScreen()),
                GoRoute(
                  path: ':gatheringId',
                  builder: (_, state) => GatheringScreen(gatheringId: state.pathParameters['gatheringId']!),
                ),
              ],
            ),
          ),
          _branch(GoRoute(path: Routes.supervisorGroup, builder: (_, _) => const GroupScreen())),
          _branch(GoRoute(path: Routes.supervisorTrip, builder: (_, _) => const SupervisorTripScreen())),
          _branch(GoRoute(path: Routes.supervisorAccount, builder: (_, _) => const SupervisorAccountScreen())),
        ],
      ),
    ],
  );
  ref.onDispose(() {
    router.dispose();
    refresh.dispose();
  });
  return router;
});
