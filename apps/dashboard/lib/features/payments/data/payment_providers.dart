import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';

/// Payments of one booking, newest first.
final bookingPaymentsProvider = StreamProvider.family<List<Payment>, String>((ref, bookingId) {
  return ref.watch(bookingRepositoryProvider).payments(bookingId).watchAll().map(
        (list) => [...list]..sort((a, b) => b.paidAt.compareTo(a.paidAt)),
      );
});

/// Accountant review queue (all bookings), oldest first.
final pendingPaymentsProvider = StreamProvider<List<BookingPayment>>(
  (ref) => ref.watch(bookingRepositoryProvider).watchPendingPayments(),
);

/// Active bookings that still owe money, biggest balance first.
final outstandingBookingsProvider = StreamProvider<List<Booking>>((ref) {
  return ref.watch(bookingRepositoryProvider).watchWithBalance().map(
        (list) => list.where((b) => b.status == BookingStatus.active).toList()
          ..sort((a, b) => b.remainingAmount.compareTo(a.remainingAmount)),
      );
});
