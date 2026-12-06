import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/members/presentation/widgets/member_list_member_row.dart';

import '../../../../helpers/test_l10n.dart';

void main() {
  final FluxerLocalizations l10n = testL10n;

  String label({
    String displayName = 'Alice',
    String? status = 'online',
    bool isOwner = false,
    bool isBot = false,
    bool isSystem = false,
    bool isTyping = false,
    String? customStatus,
  }) => memberRowSemanticLabel(
    l10n,
    displayName: displayName,
    status: status,
    isOwner: isOwner,
    isBot: isBot,
    isSystem: isSystem,
    isTyping: isTyping,
    customStatus: customStatus,
  );

  test('starts with the visible name followed by presence', () {
    expect(label(), 'Alice, ${l10n.statusOnline}');
  });

  test('orders tag, owner, presence, typing and custom status', () {
    expect(
      label(
        isOwner: true,
        isBot: true,
        status: 'dnd',
        isTyping: true,
        customStatus: 'Out to lunch',
      ),
      <String>[
        'Alice',
        l10n.navA11yBotTag,
        l10n.guildMembersCommunityOwner,
        l10n.statusDnd,
        l10n.navA11yTyping,
        'Out to lunch',
      ].join(', '),
    );
  });

  test('system tag wins over bot tag', () {
    expect(
      label(isBot: true, isSystem: true, status: null),
      'Alice, ${l10n.userTagSystem}',
    );
  });

  test('skips missing presence and empty custom status', () {
    expect(label(status: null, customStatus: ''), 'Alice');
  });
}
