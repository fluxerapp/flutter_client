import 'package:fluxer_app/features/search/utils/privacy.dart';
import 'package:test/test.dart';

void main() {
  test('truncates user values in history for streamer mode', () {
    final ({String query, Map<String, String> usersByTag})
    redacted = redactSearchQueryForStreamerMode(
      'cats from:alice,123456789012345678 -mentions:"Bob B" mentions:@me in:general',
      usersByTag: const <String, String>{'alice': '1'},
    );

    expect(
      redacted.query,
      'cats from:a…,123456789012345678 -mentions:B… mentions:@me in:general',
    );
    expect(redacted.usersByTag['a…'], '1');
    expect(redacted.usersByTag['alice'], '1');
  });

  test('leaves queries without user filters untouched', () {
    expect(
      redactSearchQueryForStreamerMode('has:image cats').query,
      'has:image cats',
    );
  });
}
