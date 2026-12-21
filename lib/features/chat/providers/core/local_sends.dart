import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/local_send_codec.dart';

typedef MaybeCreatedLookup = ({bool adopted, Object? error});

class LocalSendPeer {
  const LocalSendPeer({
    required this.changed,
    required this.discarded,
    required this.holds,
  });

  final void Function(Message message) changed;
  final void Function(Message message) discarded;
  final bool Function(String channelId) holds;
}

class LocalSends {
  final Map<String, Message> localSends = <String, Message>{};

  final Map<String, Message> inFlightOptimisticMessages = <String, Message>{};

  final Map<String, RetrySendOptions> retrySendOptions =
      <String, RetrySendOptions>{};

  final Map<String, int> sendsAwaitingReconnect = <String, int>{};

  final Map<String, List<String>> maybeCreatedSends = <String, List<String>>{};

  final Map<String, Future<MaybeCreatedLookup>> maybeCreatedLookups =
      <String, Future<MaybeCreatedLookup>>{};

  final Set<String> maybeCreatedResolvers = <String>{};

  final Map<String, Future<void>> orderedAttachmentSends =
      <String, Future<void>>{};

  String? restoredFor;

  final Map<Object, LocalSendPeer> _peers = <Object, LocalSendPeer>{};

  void Function() addPeer(Object owner, LocalSendPeer peer) {
    _peers[owner] = peer;
    return () {
      if (identical(_peers[owner], peer)) {
        _peers.remove(owner);
      }
    };
  }

  void announceChanged(Object from, Message message) {
    for (final MapEntry<Object, LocalSendPeer> entry
        in _peers.entries.toList()) {
      if (!identical(entry.key, from)) {
        entry.value.changed(message);
      }
    }
  }

  void announceDiscarded(Object from, Message message) {
    for (final MapEntry<Object, LocalSendPeer> entry
        in _peers.entries.toList()) {
      if (!identical(entry.key, from)) {
        entry.value.discarded(message);
      }
    }
  }

  bool heldElsewhere(Object owner, String channelId) => _peers.entries.any(
    (MapEntry<Object, LocalSendPeer> entry) =>
        !identical(entry.key, owner) && entry.value.holds(channelId),
  );

  void resetFor(String? userId) {
    if (restoredFor == userId) {
      return;
    }
    localSends.clear();
    inFlightOptimisticMessages.clear();
    retrySendOptions.clear();
    sendsAwaitingReconnect.clear();
    maybeCreatedSends.clear();
    maybeCreatedLookups.clear();
    maybeCreatedResolvers.clear();
    restoredFor = null;
  }
}

final Provider<LocalSends> localSendsProvider = Provider<LocalSends>(
  (Ref ref) => LocalSends(),
);
