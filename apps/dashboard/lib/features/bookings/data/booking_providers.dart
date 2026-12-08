import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../../core/storage_upload.dart';

/// Bookings of one trip, by payer name.
final tripBookingsProvider = StreamProvider.family<List<Booking>, String>((ref, tripId) {
  return ref.watch(bookingRepositoryProvider).watchByTrip(tripId).map(
        (list) => [...list]..sort((a, b) => a.payerName.compareTo(b.payerName)),
      );
});

final bookingProvider = StreamProvider.family<Booking?, String>(
  (ref, id) => ref.watch(bookingRepositoryProvider).watch(id),
);

/// Pilgrims of one booking, in the order they were added to it.
final bookingPilgrimsProvider = StreamProvider.family<List<Pilgrim>, String>((ref, bookingId) {
  return ref.watch(pilgrimRepositoryProvider).watchByBooking(bookingId).map(
        (list) => [...list]..sort((a, b) => a.fullNameAr.compareTo(b.fullNameAr)),
      );
});

final pilgrimProvider = StreamProvider.family<Pilgrim?, String>(
  (ref, id) => ref.watch(pilgrimRepositoryProvider).watch(id),
);

/// One pilgrim's documents, keyed by document type (the doc id is the type).
final pilgrimDocumentsProvider =
    StreamProvider.family<Map<String, PilgrimDocument>, String>((ref, pilgrimId) {
  return ref.watch(pilgrimRepositoryProvider).documents(pilgrimId).watchAll().map(
        (docs) => {for (final d in docs) d.type: d},
      );
});

final documentTypesProvider = StreamProvider<List<DocumentType>>(
  (ref) => ref.watch(documentTypeRepositoryProvider).watchOrdered(),
);

/// Download URL of a private Storage file (pilgrim photo).
final storageUrlProvider = FutureProvider.family<String, String>(
  (ref, path) => downloadUrl(ref.watch(storageProvider), path),
);

/// Default required documents for a new pilgrim (staff adjust per pilgrim).
const defaultRequiredDocuments = ['passport', 'photo'];

/// The visa is uploaded by staff for every pilgrim, required or not.
const visaType = 'visa';
