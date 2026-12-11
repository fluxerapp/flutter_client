import 'package:flutter_riverpod/legacy.dart' show StateProvider;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/channel/poll_access_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../helpers/composer_channel_textarea_harness.dart';
import '../../../../../helpers/input_modality_override.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/test_l10n.dart';

final StateProvider<ChannelMessagePermissions> _permissions =
    StateProvider<ChannelMessagePermissions>(
      (_) => ChannelMessagePermissions.all,
    );

const ChannelMessagePermissions _noAttach = ChannelMessagePermissions(
  isResolved: true,
  canSendMessages: true,
  canAttachFiles: false,
  canEmbedLinks: true,
  canUseExternalEmojis: true,
  canUseExternalStickers: true,
);

void main() {
  testWidgets('permissions going pending keep the typed draft', (tester) async {
    final container = await pumpComposerChannelTextareaHarness(
      tester,
      guildChannelPermissionsOf: (ref) => ref.watch(_permissions),
    );
    await tester.enterText(channelComposerField(), 'keep me');
    await tester.pump(const Duration(milliseconds: 50));

    container.read(_permissions.notifier).state =
        ChannelMessagePermissions.unresolved;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(readMutableChatViewModel(container).state.messageText, 'keep me');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump(const Duration(milliseconds: 400));
    await releaseTestWidgetTree(tester);
  });

  for (final bool canCreatePoll in <bool>[true, false]) {
    testWidgets(
      'phone without attach permission, polls ${canCreatePoll ? 'on' : 'off'}',
      (WidgetTester tester) async {
        await pumpComposerChannelTextareaHarness(
          tester,
          guildChannelPermissions: _noAttach,
          extraOverrides: <Override>[
            inputModalityOverride(touch: true),
            canCreatePollProvider(
              kComposerHarnessChannelA,
            ).overrideWithValue(canCreatePoll),
          ],
        );
        final Finder attach = find.byKey(
          const ValueKey<String>('mobile-composer-attach'),
        );

        expect(attach.hitTestable(), canCreatePoll ? findsOne : findsNothing);
        if (canCreatePoll) {
          await tester.tap(attach);
          await tester.pumpAndSettle();
          expect(find.text(testL10n.pollCreateQuestionLabel), findsOneWidget);
        }
        await releaseTestWidgetTree(tester);
      },
    );
  }
}
