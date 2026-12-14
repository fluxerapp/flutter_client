import 'package:fluxer_app/features/notifications/domain/in_app_message.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'in_app_queue_provider.g.dart';

@Riverpod(keepAlive: true)
class InAppQueue extends _$InAppQueue {
  static const int kLimit = 10;

  @override
  List<InAppMessage> build() => const <InAppMessage>[];

  void enqueue(InAppMessage message) {
    if (state.any((InAppMessage n) => n.messageId == message.messageId)) {
      return;
    }
    final List<InAppMessage> next = <InAppMessage>[...state, message];
    while (next.length > kLimit) {
      next.removeAt(1);
    }
    state = List<InAppMessage>.unmodifiable(next);
  }

  void advance() {
    if (state.isEmpty) {
      return;
    }
    state = List<InAppMessage>.unmodifiable(state.skip(1));
  }

  void clear() {
    if (state.isEmpty) {
      return;
    }
    state = const <InAppMessage>[];
  }

  void removeChannel(String channelId) {
    _removeWhere((InAppMessage n) => n.channelId == channelId);
  }

  void removeMessages(String channelId, Iterable<String> messageIds) {
    final Set<String> ids = messageIds.toSet();
    _removeWhere(
      (InAppMessage n) => n.channelId == channelId && ids.contains(n.messageId),
    );
  }

  void _removeWhere(bool Function(InAppMessage) test) {
    if (!state.any(test)) {
      return;
    }
    state = List<InAppMessage>.unmodifiable(
      state.where((InAppMessage n) => !test(n)),
    );
  }
}
