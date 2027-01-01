// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/channel_join_bottom_sheet.dart';
import 'package:fluxer_app/features/voice/providers/channel_e2ee_status_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/e2ee_status.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/fluxer_icons_fill.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/models/channel_response.dart';
import 'package:fluxer_dart/models/channel_type.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../helpers/test_l10n.dart';

const String _guildId = 'guild-1';
const String _channelId = 'voice-1';
const String _channelName = 'General';

List<Override> _sheetOverrides({StagePermissions? stagePermissions}) {
  return <Override>[
    if (stagePermissions != null)
      stagePermissionsProvider(_channelId).overrideWithValue(stagePermissions),
    voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
    voiceJoinEligibilityProvider(
      _channelId,
    ).overrideWith((Ref ref) => const VoiceJoinEligibility(canJoin: true)),
    voiceChannelTextChatSupportedProvider(
      _channelId,
    ).overrideWith((Ref ref) => false),
    voiceChannelE2eeStatusProvider(
      guildId: _guildId,
      channelId: _channelId,
      emptyChannelStatus: ChannelE2eeStatus.encrypted,
    ).overrideWithValue(ChannelE2eeStatus.none),
  ];
}

Widget _buildTestApp({
  required Widget child,
  StagePermissions? stagePermissions,
}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: _sheetOverrides(stagePermissions: stagePermissions),
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Scaffold(body: child),
    ),
  );
}

Future<(ProviderContainer, Completer<VoiceChannelJoinSheetResult?>)>
_pumpSheetHost(
  WidgetTester tester, {
  StagePermissions? stagePermissions,
}) async {
  final Completer<VoiceChannelJoinSheetResult?> result =
      Completer<VoiceChannelJoinSheetResult?>();
  await tester.pumpWidget(
    _buildTestApp(
      stagePermissions: stagePermissions,
      child: Builder(
        builder: (BuildContext context) {
          return ElevatedButton(
            onPressed: () {
              result.complete(
                showVoiceChannelJoinBottomSheet(
                  context,
                  channelName: _channelName,
                  guildId: _guildId,
                  channelId: _channelId,
                ),
              );
            },
            child: const Text('Open'),
          );
        },
      ),
    ),
  );
  final ProviderContainer container = ProviderScope.containerOf(
    tester.element(find.byType(ElevatedButton)),
  )..read(localVoiceStateProvider);
  if (stagePermissions != null) {
    container
        .read(stageChannelIndexProvider(readAccountUserId(container)))
        .replaceGuild(_guildId, <ChannelResponse>[
          ChannelResponse.fromJson(<String, Object?>{
            'id': _channelId,
            'guild_id': _guildId,
            'name': _channelName,
            'type': ChannelType.guildStageVoice.json,
          }),
        ]);
  }
  await tester.pump();
  return (container, result);
}

Future<VoiceChannelJoinSheetResult?> _openAndConnect(
  WidgetTester tester,
  Completer<VoiceChannelJoinSheetResult?> result, {
  Future<void> Function()? interact,
}) async {
  await tester.tap(find.text('Open'));
  await tester.pumpAndSettle();
  if (interact != null) {
    await interact();
  }
  await tester.tap(find.text(testL10n.voiceChannelJoinConnect));
  await tester.pumpAndSettle();
  return await result.future;
}

StagePermissions _stagePermissions({required bool manageSpeakers}) =>
    StagePermissions(
      canModerate: manageSpeakers,
      canManageSpeakers: manageSpeakers,
      canRequestToSpeak: true,
      canMentionEveryone: false,
      canConnect: true,
      canStream: true,
    );

