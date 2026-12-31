import 'dart:io' show Platform;

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/account_sessions/session_hooks.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/audio/enums/fluxer_sfx_clip.dart';
import 'package:fluxer_app/core/audio/fluxer_sfx.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/providers/app/fluxer_sfx_provider.dart';
import 'package:fluxer_app/core/providers/app/ui_lifecycle_provider.dart';
import 'package:fluxer_app/core/providers/gateway/connection_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_ready_provider.dart';
import 'package:fluxer_app/core/providers/gateway/session_recovery_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/voice/providers/audio_hold_provider.dart';
import 'package:fluxer_app/features/voice/providers/callkit_engine_gate_provider.dart';
import 'package:fluxer_app/features/voice/providers/pending_foreign_call_join_provider.dart';
import 'package:fluxer_app/features/voice/providers/pending_incoming_calls_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/callkit_coordinator.dart';
import 'package:fluxer_app/features/voice/utils/callkit/call_in_progress_marker.dart';
import 'package:fluxer_app/features/voice/utils/callkit/call_ring.dart';
import 'package:fluxer_app/features/voice/utils/callkit/callkit_policy.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/core_test_provider_overrides.dart';
import '../../../helpers/open_test_device_database.dart';
import '../../../helpers/test_account_user_id.dart';
import '../../../helpers/test_l10n.dart';

const MethodChannel _ios = MethodChannel('fluxer_app/voip_callkit');
const MethodChannel _android = MethodChannel('flutter_callkit_incoming');
const EventChannel _events = EventChannel('flutter_callkit_incoming_events');

class _Hooks implements SessionHooks {
  @override
  bool get suspendsInactive => true;

  @override
  void started(AccountSessionsController controller, AccountSession session) {
    session.container
        .read(currentUserIdProvider.notifier)
        .set(session.accountId!);
    session.container.read(fluxerAuthTokenProvider.notifier).setToken('token');
  }

  @override
  void leaving(AccountSession previous, AccountSession next) {}

  @override
  void entered(AccountSession session) {}

  @override
  void deviceSettingsChanged(AccountSession session) {}

  @override
  void useInstance(AccountSession session, InstanceConfigSnapshot instance) {}

  @override
  void openPath(AccountSession session, String path) {}

  @override
  bool holdsCall(AccountSession session) =>
      !session.disposed &&
      session.container.read(voiceSessionProvider).isInVoice;

  @override
  Future<void> leaveCall(AccountSession session) async {}

  @override
  Future<void> whenLoaded(AccountSession session) async {}

  @override
  Future<void> flush(AccountSession session) async {}

  @override
  Future<void> trim(AccountSession session) async {}
}

class _Gateway extends GatewayConnection {
  _Gateway() : super(token: 'test', dio: Dio());

  GatewayState current = GatewayState.connected;

  @override
  GatewayState get state => current;

  @override
  bool get isLikelyStale => false;

  @override
  Future<bool> verifyLiveness({
    Duration timeout = kGatewayLivenessTimeout,
  }) async => true;

  @override
  Future<void> reconnectNow() async {}
}

class _SilentSfx extends Fake implements FluxerSFX {
  @override
  Future<void> playOneShot(
    FluxerSfxClip clip, {
    double volume = 0,
    bool ignoreRingerPolicy = false,
  }) async {}
}

final Provider<void> _coordinator = Provider<void>((Ref ref) {
  final VoiceCallKitCoordinatorLogic logic = VoiceCallKitCoordinatorLogic(ref)
    ..init();
  ref.onDispose(logic.dispose);
});

