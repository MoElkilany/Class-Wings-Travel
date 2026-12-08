import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';

class PickedFile {
  const PickedFile({required this.bytes, required this.contentType, required this.name});
  final Uint8List bytes;
  final String contentType;
  final String name;

  bool get isPdf => contentType == 'application/pdf';

  /// File extension used in the Storage path.
  String get extension => switch (contentType) {
        'application/pdf' => 'pdf',
        'image/png' => 'png',
        'image/webp' => 'webp',
        'image/gif' => 'gif',
        _ => 'jpg',
      };
}

/// Upload size cap for documents (mirrors storage.rules `docUpload`).
const maxDocumentBytes = 15 * 1024 * 1024;

/// Upload size cap for images (mirrors storage.rules `imageUpload`).
const maxImageBytes = 10 * 1024 * 1024;

const _imageExtensions = ['jpg', 'jpeg', 'png', 'webp'];

String _contentType(String ext) => switch (ext) {
      'pdf' => 'application/pdf',
      'png' => 'image/png',
      'webp' => 'image/webp',
      'gif' => 'image/gif',
      _ => 'image/jpeg',
    };

/// Lets staff choose one image from their computer.
Future<PickedFile?> pickImage() async {
  final file = await FilePicker.pickFile(type: FileType.image);
  if (file == null) return null;
  final bytes = await file.readAsBytes();
  final ext = (file.extension ?? 'jpg').toLowerCase();
  return PickedFile(bytes: bytes, contentType: _contentType(ext), name: file.name);
}

/// Lets staff choose several images at once (guide pages).
Future<List<PickedFile>> pickImages() async {
  final files = await FilePicker.pickFiles(type: FileType.custom, allowedExtensions: _imageExtensions);
  return [
    for (final f in files)
      if (_imageExtensions.contains((f.extension ?? '').toLowerCase()))
        PickedFile(
          bytes: await f.readAsBytes(),
          contentType: _contentType(f.extension!.toLowerCase()),
          name: f.name,
        ),
  ];
}

/// Lets staff choose a document: images and/or PDF, per the document type.
Future<PickedFile?> pickDocument({required bool allowImage, required bool allowPdf}) async {
  final extensions = [if (allowImage) ..._imageExtensions, if (allowPdf) 'pdf'];
  final file = await FilePicker.pickFile(type: FileType.custom, allowedExtensions: extensions);
  if (file == null) return null;
  final ext = (file.extension ?? '').toLowerCase();
  if (!extensions.contains(ext)) return null;
  final bytes = await file.readAsBytes();
  return PickedFile(bytes: bytes, contentType: _contentType(ext), name: file.name);
}

/// Uploads to [path] and returns a download URL.
Future<String> uploadFile(FirebaseStorage storage, String path, PickedFile file) async {
  final ref = storage.ref(path);
  await ref.putData(file.bytes, SettableMetadata(contentType: file.contentType));
  return ref.getDownloadURL();
}

/// Uploads to [path] without asking for a URL (private files: documents,
/// pilgrim photos — opened later through [downloadUrl]).
Future<void> uploadPrivateFile(FirebaseStorage storage, String path, PickedFile file) =>
    storage.ref(path).putData(file.bytes, SettableMetadata(contentType: file.contentType));

Future<String> downloadUrl(FirebaseStorage storage, String path) =>
    storage.ref(path).getDownloadURL();

/// Deletes [path], ignoring a file that is already gone (cleanup after an
/// edit removed it; the Firestore doc is the source of truth).
Future<void> deleteFileQuietly(FirebaseStorage storage, String path) async {
  try {
    await storage.ref(path).delete();
  } on FirebaseException catch (e) {
    if (e.code != 'object-not-found') rethrow;
  }
}
