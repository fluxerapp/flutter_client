import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/core/local_send_codec.dart';

typedef MaybeCreatedLookup = ({bool adopted, Object? error});

class LocalSendPeer {
  const LocalSendPeer({
    required this.changed,
    required this.discarded,
    required this.holds,
    required this.flush,
  });

  final void Function(Message message) changed;
  final void Function(Message message) discarded;
  final bool Function(String channelId) holds;
  final void Function() flush;
}

class LocalSends {
  static const List<Duration> _kFlushBackoff = <Duration>[
    Duration(seconds: 5),
    Duration(seconds: 10),
    Duration(seconds: 20),
    Duration(seconds: 30),
  ];

  final Map<String, Message> localSends = <String, Message>{};

  final Map<String, Message> inFlightOptimisticMessages = <String, Message>{};

  final Map<String, RetrySendOptions> retrySendOptions =
      <String, RetrySendOptions>{};

  final Set<String> queuedSends = <String>{};

  final Set<String> flushingChannels = <String>{};

  Timer? _flushTimer;
  int _flushAttempts = 0;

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

  bool hasQueueFor(String channelId) =>
      flushingChannels.contains(channelId) || nextQueuedFor(channelId) != null;

  Message? nextQueuedFor(String channelId) {
    for (final Message message in localSends.values) {
      if (message.channelId == channelId && queuedSends.contains(message.id)) {
        return message;
      }
    }
    return null;
  }

  void scheduleFlush() {
    if (queuedSends.isEmpty) {
      resetFlushBackoff();
      return;
    }
    if (_flushTimer != null) {
      return;
    }
    final Duration delay =
        _kFlushBackoff[min(_flushAttempts, _kFlushBackoff.length - 1)];
    _flushAttempts++;
    _flushTimer = Timer(delay, () {
      _flushTimer = null;
      if (_peers.isNotEmpty) {
        _peers.values.first.flush();
      }
    });
  }

  void resetFlushBackoff() {
    _flushTimer?.cancel();
    _flushTimer = null;
    _flushAttempts = 0;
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
    queuedSends.clear();
    resetFlushBackoff();
    maybeCreatedSends.clear();
    maybeCreatedLookups.clear();
    maybeCreatedResolvers.clear();
    restoredFor = null;
  }
}

final Provider<LocalSends> localSendsProvider = Provider<LocalSends>((Ref ref) {
  final LocalSends sends = LocalSends();
  ref.onDispose(sends.resetFlushBackoff);
  return sends;
});
