import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';

/// All guide items (staff see drafts too), in app order.
final guidesProvider = StreamProvider<List<Guide>>((ref) {
  return ref.watch(guideRepositoryProvider).watchAll().map(
        (list) => [...list]..sort(ContentHelpers.compareGuides),
      );
});

final guideProvider = StreamProvider.family<Guide?, String>(
  (ref, id) => ref.watch(guideRepositoryProvider).watch(id),
);

/// All offers (staff see drafts and expired ones too), in app order.
final offersProvider = StreamProvider<List<Offer>>((ref) {
  return ref.watch(offerRepositoryProvider).watchAll().map(
        (list) => [...list]..sort(ContentHelpers.compareOffers),
      );
});

final offerProvider = StreamProvider.family<Offer?, String>(
  (ref, id) => ref.watch(offerRepositoryProvider).watch(id),
);

final appSettingsProvider = StreamProvider<AppSettings>(
  (ref) => ref.watch(settingsRepositoryProvider).watch(),
);
