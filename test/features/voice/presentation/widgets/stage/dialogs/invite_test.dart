import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/voice/domain/stage_invite_prompt.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/frame.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/invite.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/sheet.dart';
import 'package:fluxer_app/features/voice/providers/stage_session_effects_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../../helpers/stage_widget_test_harness.dart';

class _Prompt extends Notifier<StageInvitePrompt?> {
  @override
  StageInvitePrompt? build() => (guildId: 'g1', channelId: 'c1', key: 'k');

  void clear() => state = null;
}

final NotifierProvider<_Prompt, StageInvitePrompt?> _promptProvider =
    NotifierProvider<_Prompt, StageInvitePrompt?>(_Prompt.new);

void main() {
  testWidgets('shows the invite and closes once the invite is gone', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester, const Size(1280, 800));
    await pumpStageTestWidget(
      tester,
      role: StageRole.invited,
      touch: false,
      overrides: [
        stageInvitePromptProvider.overrideWith(
          (Ref ref) => ref.watch(_promptProvider),
        ),
        channelByIdProvider(
          'c1',
        ).overrideWith((Ref ref) => Stream<Channel?>.value(kStageTestChannel)),
      ],
      child: Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? _) => TextButton(
          onPressed: () => showVoiceStageInviteDialog(context),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('A moderator wants you on stage'), findsOneWidget);
    expect(
      find.text('Everyone in town-hall will be able to hear you.'),
      findsOneWidget,
    );
    expect(find.text('Keep listening'), findsOneWidget);
    expect(find.text('Go on stage'), findsOneWidget);

    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.text('open')),
    );
    container.read(_promptProvider.notifier).clear();
    await tester.pumpAndSettle();

    expect(find.byType(VoiceStageInviteDialog), findsNothing);
  });

  testWidgets('shows the invite as a bottom sheet on touch', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester);
    await pumpStageTestWidget(
      tester,
      role: StageRole.invited,
      overrides: [
        stageInvitePromptProvider.overrideWith(
          (Ref ref) => ref.watch(_promptProvider),
        ),
        channelByIdProvider(
          'c1',
        ).overrideWith((Ref ref) => Stream<Channel?>.value(kStageTestChannel)),
      ],
      child: Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? _) => TextButton(
          onPressed: () => showVoiceStageInviteDialog(context),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.byType(VoiceStageDialogSheet), findsOneWidget);
    expect(find.byType(VoiceStageDialogFrame), findsNothing);
    expect(find.text('Go on stage'), findsOneWidget);

    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.text('open')),
    );
    container.read(_promptProvider.notifier).clear();
    await tester.pumpAndSettle();

    expect(find.byType(VoiceStageInviteDialog), findsNothing);
  });
}
