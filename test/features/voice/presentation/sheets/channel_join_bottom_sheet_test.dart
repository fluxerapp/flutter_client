// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/gateway/performance_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/voice/domain/channel_join_sheet_result.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/channel_join_bottom_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/header.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/speaker_face.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/speakers_grid.dart';
import 'package:fluxer_app/features/voice/providers/channel_e2ee_status_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/local_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_watch_provider.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/e2ee_status.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/fluxer_icons_fill.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;
import 'package:fluxer_dart/models/channel_response.dart';
import 'package:fluxer_dart/models/channel_type.dart' as wire;
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../helpers/test_l10n.dart';

const String _guildId = 'guild-1';
const String _channelId = 'voice-1';
const String _channelName = 'General';
const String _topic = 'Ask me anything';
const int _listeners = 128;
const int _userLimit = 2;

List<Override> _sheetOverrides({
  StagePermissions? stagePermissions,
  List<VoiceSidebarParticipant> people = const <VoiceSidebarParticipant>[],
  StageInstance? instance,
  VoiceJoinEligibility eligibility = const VoiceJoinEligibility(canJoin: true),
  ChannelE2eeStatus encryption = ChannelE2eeStatus.none,
}) {
  return <Override>[
    voiceChannelSidebarParticipantsProvider(
      '$_guildId|$_channelId',
    ).overrideWithValue(people),
    channelByIdProvider(_channelId).overrideWith(
      (Ref ref) => Stream<Channel?>.value(
        const Channel(
          id: _channelId,
          guildId: _guildId,
          name: _channelName,
          type: ChannelType.guildVoice,
          userLimit: _userLimit,
        ),
      ),
    ),
    voiceStatesInChannelProvider(
      _guildId,
      _channelId,
    ).overrideWithValue(<VoiceState>[
      for (final VoiceSidebarParticipant person in people) person.primaryVoice,
    ]),
    stageInstanceProvider(_channelId).overrideWithValue(instance),
    stageShownListenerCountProvider(
      _guildId,
      _channelId,
    ).overrideWithValue(_listeners),
    stageWatchSubscriptionProvider(
      _guildId,
      _channelId,
    ).overrideWithValue(null),
    if (stagePermissions != null)
      stagePermissionsProvider(_channelId).overrideWithValue(stagePermissions),
    voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
    voiceJoinEligibilityProvider(
      _channelId,
    ).overrideWith((Ref ref) => eligibility),
    voiceChannelTextChatSupportedProvider(
      _channelId,
    ).overrideWith((Ref ref) => false),
    voiceChannelE2eeStatusProvider(
      guildId: _guildId,
      channelId: _channelId,
      emptyChannelStatus: ChannelE2eeStatus.encrypted,
    ).overrideWithValue(encryption),
  ];
}