void main() {
  group('VoiceChannelJoinBottomSheet', () {
    testWidgets('people who manage speakers choose how to join a stage', (
      WidgetTester tester,
    ) async {
      final (
        _,
        Completer<VoiceChannelJoinSheetResult?> result,
      ) = await _pumpSheetHost(
        tester,
        stagePermissions: _stagePermissions(manageSpeakers: true),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text(testL10n.stageJoinAsSpeaker), findsOneWidget);
      expect(find.text(testL10n.stageJoinAsAudience), findsOneWidget);
      expect(find.text(testL10n.stageJoin), findsNothing);
      await tester.tap(find.text(testL10n.stageJoinAsSpeaker));
      await tester.pumpAndSettle();
      final VoiceChannelJoinSheetResult? joined = await result.future;
      expect((joined! as VoiceChannelJoinConnectResult).asSpeaker, isTrue);
    });

    testWidgets('listeners join a stage with a single button', (
      WidgetTester tester,
    ) async {
      final (
        _,
        Completer<VoiceChannelJoinSheetResult?> result,
      ) = await _pumpSheetHost(
        tester,
        stagePermissions: _stagePermissions(manageSpeakers: false),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text(testL10n.stageJoinAsSpeaker), findsNothing);
      await tester.tap(find.text(testL10n.stageJoin));
      await tester.pumpAndSettle();
      final VoiceChannelJoinSheetResult? joined = await result.future;
      expect((joined! as VoiceChannelJoinConnectResult).asSpeaker, isFalse);
    });

    testWidgets('shows persisted mute and deafen and connects with them', (
      WidgetTester tester,
    ) async {
      final (
        ProviderContainer container,
        Completer<VoiceChannelJoinSheetResult?> result,
      ) = await _pumpSheetHost(
        tester,
      );
      await container
          .read(localVoiceStateProvider.notifier)
          .setSelfDeaf(deafened: true);
      await tester.pump();

      final VoiceChannelJoinSheetResult? connectResult = await _openAndConnect(
        tester,
        result,
        interact: () async {
          expect(find.text(testL10n.voiceControlUnmute), findsOneWidget);
          expect(find.text(testL10n.voiceControlUndeafen), findsOneWidget);
          expect(find.byIcon(FluxerIconsFill.headphonesSlash), findsOneWidget);
        },
      );

      expect(connectResult, isA<VoiceChannelJoinConnectResult>());
      final VoiceChannelJoinConnectResult connect =
          connectResult! as VoiceChannelJoinConnectResult;
      expect(connect.initialSelfMute, isTrue);
      expect(connect.initialSelfDeaf, isTrue);
    });

    testWidgets('undeafen in the sheet is used on connect', (
      WidgetTester tester,
    ) async {
      final (
        ProviderContainer container,
        Completer<VoiceChannelJoinSheetResult?> result,
      ) = await _pumpSheetHost(
        tester,
      );
      await container.read(localVoiceStateProvider.notifier).toggleSelfDeaf();
      await tester.pump();

      final VoiceChannelJoinSheetResult? connectResult = await _openAndConnect(
        tester,
        result,
        interact: () async {
          await tester.tap(find.text(testL10n.voiceControlUndeafen));
          await tester.pumpAndSettle();
        },
      );

      expect(connectResult, isA<VoiceChannelJoinConnectResult>());
      final VoiceChannelJoinConnectResult connect =
          connectResult! as VoiceChannelJoinConnectResult;
      expect(connect.initialSelfMute, isFalse);
      expect(connect.initialSelfDeaf, isFalse);
      expect(container.read(localVoiceStateProvider).selfMute, isFalse);
      expect(container.read(localVoiceStateProvider).selfDeaf, isFalse);
    });

    testWidgets('unmuted prefs stay unmuted on connect', (
      WidgetTester tester,
    ) async {
      final (_, Completer<VoiceChannelJoinSheetResult?> result) =
          await _pumpSheetHost(tester);

      final VoiceChannelJoinSheetResult? connectResult = await _openAndConnect(
        tester,
        result,
        interact: () async {
          expect(find.text(testL10n.voiceControlMute), findsOneWidget);
          expect(find.text(testL10n.voiceControlDeafen), findsOneWidget);
          expect(find.byIcon(PhosphorIconsFill.headphones), findsOneWidget);
        },
      );

      expect(connectResult, isA<VoiceChannelJoinConnectResult>());
      final VoiceChannelJoinConnectResult connect =
          connectResult! as VoiceChannelJoinConnectResult;
      expect(connect.initialSelfMute, isFalse);
      expect(connect.initialSelfDeaf, isFalse);
    });
  });
}

class _IdleVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}
