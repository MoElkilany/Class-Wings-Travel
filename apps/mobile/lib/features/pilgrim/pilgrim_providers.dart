import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/file_cache.dart';
import '../../core/providers.dart';
import '../../core/session.dart';
import '../guest/guest_providers.dart';
import 'domain/pilgrim_logic.dart';

// Firestore keeps every one of these on the device (persistence is on), so
// after the first load the pilgrim screens open without internet.

/// The signed-in pilgrim's ids (null outside pilgrim mode).
final pilgrimSessionProvider = Provider<MobileSession?>((ref) {
  final s = ref.watch(sessionProvider).value;
  return s != null && s.role == MobileRole.pilgrim ? s : null;
});

final myBookingProvider = StreamProvider<Booking?>((ref) {
  final id = ref.watch(pilgrimSessionProvider)?.bookingId;
  if (id == null) return Stream.value(null);
  return ref.watch(bookingRepositoryProvider).watch(id);
});

final myTripProvider = StreamProvider<Trip?>((ref) {
  final id = ref.watch(pilgrimSessionProvider)?.tripId;
  if (id == null) return Stream.value(null);
  return ref.watch(tripRepositoryProvider).watch(id);
});

/// The booking's pilgrims, in the order the booking lists them.
final myPilgrimsProvider = StreamProvider<List<Pilgrim>>((ref) {
  final id = ref.watch(pilgrimSessionProvider)?.bookingId;
  if (id == null) return Stream.value(const []);
  final order = ref.watch(myBookingProvider.select((b) => b.value?.pilgrimIds ?? const <String>[]));
  return ref.watch(pilgrimRepositoryProvider).watchByBooking(id).map((list) {
    int rank(Pilgrim p) {
      final i = order.indexOf(p.id);
      return i < 0 ? order.length : i;
    }

    return [...list]..sort((a, b) {
      final r = rank(a).compareTo(rank(b));
      return r != 0 ? r : a.fullNameAr.compareTo(b.fullNameAr);
    });
  });
});

final supervisorProvider = StreamProvider.family<Supervisor?, String>(
  (ref, id) => ref.watch(supervisorRepositoryProvider).watch(id),
);

final documentTypesProvider = StreamProvider<List<DocumentType>>(
  (ref) => ref.watch(documentTypeRepositoryProvider).watchOrdered(),
);

/// A pilgrim's documents by type key.
final pilgrimDocumentsProvider = StreamProvider.family<Map<String, PilgrimDocument>, String>(
  (ref, pilgrimId) => ref
      .watch(pilgrimRepositoryProvider)
      .documents(pilgrimId)
      .watchAll()
      .map((docs) => {for (final d in docs) d.type: d}),
);

/// The booking's payments, newest first.
final myPaymentsProvider = StreamProvider<List<Payment>>((ref) {
  final id = ref.watch(pilgrimSessionProvider)?.bookingId;
  if (id == null) return Stream.value(const []);
  return ref
      .watch(bookingRepositoryProvider)
      .payments(id)
      .watchAll()
      .map((list) => [...list]..sort((a, b) => b.paidAt.compareTo(a.paidAt)));
});

/// The trip album, newest first.
final tripPhotosProvider = StreamProvider<List<TripPhoto>>((ref) {
  final id = ref.watch(pilgrimSessionProvider)?.tripId;
  if (id == null) return Stream.value(const []);
  return ref
      .watch(tripActivityRepositoryProvider)
      .photos(id)
      .watchAll()
      .map((list) => [...list]..sort((a, b) => b.uploadedAt.compareTo(a.uploadedAt)));
});

/// The trip's milestones (for the certificate's Umrah date).
final tripMilestonesProvider = StreamProvider<List<Milestone>>((ref) {
  final id = ref.watch(pilgrimSessionProvider)?.tripId;
  if (id == null) return Stream.value(const []);
  return ref.watch(tripActivityRepositoryProvider).milestones(id).watchAll();
});

/// Documents still to upload across the whole booking.
final docsNeededProvider = Provider<int>((ref) {
  final pilgrims = ref.watch(myPilgrimsProvider).value ?? const [];
  var n = 0;
  for (final p in pilgrims) {
    final docs = ref.watch(pilgrimDocumentsProvider(p.id)).value;
    if (docs != null) n += DocumentRules.needsAction(p, docs);
  }
  return n;
});

/// Each pilgrim's visa document (null = not there yet).
final visasProvider = Provider<List<(Pilgrim, PilgrimDocument?)>>((ref) {
  final pilgrims = ref.watch(myPilgrimsProvider).value ?? const [];
  return [for (final p in pilgrims) (p, ref.watch(pilgrimDocumentsProvider(p.id)).value?[DocumentRules.visa])];
});

/// Files to keep on the device for offline use: every accepted visa, and
/// the guide's pages, PDFs and covers.
final offlineFilesProvider = Provider<List<(String, String)>>((ref) {
  final files = <(String, String)>[];
  for (final (_, v) in ref.watch(visasProvider)) {
    if (v != null && v.status == DocumentStatus.accepted && (v.filePath ?? '').isNotEmpty) {
      files.add((v.filePath!, PilgrimLogic.visaVersion(v)));
    }
  }
  for (final g in ref.watch(publishedGuidesProvider).value ?? const <Guide>[]) {
    if (g.coverPath != null) files.add((g.coverPath!, ''));
    for (final f in g.files) {
      files.add((f, ''));
    }
  }
  return files;
});

/// Watched by the pilgrim shell: downloads [offlineFilesProvider] whenever
/// it changes (already-cached files are skipped).
final offlinePrefetchProvider = Provider<void>((ref) {
  final files = ref.watch(offlineFilesProvider);
  if (files.isEmpty) return;
  prefetchFiles(ref.read(fileCacheProvider), files);
});