Widget _buildTestApp({
  required Widget child,
  required List<Override> overrides,
}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: overrides,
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
  List<VoiceSidebarParticipant> people = const <VoiceSidebarParticipant>[],
  StageInstance? instance,
  VoiceJoinEligibility eligibility = const VoiceJoinEligibility(canJoin: true),
  ChannelE2eeStatus encryption = ChannelE2eeStatus.none,
}) async {
  final Completer<VoiceChannelJoinSheetResult?> result =
      Completer<VoiceChannelJoinSheetResult?>();
  await tester.pumpWidget(
    _buildTestApp(
      overrides: _sheetOverrides(
        stagePermissions: stagePermissions,
        people: people,
        instance: instance,
        eligibility: eligibility,
        encryption: encryption,
      ),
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
            'type': wire.ChannelType.guildStageVoice.json,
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
  await tester.tap(find.text(testL10n.userProfileVoiceJoin));
  await tester.pumpAndSettle();
  return await result.future;
}

const StageInstance _instance = StageInstance(
  id: 'stage-1',
  guildId: _guildId,
  channelId: _channelId,
  topic: _topic,
);

VoiceSidebarParticipant _person(
  String name, {
  bool muted = false,
  bool streaming = false,
}) => VoiceSidebarParticipant(
  userId: name,
  displayName: name,
  avatarUrl: null,
  primaryVoice: VoiceState(
    userId: name,
    channelId: _channelId,
    guildId: _guildId,
    connectionId: name,
    selfMute: muted,
    selfStream: streaming,
  ),
);

List<VoiceSidebarParticipant> _crowd(int count) => <VoiceSidebarParticipant>[
  for (int index = 0; index < count; index++) _person('Speaker $index'),
];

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
      expect(find.text(testL10n.stageJoinAsAudience), findsNothing);
      expect(find.text(testL10n.stageJoin), findsNothing);
      expect(find.bySemanticsLabel(testL10n.voiceControlMute), findsOneWidget);
      await tester.tap(find.text(testL10n.stageJoinAsSpeaker));
      await tester.pumpAndSettle();
      final VoiceChannelJoinSheetResult? joined = await result.future;
      expect((joined! as VoiceChannelJoinConnectResult).asSpeaker, isTrue);
    });

    testWidgets('picking the audience joins as a listener without a mic', (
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
      await tester.tap(find.text(testL10n.stageJoinSheetAudience));
      await tester.pumpAndSettle();
      expect(find.bySemanticsLabel(testL10n.voiceControlMute), findsNothing);
      await tester.tap(find.text(testL10n.stageJoinAsAudience));
      await tester.pumpAndSettle();
      final VoiceChannelJoinSheetResult? joined = await result.future;
      expect((joined! as VoiceChannelJoinConnectResult).asSpeaker, isFalse);
    });

    testWidgets('role choices are exposed as a radio group', (
      WidgetTester tester,
    ) async {
      await _pumpSheetHost(
        tester,
        stagePermissions: _stagePermissions(manageSpeakers: true),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(
        tester.getSemantics(
          find.bySemanticsLabel(
            '${testL10n.stageJoinSheetAudience}. '
            '${testL10n.stageJoinSheetAudienceWith(_listeners)}',
          ),
        ),
        isSemantics(
          hasCheckedState: true,
          isChecked: false,
          isInMutuallyExclusiveGroup: true,
          hasTapAction: true,
        ),
      );
    });

    testWidgets('a live stage shows its topic and up to three speakers', (
      WidgetTester tester,
    ) async {
      await _pumpSheetHost(
        tester,
        stagePermissions: _stagePermissions(manageSpeakers: false),
        instance: _instance,
        people: <VoiceSidebarParticipant>[
          _person('Ada', muted: true),
          _person('Jonas'),
          _person('Priya', streaming: true),
        ],
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text(_topic), findsOneWidget);
      expect(
        find.text(
          testL10n.stageJoinSheetLiveIn(testL10n.voiceLiveBadge, _channelName),
          findRichText: true,
        ),
        findsOneWidget,
      );
      expect(
        find.text(
          testL10n.stageJoinSheetListeningRaiseHand(
            testL10n.stageAudienceCount(_listeners),
          ),
        ),
        findsOneWidget,
      );
      expect(find.byType(VoiceJoinSheetSpeakersGrid), findsNothing);
      final double priya = tester.getTopLeft(find.text('Priya')).dy;
      final double jonas = tester.getTopLeft(find.text('Jonas')).dy;
      final double ada = tester.getTopLeft(find.text('Ada')).dy;
      expect(priya, lessThan(jonas));
      expect(jonas, lessThan(ada));
      expect(
        find.bySemanticsLabel(testL10n.stageSpeakerTileMutedLabel('Ada')),
        findsOneWidget,
      );
      expect(
        find.bySemanticsLabel(
          '${testL10n.stageSpeakerTileLabel('Priya')}, '
          '${testL10n.stageJoinSheetSharingScreen}',
        ),
        findsOneWidget,
      );
    });

    testWidgets('eight speakers fit the grid without a see all button', (
      WidgetTester tester,
    ) async {
      await _pumpSheetHost(
        tester,
        stagePermissions: _stagePermissions(manageSpeakers: false),
        instance: _instance,
        people: _crowd(8),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.byType(VoiceJoinSheetSpeakerFace), findsNWidgets(8));
      expect(find.text(testL10n.stageJoinSheetSeeAll), findsNothing);
    });

    testWidgets('a crowded stage opens the full list and joins from it', (
      WidgetTester tester,
    ) async {
      final (
        _,
        Completer<VoiceChannelJoinSheetResult?> result,
      ) = await _pumpSheetHost(
        tester,
        stagePermissions: _stagePermissions(manageSpeakers: false),
        instance: _instance,
        people: _crowd(50),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.byType(VoiceJoinSheetSpeakerFace), findsNWidgets(7));
      expect(find.text('+43'), findsOneWidget);
      await tester.tap(
        find.bySemanticsLabel(testL10n.stageJoinSheetSeeEveryone(50)),
      );
      await tester.pumpAndSettle();
      expect(find.text(testL10n.stageJoinSheetPeopleCount(50)), findsOneWidget);
      await tester.tap(find.text(testL10n.stageJoin).last);
      await tester.pumpAndSettle();
      final VoiceChannelJoinSheetResult? joined = await result.future;
      expect((joined! as VoiceChannelJoinConnectResult).asSpeaker, isFalse);
    });

    testWidgets('going back from the full list keeps the join sheet open', (
      WidgetTester tester,
    ) async {
      final (
        _,
        Completer<VoiceChannelJoinSheetResult?> result,
      ) = await _pumpSheetHost(
        tester,
        stagePermissions: _stagePermissions(manageSpeakers: false),
        instance: _instance,
        people: _crowd(12),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(testL10n.stageJoinSheetSeeAll));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip(testL10n.back));
      await tester.pumpAndSettle();
      expect(find.text(_topic), findsOneWidget);
      expect(find.text(testL10n.stageSpeakersHeading), findsNothing);
      expect(result.isCompleted, isTrue);
    });

    testWidgets('a deafened listener can undeafen before joining', (
      WidgetTester tester,
    ) async {
      final (
        ProviderContainer container,
        Completer<VoiceChannelJoinSheetResult?> result,
      ) = await _pumpSheetHost(
        tester,
        stagePermissions: _stagePermissions(manageSpeakers: false),
        instance: _instance,
      );
      await container
          .read(localVoiceStateProvider.notifier)
          .setSelfDeaf(deafened: true);
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.tap(find.bySemanticsLabel(testL10n.voiceControlUndeafen));
      await tester.pumpAndSettle();
      await tester.tap(find.text(testL10n.stageJoin));
      await tester.pumpAndSettle();
      final VoiceChannelJoinSheetResult? joined = await result.future;
      expect(
        (joined! as VoiceChannelJoinConnectResult).initialSelfDeaf,
        isFalse,
      );
    });

    testWidgets('a stage that has not started says so', (
      WidgetTester tester,
    ) async {
      await _pumpSheetHost(
        tester,
        stagePermissions: _stagePermissions(manageSpeakers: false),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(
        find.text(testL10n.stageNotStarted, findRichText: true),
        findsOneWidget,
      );
      expect(find.text(testL10n.stageJoinSheetWaiting), findsOneWidget);
    });

    testWidgets('names the people in voice and the encryption', (
      WidgetTester tester,
    ) async {
      await _pumpSheetHost(
        tester,
        encryption: ChannelE2eeStatus.encrypted,
        people: <VoiceSidebarParticipant>[
          for (final String name in <String>['Ada', 'Jonas', 'Mara', 'Theo'])
            _person(name),
        ],
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(
        find.text(testL10n.voiceJoinSheetPeopleAndOthers('Ada', 'Jonas', 2)),
        findsOneWidget,
      );
      expect(
        find.text(testL10n.voicePrivacyEncrypted, findRichText: true),
        findsOneWidget,
      );
    });

    testWidgets('says nothing about encryption when there is none', (
      WidgetTester tester,
    ) async {
      await _pumpSheetHost(tester);
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<VoiceJoinSheetHeader>(find.byType(VoiceJoinSheetHeader))
            .subtitle,
        isNull,
      );
      expect(find.text(testL10n.voiceChannelE2eeBroken), findsNothing);
    });

    for (final bool stage in <bool>[false, true]) {
      testWidgets('warns when someone breaks encryption in a '
          '${stage ? 'stage' : 'voice channel'}', (WidgetTester tester) async {
        await _pumpSheetHost(
          tester,
          encryption: ChannelE2eeStatus.broken,
          stagePermissions: stage
              ? _stagePermissions(manageSpeakers: false)
              : null,
          instance: stage ? _instance : null,
        );
        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();
        expect(find.text(testL10n.voiceChannelE2eeBroken), findsOneWidget);
        expect(find.text(testL10n.voicePrivacyEncrypted), findsNothing);
      });
    }

    testWidgets('a blocked join explains why and cannot be pressed', (
      WidgetTester tester,
    ) async {
      final (
        _,
        Completer<VoiceChannelJoinSheetResult?> result,
      ) = await _pumpSheetHost(
        tester,
        eligibility: const VoiceJoinEligibility(
          canJoin: false,
          blockReason: VoiceJoinBlockReason.timedOut,
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.text(testL10n.voiceJoinSheetEmpty), findsOneWidget);
      expect(find.text(testL10n.voiceJoinTimedOut), findsOneWidget);
      expect(
        tester.getSemantics(find.text(testL10n.userProfileVoiceJoin)),
        isSemantics(
          label: testL10n.userProfileVoiceJoin,
          isButton: true,
          hasEnabledState: true,
          isEnabled: false,
        ),
      );
      await tester.tap(
        find.text(testL10n.userProfileVoiceJoin),
        warnIfMissed: false,
      );
      await tester.pumpAndSettle();
      expect(find.text(testL10n.voiceJoinTimedOut), findsOneWidget);
      expect(result.isCompleted, isTrue);
    });

    testWidgets('a full channel shows how many people it holds', (
      WidgetTester tester,
    ) async {
      await _pumpSheetHost(
        tester,
        people: <VoiceSidebarParticipant>[_person('Ada'), _person('Jonas')],
        eligibility: const VoiceJoinEligibility(
          canJoin: false,
          blockReason: VoiceJoinBlockReason.userLimit,
        ),
      );
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(
        find.text(testL10n.channelA11yVoiceCountWithLimit(2, _userLimit)),
        findsOneWidget,
      );
      expect(find.text(testL10n.voiceJoinUserLimit), findsOneWidget);
    });

    for (final double scale in <double>[2, 3.1]) {
      testWidgets('fits a small phone at text scale $scale', (
        WidgetTester tester,
      ) async {
        tester.view
          ..physicalSize = const Size(320, 568)
          ..devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearAllTestValues);
        await _pumpSheetHost(
          tester,
          stagePermissions: _stagePermissions(manageSpeakers: false),
          instance: _instance,
          people: _crowd(12),
        );
        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.ensureVisible(find.text(testL10n.stageJoin));
        await tester.pumpAndSettle();
        expect(find.text(testL10n.stageJoin).hitTestable(), findsOneWidget);
      });
    }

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
          expect(
            find.bySemanticsLabel(testL10n.voiceControlUnmute),
            findsOneWidget,
          );
          expect(
            find.bySemanticsLabel(testL10n.voiceControlUndeafen),
            findsOneWidget,
          );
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
          await tester.tap(
            find.bySemanticsLabel(testL10n.voiceControlUndeafen),
          );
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
          expect(
            find.bySemanticsLabel(testL10n.voiceControlMute),
            findsOneWidget,
          );
          expect(
            find.bySemanticsLabel(testL10n.voiceControlDeafen),
            findsOneWidget,
          );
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