void main() {
  final TestWidgetsFlutterBinding binding =
      TestWidgetsFlutterBinding.ensureInitialized();

  late List<Map<String, Object?>> running;
  late List<MethodCall> audioCalls;

  setUp(() {
    audioCalls = <MethodCall>[];
    SharedPreferences.setMockInitialValues(<String, Object>{});
    running = <Map<String, Object?>>[];
    binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed)
      ..defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('livekit_client'),
        (MethodCall call) async {
          audioCalls.add(call);
          return true;
        },
      )
      ..defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('dev.fluttercommunity.plus/connectivity'),
        (_) async => <String>['none'],
      )
      ..defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
        (_) async => null,
      )
      ..defaultBinaryMessenger.setMockStreamHandler(
        _events,
        MockStreamHandler.inline(onListen: (_, _) {}),
      )
      ..defaultBinaryMessenger.setMockMethodCallHandler(_ios, (
        MethodCall call,
      ) async {
        switch (call.method) {
          case 'startOutgoing':
            final Map<Object?, Object?> args =
                call.arguments as Map<Object?, Object?>;
            running.add(<String, Object?>{
              'id': args['id'],
              'isAccepted': true,
              'extra': <String, Object?>{
                'channelId': args['channelId'],
                'activeVoice': true,
              },
            });
            return true;
          case 'currentCalls':
            return running;
          case 'endAll':
            running.clear();
            return null;
          case 'end':
            final Object? id = (call.arguments as Map<Object?, Object?>)['id'];
            running.removeWhere((Map<String, Object?> c) => c['id'] == id);
            return null;
          case 'hasUnanswered':
            return false;
        }
        return null;
      })
      ..defaultBinaryMessenger.setMockMethodCallHandler(_android, (
        MethodCall call,
      ) async {
        final Object? arguments = call.arguments;
        switch (call.method) {
          case 'startCall':
          case 'showCallkitIncoming':
            running.add(
              Map<String, Object?>.from(arguments! as Map<Object?, Object?>),
            );
          case 'activeCalls':
            return running;
          case 'endAllCalls':
            running.clear();
          case 'endCall':
            final Object? id = (arguments! as Map<Object?, Object?>)['id'];
            running.removeWhere((Map<String, Object?> c) => c['id'] == id);
          case 'canUseFullScreenIntent':
            return true;
        }
        return null;
      });
  });

  Future<void> settle() => pumpEventQueue(times: 200);

  Future<AccountSessionsController> openAccounts() async {
    final DeviceDatabase device = openTestDeviceDatabase();
    for (final String userId in <String>['a', 'b']) {
      await device.accountDao.saveTestAccount(userId: userId, active: false);
    }
    final AccountSessionsController controller = AccountSessionsController(
      device: device,
      settings: LocalSettingsStore(() => device)
        ..write(LocalSettingKeys.accountTabsEnabled, true),
      hooks: _Hooks(),
      loadedLimit: () => 2,
      openDatabase: (String? accountId) => FluxerDatabase.forTesting(
        NativeDatabase.memory(),
        ownerUserId: accountId,
      ),
      removeAccountData: (_) async {},
      afterFrame: () async {},
    )..open('a');
    addTearDown(() async {
      for (final AccountSession session in controller.loaded) {
        await session.dispose();
      }
      debugDefaultTargetPlatformOverride = null;
    });
    controller.active.container.read(_coordinator);
    await settle();
    return controller;
  }

  void setCall(AccountSession session, VoiceSessionState call) {
    session.container.read(voiceSessionProvider.notifier).state = call;
  }

  const VoiceSessionState call = VoiceSessionState(
    channelId: '10',
    activeConnectionId: 'connection',
    isConnected: true,
  );

  Future<void> emitCallEvent(String name, Map<String, Object?> body) =>
      binding.defaultBinaryMessenger.handlePlatformMessage(
        _events.name,
        const StandardMethodCodec().encodeSuccessEnvelope(<String, Object?>{
          'event': 'com.hiennv.flutter_callkit_incoming.$name',
          'body': body,
        }),
        (_) {},
      );

  Future<void> emitAudioSession({required bool isActive}) => emitCallEvent(
    'ACTION_CALL_TOGGLE_AUDIO_SESSION',
    <String, Object?>{'isActive': isActive},
  );

  for (final TargetPlatform platform in <TargetPlatform>[
    TargetPlatform.iOS,
    TargetPlatform.android,
  ]) {
    test('a call survives switching accounts on ${platform.name}', () async {
      debugDefaultTargetPlatformOverride = platform;
      final AccountSessionsController controller = await openAccounts();
      final AccountSession caller = controller.active;
      setCall(caller, call);
      await markVoiceCallInProgress('10');
      await settle();
      expect(running, hasLength(1));

      final AccountSession other = await controller.activate('b');
      other.container.read(_coordinator);
      await settle();
      expect(running, hasLength(1));

      await controller.activate('a');
      await settle();
      await controller.activate('b');
      await settle();
      expect(running, hasLength(1));
      expect(
        (await SharedPreferences.getInstance()).getString(
          kVoiceCallInProgressChannelIdKey,
        ),
        '10',
      );

      await controller.activate('a');
      setCall(caller, const VoiceSessionState());
      await settle();
      expect(running, isEmpty);
    });

    test(
      'hanging up keeps another account ringing on ${platform.name}',
      () async {
        debugDefaultTargetPlatformOverride = platform;
        final AccountSessionsController controller = await openAccounts();
        final AccountSession caller = controller.active;
        setCall(caller, call);
        await settle();
        final AccountSession other = await controller.activate('b');
        other.container.read(_coordinator);
        await settle();
        final Map<String, Object?> ring = <String, Object?>{
          'id': 'ring',
          'isAccepted': false,
          'extra': <String, Object?>{'channelId': '40', 'targetUserId': 'b'},
        };
        running.add(ring);
        await emitCallEvent('ACTION_CALL_INCOMING', ring);
        await settle();

        setCall(caller, const VoiceSessionState());
        await settle();

        expect(running.map((Map<String, Object?> c) => c['id']), <String>[
          'ring',
        ]);
      },
    );

    test(
      'taking over a call ends only the old one on ${platform.name}',
      () async {
        debugDefaultTargetPlatformOverride = platform;
        final AccountSessionsController controller = await openAccounts();
        final AccountSession caller = controller.active;
        setCall(caller, call);
        await settle();
        final AccountSession other = await controller.activate('b');
        other.container.read(_coordinator);
        await settle();

        setCall(caller, const VoiceSessionState());
        setCall(other, call.copyWith(channelId: '20'));
        await settle();

        expect(running, hasLength(1));
        expect(
          (running.single['extra']! as Map<Object?, Object?>)['channelId'],
          '20',
        );
      },
    );
  }

  test('opening an account to answer its call keeps the call', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final AccountSessionsController controller = await openAccounts();
    final AccountSession other = await controller.activate('b');
    other.container.read(_coordinator);
    await settle();
    await controller.activate('a');
    await settle();

    running.add(<String, Object?>{'id': 'answered', 'isAccepted': true});
    other.container
        .read(pendingForeignCallJoinProvider.notifier)
        .queue(
          const PendingForeignCallJoin(
            accountUserId: 'b',
            channelId: '30',
            callKitId: 'answered',
          ),
        );
    await controller.activate('b');
    await settle();

    expect(running, hasLength(1));
  });

  test('opening an account still clears calls nobody is in', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final AccountSessionsController controller = await openAccounts();
    final AccountSession other = await controller.activate('b');
    other.container.read(_coordinator);
    await settle();
    running.add(<String, Object?>{'id': 'leftover', 'isAccepted': true});

    await controller.activate('a');
    await settle();

    expect(running, isEmpty);
  });

  test('the account in the call follows the audio session', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final AccountSessionsController controller = await openAccounts();
    final AccountSession caller = controller.active;
    setCall(caller, call);
    await settle();
    final AccountSession other = await controller.activate('b');
    other.container.read(_coordinator);
    await settle();

    await emitAudioSession(isActive: false);
    await settle();

    expect(caller.container.read(voiceCallKitEngineSuppressedProvider), isTrue);
    expect(other.container.read(voiceCallKitEngineSuppressedProvider), isFalse);

    await emitAudioSession(isActive: true);
    await settle();

    expect(
      caller.container.read(voiceCallKitEngineSuppressedProvider),
      isFalse,
    );
  });

  test('an audio session closed after the call keeps the engine on', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final AccountSessionsController controller = await openAccounts();
    final AccountSession caller = controller.active;
    setCall(caller, call);
    await settle();
    setCall(caller, const VoiceSessionState());
    await settle();
    audioCalls.clear();

    await emitAudioSession(isActive: false);
    await settle();

    expect(
      caller.container.read(voiceCallKitEngineSuppressedProvider),
      isFalse,
    );
    final List<MethodCall> engineCalls = audioCalls
        .where((MethodCall c) => c.method == 'setEngineAvailability')
        .toList();
    expect(engineCalls, Platform.isMacOS ? isNotEmpty : isEmpty);
    for (final MethodCall engineCall in engineCalls) {
      expect(
        (engineCall.arguments as Map<Object?, Object?>).values,
        everyElement(isNot(false)),
      );
    }
  });

  group('calls the system ends or holds', () {
    late AccountSession caller;
    late String callKitId;

    setUp(() async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      caller = (await openAccounts()).active;
      setCall(caller, call);
      await settle();
      callKitId = running.single['id']! as String;
    });

    Map<String, Object?> body() => <String, Object?>{
      'id': callKitId,
      'isAccepted': true,
      'extra': <String, Object?>{'channelId': '10', 'activeVoice': true},
    };

    test('the end the app asked for does not end the next call', () async {
      setCall(caller, const VoiceSessionState());
      await settle();
      setCall(caller, call);
      await settle();
      await emitCallEvent('ACTION_CALL_ENDED', body());
      await settle();
      expect(caller.container.read(voiceSessionProvider).isInVoice, isTrue);
    });

    test('resuming a held call brings its audio back at once', () async {
      caller.container.read(audioHoldProvider.notifier).hold();
      for (final bool isOnHold in <bool>[true, false]) {
        await emitCallEvent('ACTION_CALL_TOGGLE_HOLD', <String, Object?>{
          'id': callKitId,
          'isOnHold': isOnHold,
        });
        await settle();
        expect(caller.container.read(audioHoldProvider), isOnHold);
      }
    });
  });

  group('native rings', () {
    const String messageId = '900';
    final String ringId = callKitIdForMessageId(messageId);
    late _Gateway gateway;
    late ProviderContainer container;

    Map<String, Object?> ring({
      String targetUserId = kTestAccountUserId,
      bool isAccepted = false,
    }) => <String, Object?>{
      'id': ringId,
      'nameCaller': 'Caller',
      'isAccepted': isAccepted,
      'extra': <String, Object?>{
        'channelId': '10',
        'messageId': messageId,
        'targetUserId': targetUserId,
      },
    };

    ActiveCalls calls() =>
        container.read(activeCallsProvider(kTestAccountUserId).notifier);

    void gatewayRing() => calls().createCall(
      '10',
      messageId: messageId,
      ringing: <String>[kTestAccountUserId],
    );

    Future<void> flush(WidgetTester tester) async {
      for (int i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 50));
        await tester.runAsync(pumpEventQueue);
      }
    }

    Future<void> nativeRing(WidgetTester tester) async {
      running.add(ring());
      await emitCallEvent('ACTION_CALL_INCOMING', ring());
      await flush(tester);
    }

    Future<void> start(WidgetTester tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      gateway = _Gateway();
      container =
          ProviderContainer(
              overrides: coreTestProviderOverrides(
                extra: [
                  gatewayConnectionProvider.overrideWithValue(gateway),
                  fluxerSfxProvider.overrideWithValue(_SilentSfx()),
                ],
              ),
            )
            ..listen(pendingIncomingVoiceChannelIdsProvider, (_, _) {})
            ..read(gatewayReadyProvider.notifier).setReady()
            ..listen(_coordinator, (_, _) {});
      final colorTheme = buildDarkColorTheme();
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            navigatorKey: rootNavigatorKey,
            locale: kTestLocale,
            localizationsDelegates: fluxerLocalizationsDelegates,
            supportedLocales: FluxerLocalizations.supportedLocales,
            theme: buildFluxerTheme(
              colorTheme: colorTheme,
              textTheme: FluxerTextTheme.fromColors(colorTheme),
              layoutTheme: FluxerLayoutTheme.scaled(),
            ),
            home: const Scaffold(body: SizedBox.expand()),
          ),
        ),
      );
      await flush(tester);
    }

    Future<void> finish(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
      await tester.pump(const Duration(minutes: 1));
      debugDefaultTargetPlatformOverride = null;
    }

    void nativeTest(String name, Future<void> Function(WidgetTester) body) {
      testWidgets(name, (WidgetTester tester) async {
        await start(tester);
        try {
          await body(tester);
        } finally {
          await finish(tester);
        }
      });
    }

    nativeTest('a ring adopted after the gateway one ends with it', (
      WidgetTester tester,
    ) async {
      gatewayRing();
      await flush(tester);
      await nativeRing(tester);
      expect(running, hasLength(1));

      calls().removeUserFromPendingRing(
        channelId: '10',
        userId: kTestAccountUserId,
      );
      await flush(tester);

      expect(running, isEmpty);
    });

    nativeTest('a ring shown in the background ends with the call', (
      WidgetTester tester,
    ) async {
      container.read(appUiForegroundProvider.notifier).setResumed(false);
      await flush(tester);
      gatewayRing();
      await flush(tester);
      expect(running, hasLength(1));

      calls().deleteCall('10');
      await flush(tester);

      expect(running, isEmpty);
    });

    nativeTest('a push ahead of the gateway keeps ringing', (
      WidgetTester tester,
    ) async {
      await nativeRing(tester);
      await tester.pump(
        kVoiceCallKitGatewayRingSyncDelay - const Duration(seconds: 3),
      );
      await flush(tester);
      expect(running, hasLength(1));

      gatewayRing();
      await tester.pump(kVoiceCallKitGatewayRingSyncDelay);
      await flush(tester);

      expect(running, hasLength(1));
    });

    nativeTest('a ring answered on another device stops', (
      WidgetTester tester,
    ) async {
      calls().createCall('10', messageId: messageId, ringing: <String>[]);
      await nativeRing(tester);
      expect(running, hasLength(1));

      await tester.pump(kVoiceCallKitGatewayRingSyncDelay);
      await flush(tester);

      expect(running, isEmpty);
    });

    nativeTest('a ring waits for a gateway that is reconnecting', (
      WidgetTester tester,
    ) async {
      gateway.current = GatewayState.connecting;
      await nativeRing(tester);
      await tester.pump(kVoiceCallKitGatewayRingSyncDelay);
      await flush(tester);
      expect(running, hasLength(1));

      gateway.current = GatewayState.connected;
      await tester.pump(kVoiceCallKitGatewayRingSyncDelay);
      await flush(tester);

      expect(running, isEmpty);
    });

    nativeTest('hanging up from a headset right after joining leaves', (
      WidgetTester tester,
    ) async {
      container.read(voiceSessionProvider.notifier).state = call;
      await flush(tester);

      await emitCallEvent('ACTION_CALL_ENDED', running.single);
      await flush(tester);

      expect(container.read(voiceSessionProvider).isInVoice, isFalse);
    });

    nativeTest('a late ring for the joined channel is ended', (
      WidgetTester tester,
    ) async {
      container.read(voiceSessionProvider.notifier).state = call;
      await flush(tester);
      final Object? activeId = running.single['id'];

      await nativeRing(tester);

      expect(running.map((Map<String, Object?> c) => c['id']), <Object?>[
        activeId,
      ]);
    });

    nativeTest('the same call can be declined each time it rings', (
      WidgetTester tester,
    ) async {
      for (int i = 0; i < 2; i++) {
        gatewayRing();
        await flush(tester);
        await nativeRing(tester);
        running.clear();
        await emitCallEvent('ACTION_CALL_DECLINE', ring());
        await flush(tester);

        expect(
          container.read(pendingIncomingVoiceChannelIdsProvider),
          isEmpty,
          reason: 'ring $i',
        );
      }
    });

    nativeTest('a decline counts after the app ended the last ring', (
      WidgetTester tester,
    ) async {
      gatewayRing();
      await flush(tester);
      await nativeRing(tester);
      calls().deleteCall('10');
      await flush(tester);
      expect(running, isEmpty);

      gatewayRing();
      await flush(tester);
      await nativeRing(tester);
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 2100)),
      );
      running.clear();
      await emitCallEvent('ACTION_CALL_DECLINE', ring());
      await flush(tester);

      expect(container.read(pendingIncomingVoiceChannelIdsProvider), isEmpty);
    });

    nativeTest('a ring survives a new gateway session', (
      WidgetTester tester,
    ) async {
      gatewayRing();
      await flush(tester);
      await nativeRing(tester);
      container.read(gatewayFullRecoveryProvider.notifier).bump();
      calls().clear();
      await flush(tester);
      expect(running, hasLength(1));

      gatewayRing();
      await flush(tester);
      await tester.pump(kVoiceCallKitGatewayRingSyncDelay);
      await flush(tester);
      expect(running, hasLength(1));
    });

    nativeTest('a ring missing from a new gateway session ends', (
      WidgetTester tester,
    ) async {
      gatewayRing();
      await flush(tester);
      await nativeRing(tester);
      container.read(gatewayFullRecoveryProvider.notifier).bump();
      calls().clear();
      await flush(tester);
      await tester.pump(kVoiceCallKitGatewayRingSyncDelay);
      await flush(tester);

      expect(running, isEmpty);
    });

    nativeTest('a repeated decline is handled once', (
      WidgetTester tester,
    ) async {
      gatewayRing();
      await flush(tester);
      await nativeRing(tester);
      running.clear();
      await emitCallEvent('ACTION_CALL_DECLINE', ring());
      await flush(tester);
      gatewayRing();
      await flush(tester);

      await emitCallEvent('ACTION_CALL_DECLINE', ring());
      await flush(tester);

      expect(container.read(pendingIncomingVoiceChannelIdsProvider), <String>[
        '10',
      ]);
    });

    nativeTest('the sheet for another account closes when its ring ends', (
      WidgetTester tester,
    ) async {
      final Map<String, Object?> foreign = ring(targetUserId: 'other');
      running.add(foreign);
      await emitCallEvent('ACTION_CALL_INCOMING', foreign);
      await flush(tester);
      await tester.pumpAndSettle();
      expect(find.text(testL10n.incomingVoiceCallAccept), findsOneWidget);

      await emitCallEvent('ACTION_CALL_TIMEOUT', foreign);
      await flush(tester);
      await tester.pumpAndSettle();

      expect(find.text(testL10n.incomingVoiceCallAccept), findsNothing);
      expect(running, isEmpty);
    });
  });
}
