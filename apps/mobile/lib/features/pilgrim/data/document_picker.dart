import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

enum PickSource { camera, gallery, files }

/// A picked file: its bytes and lower-case extension (jpg, png or pdf).
class PickedDocument {
  const PickedDocument(this.bytes, this.ext);

  final Uint8List bytes;
  final String ext;
}

/// Picks a document from the camera, the photo library or the files app.
/// Null when the user cancels. Replaced in tests.
typedef DocumentPicker = Future<PickedDocument?> Function(PickSource source, {required bool allowImages});

Future<PickedDocument?> _pick(PickSource source, {required bool allowImages}) async {
  switch (source) {
    case PickSource.camera:
    case PickSource.gallery:
      final x = await ImagePicker().pickImage(
        source: source == PickSource.camera ? ImageSource.camera : ImageSource.gallery,
        imageQuality: 85, // re-encodes as JPEG (HEIC photos included)
        maxWidth: 2400,
      );
      if (x == null) return null;
      return PickedDocument(await x.readAsBytes(), 'jpg');
    case PickSource.files:
      final f = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: [
          'pdf',
          if (allowImages) ...['jpg', 'jpeg', 'png'],
        ],
      );
      if (f == null) return null;
      final ext = (f.extension ?? '').toLowerCase();
      return PickedDocument(await f.readAsBytes(), ext == 'jpeg' ? 'jpg' : ext);
  }
}

final documentPickerProvider = Provider<DocumentPicker>((_) => _pick);
