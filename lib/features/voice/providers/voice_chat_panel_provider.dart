import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'voice_chat_panel_provider.g.dart';

@Riverpod(keepAlive: true)
class VoiceChatPanel extends _$VoiceChatPanel {
  @override
  String? build() => null;

  void open(String channelId) {
    if (state != channelId) {
      state = channelId;
    }
  }

  void close(String channelId) {
    if (state == channelId) {
      state = null;
    }
  }
}

@riverpod
bool voiceChatPanelOpen(Ref ref, String channelId) => ref.watch(
  voiceChatPanelProvider.select((String? open) => open == channelId),
);
