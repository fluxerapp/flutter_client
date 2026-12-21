import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/utils/media/tenor_utils.dart';

void main() {
  test('extractTenorSlugId reads view tokens from Tenor page URLs', () {
    expect(
      extractTenorSlugId('https://tenor.com/view/wave-gif-1'),
      'view/wave-gif-1',
    );
    expect(extractTenorSlugId('https://media.tenor.com/wave.webm'), isNull);
  });

  test('buildTenorShareUrl builds the page URL from a slug id', () {
    expect(
      buildTenorShareUrl('view/funny-cat-123'),
      'https://tenor.com/view/funny-cat-123',
    );
    expect(
      buildTenorShareUrl('funny-cat-123'),
      'https://tenor.com/view/funny-cat-123',
    );
  });
}
