import 'package:class_wings_core/class_wings_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

// Firebase instances — overridden (or never touched) in widget tests.
final firestoreProvider = Provider<FirebaseFirestore>((_) => FirebaseFirestore.instance);
final authProvider = Provider<FirebaseAuth>((_) => FirebaseAuth.instance);
final storageProvider = Provider<FirebaseStorage>((_) => FirebaseStorage.instance);
final functionsProvider = Provider<FirebaseFunctions>(
  (_) => FirebaseFunctions.instanceFor(region: functionsRegion),
);

// Repositories.
final tripRepositoryProvider = Provider((ref) => TripRepository(ref.watch(firestoreProvider)));
final guideRepositoryProvider = Provider((ref) => GuideRepository(ref.watch(firestoreProvider)));
final offerRepositoryProvider = Provider((ref) => OfferRepository(ref.watch(firestoreProvider)));
final settingsRepositoryProvider = Provider((ref) => SettingsRepository(ref.watch(firestoreProvider)));

/// Download URL for a Storage path (guide/offer files are public).
final storageUrlProvider = FutureProvider.family<String, String>(
  (ref, path) => ref.watch(storageProvider).ref(path).getDownloadURL(),
);

/// `settings/app` (sales WhatsApp, emergency numbers). Public read.
final appSettingsProvider = StreamProvider<AppSettings>(
  (ref) => ref.watch(settingsRepositoryProvider).watch(),
);

/// Opens a URL outside the app (WhatsApp, store, maps). Returns false when
/// nothing could open it. Replaced in tests.
final urlLauncherProvider = Provider<Future<bool> Function(Uri)>(
  (_) =>
      (uri) => launchUrl(uri, mode: LaunchMode.externalApplication),
);
