import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';

final supervisorsProvider = StreamProvider<List<Supervisor>>((ref) {
  return ref.watch(supervisorRepositoryProvider).watchAll().map(
        (list) => [...list]..sort((a, b) => a.name.compareTo(b.name)),
      );
});

final supervisorProvider = StreamProvider.family<Supervisor?, String>(
  (ref, id) => ref.watch(supervisorRepositoryProvider).watch(id),
);
