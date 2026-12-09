import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../pilgrim_providers.dart';

/// Wraps the pilgrim tabs: keeps the booking, trip, pilgrims, documents and
/// guide listening (so Firestore's on-device copy stays fresh for offline
/// use) and downloads the visa and guide files in the background.
class PilgrimShell extends ConsumerWidget {
  const PilgrimShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(myBookingProvider);
    ref.watch(myTripProvider);
    ref.watch(myPaymentsProvider);
    ref.watch(offlinePrefetchProvider); // pulls pilgrims, documents and guides
    return child;
  }
}
