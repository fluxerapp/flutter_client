import 'package:flutter/gestures.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_viewers/viewers_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_viewers/viewers_pill.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_viewers_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../../helpers/input_modality_override.dart';
import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/pump_fluxer_app.dart';
import '../../../../helpers/test_l10n.dart';

const VoiceState _stream = VoiceState(
  userId: '10',
  guildId: 'g',
  channelId: 'c',
  connectionId: 'sharer',
  selfStream: true,
);

VoiceChannelParticipantData _viewer(int index, {bool mobile = false}) =>
    VoiceChannelParticipantData(
      userId: '2$index',
      voice: VoiceState(
        userId: '2$index',
        guildId: 'g',
        channelId: 'c',
        connectionId: 'viewer-$index',
        isMobile: mobile,
      ),
    );

Widget _fullSize(Widget child) => Builder(
  builder: (BuildContext context) => MediaQuery(
    data: MediaQueryData.fromView(
      View.of(context),
    ).copyWith(disableAnimations: true),
    child: child,
  ),
);

void main() {
  Future<void> pump(
    WidgetTester tester,
    List<VoiceChannelParticipantData> people, {
    required bool touch,
  }) async {
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          inputModalityOverride(touch: touch),
          streamViewersProvider(
            'sharer',
          ).overrideWithValue(StreamViewers(people)),
        ],
        child: _fullSize(
          const Scaffold(
            body: Align(
              alignment: Alignment.topLeft,
              child: VoiceStreamViewersPill(stream: _stream),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  Finder pill(int count) =>
      find.bySemanticsLabel(testL10n.voiceStreamViewersCount(count));

  testWidgets('nobody watching shows nothing', (WidgetTester tester) async {
    await pump(tester, const <VoiceChannelParticipantData>[], touch: false);
    expect(tester.getSize(find.byType(VoiceStreamViewersPill)), Size.zero);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('the pointer and the keyboard open the list', (
    WidgetTester tester,
  ) async {
    await pump(tester, <VoiceChannelParticipantData>[
      _viewer(0),
      _viewer(1, mobile: true),
    ], touch: false);
    expect(pill(2), findsOneWidget);
    final TestGesture mouse = await tester.createGesture(
      kind: PointerDeviceKind.mouse,
    );
    await mouse.addPointer(location: const Offset(400, 400));
    await mouse.moveTo(tester.getCenter(pill(2)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pump();
    expect(find.byType(VoiceStreamViewersCard), findsOneWidget);
    expect(find.text(testL10n.voiceStreamSpectatorsHeader(2)), findsOneWidget);
    expect(
      find.bySemanticsLabel(testL10n.voiceStreamSpectatorOpenProfile('20')),
      findsOneWidget,
    );
    await mouse.moveTo(const Offset(500, 500));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();
    expect(find.byType(VoiceStreamViewersCard), findsNothing);
    await tester.tap(pill(2));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(VoiceStreamViewersCard), findsOneWidget);
    await tester.tapAt(const Offset(600, 500));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();
    expect(find.byType(VoiceStreamViewersCard), findsNothing);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('a tap opens a sheet on phones', (WidgetTester tester) async {
    await pump(tester, <VoiceChannelParticipantData>[_viewer(0)], touch: true);
    expect(
      tester.getSize(find.byType(VoiceStreamViewersPill)),
      const Size.square(kMinInteractiveDimension),
    );
    await tester.tap(pill(1));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text(testL10n.voiceStreamSpectators), findsOneWidget);
    expect(
      find.bySemanticsLabel(testL10n.voiceStreamSpectatorOpenProfile('20')),
      findsOneWidget,
    );
    await releaseTestWidgetTree(tester);
  });
}
