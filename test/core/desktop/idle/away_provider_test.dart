import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/desktop/idle/away_provider.dart';
import 'package:fluxer_app/core/desktop/idle/system_idle_time.dart';
import 'package:fluxer_app/core/desktop/window/window_focus_provider.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_dart/export.dart';

import '../../../helpers/user_settings.dart';

class _FakeFocus extends DesktopWindowFocused {
  @override
  bool build() => false;
}

class _FakeSpeakers extends VoiceActiveSpeakers {
  @override
  VoiceActiveSpeakersState build() => const VoiceActiveSpeakersState();

  void speak(String key) {
    state = VoiceActiveSpeakersState(speakingKeys: <String>{key});
  }
}

class _FakeSession extends VoiceSession {
  @override
  VoiceSessionState build() =>
      const VoiceSessionState(activeConnectionId: 'mine');
}

final class _Settings extends Notifier<UserSettingsResponse?> {
  @override
  UserSettingsResponse? build() => testUserSettings(afkTimeout: 120);

  void setTimeoutSeconds(int seconds) {
    state = testUserSettings(afkTimeout: seconds);
  }
}

final NotifierProvider<_Settings, UserSettingsResponse?> _settingsProvider =
    NotifierProvider<_Settings, UserSettingsResponse?>(_Settings.new);

ProviderContainer _container(SystemIdleTimeReader reader) {
  final ProviderContainer container = ProviderContainer(
    overrides: [
      systemIdleTimeReaderProvider.overrideWithValue(reader),
      desktopWindowFocusedProvider.overrideWith(_FakeFocus.new),
      voiceActiveSpeakersProvider.overrideWith(_FakeSpeakers.new),
      voiceSessionProvider.overrideWith(_FakeSession.new),
      userSettingsStatusProvider.overrideWith(
        (Ref ref) => ref.watch(_settingsProvider),
      ),
    ],
  );
  return container;
}

void _movePointer() {
  GestureBinding.instance.pointerRouter.route(const PointerHoverEvent());
}

void _pressKey() {
  HardwareKeyboard.instance
    ..handleKeyEvent(
      const KeyDownEvent(
        physicalKey: PhysicalKeyboardKey.keyA,
        logicalKey: LogicalKeyboardKey.keyA,
        timeStamp: Duration.zero,
      ),
    )
    ..handleKeyEvent(
      const KeyUpEvent(
        physicalKey: PhysicalKeyboardKey.keyA,
        logicalKey: LogicalKeyboardKey.keyA,
        timeStamp: Duration.zero,
      ),
    );
}

_FakeSpeakers _speakers(ProviderContainer container) =>
    container.read(voiceActiveSpeakersProvider.notifier) as _FakeSpeakers;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  void run(
    SystemIdleTimeReader reader,
    void Function(FakeAsync async, ProviderContainer container) body,
  ) {
    fakeAsync((FakeAsync async) {
      final ProviderContainer container = _container(reader)
        ..read(desktopAwayProvider);
      body(async, container);
      container.dispose();
    });
  }

  test('goes away after the configured timeout without input', () {
    Duration idle = Duration.zero;
    run(() async => idle, (FakeAsync async, ProviderContainer container) {
      for (var i = 1; i <= 3; i++) {
        idle += const Duration(seconds: 30);
        async.elapse(const Duration(seconds: 30));
      }
      expect(container.read(desktopAwayProvider), isFalse);
      idle += const Duration(seconds: 30);
      async.elapse(const Duration(seconds: 30));
      expect(container.read(desktopAwayProvider), isTrue);
    });
  });

  test('tells how long nobody was active and whether it can know', () {
    Duration? idle = Duration.zero;
    run(() async => idle, (FakeAsync async, ProviderContainer container) {
      final DesktopAway away = container.read(desktopAwayProvider.notifier);
      idle = const Duration(seconds: 30);
      async.elapse(const Duration(seconds: 30));
      expect(away.inactiveFor, const Duration(seconds: 30));
      expect(away.knowsSystemIdle, isTrue);
      idle = null;
      async.elapse(const Duration(seconds: 30));
      expect(away.knowsSystemIdle, isFalse);
      idle = const Duration(seconds: 5);
      async.elapse(const Duration(minutes: 1));
      expect(away.knowsSystemIdle, isTrue);
      expect(away.inactiveFor, const Duration(seconds: 5));
    });
  });

  test('stays active while another app is being used', () {
    run(() async => const Duration(seconds: 2), (
      FakeAsync async,
      ProviderContainer container,
    ) {
      async.elapse(const Duration(hours: 1));
      expect(container.read(desktopAwayProvider), isFalse);
    });
  });

  test('comes back as soon as the pointer moves', () {
    run(() async => null, (FakeAsync async, ProviderContainer container) {
      async.elapse(const Duration(minutes: 3));
      expect(container.read(desktopAwayProvider), isTrue);
      _movePointer();
      expect(container.read(desktopAwayProvider), isFalse);
    });
  });

  test('comes back as soon as a key is pressed', () {
    run(() async => null, (FakeAsync async, ProviderContainer container) {
      async.elapse(const Duration(minutes: 3));
      expect(container.read(desktopAwayProvider), isTrue);
      _pressKey();
      expect(container.read(desktopAwayProvider), isFalse);
    });
  });

  test('stays active while speaking without a pause', () {
    run(() async => const Duration(hours: 1), (
      FakeAsync async,
      ProviderContainer container,
    ) {
      _speakers(container).speak('user_1_mine');
      async.elapse(const Duration(minutes: 10));
      expect(container.read(desktopAwayProvider), isFalse);
    });
  });

  test('ignores other people speaking', () {
    run(() async => const Duration(hours: 1), (
      FakeAsync async,
      ProviderContainer container,
    ) {
      _speakers(container).speak('user_2_theirs');
      async.elapse(const Duration(minutes: 10));
      expect(container.read(desktopAwayProvider), isTrue);
    });
  });

  test('falls back to app input when system idle time is unavailable', () {
    run(() async => null, (FakeAsync async, ProviderContainer container) {
      async.elapse(const Duration(seconds: 90));
      _movePointer();
      async.elapse(const Duration(seconds: 90));
      expect(container.read(desktopAwayProvider), isFalse);
      async.elapse(const Duration(seconds: 60));
      expect(container.read(desktopAwayProvider), isTrue);
    });
  });

  test('does not trust a system idle time that never leaves zero', () {
    run(() async => Duration.zero, (
      FakeAsync async,
      ProviderContainer container,
    ) {
      async.elapse(const Duration(minutes: 10));
      expect(container.read(desktopAwayProvider), isTrue);
    });
  });

  test('waits for a slow reader instead of stacking reads', () {
    int reads = 0;
    final Completer<Duration?> pending = Completer<Duration?>();
    run(
      () {
        reads++;
        return pending.future;
      },
      (FakeAsync async, ProviderContainer container) {
        async.elapse(const Duration(minutes: 5));
        expect(reads, 1);
        expect(container.read(desktopAwayProvider), isTrue);
      },
    );
  });

  test('applies a changed timeout right away', () {
    run(() async => null, (FakeAsync async, ProviderContainer container) {
      async.elapse(const Duration(seconds: 90));
      expect(container.read(desktopAwayProvider), isFalse);
      container.read(_settingsProvider.notifier).setTimeoutSeconds(60);
      container.read(userSettingsStatusProvider);
      async.flushMicrotasks();
      expect(container.read(desktopAwayProvider), isTrue);
    });
  });
}
