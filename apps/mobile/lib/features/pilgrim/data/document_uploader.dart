import 'package:class_wings_core/class_wings_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';

/// Uploads a pilgrim's own document. Replaced in tests.
abstract class DocumentUploader {
  Future<void> upload({
    required String pilgrimId,
    required String type,
    required Uint8List bytes,
    required String ext,
    required bool exists,
  });
}

/// The file to Storage, then the document doc back to `pending`
/// (PilgrimRepository.submitDocument, in the shape the rules allow).
class FirebaseDocumentUploader implements DocumentUploader {
  FirebaseDocumentUploader(this._storage, this._pilgrims);

  final FirebaseStorage _storage;
  final PilgrimRepository _pilgrims;

  static String contentType(String ext) => switch (ext) {
    'pdf' => 'application/pdf',
    'png' => 'image/png',
    _ => 'image/jpeg',
  };

  @override
  Future<void> upload({
    required String pilgrimId,
    required String type,
    required Uint8List bytes,
    required String ext,
    required bool exists,
  }) async {
    final path = StoragePaths.pilgrimDocument(pilgrimId, type, ext);
    await _storage.ref(path).putData(bytes, SettableMetadata(contentType: contentType(ext)));
    await _pilgrims.submitDocument(pilgrimId, type: type, filePath: path, exists: exists);
  }
}

final documentUploaderProvider = Provider<DocumentUploader>(
  (ref) => FirebaseDocumentUploader(ref.watch(storageProvider), ref.watch(pilgrimRepositoryProvider)),
);
