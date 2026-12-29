import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/direct_controls.dart';
import 'package:fluxer_app/features/voice/providers/direct_connection_provider.dart';
import 'package:fluxer_app/features/voice/providers/direct_consent_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../helpers/test_l10n.dart';

class _Session extends VoiceSession {
  int left = 0;

  @override
  VoiceSessionState build() => const VoiceSessionState(
    isConnected: true,
    channelId: '2',
    activeConnectionId: 'self',
  );

  @override
  Future<void> leaveVoice({bool endCall = true}) async => left++;
}

class _Direct extends DirectConnection {
  _Direct(this._direct);

  final EngineDirect? _direct;

  @override
  EngineDirect? build() => _direct;
}

void main() {
  late ProviderContainer container;
  late _Session session;

  setUp(() {
    SharedPreferences.setMockInitialValues(const <String, Object>{});
  });

  Future<void> show(WidgetTester tester, EngineDirect? direct) async {
    session = _Session();
    container = ProviderContainer(
      overrides: [
        voiceSessionProvider.overrideWith(() => session),
        directConnectionProvider.overrideWith(() => _Direct(direct)),
        currentUserIdProvider.overrideWithValue('3'),
        guildUserDisplayProvider(('10', null)).overrideWith(
          (Ref ref) => const AsyncData<GuildUserDisplay?>(
            GuildUserDisplay(
              displayName: 'Sam',
              accountDisplayName: 'Sam',
              avatarUrl: null,
              avatarColor: null,
            ),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    container
        .read(directConsentProvider.notifier)
        .joinChannel('2', agreed: true);
    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colorTheme,
            textTheme: FluxerTextTheme.fromColors(colorTheme),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const Scaffold(body: DirectControls()),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  DirectConsentState consent() => container.read(directConsentProvider);

  testWidgets('are absent where direct calls cannot work', (
    WidgetTester tester,
  ) async {
    await show(tester, null);
    expect(find.text(testL10n.voiceDirectConnectionLabel), findsNothing);
    await show(
      tester,
      const EngineDirect(
        mode: EngineDirectMode.hosted,
        notice: EngineDirectNotice.unsupported,
        consent: true,
      ),
    );
    expect(find.text(testL10n.voiceDirectConnectionLabel), findsNothing);
  });

  testWidgets('turn direct connection and the relay on and off', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await show(
      tester,
      const EngineDirect(
        mode: EngineDirectMode.direct,
        relayed: false,
        consent: true,
      ),
    );
    expect(
      find.text(testL10n.voiceDirectConnectedStatus, findRichText: true),
      findsOne,
    );
    expect(
      tester.getSemantics(
        find.bySemanticsLabel(RegExp(testL10n.voiceDirectConnectionLabel)),
      ),
      isSemantics(hasToggledState: true, isToggled: true, hasTapAction: true),
    );
    await tester.tap(find.text(testL10n.voiceDirectConnectionLabel));
    await tester.pumpAndSettle();
    expect(consent().isAgreed('2'), isFalse);
    expect(find.text(testL10n.voiceDirectMeshOffTitle), findsNothing);
    await tester.tap(find.text(testL10n.voiceDirectRelayOnlyLabel));
    await tester.pumpAndSettle();
    expect(consent().relayOnly, isTrue);
    semantics.dispose();
  });

  testWidgets('a channel without direct connection offers a way out', (
    WidgetTester tester,
  ) async {
    const EngineDirect mesh = EngineDirect(
      mode: EngineDirectMode.mesh,
      relayed: false,
      consent: true,
      links: <EngineDirectLink>[
        EngineDirectLink(
          userId: '10',
          sessionId: 'a',
          state: EngineDirectLinkState.unreachable,
        ),
      ],
    );
    await show(tester, mesh);
    expect(
      find.textContaining(
        testL10n.voiceDirectUnreachable('Sam'),
        findRichText: true,
      ),
      findsOne,
    );
    await tester.tap(find.text(testL10n.voiceDirectConnectionLabel));
    await tester.pumpAndSettle();
    expect(find.text(testL10n.voiceDirectMeshOffTitle), findsOne);
    await tester.tap(find.text(testL10n.voiceDirectMeshOffRestore));
    await tester.pumpAndSettle();
    expect(consent().isAgreed('2'), isTrue);

    await tester.tap(find.text(testL10n.voiceDirectConnectionLabel));
    await tester.pumpAndSettle();
    await tester.tap(find.text(testL10n.voiceDirectMeshOffLeave));
    await tester.pumpAndSettle();
    expect(session.left, 1);
  });
}
