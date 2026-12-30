import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String kLastCallUsedEngineKey = 'voice_last_call_used_engine';

final expectsEngineProvider = NotifierProvider<ExpectsEngine, bool>(
  ExpectsEngine.new,
);

class ExpectsEngine extends Notifier<bool> {
  bool _hasCalled = false;

  @override
  bool build() {
    ref.listen<bool?>(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.isConnected ? s.engine != null : null,
      ),
      (_, bool? usesEngine) {
        if (usesEngine != null) {
          _remember(usesEngine: usesEngine);
        }
      },
    );
    final VoiceSessionState session = ref.read(voiceSessionProvider);
    unawaited(_load());
    return session.isConnected && session.engine != null;
  }

  void _remember({required bool usesEngine}) {
    if (_hasCalled && state == usesEngine) {
      return;
    }
    _hasCalled = true;
    state = usesEngine;
    unawaited(_save(usesEngine: usesEngine));
  }

  Future<void> _load() async {
    try {
      final SharedPreferences preferences =
          await SharedPreferences.getInstance();
      final bool stored = preferences.getBool(kLastCallUsedEngineKey) ?? false;
      if (ref.mounted && !_hasCalled && stored) {
        state = true;
      }
    } on Object catch (error, stackTrace) {
      talker.error('[Voice] Could not load the last system', error, stackTrace);
    }
  }

  Future<void> _save({required bool usesEngine}) async {
    try {
      final SharedPreferences preferences =
          await SharedPreferences.getInstance();
      await preferences.setBool(kLastCallUsedEngineKey, usesEngine);
    } on Object catch (error, stackTrace) {
      talker.error('[Voice] Could not save the last system', error, stackTrace);
    }
  }
}

final noiseSuppressionChoicesProvider = Provider<List<NoiseSuppressionBackend>>(
  (Ref ref) => <NoiseSuppressionBackend>[
    for (final NoiseSuppressionBackend backend
        in NoiseSuppressionBackend.available)
      if (!ref.watch(expectsEngineProvider) || backend.inEngine == backend)
        backend,
  ],
);
