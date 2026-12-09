import 'package:class_wings_core/class_wings_core.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/providers.dart';
import '../supervisor_providers.dart';

/// A server call failed; [offline] when it never reached the server.
class SupervisorActionException implements Exception {
  const SupervisorActionException({required this.offline});

  final bool offline;
}

/// Everything a supervisor writes. Replaced in tests.
///
/// Firestore writes (marks, gatherings, milestones) are fire-and-forget:
/// offline their futures only complete on sync, but the local snapshot —
/// and so the screen — updates at once. Server calls (close, broadcast) and
/// photo uploads need the network and throw [SupervisorActionException].
abstract class SupervisorActions {
  /// [status] null = undo (back to unmarked).
  void mark(String tripId, String gatheringId, String pilgrimId, AttendanceStatus? status);

  /// Returns the new gathering's id.
  String createGathering(
    String tripId, {
    required GatheringType type,
    required String title,
    required DateTime scheduledAt,
    required String locationText,
  });

  Future<void> closeGathering(String tripId, String gatheringId);

  /// A fixed milestone ([label] null → its standard label) or a custom one.
  void recordMilestone(String tripId, MilestoneKey key, {String? label});

  void removeMilestone(String tripId, String milestoneId);

  Future<void> uploadPhoto(String tripId, Uint8List jpg);

  Future<void> broadcast(String tripId, String message);
}

class FirebaseSupervisorActions implements SupervisorActions {
  FirebaseSupervisorActions(this._supervisorId, this._activity, this._functions, this._storage);

  final String _supervisorId;
  final TripActivityRepository _activity;
  final FirebaseFunctions _functions;
  final FirebaseStorage _storage;

  static const _callTimeout = Duration(seconds: 20);

  void _background(Future<void> write, String what) {
    write.catchError((Object e) => debugPrint('Supervisor: $what failed: $e'));
  }

  @override
  void mark(String tripId, String gatheringId, String pilgrimId, AttendanceStatus? status) {
    _background(
      status == null
          ? _activity.unmark(tripId, gatheringId, pilgrimId)
          : _activity.mark(tripId, gatheringId, pilgrimId, status: status, supervisorId: _supervisorId),
      'mark',
    );
  }

  @override
  String createGathering(
    String tripId, {
    required GatheringType type,
    required String title,
    required DateTime scheduledAt,
    required String locationText,
  }) {
    final repo = _activity.gatherings(tripId);
    final id = repo.newId();
    final g = Gathering(
      title: title,
      type: type,
      scheduledAt: scheduledAt,
      locationText: locationText,
      createdBy: _supervisorId,
    );
    _background(repo.ref.doc(id).set(g), 'create gathering');
    return id;
  }

  Future<void> _call(String name, Map<String, Object?> data) async {
    try {
      await _functions.httpsCallable(name, options: HttpsCallableOptions(timeout: _callTimeout)).call<void>(data);
    } on FirebaseFunctionsException catch (e) {
      debugPrint('Supervisor: $name failed: ${e.code} ${e.message}');
      throw SupervisorActionException(offline: e.code == 'unavailable' || e.code == 'deadline-exceeded');
    }
  }

  @override
  Future<void> closeGathering(String tripId, String gatheringId) =>
      _call('closeGathering', {'tripId': tripId, 'gatheringId': gatheringId});

  @override
  void recordMilestone(String tripId, MilestoneKey key, {String? label}) {
    final repo = _activity.milestones(tripId);
    final id = key == MilestoneKey.custom ? repo.newId() : TripActivityRules.milestoneId(key);
    final m = Milestone(
      key: key,
      labelAr: label ?? TripActivityRules.milestoneLabel(key),
      at: DateTime.now(),
      createdBy: _supervisorId,
    );
    _background(repo.ref.doc(id).set(m), 'milestone');
  }

  @override
  void removeMilestone(String tripId, String milestoneId) =>
      _background(_activity.milestones(tripId).delete(milestoneId), 'remove milestone');

  @override
  Future<void> uploadPhoto(String tripId, Uint8List jpg) async {
    final repo = _activity.photos(tripId);
    final id = repo.newId();
    final path = StoragePaths.tripPhoto(tripId, id);
    try {
      await _storage.ref(path).putData(jpg, SettableMetadata(contentType: 'image/jpeg'));
    } on FirebaseException catch (e) {
      debugPrint('Supervisor: photo upload failed: ${e.code}');
      throw SupervisorActionException(offline: e.code == 'retry-limit-exceeded' || e.code == 'unknown');
    }
    _background(
      repo.ref.doc(id).set(TripPhoto(path: path, uploadedBy: _supervisorId, uploadedAt: DateTime.now())),
      'photo doc',
    );
  }

  @override
  Future<void> broadcast(String tripId, String message) =>
      _call('broadcastToTrip', {'tripId': tripId, 'message': message});
}

final supervisorActionsProvider = Provider<SupervisorActions>((ref) {
  return FirebaseSupervisorActions(
    ref.watch(mySupervisorIdProvider) ?? '',
    ref.watch(tripActivityRepositoryProvider),
    ref.watch(functionsProvider),
    ref.watch(storageProvider),
  );
});

/// Picks album photos: one from the camera, or several from the library,
/// re-encoded as JPEG (HEIC included) and scaled down. Replaced in tests.
typedef PhotoPicker = Future<List<Uint8List>> Function({required bool camera});

Future<List<Uint8List>> _pickPhotos({required bool camera}) async {
  final picker = ImagePicker();
  const quality = 85;
  const maxWidth = 2000.0;
  final files = camera
      ? [?await picker.pickImage(source: ImageSource.camera, imageQuality: quality, maxWidth: maxWidth)]
      : await picker.pickMultiImage(imageQuality: quality, maxWidth: maxWidth);
  return [for (final f in files) await f.readAsBytes()];
}

final photoPickerProvider = Provider<PhotoPicker>((_) => _pickPhotos);
