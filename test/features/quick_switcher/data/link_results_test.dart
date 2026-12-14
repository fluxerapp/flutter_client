import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/quick_switcher/data/link_results.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';

import '../../../helpers/test_l10n.dart';

void main() {
  test('a pasted message link becomes a go to message result', () {
    const String link =
        'https://fluxer.app/channels/1234567890123456/2234567890123456/3234567890123456';

    final QuickSwitcherLinkResult result =
        linkResultsForQuery(link, testL10n).single as QuickSwitcherLinkResult;

    expect(result.title, testL10n.quickSwitcherGoToMessage);
    expect(result.subtitle, link);
    expect(
      result.path,
      '/channels/1234567890123456/2234567890123456/3234567890123456',
    );
  });

  test('a pasted direct message link keeps the @me scope', () {
    final QuickSwitcherLinkResult result =
        linkResultsForQuery(
              ' https://fluxer.app/channels/@me/2234567890123456 ',
              testL10n,
            ).single
            as QuickSwitcherLinkResult;

    expect(result.path, '/channels/@me/2234567890123456');
  });

  test('an app deep link becomes an open link result', () {
    const String link = 'fluxer://users/1234567890123456';

    final QuickSwitcherLinkResult result =
        linkResultsForQuery(link, testL10n).single as QuickSwitcherLinkResult;

    expect(result.title, testL10n.quickSwitcherOpenLink);
    expect(result.path, link);
  });

  test('ordinary text and foreign links produce no link result', () {
    expect(linkResultsForQuery('general', testL10n), isEmpty);
    expect(
      linkResultsForQuery(
        'https://example.com/channels/1234567890123456/2234567890123456',
        testL10n,
      ),
      isEmpty,
    );
  });
}
