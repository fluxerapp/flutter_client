import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/manifest.dart';
import 'package:fluxer_app/features/favorites/providers/transfer_provider.dart';
import 'package:fluxer_app/features/favorites/services/archive.dart';
import 'package:fluxer_app/features/favorites/utils/files.dart';

import '../support/favorite_fixtures.dart';

Uint8List _zip(Map<String, List<int>> entries) {
  final Archive archive = Archive();
  for (final MapEntry<String, List<int>> entry in entries.entries) {
    archive.addFile(
      ArchiveFile.noCompress(entry.key, entry.value.length, entry.value),
    );
  }
  return ZipEncoder().encodeBytes(archive);
}

List<int> _manifest(List<Object?> items, {Object? version = 1}) => utf8.encode(
  jsonEncode(<String, Object?>{
    'format': kFavoritesArchiveFormat,
    'version': version,
    'exported_at': '2026-12-01T00:00:00.000Z',
    'items': items,
  }),
);

void main() {
  group('buildFavoritesArchive', () {
    late Directory workDir;

    setUp(() {
      workDir = Directory.systemTemp.createTempSync('favorites-export');
    });

    tearDown(() => workDir.deleteSync(recursive: true));

    test(
      'round trips files, names and tags through readFavoritesArchive',
      () async {
        final List<FavoriteItemWire> wires = <FavoriteItemWire>[
          favoriteWireFixture(
            id: '100000000000000001',
            tags: <String>['cute', 'cat'],
            altText: 'A cat',
            favoritedAt: '2026-11-01T10:00:00.000Z',
          ),
          favoriteWireFixture(
            id: '100000000000000002',
            kind: 'gif',
            name: 'Dog',
          ),
          favoriteWireFixture(
            id: '100000000000000003',
            name: 'Gone',
            favoritedAt: '2026-10-01T10:00:00.000Z',
          ),
        ];
        int steps = 0;
        final FavoritesExportResult result = await buildFavoritesArchive(
          wires,
          fetch: (FavoriteItemWire wire, String target) async {
            if (wire.name == 'Gone') {
              return false;
            }
            await File(target).writeAsString('bytes of ${wire.name}');
            return true;
          },
          token: FavoritesTransferToken(),
          workDir: workDir.path,
          onStep: () => steps++,
        );

        expect(result.exported, 3);
        expect(result.missingFiles, 1);
        expect(steps, 3);

        final FavoritesParsedArchive parsed = readFavoritesArchive(
          File(result.path).readAsBytesSync(),
          10,
        );
        expect(parsed.skipped, 0);
        expect(
          parsed.items.map((FavoritesManifestItem item) => item.name),
          <String>['Dog', 'Cat', 'Gone'],
        );
        final FavoritesManifestItem cat = parsed.items[1];
        expect(cat.tags, <String>['cute', 'cat']);
        expect(cat.altText, 'A cat');
        expect(cat.file, 'files/images/Cat 000001.png');
        expect(utf8.decode(parsed.files[cat.file]!), 'bytes of Cat');
        expect(cat.sha256, sha256Hex(utf8.encode('bytes of Cat')));
        expect(parsed.hashes[cat.file], cat.sha256);
        expect(parsed.items[0].file, 'files/gifs/Dog 000002.gif');
        expect(parsed.items[2].file, isNull);
      },
    );

    test('prefers the local copy and leaves only the archive', () async {
      final FavoritesExportResult result = await buildFavoritesArchive(
        <FavoriteItemWire>[favoriteWireFixture(id: '100000000000000001')],
        readLocal: (FavoriteItemWire wire, String target) async {
          await File(target).writeAsString('local');
          return true;
        },
        fetch: (_, _) async => fail('downloaded a file that was local'),
        token: FavoritesTransferToken(),
        workDir: workDir.path,
      );

      final FavoritesParsedArchive parsed = readFavoritesArchive(
        File(result.path).readAsBytesSync(),
        10,
      );
      expect(utf8.decode(parsed.files.values.single), 'local');
      expect(
        workDir.listSync().map((FileSystemEntity entity) => entity.path),
        <String>[result.path],
      );
    });

    test('stops with FavoritesTransferCancelled when cancelled', () async {
      final FavoritesTransferToken token = FavoritesTransferToken()..cancel();
      await expectLater(
        buildFavoritesArchive(
          <FavoriteItemWire>[favoriteWireFixture(id: '1')],
          fetch: (_, _) async => true,
          token: token,
          workDir: workDir.path,
        ),
        throwsA(isA<FavoritesTransferCancelled>()),
      );
    });
  });

  group('readFavoritesArchive', () {
    test('skips broken items, normalizes tags and drops unsafe urls', () {
      final FavoritesParsedArchive parsed = readFavoritesArchive(
        _zip(<String, List<int>>{
          kFavoritesManifestName: _manifest(<Object?>[
            <String, Object?>{
              'id': '1',
              'kind': 'weird',
              'name': '  Spaced  ',
              'tags': <Object?>['One', 'one', 'two', 3, 'three'],
              'url': 'https://cdn.example.com/a.png',
              'favorited_at': 'not a date',
              'width': -5,
              'file': 'files/images/a.png',
            },
            <String, Object?>{'id': '2', 'url': 'javascript:alert(1)'},
            'nonsense',
            <String, Object?>{
              'id': '3',
              'kind': 'gif',
              'url': 'ftp://nope',
              'source': <String, Object?>{'url': 'https://tenor.com/x.gif'},
            },
          ]),
          'files/images/a.png': <int>[1, 2, 3],
        }),
        2,
      );

      expect(parsed.skipped, 2);
      expect(parsed.items, hasLength(2));
      final FavoritesManifestItem first = parsed.items.first;
      expect(first.kind, 'image');
      expect(first.name, 'Spaced');
      expect(first.tags, hasLength(2));
      expect(first.width, isNull);
      expect(DateTime.tryParse(first.favoritedAt), isNotNull);
      expect(parsed.files['files/images/a.png'], <int>[1, 2, 3]);
      expect(parsed.items.last.url, 'https://tenor.com/x.gif');
      expect(parsed.items.last.source.url, 'https://tenor.com/x.gif');
    });

    test('rejects archives that are not favorites or from a newer version', () {
      expect(
        () => readFavoritesArchive(
          _zip(<String, List<int>>{
            'other.txt': <int>[1],
          }),
          10,
        ),
        throwsA(
          isA<FavoritesArchiveError>().having(
            (FavoritesArchiveError e) => e.reason,
            'reason',
            FavoritesArchiveErrorReason.notFavorites,
          ),
        ),
      );
      expect(
        () => readFavoritesArchive(
          _zip(<String, List<int>>{
            kFavoritesManifestName: _manifest(<Object?>[], version: 2),
          }),
          10,
        ),
        throwsA(
          isA<FavoritesArchiveError>().having(
            (FavoritesArchiveError e) => e.reason,
            'reason',
            FavoritesArchiveErrorReason.newerVersion,
          ),
        ),
      );
    });

    test('keeps what it can read from a truncated archive', () {
      final Uint8List full = _zip(<String, List<int>>{
        kFavoritesManifestName: _manifest(<Object?>[
          <String, Object?>{'id': '1', 'url': 'https://cdn.example.com/a.png'},
        ]),
        'files/images/a.png': List<int>.filled(64, 7),
      });
      final int central = _indexOf(full, <int>[0x50, 0x4b, 0x01, 0x02]);
      final FavoritesParsedArchive parsed = readFavoritesArchive(
        Uint8List.sublistView(full, 0, central),
        10,
      );
      expect(parsed.items, hasLength(1));
    });

    test('reads a plain list of links', () {
      final FavoritesParsedArchive parsed = readFavoritesArchive(
        Uint8List.fromList(
          utf8.encode(
            'https://a.example/x.gif\nnot a url\nhttps://b.example/y.png '
            'https://a.example/x.gif',
          ),
        ),
        10,
      );
      expect(parsed.items.map((FavoritesManifestItem i) => i.kind), <String>[
        'gif',
        'image',
      ]);
      expect(
        () => readFavoritesArchive(Uint8List.fromList(utf8.encode('hi')), 10),
        throwsA(isA<FavoritesArchiveError>()),
      );
    });
  });

  group('file names', () {
    test('safe stems drop unsafe characters and reserved names', () {
      expect(safeFavoriteFileStem('a/b:c*d?. ', '123456789'), 'a b c d 456789');
      expect(safeFavoriteFileStem('CON', '123456789'), 'favorite 456789');
      expect(safeFavoriteFileStem('', '42'), 'favorite 42');
      expect(safeFavoriteFileStem('x' * 200, '1').length, 82);
    });

    test('extensions come from the content type then the url', () {
      expect(favoriteFileExtension('image/jpeg; q=1', 'x'), 'jpg');
      expect(favoriteFileExtension(null, 'https://x/y.WEBM?z'), 'webm');
      expect(favoriteFileExtension(null, 'https://x/y'), 'bin');
    });

    test('archive file name uses the local date', () {
      expect(
        favoritesArchiveFileName(DateTime(2026, 3, 7)),
        'fluxer-favorites-2026-03-07.zip',
      );
    });
  });
}

int _indexOf(Uint8List data, List<int> pattern) {
  for (int i = 0; i <= data.length - pattern.length; i++) {
    bool match = true;
    for (int j = 0; j < pattern.length; j++) {
      if (data[i + j] != pattern[j]) {
        match = false;
        break;
      }
    }
    if (match) {
      return i;
    }
  }
  return -1;
}
