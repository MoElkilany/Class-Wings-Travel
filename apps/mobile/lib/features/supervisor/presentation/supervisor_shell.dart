import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../supervisor_providers.dart';

/// Wraps the supervisor tabs: keeps the trip, pilgrims, gatherings and
/// milestones listening, so Firestore's on-device copy stays fresh for
/// offline use and every tab opens instantly.
class SupervisorShell extends ConsumerWidget {
  const SupervisorShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(mySupervisorProfileProvider);
    ref.watch(tripPilgrimsProvider);
    ref.watch(gatheringsProvider);
    ref.watch(milestonesProvider);
    return child;
  }
}
