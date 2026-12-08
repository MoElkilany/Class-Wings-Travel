import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';

/// `tripFinance/{tripId}` — owner + accountant only (rules enforce it; the
/// screens using this are also hidden from sales).
final tripFinanceProvider = StreamProvider.family<TripFinance?, String>(
  (ref, tripId) => ref.watch(tripFinanceRepositoryProvider).watch(tripId),
);

final allTripFinanceProvider = StreamProvider<Map<String, TripFinance>>(
  (ref) => ref.watch(tripFinanceRepositoryProvider).watchAll().map((l) => {for (final f in l) f.id: f}),
);

/// Every booking, grouped by trip (finance overview).
final bookingsByTripProvider = StreamProvider<Map<String, List<Booking>>>((ref) {
  return ref.watch(bookingRepositoryProvider).watchAll().map((list) {
    final map = <String, List<Booking>>{};
    for (final b in list) {
      map.putIfAbsent(b.tripId, () => []).add(b);
    }
    return map;
  });
});
