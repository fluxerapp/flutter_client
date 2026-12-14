import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_dart/export.dart' as sdk;

import '../../../helpers/test_l10n.dart';

void main() {
  group('nameFromFilename', () {
    test('drops camera and hash style names', () {
      expect(nameFromFilename('IMG_2041.JPG'), isNull);
      expect(nameFromFilename('Screenshot 2026-12-01 at 10.00.00.png'), isNull);
      expect(nameFromFilename('3f2a9c0d1e4b5a6c.webp'), isNull);
    });

    test('keeps meaningful names and capitalises them', () {
      expect(nameFromFilename('happy_cat-dance.gif'), 'Happy cat dance');
    });
  });

  group('autoFavoriteName', () {
    test('prefers the embed title over the filename', () {
      final AutoFavoriteName name = autoFavoriteName(
        testL10n,
        const FavoriteNameHints(
          kind: sdk.FavoriteKind.image,
          embedTitle: 'Sunset',
          filename: 'beach.png',
        ),
      );
      expect(name.name, 'Sunset');
      expect(name.nameGenerated, isFalse);
    });

    test('uses the first sentence of a description', () {
      final AutoFavoriteName name = autoFavoriteName(
        testL10n,
        const FavoriteNameHints(
          kind: sdk.FavoriteKind.image,
          description: 'A cat on a sofa. It is sleeping.',
        ),
      );
      expect(name.name, 'A cat on a sofa');
    });

    test('names provider slugs without their id suffix', () {
      final AutoFavoriteName name = autoFavoriteName(
        testL10n,
        const FavoriteNameHints(
          kind: sdk.FavoriteKind.gif,
          providerSlug: 'excited-dance-gif-12345',
        ),
      );
      expect(name.name, 'Excited dance');
    });

    test('falls back to a typed name with the author as tag hints', () {
      final AutoFavoriteName name = autoFavoriteName(
        testL10n,
        const FavoriteNameHints(
          kind: sdk.FavoriteKind.video,
          filename: 'IMG_0001.mp4',
          authorName: 'Ada Lovelace',
        ),
      );
      expect(
        name.name,
        testL10n.favoriteItemsAutoNameVideoFrom('Ada Lovelace'),
      );
      expect(name.nameGenerated, isTrue);
      expect(name.tagHints, <String>['Ada', 'Lovelace']);
    });

    test('falls back to the kind name without an author', () {
      final AutoFavoriteName name = autoFavoriteName(
        testL10n,
        const FavoriteNameHints(kind: sdk.FavoriteKind.sticker),
      );
      expect(name.name, testL10n.favoriteItemsKindSticker);
    });
  });

  group('autoFavoriteTags', () {
    test('skips stop words, numbers and short words and caps at five', () {
      expect(
        autoFavoriteTags(
          'The big orange cat 2026 jumps over seven tall fences',
        ),
        <String>['big', 'orange', 'cat', 'jumps', 'seven'],
      );
    });

    test('adds extra hints first', () {
      expect(autoFavoriteTags('Dance party', <String>['Ada']), <String>[
        'ada',
        'dance',
        'party',
      ]);
    });
  });

  group('tags', () {
    test('parse lowercases, trims, dedupes and limits', () {
      expect(parseFavoriteTags(' Cats, dogs ,cats,, birds', 2), <String>[
        'cats',
        'dogs',
      ]);
    });

    test('kindOfContentType maps mime types', () {
      expect(kindOfContentType('video/mp4'), sdk.FavoriteKind.video);
      expect(
        kindOfContentType('audio/ogg; codecs=opus'),
        sdk.FavoriteKind.audio,
      );
      expect(kindOfContentType('image/gif'), sdk.FavoriteKind.gif);
      expect(kindOfContentType('image/png'), sdk.FavoriteKind.image);
      expect(kindOfContentType(null), sdk.FavoriteKind.image);
    });
  });
}
