import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/test_l10n.dart';

const String _userId = 'self';
const String _guildId = 'g1';
const String _channelId = 'voice-1';
const String _otherConnectionId = 'conn-desktop';
const String _gatewaySessionId = 'session-this';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    const MethodChannel permissionChannel = MethodChannel(
      'flutter.baseflow.com/permissions/methods',
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(permissionChannel, (
          MethodCall methodCall,
        ) async {
          switch (methodCall.method) {
            case 'checkPermissionStatus':
            case 'checkServiceStatus':
              return 1;
            case 'requestPermissions':
              return <int, int>{0: 1};
            default:
              return null;
          }
        });
  });

  tearDown(() {
    const MethodChannel permissionChannel = MethodChannel(
      'flutter.baseflow.com/permissions/methods',
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(permissionChannel, null);
  });

  group('sendVoiceStateDisconnect', () {
    testWidgets('sends muted deaf disconnect for the target connection', (
      WidgetTester tester,
    ) async {
      final _RecordingGateway gateway = _RecordingGateway();
      addTearDown(gateway.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: <Override>[
            gatewayConnectionProvider.overrideWithValue(gateway),
          ],
          child: MaterialApp(
            home: Scaffold(
              body: Consumer(
                builder: (BuildContext context, WidgetRef ref, Widget? child) {
                  return ElevatedButton(
                    onPressed: () {
                      sendVoiceStateDisconnect(
                        ProviderScope.containerOf(context, listen: false),
                        guildId: _guildId,
                        connectionId: _otherConnectionId,
                      );
                    },
                    child: const Text('Disconnect'),
                  );
                },
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Disconnect'));
      await tester.pump();

      expect(gateway.voiceStateUpdates, hasLength(1));
      final GatewayVoiceStateUpdate update = gateway.voiceStateUpdates.single;
      expect(update.guildId, _guildId);
      expect(update.connectionId, _otherConnectionId);
      expect(update.selfMute, isTrue);
      expect(update.selfDeaf, isTrue);
      expect(update.selfVideo, isFalse);
      expect(update.selfStream, isFalse);
      expect(update.isMobile, isFluxerNativeMobileOs);
    });
  });

  group('joinVoiceChannelWithConfirmation', () {
    testWidgets('joins directly when no other devices are connected', (
      WidgetTester tester,
    ) async {
      final _RecordingGateway gateway = _RecordingGateway();
      final _RecordingVoiceSession voiceSession = _RecordingVoiceSession();
      addTearDown(gateway.dispose);

      await _pumpJoinHarness(
        tester,
        gateway: gateway,
        voiceSession: voiceSession,
      );

      await tester.tap(find.text('Join'));
      await tester.pumpAndSettle();

      expect(find.text('Voice connection confirmation'), findsNothing);
      expect(voiceSession.connectCallCount, 1);
      expect(voiceSession.lastForceJoin, isFalse);
      expect(gateway.voiceStateUpdates, isEmpty);
    });

    testWidgets(
      'joins directly when a stale connection of this session exists',
      (WidgetTester tester) async {
        final _RecordingGateway gateway = _RecordingGateway();
        final _RecordingVoiceSession voiceSession = _RecordingVoiceSession();
        addTearDown(gateway.dispose);
        WidgetRef? capturedRef;

        gateway.onVoiceStateUpdate = (GatewayVoiceStateUpdate update) {
          if (capturedRef == null || update.connectionId == null) {
            return;
          }
          capturedRef!
              .read(
                voiceStatesMapProvider(
                  readAccountUserId(capturedRef!),
                ).notifier,
              )
              .update(
                VoiceState(
                  userId: _userId,
                  guildId: _guildId,
                  connectionId: update.connectionId,
                ),
              );
        };

        await _pumpJoinHarness(
          tester,
          gateway: gateway,
          voiceSession: voiceSession,
          onRefCaptured: (WidgetRef ref) => capturedRef = ref,
        );

        capturedRef!
            .read(
              voiceStatesMapProvider(readAccountUserId(capturedRef!)).notifier,
            )
            .update(
              VoiceState(
                userId: _userId,
                channelId: _channelId,
                guildId: _guildId,
                connectionId: _otherConnectionId,
                sessionId: _gatewaySessionId,
                isMobile: isFluxerNativeMobileOs,
              ),
            );

        await tester.tap(find.text('Join'));
        await tester.pumpAndSettle();

        expect(find.text('Voice connection confirmation'), findsNothing);
        expect(gateway.voiceStateUpdates, hasLength(1));
        expect(
          gateway.voiceStateUpdates.single.connectionId,
          _otherConnectionId,
        );
        expect(voiceSession.connectCallCount, 1);
        expect(voiceSession.lastForceJoin, isFalse);
      },
    );

    testWidgets('cancel leaves voice and sends no disconnect', (
      WidgetTester tester,
    ) async {
      final _RecordingGateway gateway = _RecordingGateway();
      final _RecordingVoiceSession voiceSession = _RecordingVoiceSession();
      addTearDown(gateway.dispose);

      final VoiceJoinResult? result = await _runJoinFromHarness(
        tester,
        gateway: gateway,
        voiceSession: voiceSession,
        initialVoiceStates: _otherDeviceVoiceStates(),
        afterModalOpens: (WidgetTester tester) async {
          await tester.tap(find.text("Do nothing, I don't want to join").last);
          await tester.pumpAndSettle();
        },
      );

      expect(result, VoiceJoinResult.cancelled);
      expect(voiceSession.connectCallCount, 0);
      expect(gateway.voiceStateUpdates, isEmpty);
    });

    testWidgets('switch disconnects other devices then joins with forceJoin', (
      WidgetTester tester,
    ) async {
      final _RecordingGateway gateway = _RecordingGateway();
      final _RecordingVoiceSession voiceSession = _RecordingVoiceSession();
      addTearDown(gateway.dispose);

      final VoiceJoinResult? result = await _runJoinFromHarness(
        tester,
        gateway: gateway,
        voiceSession: voiceSession,
        initialVoiceStates: _otherDeviceVoiceStates(),
        onVoiceStateUpdate: (WidgetRef ref, GatewayVoiceStateUpdate update) {
          final String? connectionId = update.connectionId;
          if (connectionId == null) {
            return;
          }
          ref
              .read(voiceStatesMapProvider(readAccountUserId(ref)).notifier)
              .update(
                VoiceState(
                  userId: _userId,
                  guildId: _guildId,
                  connectionId: connectionId,
                ),
              );
        },
        afterModalOpens: (WidgetTester tester) async {
          await tester.tap(find.text('Switch to this device').last);
          await tester.pumpAndSettle();
        },
      );

      expect(result, VoiceJoinResult.succeeded);
      expect(gateway.voiceStateUpdates, hasLength(1));
      expect(gateway.voiceStateUpdates.single.connectionId, _otherConnectionId);
      expect(voiceSession.connectCallCount, 1);
      expect(voiceSession.lastForceJoin, isTrue);
    });

    testWidgets('just join connects without disconnecting other devices', (
      WidgetTester tester,
    ) async {
      final _RecordingGateway gateway = _RecordingGateway();
      final _RecordingVoiceSession voiceSession = _RecordingVoiceSession();
      addTearDown(gateway.dispose);

      final VoiceJoinResult? result = await _runJoinFromHarness(
        tester,
        gateway: gateway,
        voiceSession: voiceSession,
        initialVoiceStates: _otherDeviceVoiceStates(),
        afterModalOpens: (WidgetTester tester) async {
          await tester.tap(
            find.text('Just join (keep other connections)').last,
          );
          await tester.pumpAndSettle();
        },
      );

      expect(result, VoiceJoinResult.succeeded);
      expect(gateway.voiceStateUpdates, isEmpty);
      expect(voiceSession.connectCallCount, 1);
      expect(voiceSession.lastForceJoin, isTrue);
    });

    testWidgets('a stage only offers the switch, even with alerts suppressed', (
      WidgetTester tester,
    ) async {
      final _RecordingGateway gateway = _RecordingGateway();
      final _RecordingVoiceSession voiceSession = _RecordingVoiceSession();
      addTearDown(gateway.dispose);

      final VoiceJoinResult? result = await _runJoinFromHarness(
        tester,
        gateway: gateway,
        voiceSession: voiceSession,
        storedChannel: const Channel(
          id: _channelId,
          guildId: _guildId,
          name: 'Stage',
          type: ChannelType.guildStageVoice,
          voiceConnectionLimit: 1,
        ),
        suppressNewDeviceAlerts: true,
        initialVoiceStates: _otherDeviceVoiceStates(),
        afterModalOpens: (WidgetTester tester) async {
          expect(find.text('Switch to this device'), findsOneWidget);
          expect(find.text('Just join (keep other connections)'), findsNothing);
          await tester.tap(find.text("Do nothing, I don't want to join"));
          await tester.pumpAndSettle();
        },
      );

      expect(result, VoiceJoinResult.cancelled);
      expect(voiceSession.connectCallCount, 0);
    });

    testWidgets('still joins after caller context unmounts post modal', (
      WidgetTester tester,
    ) async {
      final _RecordingGateway gateway = _RecordingGateway();
      final _RecordingVoiceSession voiceSession = _RecordingVoiceSession();
      addTearDown(gateway.dispose);

      final VoiceJoinResult? result = await _runJoinFromHarness(
        tester,
        gateway: gateway,
        voiceSession: voiceSession,
        initialVoiceStates: _otherDeviceVoiceStates(),
        popBranchAfterModalOpens: true,
        afterModalOpens: (WidgetTester tester) async {
          await tester.tap(
            find.text('Just join (keep other connections)').last,
          );
          await tester.pumpAndSettle();
        },
      );

      expect(result, VoiceJoinResult.succeeded);
      expect(voiceSession.connectCallCount, 1);
    });

    testWidgets('a second join is ignored while the first is pending', (
      WidgetTester tester,
    ) async {
      final _RecordingGateway gateway = _RecordingGateway();
      final Completer<bool> pending = Completer<bool>();
      final _RecordingVoiceSession voiceSession = _RecordingVoiceSession(
        connect: (_) => pending.future,
      );
      addTearDown(gateway.dispose);
      final List<VoiceJoinResult> results = <VoiceJoinResult>[];
      await _pumpJoinHarness(
        tester,
        gateway: gateway,
        voiceSession: voiceSession,
        onJoinPressed: (WidgetRef ref, BuildContext context) => unawaited(
          joinVoiceChannelWithConfirmation(
            ref: ref,
            guildId: _guildId,
            channelId: _channelId,
            context: context,
          ).then(results.add),
        ),
      );

      await tester.tap(find.text('Join'));
      await tester.tap(find.text('Join'));
      await tester.pumpAndSettle();
      expect(results, <VoiceJoinResult>[VoiceJoinResult.cancelled]);

      pending.complete(true);
      await tester.pumpAndSettle();
      expect(results.last, VoiceJoinResult.succeeded);
      expect(voiceSession.connectCallCount, 1);
      expect(find.text(testL10n.voiceJoinFailedTitle), findsNothing);

      await tester.tap(find.text('Join'));
      await tester.pumpAndSettle();
      expect(voiceSession.connectCallCount, 2);
    });

    testWidgets('a join skipped while already connecting shows no error', (
      WidgetTester tester,
    ) async {
      final _RecordingGateway gateway = _RecordingGateway();
      final _RecordingVoiceSession voiceSession = _RecordingVoiceSession(
        connect: (_RecordingVoiceSession session) async {
          session.connecting();
          return false;
        },
      );
      addTearDown(gateway.dispose);

      final VoiceJoinResult? result = await _runJoinFromHarness(
        tester,
        gateway: gateway,
        voiceSession: voiceSession,
      );

      expect(result, VoiceJoinResult.cancelled);
      expect(find.text(testL10n.voiceJoinFailedTitle), findsNothing);
    });

    testWidgets('a failed join still shows the error', (
      WidgetTester tester,
    ) async {
      final _RecordingGateway gateway = _RecordingGateway();
      final _RecordingVoiceSession voiceSession = _RecordingVoiceSession(
        connect: (_) async => false,
      );
      addTearDown(gateway.dispose);
      await _pumpJoinHarness(
        tester,
        gateway: gateway,
        voiceSession: voiceSession,
      );

      await tester.tap(find.text('Join'));
      await tester.pumpAndSettle();

      expect(find.text(testL10n.voiceJoinFailedTitle), findsOneWidget);
    });

    testWidgets('does not join when a content warning gate is required', (
      WidgetTester tester,
    ) async {
      final _RecordingGateway gateway = _RecordingGateway();
      final _RecordingVoiceSession voiceSession = _RecordingVoiceSession();
      addTearDown(gateway.dispose);

      final VoiceJoinResult? result = await _runJoinFromHarness(
        tester,
        gateway: gateway,
        voiceSession: voiceSession,
        gateReason: MatureContentGateReason.consentRequired,
      );

      expect(result, VoiceJoinResult.gated);
      expect(voiceSession.connectCallCount, 0);
      expect(gateway.voiceStateUpdates, isEmpty);
    });
  });
}

Map<String, VoiceState> _otherDeviceVoiceStates() {
  return <String, VoiceState>{
    _otherConnectionId: VoiceState(
      userId: _userId,
      channelId: _channelId,
      guildId: _guildId,
      connectionId: _otherConnectionId,
      sessionId: 'session-other-device',
      isMobile: isFluxerNativeMobileOs,
    ),
  };
}

Future<VoiceJoinResult?> _runJoinFromHarness(
  WidgetTester tester, {
  required _RecordingGateway gateway,
  required _RecordingVoiceSession voiceSession,
  Future<void> Function(WidgetTester tester)? afterModalOpens,
  Map<String, VoiceState>? initialVoiceStates,
  void Function(WidgetRef ref, GatewayVoiceStateUpdate update)?
  onVoiceStateUpdate,
  bool popBranchAfterModalOpens = false,
  bool suppressNewDeviceAlerts = false,
  Channel? storedChannel,
  MatureContentGateReason gateReason = MatureContentGateReason.none,
}) async {
  final GlobalKey<NavigatorState> branchNavigatorKey =
      GlobalKey<NavigatorState>();
  final Completer<VoiceJoinResult?> resultCompleter =
      Completer<VoiceJoinResult?>();
  WidgetRef? capturedRef;

  gateway.onVoiceStateUpdate = (GatewayVoiceStateUpdate update) {
    if (onVoiceStateUpdate != null && capturedRef != null) {
      onVoiceStateUpdate(capturedRef!, update);
    }
  };

  await _pumpJoinHarness(
    tester,
    gateway: gateway,
    voiceSession: voiceSession,
    branchNavigatorKey: branchNavigatorKey,
    gateReason: gateReason,
    onRefCaptured: (WidgetRef ref) => capturedRef = ref,
    onJoinPressed: (WidgetRef ref, BuildContext branchContext) {
      unawaited(
        joinVoiceChannelWithConfirmation(
          ref: ref,
          guildId: _guildId,
          channelId: _channelId,
          context: branchContext,
        ).then(resultCompleter.complete),
      );
    },
  );

  if (storedChannel != null) {
    await capturedRef!
        .read(fluxerDatabaseProvider)
        .channelDao
        .upsertChannel(storedChannel.toCompanion());
  }

  if (suppressNewDeviceAlerts) {
    await capturedRef!
        .read(voiceSettingsProvider.notifier)
        .setSuppressNewDeviceAlerts(value: true);
  }

  if (initialVoiceStates != null && capturedRef != null) {
    for (final VoiceState vs in initialVoiceStates.values) {
      capturedRef!
          .read(
            voiceStatesMapProvider(readAccountUserId(capturedRef!)).notifier,
          )
          .update(vs);
    }
  }

  await tester.tap(find.text('Join'));
  await tester.pumpAndSettle();

  if (popBranchAfterModalOpens) {
    branchNavigatorKey.currentState?.pop();
    await tester.pumpAndSettle();
  }

  if (afterModalOpens != null) {
    await afterModalOpens(tester);
  }
  return await resultCompleter.future;
}

Future<void> _pumpJoinHarness(
  WidgetTester tester, {
  required _RecordingGateway gateway,
  required _RecordingVoiceSession voiceSession,
  GlobalKey<NavigatorState>? branchNavigatorKey,
  void Function(WidgetRef ref)? onRefCaptured,
  void Function(WidgetRef ref, BuildContext branchContext)? onJoinPressed,
  MatureContentGateReason gateReason = MatureContentGateReason.none,
}) async {
  final GlobalKey<NavigatorState> branchKey =
      branchNavigatorKey ?? GlobalKey<NavigatorState>();
  final colorTheme = buildDarkColorTheme();

  await tester.pumpWidget(
    ProviderScope(
      overrides: <Override>[
        fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
        gatewayConnectionProvider.overrideWithValue(gateway),
        currentUserIdProvider.overrideWithValue(_userId),
        voiceSessionProvider.overrideWith(() => voiceSession),
        matureContentAgreementsProvider.overrideWith(_LoadedAgreements.new),
        channelListViewModelProvider.overrideWith(_NoOpChannelList.new),
        guildListViewModelProvider.overrideWith(_FakeGuildList.new),
        shouldShowMatureContentGateProvider(
          _channelId,
        ).overrideWith((ref) => gateReason != MatureContentGateReason.none),
      ],
      child: MaterialApp(
        navigatorKey: rootNavigatorKey,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Navigator(
          key: branchKey,
          onGenerateRoute: (RouteSettings settings) {
            return MaterialPageRoute<void>(
              builder: (BuildContext branchContext) {
                return Scaffold(
                  body: Consumer(
                    builder:
                        (BuildContext context, WidgetRef ref, Widget? child) {
                          onRefCaptured?.call(ref);
                          return ElevatedButton(
                            onPressed: () {
                              (onJoinPressed ??
                                  (WidgetRef ref, BuildContext ctx) {
                                    unawaited(
                                      joinVoiceChannelWithConfirmation(
                                        ref: ref,
                                        guildId: _guildId,
                                        channelId: _channelId,
                                        context: ctx,
                                      ),
                                    );
                                  })(ref, branchContext);
                            },
                            child: const Text('Join'),
                          );
                        },
                  ),
                );
              },
            );
          },
        ),
      ),
    ),
  );
}

class _RecordingGateway extends GatewayConnection {
  _RecordingGateway()
    : super(
        token: 'test-token',
        dio: Dio(BaseOptions(baseUrl: 'https://api.test')),
      );

  final List<GatewayVoiceStateUpdate> voiceStateUpdates =
      <GatewayVoiceStateUpdate>[];

  void Function(GatewayVoiceStateUpdate update)? onVoiceStateUpdate;

  @override
  String? get sessionId => _gatewaySessionId;

  @override
  bool updateVoiceState(GatewayVoiceStateUpdate update) {
    voiceStateUpdates.add(update);
    onVoiceStateUpdate?.call(update);
    return true;
  }
}

class _RecordingVoiceSession extends VoiceSession {
  _RecordingVoiceSession({this.connect})
    : _initialState = const VoiceSessionState();

  final Future<bool> Function(_RecordingVoiceSession session)? connect;

  final VoiceSessionState _initialState;
  @visibleForTesting
  int connectCallCount = 0;
  @visibleForTesting
  bool? lastForceJoin;

  @override
  VoiceSessionState build() => _initialState;

  @override
  Future<bool> connectToVoiceChannel({
    required String? guildId,
    required String channelId,
    bool startOutgoingCall = false,
    bool ringSilently = false,
    List<String>? outboundRingRecipients,
    bool initialSelfMute = false,
    bool initialSelfDeaf = false,
    bool initialSelfVideo = false,
    bool forceJoin = false,
    bool skipChannelGate = false,
    bool p2p = false,
  }) async {
    connectCallCount++;
    lastForceJoin = forceJoin;
    return await connect?.call(this) ?? true;
  }

  void connecting() => state = const VoiceSessionState(
    isConnecting: true,
    guildId: _guildId,
    channelId: _channelId,
  );
}

class _LoadedAgreements extends MatureContentAgreements {
  @override
  MatureContentAgreementsState build() {
    return const MatureContentAgreementsState(isLoaded: true);
  }
}

class _NoOpChannelList extends ChannelListViewModel {
  @override
  ChannelListState build() => const ChannelListState(
    guild: null,
    categories: [],
    selectedChannelId: null,
  );

  @override
  bool loadActiveGuild(String guildId) => true;
}

class _FakeGuildList extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(
    guilds: <Guild>[Guild(id: _guildId, name: _guildId)],
  );
}
