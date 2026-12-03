const int kDefaultNotificationSoundCooldownMinutes = 2;

const List<int> kNotificationSoundCooldownMinuteOptions = <int>[
  1,
  2,
  5,
  10,
  15,
  30,
];

const int kDefaultNotificationSoundCooldownMs =
    kDefaultNotificationSoundCooldownMinutes * Duration.millisecondsPerMinute;

bool isNotificationSoundCoolingDown({
  required int? lastSoundAtMs,
  required int nowMs,
  required int cooldownMs,
}) {
  if (cooldownMs <= 0 || lastSoundAtMs == null) {
    return false;
  }
  final int elapsedMs = nowMs - lastSoundAtMs;
  return elapsedMs >= 0 && elapsedMs < cooldownMs;
}

class NotificationSoundCooldownTracker {
  final Map<String, int> _lastSoundAtMs = <String, int>{};
  final Set<String> _pendingChannelIds = <String>{};

  bool queue(String channelId, {required int nowMs, required int cooldownMs}) {
    if (isNotificationSoundCoolingDown(
      lastSoundAtMs: _lastSoundAtMs[channelId],
      nowMs: nowMs,
      cooldownMs: cooldownMs,
    )) {
      return false;
    }
    _pendingChannelIds.add(channelId);
    return true;
  }

  void commitPending({required int nowMs}) {
    for (final String channelId in _pendingChannelIds) {
      _lastSoundAtMs[channelId] = nowMs;
    }
    _pendingChannelIds.clear();
  }

  void dropPending() {
    _pendingChannelIds.clear();
  }

  void reset(String channelId) {
    _lastSoundAtMs.remove(channelId);
    _pendingChannelIds.remove(channelId);
  }
}
