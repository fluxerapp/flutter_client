import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/chat_fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/chat_video_source.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/chat_mobile_fullscreen_video.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/ui/media_viewer/attachment_media_viewer.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/incoming_voice_call_sheet.dart';
import 'package:fluxer_app/features/voice/providers/pending_incoming_voice_calls_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

import '../../../../helpers/core_test_provider_overrides.dart';
import '../../../../helpers/test_l10n.dart';

const String _channelId = 'call';

class _FakeDmViewModel extends DmViewModel {
  @override
  DmViewState build() => const DmViewState(
    conversations: [],
    friendsList: [],
    activeTab: FriendsTab.online,
    searchQuery: '',
  );
}

class _TouchPrimaryModality extends InputModalityNotifier {
  @override
  bool build() => true;
}

class _RefHolder extends ConsumerStatefulWidget {
  const _RefHolder();

  @override
  ConsumerState<_RefHolder> createState() => _RefHolderState();
}

class _RefHolderState extends ConsumerState<_RefHolder> {
  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}

enum _Underlay { chat, imageViewer, videoViewer }

Future<void> _openUnderlay(
  WidgetTester tester,
  BuildContext context,
  _Underlay underlay,
) async {
  switch (underlay) {
    case _Underlay.chat:
      return;
    case _Underlay.imageViewer:
      unawaited(
        showAttachmentMediaViewer(
          context,
          items: const [
            AttachmentMediaViewerItem(
              url: 'https://cdn.example.com/a.png',
              filename: 'a.png',
            ),
          ],
        ),
      );
    case _Underlay.videoViewer:
      unawaited(
        showChatMobileFullscreenVideo(
          context,
          launchContext: const ChatFullscreenVideoLaunchContext(
            source: ChatVideoSource(
              directMediaUrl: 'https://cdn.example.com/clip.mp4',
              fallbackUrl: 'https://cdn.example.com/clip.mp4',
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
  }
  await tester.pumpAndSettle();
}

Future<String?> _swipeAwayIncomingSheet(
  WidgetTester tester,
  _Underlay underlay,
) async {
  tester.view.physicalSize = const Size(400, 800);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  final colorTheme = buildDarkColorTheme();
  late BuildContext homeContext;
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...coreTestProviderOverrides(),
        inputModalityProvider.overrideWith(_TouchPrimaryModality.new),
        dmViewModelProvider.overrideWith(_FakeDmViewModel.new),
        channelByIdProvider(
          _channelId,
        ).overrideWith((Ref ref) => Stream<Channel?>.value(null)),
        pendingIncomingVoiceChannelIdsProvider.overrideWithValue(const <String>[
          _channelId,
        ]),
      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Builder(
          builder: (BuildContext context) {
            homeContext = context;
            return const Scaffold(body: _RefHolder());
          },
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await _openUnderlay(tester, homeContext, underlay);

  final WidgetRef ref = tester
      .state<ConsumerState>(find.byType(_RefHolder, skipOffstage: false))
      .ref;
  bool closed = false;
  String? sheetResult;
  unawaited(
    showIncomingVoiceCallSheet(
      navigatorKey.currentContext!,
      ref: ref,
      channelId: _channelId,
    ).then((String? value) {
      closed = true;
      sheetResult = value;
    }),
  );
  await tester.pumpAndSettle();
  final Finder label = find.text('Incoming call');
  expect(label, findsOneWidget);

  final TestGesture gesture = await tester.startGesture(
    tester.getCenter(label),
  );
  for (int i = 0; i < 30; i++) {
    await gesture.moveBy(const Offset(0, 15));
    await tester.pump(const Duration(milliseconds: 16));
  }
  await gesture.up();
  await tester.pumpAndSettle();

  expect(label, findsNothing);
  expect(closed, isTrue);
  return sheetResult;
}

void main() {
  group('resolveIncomingVoiceSheetResult', () {
    test('treats a dismissed sheet as ignore while the call still rings', () {
      expect(
        resolveIncomingVoiceSheetResult(null, stillRinging: true),
        kIncomingVoiceResultIgnore,
      );
    });

    test('leaves a dismissed sheet alone once the call stopped ringing', () {
      expect(resolveIncomingVoiceSheetResult(null, stillRinging: false), null);
    });

    test('keeps explicit results', () {
      for (final String result in const <String>[
        kIncomingVoiceResultAccept,
        kIncomingVoiceResultReject,
        kIncomingVoiceResultIgnore,
        kIncomingVoiceResultRemoteDismiss,
      ]) {
        expect(
          resolveIncomingVoiceSheetResult(result, stillRinging: true),
          result,
        );
      }
    });
  });

  group('showIncomingVoiceCallSheet', () {
    for (final _Underlay underlay in _Underlay.values) {
      testWidgets('swiping down over ${underlay.name} resolves to ignore', (
        tester,
      ) async {
        final String? result = await _swipeAwayIncomingSheet(tester, underlay);

        expect(
          resolveIncomingVoiceSheetResult(result, stillRinging: true),
          kIncomingVoiceResultIgnore,
        );
      });
    }
  });
}
