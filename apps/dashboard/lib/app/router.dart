import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/session.dart';
import '../features/bookings/presentation/booking_form_screen.dart';
import '../features/bookings/presentation/booking_screen.dart';
import '../features/bookings/presentation/pilgrim_screen.dart';
import '../features/bookings/presentation/trip_bookings_screen.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/shell/presentation/dashboard_shell.dart';
import '../features/staff/presentation/staff_screen.dart';
import '../features/supervisors/presentation/supervisor_form_screen.dart';
import '../features/supervisors/presentation/supervisors_screen.dart';
import '../features/trips/presentation/trip_form_screen.dart';
import '../features/trips/presentation/trips_screen.dart';

abstract final class Routes {
  static const login = '/login';
  static const trips = '/trips';
  static const newTrip = '/trips/new';
  static String trip(String id) => '/trips/$id';
  static String tripBookings(String tripId) => '/trips/$tripId/bookings';
  static String newBooking(String tripId) => '/trips/$tripId/bookings/new';
  static String booking(String tripId, String bookingId) => '/trips/$tripId/bookings/$bookingId';
  static String editBooking(String tripId, String bookingId) =>
      '/trips/$tripId/bookings/$bookingId/edit';
  static String newPilgrim(String tripId, String bookingId) =>
      '/trips/$tripId/bookings/$bookingId/pilgrims/new';
  static String pilgrim(String tripId, String bookingId, String pilgrimId) =>
      '/trips/$tripId/bookings/$bookingId/pilgrims/$pilgrimId';
  static const supervisors = '/supervisors';
  static const newSupervisor = '/supervisors/new';
  static String supervisor(String id) => '/supervisors/$id';
  static const staff = '/staff';
}

/// Re-runs the redirect whenever the session changes.
class _SessionListenable extends ChangeNotifier {
  _SessionListenable(Ref ref) {
    ref.listen(sessionProvider, (_, _) => notifyListeners());
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _SessionListenable(ref);
  final router = GoRouter(
    initialLocation: Routes.trips,
    refreshListenable: refresh,
    redirect: (context, state) {
      final session = ref.read(sessionProvider);
      if (session.isLoading) return null;
      final s = session.value;
      final atLogin = state.matchedLocation == Routes.login;
      if (s == null) return atLogin ? null : Routes.login;
      if (atLogin) return Routes.trips;
      if (state.matchedLocation.startsWith(Routes.staff) && !s.canManageStaff) {
        return Routes.trips;
      }
      return null;
    },
    routes: [
      GoRoute(path: Routes.login, builder: (_, _) => const LoginScreen()),
      ShellRoute(
        builder: (context, state, child) =>
            DashboardShell(location: state.matchedLocation, child: child),
        routes: [
          GoRoute(
            path: Routes.trips,
            pageBuilder: (_, _) => const NoTransitionPage(child: TripsScreen()),
            routes: [
              GoRoute(path: 'new', builder: (_, _) => const TripFormScreen()),
              GoRoute(
                path: ':id',
                builder: (_, state) => TripFormScreen(tripId: state.pathParameters['id']),
                routes: [
                  GoRoute(
                    path: 'bookings',
                    builder: (_, state) => TripBookingsScreen(tripId: state.pathParameters['id']!),
                    routes: [
                      GoRoute(
                        path: 'new',
                        builder: (_, state) => BookingFormScreen(tripId: state.pathParameters['id']!),
                      ),
                      GoRoute(
                        path: ':bookingId',
                        builder: (_, state) => BookingScreen(
                          tripId: state.pathParameters['id']!,
                          bookingId: state.pathParameters['bookingId']!,
                        ),
                        routes: [
                          GoRoute(
                            path: 'edit',
                            builder: (_, state) => BookingFormScreen(
                              tripId: state.pathParameters['id']!,
                              bookingId: state.pathParameters['bookingId'],
                            ),
                          ),
                          GoRoute(
                            path: 'pilgrims/:pilgrimId',
                            builder: (_, state) {
                              final pilgrimId = state.pathParameters['pilgrimId']!;
                              return PilgrimScreen(
                                tripId: state.pathParameters['id']!,
                                bookingId: state.pathParameters['bookingId']!,
                                pilgrimId: pilgrimId == 'new' ? null : pilgrimId,
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: Routes.supervisors,
            pageBuilder: (_, _) => const NoTransitionPage(child: SupervisorsScreen()),
            routes: [
              GoRoute(path: 'new', builder: (_, _) => const SupervisorFormScreen()),
              GoRoute(
                path: ':id',
                builder: (_, state) =>
                    SupervisorFormScreen(supervisorId: state.pathParameters['id']),
              ),
            ],
          ),
          GoRoute(
            path: Routes.staff,
            pageBuilder: (_, _) => const NoTransitionPage(child: StaffScreen()),
          ),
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
