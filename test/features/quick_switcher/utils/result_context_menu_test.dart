import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/utils/result_context_menu.dart';

import '../../../helpers/test_l10n.dart';

void main() {
  test('only people, channels and communities offer a context menu', () {
    expect(
      hasResultContextMenu(
        const QuickSwitcherTextChannelResult(
          title: 'general',
          channelId: '10',
          guildId: 'g1',
        ),
      ),
      isTrue,
    );
    expect(
      hasResultContextMenu(
        const QuickSwitcherGuildResult(
          title: 'Guild',
          guild: Guild(id: 'g1', name: 'Guild'),
        ),
      ),
      isTrue,
    );
    expect(
      hasResultContextMenu(
        QuickSwitcherHeaderResult(
          title: testL10n.quickSwitcherSectionPreviousChannels,
        ),
      ),
      isFalse,
    );
    expect(
      hasResultContextMenu(
        const QuickSwitcherLinkResult(title: 'Open link', path: '/channels'),
      ),
      isFalse,
    );
  });
}
