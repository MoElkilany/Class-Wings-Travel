import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';

/// All trips (staff), newest first.
final tripsProvider = StreamProvider<List<Trip>>((ref) {
  return ref.watch(tripRepositoryProvider).watchAll().map(
        (list) => [...list]..sort((a, b) => b.startDate.compareTo(a.startDate)),
      );
});

final tripProvider = StreamProvider.family<Trip?, String>(
  (ref, id) => ref.watch(tripRepositoryProvider).watch(id),
);

/// Status filter on the trips list (null = all).
final tripStatusFilterProvider = NotifierProvider<TripStatusFilter, TripStatus?>(TripStatusFilter.new);

class TripStatusFilter extends Notifier<TripStatus?> {
  @override
  TripStatus? build() => null;

  void set(TripStatus? status) => state = status;
}
