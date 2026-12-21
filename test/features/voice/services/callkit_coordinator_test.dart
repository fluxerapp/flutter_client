import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/account_sessions/session_hooks.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/database/device/device_database.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/instance/config_snapshot.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/local_settings/local_settings_store.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/voice/providers/callkit_engine_gate_provider.dart';
import 'package:fluxer_app/features/voice/providers/pending_foreign_call_join_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/services/callkit_coordinator.dart';
import 'package:fluxer_app/features/voice/utils/callkit/call_in_progress_marker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/open_test_device_database.dart';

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

final Provider<void> _coordinator = Provider<void>((Ref ref) {
  final VoiceCallKitCoordinatorLogic logic = VoiceCallKitCoordinatorLogic(ref)
    ..init();
  ref.onDispose(logic.dispose);
});

void main() {
  final TestWidgetsFlutterBinding binding =
      TestWidgetsFlutterBinding.ensureInitialized();

  late List<Map<String, Object?>> running;

  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    running = <Map<String, Object?>>[];
    binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed)
      ..defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('livekit_client'),
        (_) async => true,
      )
      ..defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('dev.fluttercommunity.plus/connectivity'),
        (_) async => <String>['none'],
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
}
