import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/composer/typing_indicator_fit.dart';

double _measure(String text) => text.length * 10;

void main() {
  group('typingNameWidthCap', () {
    test('returns null when every name fits the budget', () {
      expect(typingNameWidthCap(<double>[40, 60], 100), isNull);
    });

    test('gives short names their width and splits the rest', () {
      expect(typingNameWidthCap(<double>[30, 200, 300], 250), 110);
    });

    test('floors the shared cap', () {
      expect(typingNameWidthCap(<double>[200, 200, 200], 100), 33);
    });
  });

  group('fitTypingNameWidthCap', () {
    test('fails when the fixed text alone is too wide', () {
      expect(
        fitTypingNameWidthCap(
          nameWidths: const <double>[],
          fixedWidth: 120,
          availableWidth: 100,
          minWidth: 64,
        ),
        isNull,
      );
    });

    test('fits with no cap when names fit', () {
      expect(
        fitTypingNameWidthCap(
          nameWidths: const <double>[40],
          fixedWidth: 50,
          availableWidth: 100,
          minWidth: 24,
        ),
        double.infinity,
      );
    });

    test('fails when the cap would drop below the minimum width', () {
      expect(
        fitTypingNameWidthCap(
          nameWidths: const <double>[200, 200],
          fixedWidth: 100,
          availableWidth: 200,
          minWidth: 64,
        ),
        isNull,
      );
    });

    test('returns the cap when names need truncating', () {
      expect(
        fitTypingNameWidthCap(
          nameWidths: const <double>[200, 200],
          fixedWidth: 100,
          availableWidth: 300,
          minWidth: 64,
        ),
        100,
      );
    });
  });

  group('truncateTypingNameToWidth', () {
    test('keeps names that fit', () {
      expect(truncateTypingNameToWidth('Alice', 50, _measure), 'Alice');
    });

    test('cuts to the widest prefix that fits with an ellipsis', () {
      expect(
        truncateTypingNameToWidth('Alexandra', 50, _measure),
        'Alex$kTypingIndicatorNameEllipsis',
      );
    });

    test('trims trailing spaces before the ellipsis', () {
      expect(
        truncateTypingNameToWidth('Ab cdefgh', 40, _measure),
        'Ab$kTypingIndicatorNameEllipsis',
      );
    });

    test('keeps at least one grapheme', () {
      expect(
        truncateTypingNameToWidth('👩‍👩‍👧name', 5, _measure),
        '👩‍👩‍👧$kTypingIndicatorNameEllipsis',
      );
    });
  });
}
