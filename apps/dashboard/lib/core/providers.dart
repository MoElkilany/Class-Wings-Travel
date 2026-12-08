import 'package:class_wings_core/class_wings_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Firebase instances — overridden in tests.
final firestoreProvider = Provider<FirebaseFirestore>((_) => FirebaseFirestore.instance);
final authProvider = Provider<FirebaseAuth>((_) => FirebaseAuth.instance);
final storageProvider = Provider<FirebaseStorage>((_) => FirebaseStorage.instance);
final functionsProvider = Provider<FirebaseFunctions>(
  (_) => FirebaseFunctions.instanceFor(region: functionsRegion),
);

// Repositories.
final tripRepositoryProvider = Provider((ref) => TripRepository(ref.watch(firestoreProvider)));
final supervisorRepositoryProvider =
    Provider((ref) => SupervisorRepository(ref.watch(firestoreProvider)));
final staffUserRepositoryProvider =
    Provider((ref) => StaffUserRepository(ref.watch(firestoreProvider)));
final bookingRepositoryProvider = Provider((ref) => BookingRepository(ref.watch(firestoreProvider)));
final pilgrimRepositoryProvider = Provider((ref) => PilgrimRepository(ref.watch(firestoreProvider)));
final documentTypeRepositoryProvider =
    Provider((ref) => DocumentTypeRepository(ref.watch(firestoreProvider)));
final accessCodeStatusRepositoryProvider =
    Provider((ref) => AccessCodeStatusRepository(ref.watch(firestoreProvider)));
final tripFinanceRepositoryProvider =
    Provider((ref) => TripFinanceRepository(ref.watch(firestoreProvider)));
