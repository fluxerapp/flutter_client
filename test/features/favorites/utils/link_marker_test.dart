import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/instance_endpoints.dart';
import 'package:fluxer_app/features/favorites/utils/link_marker.dart';

void main() {
  const String attachment =
      '${InstanceEndpoints.defaultMedia}/attachments/1/2/wave%20cat.gif';

  test('marks attachment links sent from Favorites', () {
    expect(markFavoriteLink(attachment), '$attachment#favourite');
  });

  test('leaves other links and links with a fragment alone', () {
    expect(
      markFavoriteLink('https://tenor.com/view/wave-gif-1'),
      'https://tenor.com/view/wave-gif-1',
    );
    expect(markFavoriteLink('$attachment#x'), '$attachment#x');
  });

  test('reads the file name back from a marked link', () {
    expect(favoriteLinkFilename('$attachment#favourite'), 'wave cat.gif');
    expect(favoriteLinkFilename(attachment), isNull);
    expect(
      favoriteLinkFilename('https://tenor.com/view/wave-gif-1#favourite'),
      isNull,
    );
  });

  test('keeps a file name with broken escapes as it is', () {
    expect(
      favoriteLinkFilename(
        '${InstanceEndpoints.defaultMedia}/attachments/1/2/100%.gif#favourite',
      ),
      '100%.gif',
    );
  });
}
