import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/domain/manifest.dart';
import 'package:fluxer_app/features/favorites/services/copier.dart';
import 'package:path/path.dart' as p;

FavoritesManifestItem _item(String id, {String kind = 'image'}) =>
    FavoritesManifestItem(
      id: id,
      kind: kind,
      name: 'Item $id',
      tags: const <String>[],
      url: 'https://cdn.example.com/$id.png',
      file: 'files/images/Item $id.png',
      source: FavoritesManifestSource(url: 'https://cdn.example.com/$id.png'),
      favoritedAt: '2026-12-0${id.length}T00:00:00.000Z',
    );

FavoritesCopiesSyncItem _sync(String id) => FavoritesCopiesSyncItem(
  item: _item(id),
  fetchUrl: 'https://cdn.example.com/$id.png',
);

void main() {
  late Directory root;
  late List<FavoritesCopierStatus> statuses;
  late List<String> downloads;
  DateTime now = DateTime(2026, 12, 12, 10);

  FavoritesCopier copier({
    Set<String> failing = const <String>{},
    Exception Function()? error,
  }) => FavoritesCopier(
    onStatus: statuses.add,
    manifestDelay: Duration.zero,
    progressDelay: Duration.zero,
    batchPause: Duration.zero,
    clock: () => now,
    download: (String url, String target) async {
      downloads.add(url);
      if (failing.contains(url)) {
        throw error?.call() ?? const FormatException('broken');
      }
      await File(target).writeAsString('data of $url');
    },
  );

  FavoritesCopierConfig config({
    String account = '111',
    bool enabled = true,
    bool paused = false,
  }) => FavoritesCopierConfig(
    accountId: account,
    enabled: enabled,
    folder: root.path,
    createFolder: false,
    paused: paused,
  );

  Future<Map<String, Object?>> manifest() async =>
      jsonDecode(
            await File(
              p.join(root.path, kFavoritesManifestName),
            ).readAsString(),
          )
          as Map<String, Object?>;

  setUp(() {
    root = Directory.systemTemp.createTempSync('favorites-copies');
    statuses = <FavoritesCopierStatus>[];
    downloads = <String>[];
    now = DateTime(2026, 12, 12, 10);
  });

  tearDown(() {
    if (root.existsSync()) {
      root.deleteSync(recursive: true);
    }
  });

  test('copies every favorite and writes the manifest', () async {
    final FavoritesCopier engine = copier();
    await engine.configure(config());
    await engine.sync(<FavoritesCopiesSyncItem>[_sync('1'), _sync('22')]);
    await engine.idle();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await engine.idle();

    expect(
      File(
        p.join(root.path, 'files', 'images', 'Item 1.png'),
      ).readAsStringSync(),
      'data of https://cdn.example.com/1.png',
    );
    final FavoritesCopierStatus status = engine.status();
    expect(status.state, FavoritesCopierState.idle);
    expect(status.localIds, <String>{'1', '22'});
    expect(status.files, 2);
    expect(status.lastSyncedAt, isNotNull);
    final Map<String, Object?> written = await manifest();
    expect(written['format'], kFavoritesArchiveFormat);
    expect(written['account_id'], '111');
    expect((written['items']! as List<Object?>).length, 2);
    expect(
      engine.locate('1'),
      p.join(root.path, 'files', 'images', 'Item 1.png'),
    );
    expect((await engine.readFile('22'))?.name, 'Item 22.png');
    await engine.dispose();
  });

  test('moves removed favorites to Removed and purges old days', () async {
    final Directory old = Directory(
      p.join(root.path, kFavoritesRemovedFolder, '2026-10-01'),
    )..createSync(recursive: true);
    final Directory recent = Directory(
      p.join(root.path, kFavoritesRemovedFolder, '2026-12-01'),
    )..createSync(recursive: true);
    final FavoritesCopier engine = copier();
    await engine.configure(config());
    expect(old.existsSync(), isFalse);
    expect(recent.existsSync(), isTrue);
    await engine.sync(<FavoritesCopiesSyncItem>[_sync('1'), _sync('22')]);
    await engine.idle();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await engine.idle();

    await engine.sync(<FavoritesCopiesSyncItem>[_sync('22')]);
    await engine.idle();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await engine.idle();

    expect(
      File(p.join(root.path, 'files', 'images', 'Item 1.png')).existsSync(),
      isFalse,
    );
    expect(
      File(
        p.join(
          root.path,
          kFavoritesRemovedFolder,
          '2026-12-12',
          'files',
          'images',
          'Item 1.png',
        ),
      ).existsSync(),
      isTrue,
    );
    expect(engine.status().localIds, <String>{'22'});
    await engine.dispose();
  });

  test('refuses a folder that holds another account', () async {
    File(p.join(root.path, kFavoritesManifestName)).writeAsStringSync(
      jsonEncode(
        favoritesManifestJson(
          items: const <FavoritesManifestItem>[],
          exportedAt: '2026-01-01T00:00:00.000Z',
          accountId: '999',
        ),
      ),
    );
    final FavoritesCopier engine = copier();
    await engine.configure(config());
    final FavoritesCopierStatus status = engine.status();
    expect(status.state, FavoritesCopierState.error);
    expect(status.error, FavoritesCopiesError.otherAccount);
    await engine.dispose();
  });

  test('reports a missing folder and pauses on request', () async {
    final FavoritesCopier engine = copier();
    await engine.configure(
      FavoritesCopierConfig(
        accountId: '111',
        enabled: true,
        folder: p.join(root.path, 'gone'),
        createFolder: false,
        paused: false,
      ),
    );
    expect(engine.status().error, FavoritesCopiesError.missingFolder);
    await engine.configure(config(paused: true));
    await engine.sync(<FavoritesCopiesSyncItem>[_sync('1')]);
    await engine.idle();
    expect(engine.status().state, FavoritesCopierState.paused);
    expect(downloads, isEmpty);
    await engine.dispose();
  });

  test('stops instead of recreating a folder that was removed', () async {
    final FavoritesCopier engine = copier();
    await engine.configure(config());
    await engine.sync(<FavoritesCopiesSyncItem>[_sync('1')]);
    await engine.idle();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await engine.idle();
    root.deleteSync(recursive: true);

    await engine.sync(<FavoritesCopiesSyncItem>[_sync('1'), _sync('22')]);
    await engine.idle();

    expect(engine.status().error, FavoritesCopiesError.missingFolder);
    expect(root.existsSync(), isFalse);
    expect(downloads, hasLength(1));
    await engine.dispose();
    expect(root.existsSync(), isFalse);
  });

  test('gives up on a file after three failed attempts', () async {
    final FavoritesCopier engine = copier(
      failing: <String>{'https://cdn.example.com/1.png'},
    );
    await engine.configure(config());
    await engine.sync(<FavoritesCopiesSyncItem>[_sync('1')]);
    await engine.idle();
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await engine.idle();
    expect(downloads, hasLength(3));
    expect(engine.status().failedIds, <String>{'1'});
    expect(engine.status().state, FavoritesCopierState.idle);
    await engine.dispose();
  });

  test('waits for a connection after a network error', () async {
    final FavoritesCopier engine = copier(
      failing: <String>{'https://cdn.example.com/1.png'},
      error: () => const SocketException('offline'),
    );
    await engine.configure(config());
    await engine.sync(<FavoritesCopiesSyncItem>[_sync('1')]);
    await engine.idle();
    expect(engine.status().state, FavoritesCopierState.offline);
    await engine.dispose();
  });

  group('safeCopierRelativePath', () {
    test('rejects traversal and paths outside files', () {
      expect(safeCopierRelativePath('files/../x.png', '/r'), isNull);
      expect(safeCopierRelativePath(r'files\x.png', '/r'), isNull);
      expect(safeCopierRelativePath('other/x.png', '/r'), isNull);
      expect(
        safeCopierRelativePath('files/images/CON.png', '/r', windows: false),
        'files/images/_CON.png',
      );
    });

    test('shortens long names on Windows', () {
      final String? path = safeCopierRelativePath(
        'files/images/${'a' * 300} 123456.png',
        r'C:\Users\me',
        windows: true,
      );
      expect(path, isNotNull);
      expect(path!.length <= 240 - r'C:\Users\me'.length - 1, isTrue);
      expect(path.endsWith('~123456.png'), isTrue);
    });
  });

  test('classifies file system errors', () {
    const FileSystemException full = FileSystemException(
      'write',
      '/x',
      OSError('No space', 28),
    );
    expect(
      classifyCopierFsError(full, rootMissing: false, windows: false),
      FavoritesCopiesError.diskFull,
    );
    const FileSystemException denied = FileSystemException(
      'write',
      '/x',
      OSError('Denied', 5),
    );
    expect(
      classifyCopierFsError(denied, rootMissing: false, windows: true),
      FavoritesCopiesError.noPermission,
    );
    const FileSystemException missing = FileSystemException(
      'open',
      '/x',
      OSError('Missing', 2),
    );
    expect(
      classifyCopierFsError(missing, rootMissing: true, windows: false),
      FavoritesCopiesError.missingFolder,
    );
    expect(
      classifyCopierFsError(missing, rootMissing: false, windows: false),
      isNull,
    );
  });
}
