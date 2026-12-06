import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/ui/input_hold/fluxer_input_hold_scope.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_dismissal_state.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_kind.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_card/live_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_card/slot.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_dismissals_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_watch_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/live_card_pick.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../../helpers/stage_widget_test_harness.dart';

const StageInstance _kInstance = StageInstance(
  id: 's1',
  guildId: 'g1',
  channelId: 'c1',
  topic: kStageTestTopic,
);

List<Override> _overrides() => <Override>[
  channelByIdProvider(
    'c1',
  ).overrideWith((Ref ref) => Stream<Channel?>.value(kStageTestChannel)),
  stageShownListenerCountProvider('g1', 'c1').overrideWithValue(1234),
  stageWatchSubscriptionProvider('g1', 'c1').overrideWithValue(null),
  activeChannelIdProvider.overrideWithValue(null),
];

void main() {
  for (final double width in <double>[240, 300]) {
    testWidgets('live card fits a $width wide sidebar', (
      WidgetTester tester,
    ) async {
      await pumpStageTestWidget(
        tester,
        role: StageRole.audience,
        touch: false,
        overrides: _overrides(),
        child: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: width,
            child: VoiceStageLiveCard(
              guildId: 'g1',
              view: stageLiveCardView(
                StageLiveCardKind.live,
                'c1',
                kStageTestTopic,
                's1',
              ),
              hidden: false,
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('Join'), findsOneWidget);
      expect(
        tester.getSize(find.byType(VoiceStageLiveCard)).height,
        VoiceStageLiveCard.height,
      );
    });
  }

  testWidgets('live card grows with the text scale', (
    WidgetTester tester,
  ) async {
    await pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      touch: false,
      overrides: _overrides(),
      child: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: const TextScaler.linear(2)),
          child: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 300,
              child: VoiceStageLiveCard(
                guildId: 'g1',
                view: stageLiveCardView(
                  StageLiveCardKind.live,
                  'c1',
                  kStageTestTopic,
                  's1',
                ),
                hidden: false,
              ),
            ),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(
      tester.getSize(find.byType(VoiceStageLiveCard)).height,
      VoiceStageLiveCard.heightOf(const TextScaler.linear(2)),
    );
    expect(
      VoiceStageLiveCard.heightOf(const TextScaler.linear(2)),
      greaterThan(VoiceStageLiveCard.height),
    );
  });

  testWidgets('a dismissed card shows again until input outside the list', (
    WidgetTester tester,
  ) async {
    useStageTestView(tester, const Size(800, 600));
    final GlobalKey scope = GlobalKey();
    await pumpStageTestWidget(
      tester,
      role: StageRole.audience,
      touch: false,
      overrides: <Override>[
        ..._overrides(),
        stageGuildEnabledProvider('g1').overrideWithValue(true),
        stageLiveCardConnectedProvider('g1').overrideWithValue(null),
        stageLiveCardCanViewProvider('c1').overrideWithValue(true),
        stageLiveCardProvider('g1').overrideWith(
          (Ref ref) =>
              ref
                  .watch(stageLiveCardDismissalsProvider)
                  .isDismissed(_kInstance.id)
              ? null
              : (
                  instance: _kInstance,
                  position: 0,
                  counts: (speakers: 3, listeners: 1234),
                ),
        ),
      ],
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 270,
            child: FluxerInputHoldScope(
              scopeKey: scope,
              child: KeyedSubtree(
                key: scope,
                child: const CustomScrollView(
                  slivers: <Widget>[
                    VoiceStageLiveSlot(guildId: 'g1'),
                    SliverToBoxAdapter(child: SizedBox(height: 400)),
                  ],
                ),
              ),
            ),
          ),
          const Expanded(child: SizedBox.expand(key: ValueKey<String>('out'))),
        ],
      ),
    );
    expect(find.text('Join'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Hide this stage'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Show again'), findsOneWidget);
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(VoiceStageLiveCard)),
    );
    expect(
      container
          .read(stageLiveCardDismissalsProvider)
          .isDismissed(_kInstance.id),
      isTrue,
    );

    await tester.tap(find.text('Show again'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Join'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Hide this stage'));
    await tester.pump();
    await tester.pump();
    expect(find.text('Show again'), findsOneWidget);

    await tester.tapAt(
      tester.getCenter(find.byKey(const ValueKey<String>('out'))),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(VoiceStageLiveCard), findsNothing);
    final StageLiveCardDismissalState state = container.read(
      stageLiveCardDismissalsProvider,
    );
    expect(state.isOnCard('c1'), isFalse);
  });
}
