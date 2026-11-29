import 'package:fluxer_app/core/deep_links/deep_link_path_policy.dart';
import 'package:fluxer_app/core/platform/handoff/handoff_target.dart';
import 'package:test/test.dart';

void main() {
  group('handoffPathForLocation', () {
    test('maps chat routes to canonical channel paths', () {
      const Map<String, String> cases = <String, String>{
        '/channels/@me': '/channels/@me',
        '/channels/@me/111': '/channels/@me/111',
        '/channels/@me/111/call': '/channels/@me/111',
        '/channels/@me/111/222': '/channels/@me/111',
        '/channels/@favorites': '/channels/@favorites',
        '/channels/@favorites/111/222': '/channels/@favorites/111',
        '/channels/@explore': '/channels/@explore',
        '/channels/@discover': '/channels/@explore',
        '/channels/111': '/channels/111',
        '/channels/111?stayOnList=1': '/channels/111',
        '/channels/111/members': '/channels/111',
        '/channels/111/222': '/channels/111/222',
        '/channels/111/222/333': '/channels/111/222',
        '/notifications': '/notifications',
        '/you': '/you',
      };
      cases.forEach((String location, String expected) {
        expect(handoffPathForLocation(location), expected, reason: location);
      });
    });

    test('ignores routes that cannot be restored on another device', () {
      for (final String location in <String>[
        '/',
        '/login',
        '/register',
        '/invite/abcd',
        '/gift/abcd',
        '/channels',
        '/channels/not-a-guild',
        '/settings/user',
      ]) {
        expect(handoffPathForLocation(location), isNull, reason: location);
      }
    });

    test('produces paths the deep link handler accepts', () {
      for (final String location in <String>[
        '/channels/@me/111',
        '/channels/@favorites/111',
        '/channels/111/222',
        '/notifications',
        '/you',
      ]) {
        final String path = handoffPathForLocation(location)!;
        expect(
          isAllowedDeepLinkPath(Uri.parse('https://web.fluxer.app$path')),
          isTrue,
          reason: path,
        );
      }
    });
  });

  group('handoffPathFor', () {
    test('prefers the top location when it is restorable', () {
      expect(
        handoffPathFor(
          location: '/channels/111/222',
          shellLocation: '/channels/@me',
        ),
        '/channels/111/222',
      );
    });

    test('falls back to the shell location behind a pushed route', () {
      expect(
        handoffPathFor(
          location: '/settings/user',
          shellLocation: '/channels/@me/111',
        ),
        '/channels/@me/111',
      );
    });

    test('returns null without a restorable route', () {
      expect(handoffPathFor(location: '/login', shellLocation: null), isNull);
      expect(
        handoffPathFor(location: '/login', shellLocation: '/register'),
        isNull,
      );
    });
  });
}
