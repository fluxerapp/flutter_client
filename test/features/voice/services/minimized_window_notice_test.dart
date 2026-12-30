import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/services/minimized_window_notice.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_dart/gateway.dart';

import '../../../helpers/test_l10n.dart';

void main() {
  final Set<String> minimized = <String>{};

  setUp(minimized.clear);

  void run(
    ScreenShareSourceKind kind,
    void Function(FakeAsync async, ProviderContainer container) body,
  ) => fakeAsync((FakeAsync async) {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        windowMinimizedReaderProvider.overrideWithValue(minimized.contains),
        activeSelfVoiceStateProvider.overrideWithValue(
          const VoiceState(userId: '1', selfStream: true),
        ),
        appLocalizationsProvider.overrideWithValue(testL10n),
      ],
    )..read(minimizedWindowNoticeProvider);
    container
        .read(activeScreenShareSourceProvider.notifier)
        .set(ScreenShareSource(id: '7', name: 'Editor', kind: kind));
    async.elapse(const Duration(seconds: 1));
    body(async, container);
    container.dispose();
  });

  Iterable<String> shown(ProviderContainer container) => <String>[
    for (final ToastEntry entry in container.read(toastProvider))
      if (entry.isVisible) entry.toast.message,
  ];

  test('a minimized window is pointed out once until it is back', () {
    run(ScreenShareSourceKind.window, (
      FakeAsync async,
      ProviderContainer container,
    ) {
      expect(shown(container), isEmpty);
      minimized.add('7');
      async.elapse(const Duration(seconds: 2));
      expect(shown(container), <String>[testL10n.voiceShareWindowMinimized]);
      minimized.clear();
      async.elapse(const Duration(seconds: 1));
      expect(shown(container), isEmpty);
      minimized.add('7');
      async.elapse(const Duration(seconds: 2));
      expect(shown(container), hasLength(1));
      async.elapse(const Duration(seconds: 30));
      expect(shown(container), isEmpty);
    });
  });

  test('a shared screen cannot be minimized', () {
    minimized.add('7');
    run(ScreenShareSourceKind.screen, (
      FakeAsync async,
      ProviderContainer container,
    ) {
      async.elapse(const Duration(seconds: 5));
      expect(shown(container), isEmpty);
    });
  });
}
