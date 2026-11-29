import 'package:flutter_riverpod/flutter_riverpod.dart';

class VoiceLocalVideoDisabled extends Notifier<Set<String>> {
  @override
  Set<String> build() => const <String>{};

  void setDisabled(String identity, {required bool disabled}) {
    if (identity.isEmpty || state.contains(identity) == disabled) {
      return;
    }
    state = disabled
        ? <String>{...state, identity}
        : (Set<String>.from(state)..remove(identity));
  }

  void clear() {
    if (state.isNotEmpty) {
      state = const <String>{};
    }
  }
}

final NotifierProvider<VoiceLocalVideoDisabled, Set<String>>
voiceLocalVideoDisabledProvider =
    NotifierProvider<VoiceLocalVideoDisabled, Set<String>>(
      VoiceLocalVideoDisabled.new,
    );
