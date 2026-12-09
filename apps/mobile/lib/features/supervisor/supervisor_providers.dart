import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/session.dart';
import 'domain/supervisor_logic.dart';

// All Firestore streams: with persistence on they keep working offline, and
// marks written offline show at once and sync on reconnect. The backup
// supervisor watches the same docs, so both see one live state.

/// The signed-in supervisor's session (null outside supervisor mode).
final supervisorSessionProvider = Provider<MobileSession?>((ref) {
  final s = ref.watch(sessionProvider).value;
  return s != null && s.role == MobileRole.supervisor ? s : null;
});

final mySupervisorIdProvider = Provider<String?>((ref) => ref.watch(supervisorSessionProvider)?.supervisorId);

final mySupervisorProfileProvider = StreamProvider<Supervisor?>((ref) {
  final id = ref.watch(mySupervisorIdProvider);
  if (id == null) return Stream.value(null);
  return ref.watch(supervisorRepositoryProvider).watch(id);
});

/// Trips the supervisor is assigned to (primary or backup), by start date.
final assignedTripsProvider = StreamProvider<List<Trip>>((ref) {
  final id = ref.watch(mySupervisorIdProvider);
  if (id == null) return Stream.value(const []);
  return ref
      .watch(tripRepositoryProvider)
      .watchForSupervisor(id)
      .map((list) => [...list]..sort((a, b) => a.startDate.compareTo(b.startDate)));
});

/// A trip the supervisor picked by hand (حسابي → رحلاتي); null = automatic.
class SelectedTrip extends Notifier<String?> {
  @override
  String? build() => null;

  void select(String? id) => state = id;
}

final selectedTripProvider = NotifierProvider<SelectedTrip, String?>(SelectedTrip.new);

/// The trip every supervisor tab works on.
final currentTripProvider = Provider<AsyncValue<Trip?>>((ref) {
  final trips = ref.watch(assignedTripsProvider);
  final picked = ref.watch(selectedTripProvider);
  return trips.whenData((list) {
    for (final t in list) {
      if (t.id == picked) return t;
    }
    return SupervisorLogic.pickTrip(list, ref.watch(clockProvider)());
  });
});

final currentTripIdProvider = Provider<String?>((ref) => ref.watch(currentTripProvider).value?.id);

/// The trip's pilgrims, alphabetical.
final tripPilgrimsProvider = StreamProvider<List<Pilgrim>>((ref) {
  final id = ref.watch(currentTripIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(pilgrimRepositoryProvider).watchByTrip(id).map(SupervisorLogic.sorted);
});

final gatheringsProvider = StreamProvider<List<Gathering>>((ref) {
  final id = ref.watch(currentTripIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(tripActivityRepositoryProvider).gatherings(id).watchAll().map(SupervisorLogic.orderGatherings);
});

/// Attendance of one gathering, by pilgrim id.
final attendanceProvider = StreamProvider.family<Map<String, Attendance>, String>((ref, gatheringId) {
  final id = ref.watch(currentTripIdProvider);
  if (id == null) return Stream.value(const {});
  return ref
      .watch(tripActivityRepositoryProvider)
      .attendance(id, gatheringId)
      .watchAll()
      .map((list) => {for (final a in list) a.pilgrimId: a});
});

final milestonesProvider = StreamProvider<List<Milestone>>((ref) {
  final id = ref.watch(currentTripIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(tripActivityRepositoryProvider).milestones(id).watchAll().map(SupervisorLogic.orderMilestones);
});

/// The album, newest first.
final supervisorPhotosProvider = StreamProvider<List<TripPhoto>>((ref) {
  final id = ref.watch(currentTripIdProvider);
  if (id == null) return Stream.value(const []);
  return ref
      .watch(tripActivityRepositoryProvider)
      .photos(id)
      .watchAll()
      .map((list) => [...list]..sort((a, b) => b.uploadedAt.compareTo(a.uploadedAt)));
});
