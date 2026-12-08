import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/session.dart';
import '../features/bookings/presentation/booking_form_screen.dart';
import '../features/bookings/presentation/booking_screen.dart';
import '../features/bookings/presentation/pilgrim_screen.dart';
import '../features/bookings/presentation/trip_bookings_screen.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/content/presentation/guide_form_screen.dart';
import '../features/content/presentation/guides_screen.dart';
import '../features/content/presentation/offer_form_screen.dart';
import '../features/content/presentation/offers_screen.dart';
import '../features/finance/presentation/finance_overview_screen.dart';
import '../features/finance/presentation/trip_finance_screen.dart';
import '../features/payments/presentation/balances_screen.dart';
import '../features/payments/presentation/review_queue_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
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
  static const payments = '/payments';
  static String balances({String? tripId}) => tripId == null ? '/balances' : '/balances?trip=$tripId';
  static const finance = '/finance';
  static String tripFinance(String tripId) => '/trips/$tripId/finance';
  static const guides = '/guides';
  static const newGuide = '/guides/new';
  static String guide(String id) => '/guides/$id';
  static const offers = '/offers';
  static const newOffer = '/offers/new';
  static String offer(String id) => '/offers/$id';
  static const settings = '/settings';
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
      final loc = state.matchedLocation;
      if (loc.startsWith(Routes.staff) && !s.canManageStaff) return Routes.trips;
      if (loc.startsWith(Routes.payments) && !s.canReviewPayments) return Routes.trips;
      // Sales never reach costs or profit (rules deny the data anyway).
      final isFinance = loc.startsWith(Routes.finance) || RegExp(r'^/trips/[^/]+/finance').hasMatch(loc);
      if (isFinance && !s.canSeeFinance) return Routes.trips;
      if (loc == Routes.newGuide && !s.canManageContent) return Routes.guides;
      if (loc == Routes.newOffer && !s.canManageContent) return Routes.offers;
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
                    path: 'finance',
                    builder: (_, state) => TripFinanceScreen(tripId: state.pathParameters['id']!),
                  ),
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
            path: Routes.payments,
            pageBuilder: (_, _) => const NoTransitionPage(child: ReviewQueueScreen()),
          ),
          GoRoute(
            path: '/balances',
            pageBuilder: (_, state) =>
                NoTransitionPage(child: BalancesScreen(tripId: state.uri.queryParameters['trip'])),
          ),
          GoRoute(
            path: Routes.finance,
            pageBuilder: (_, _) => const NoTransitionPage(child: FinanceOverviewScreen()),
          ),
          GoRoute(
            path: Routes.guides,
            pageBuilder: (_, _) => const NoTransitionPage(child: GuidesScreen()),
            routes: [
              GoRoute(path: 'new', builder: (_, _) => const GuideFormScreen()),
              GoRoute(path: ':id', builder: (_, state) => GuideFormScreen(guideId: state.pathParameters['id'])),
            ],
          ),
          GoRoute(
            path: Routes.offers,
            pageBuilder: (_, _) => const NoTransitionPage(child: OffersScreen()),
            routes: [
              GoRoute(path: 'new', builder: (_, _) => const OfferFormScreen()),
              GoRoute(path: ':id', builder: (_, state) => OfferFormScreen(offerId: state.pathParameters['id'])),
            ],
          ),
          GoRoute(
            path: Routes.settings,
            pageBuilder: (_, _) => const NoTransitionPage(child: SettingsScreen()),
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
