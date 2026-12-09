import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import 'providers.dart';

/// Storage files kept on the device, so the visa, guide pages and photos open
/// without internet (download URLs can't be fetched offline).
///
/// A file is keyed by its Storage path plus a [version] — guide files are
/// never overwritten (version ''), the visa is (its upload time is the
/// version), so a re-uploaded visa is downloaded again.
abstract class FileCache {
  /// The local copy, downloading it first if needed.
  Future<File> get(String path, {String version = ''});

  /// The local copy if it is already on the device.
  Future<File?> peek(String path, {String version = ''});
}

class StorageFileCache implements FileCache {
  StorageFileCache(this._download, {Future<Directory> Function()? root}) : _rootDir = root;

  final Future<Directory> Function()? _rootDir;

  /// Fetches the bytes of a Storage path (≤ 16 MB).
  final Future<Uint8List?> Function(String path) _download;
  final _inFlight = <String, Future<File>>{};
  Directory? _dir;

  static const maxBytes = 16 * 1024 * 1024;

  Future<Directory> _root() async {
    final dir = _dir ??= _rootDir != null
        ? await _rootDir()
        : Directory('${(await getApplicationSupportDirectory()).path}/files');
    if (!dir.existsSync()) await dir.create(recursive: true);
    return dir;
  }

  /// `files/{version_}{path with / → __}`.
  static String fileName(String path, String version) =>
      '${version.isEmpty ? '' : '${version}_'}${path.replaceAll('/', '__')}';

  Future<File> _file(String path, String version) async => File('${(await _root()).path}/${fileName(path, version)}');

  @override
  Future<File?> peek(String path, {String version = ''}) async {
    final f = await _file(path, version);
    return f.existsSync() && f.lengthSync() > 0 ? f : null;
  }

  @override
  Future<File> get(String path, {String version = ''}) {
    final key = fileName(path, version);
    // Block body on purpose: `remove` returns this very future, and
    // whenComplete would wait for it — the future would wait on itself.
    return _inFlight[key] ??= _fetch(path, version).whenComplete(() {
      _inFlight.remove(key);
    });
  }

  Future<File> _fetch(String path, String version) async {
    final existing = await peek(path, version: version);
    if (existing != null) return existing;
    final bytes = await _download(path);
    if (bytes == null || bytes.isEmpty) throw StateError('empty file: $path');
    final target = await _file(path, version);
    // Write next to it, then rename: a half-written file is never served.
    final part = File('${target.path}.${DateTime.now().microsecondsSinceEpoch}.part');
    await part.writeAsBytes(bytes, flush: true);
    return part.rename(target.path);
  }
}

final fileCacheProvider = Provider<FileCache>((ref) {
  final storage = ref.watch(storageProvider)
    // The SDK otherwise keeps retrying a download for 10 minutes; offline in
    // Saudi Arabia a not-yet-cached file should fail soon and offer "retry".
    ..setMaxDownloadRetryTime(const Duration(seconds: 20));
  return StorageFileCache((path) => storage.ref(path).getData(StorageFileCache.maxBytes));
});

/// A Storage file on the device: `(path, version)`.
///
/// A loaded file is kept for the session; a failure is dropped once no screen
/// shows it, so the next visit tries again (e.g. after getting back online).
/// No automatic retry: Riverpod would otherwise retry a failed download ~10
/// times while staying in "loading", so the screen spins instead of showing
/// its error and retry button.
final cachedFileProvider = FutureProvider.autoDispose.family<File, (String, String)>(
  (ref, key) async {
    final file = await ref.watch(fileCacheProvider).get(key.$1, version: key.$2);
    ref.keepAlive();
    return file;
  },
  retry: (_, _) => null,
);

/// Downloads [paths] in the background; failures are logged, never shown.
Future<void> prefetchFiles(FileCache cache, Iterable<(String, String)> paths) async {
  for (final (path, version) in paths) {
    try {
      await cache.get(path, version: version);
    } catch (e) {
      debugPrint('FileCache: prefetch of $path failed: $e');
    }
  }
}
