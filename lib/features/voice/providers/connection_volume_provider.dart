import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/voice_settings_state.dart';

final connectionVolumesProvider =
    NotifierProvider<ConnectionVolumesNotifier, Map<String, int>>(
      ConnectionVolumesNotifier.new,
    );

class ConnectionVolumesNotifier extends Notifier<Map<String, int>> {
  @override
  Map<String, int> build() => const <String, int>{};

  void setVolume(String connectionId, int percent) => state = <String, int>{
    ...state,
    connectionId: clampRemoteVolumePercent(percent),
  };

  void clear() {
    if (state.isNotEmpty) {
      state = const <String, int>{};
    }
  }
}
