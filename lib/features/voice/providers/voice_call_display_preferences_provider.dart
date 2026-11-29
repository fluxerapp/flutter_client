import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'voice_call_display_preferences_provider.g.dart';

class VoiceCallDisplayPreferencesState {
  const VoiceCallDisplayPreferencesState({
    this.onlyShowVideos = false,
    this.showOwnCamera = true,
    this.showOwnScreenShare = true,
    this.isSelfViewMinimized = false,
  });

  final bool onlyShowVideos;
  final bool showOwnCamera;
  final bool showOwnScreenShare;
  final bool isSelfViewMinimized;

  VoiceCallDisplayPreferencesState copyWith({
    bool? onlyShowVideos,
    bool? showOwnCamera,
    bool? showOwnScreenShare,
    bool? isSelfViewMinimized,
  }) {
    return VoiceCallDisplayPreferencesState(
      onlyShowVideos: onlyShowVideos ?? this.onlyShowVideos,
      showOwnCamera: showOwnCamera ?? this.showOwnCamera,
      showOwnScreenShare: showOwnScreenShare ?? this.showOwnScreenShare,
      isSelfViewMinimized: isSelfViewMinimized ?? this.isSelfViewMinimized,
    );
  }
}

@Riverpod(keepAlive: true)
class VoiceCallDisplayPreferences extends _$VoiceCallDisplayPreferences {
  @override
  VoiceCallDisplayPreferencesState build() {
    return const VoiceCallDisplayPreferencesState();
  }

  void setOnlyShowVideos({required bool value}) {
    state = state.copyWith(onlyShowVideos: value);
  }

  void setShowOwnCamera({required bool value}) {
    state = state.copyWith(showOwnCamera: value);
  }

  void setShowOwnScreenShare({required bool value}) {
    state = state.copyWith(showOwnScreenShare: value);
  }

  void reset() {
    state = const VoiceCallDisplayPreferencesState();
  }
}
