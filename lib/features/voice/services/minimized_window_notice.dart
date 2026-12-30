import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_source.dart';
import 'package:fluxer_app/features/voice/providers/active_screen_share_source_provider.dart';
import 'package:fluxer_app/features/voice/providers/active_self_voice_state_provider.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/window_minimized.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_dart/gateway.dart';

typedef WindowMinimizedReader = bool Function(String sourceId);

final windowMinimizedReaderProvider = Provider<WindowMinimizedReader?>(
  (Ref ref) => defaultTargetPlatform == TargetPlatform.windows && !kIsWeb
      ? isWindowMinimized
      : null,
);

final minimizedWindowNoticeProvider = Provider<MinimizedWindowNotice>((
  Ref ref,
) {
  final MinimizedWindowNotice notice = MinimizedWindowNotice(ref);
  ref.onDispose(notice.dispose);
  return notice;
});

class MinimizedWindowNotice {
  MinimizedWindowNotice(this._ref)
    : _isMinimized = _ref.read(windowMinimizedReaderProvider) {
    if (_isMinimized == null) {
      return;
    }
    final ProviderContainer container = _ref.container;
    _subscriptions = <ProviderSubscription<Object?>>[
      container.listen<ScreenShareSource?>(activeScreenShareSourceProvider, (
        _,
        ScreenShareSource? source,
      ) {
        _source = source;
        _sync();
      }, fireImmediately: true),
      container.listen<bool>(
        activeSelfVoiceStateProvider.select(
          (VoiceState? self) => self?.selfStream ?? false,
        ),
        (_, bool sharing) {
          _sharing = sharing;
          _sync();
        },
        fireImmediately: true,
      ),
    ];
  }

  static const Duration _kCheckInterval = Duration(seconds: 1);
  static const Duration _kShown = Duration(seconds: 10);

  final Ref _ref;
  final WindowMinimizedReader? _isMinimized;
  List<ProviderSubscription<Object?>> _subscriptions =
      const <ProviderSubscription<Object?>>[];
  ScreenShareSource? _source;
  bool _sharing = false;
  Timer? _timer;
  FluxerToast? _toast;

  void _sync() {
    _timer?.cancel();
    _timer = null;
    _hide();
    if (_sharing && _source?.kind == ScreenShareSourceKind.window) {
      _timer = Timer.periodic(_kCheckInterval, (_) => _check());
    }
  }

  void _check() {
    final ScreenShareSource? source = _source;
    if (source == null || !_isMinimized!(source.id)) {
      _hide();
    } else if (_toast == null) {
      final FluxerToast toast = _toast = FluxerToast(
        message: _ref.read(appLocalizationsProvider).voiceShareWindowMinimized,
        duration: _kShown,
      );
      _ref.read(toastProvider.notifier).show(toast);
    }
  }

  void _hide() {
    if (_toast case final FluxerToast toast) {
      _toast = null;
      _ref.read(toastProvider.notifier).hide(toast);
    }
  }

  void dispose() {
    _timer?.cancel();
    for (final ProviderSubscription<Object?> subscription in _subscriptions) {
      subscription.close();
    }
  }
}
