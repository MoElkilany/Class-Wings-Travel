import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';

class PickedFile {
  const PickedFile({required this.bytes, required this.contentType, required this.name});
  final Uint8List bytes;
  final String contentType;
  final String name;
}

/// Lets staff choose one image from their computer.
Future<PickedFile?> pickImage() async {
  final file = await FilePicker.pickFile(type: FileType.image);
  if (file == null) return null;
  final bytes = await file.readAsBytes();
  final ext = (file.extension ?? 'jpg').toLowerCase();
  final type = switch (ext) {
    'png' => 'image/png',
    'webp' => 'image/webp',
    'gif' => 'image/gif',
    _ => 'image/jpeg',
  };
  return PickedFile(bytes: bytes, contentType: type, name: file.name);
}

/// Uploads to [path] and returns a download URL.
Future<String> uploadFile(FirebaseStorage storage, String path, PickedFile file) async {
  final ref = storage.ref(path);
  await ref.putData(file.bytes, SettableMetadata(contentType: file.contentType));
  return ref.getDownloadURL();
}
