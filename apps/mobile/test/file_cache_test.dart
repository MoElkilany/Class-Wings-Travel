import 'dart:io';
import 'dart:typed_data';

import 'package:class_wings_mobile/core/file_cache.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory dir;
  late int downloads;

  StorageFileCache cache({Uint8List? bytes}) => StorageFileCache((path) async {
    downloads++;
    return bytes ?? Uint8List.fromList([1, 2, 3]);
  }, root: () async => dir);

  setUp(() {
    dir = Directory.systemTemp.createTempSync('file_cache_test');
    downloads = 0;
  });
  tearDown(() => dir.deleteSync(recursive: true));

  test('downloads once, then serves the device copy (completes both times)', () async {
    final c = cache();
    final first = await c.get('pilgrims/p1/documents/visa.pdf', version: '42').timeout(const Duration(seconds: 2));
    expect(first.readAsBytesSync(), [1, 2, 3]);
    expect(first.path.endsWith('42_pilgrims__p1__documents__visa.pdf'), isTrue);
    final again = await c.get('pilgrims/p1/documents/visa.pdf', version: '42').timeout(const Duration(seconds: 2));
    expect(again.path, first.path);
    expect(downloads, 1);
    // A fresh cache (next app launch) finds the file without downloading.
    final relaunch = await cache().get('pilgrims/p1/documents/visa.pdf', version: '42').timeout(const Duration(seconds: 2));
    expect(relaunch.path, first.path);
    expect(downloads, 1);
  });

  test('parallel requests share one download; a new version downloads again', () async {
    final c = cache();
    final both = await Future.wait([c.get('a/b.jpg'), c.get('a/b.jpg')]).timeout(const Duration(seconds: 2));
    expect(both[0].path, both[1].path);
    expect(downloads, 1);
    await c.get('a/b.jpg', version: '2').timeout(const Duration(seconds: 2));
    expect(downloads, 2);
    expect(await c.peek('a/b.jpg', version: '3'), isNull);
  });

  test('an empty download fails and leaves nothing behind', () async {
    final c = cache(bytes: Uint8List(0));
    await expectLater(c.get('x/y.pdf'), throwsStateError);
    expect(dir.listSync(), isEmpty);
  });

  test('cachedFileProvider fails fast, forgets the failure, keeps a success', () async {
    var online = false;
    final c = StorageFileCache((path) async {
      downloads++;
      if (!online) throw Exception('offline');
      return Uint8List.fromList([7]);
    }, root: () async => dir);
    final container = ProviderContainer(overrides: [fileCacheProvider.overrideWithValue(c)]);
    addTearDown(container.dispose);
    const key = ('trips/t/photos/a.jpg', '');

    var sub = container.listen(cachedFileProvider(key), (_, _) {});
    await expectLater(container.read(cachedFileProvider(key).future), throwsException);
    expect(container.read(cachedFileProvider(key)).hasError, isTrue);
    expect(downloads, 1, reason: 'no automatic retries');

    // Leave the screen, come back online, open it again: it tries again.
    sub.close();
    await container.pump();
    online = true;
    sub = container.listen(cachedFileProvider(key), (_, _) {});
    final file = await container.read(cachedFileProvider(key).future);
    expect(file.readAsBytesSync(), [7]);

    // A success stays even when nobody is watching.
    sub.close();
    await container.pump();
    expect(container.read(cachedFileProvider(key)).value?.path, file.path);
    expect(downloads, 2);
  });
}
