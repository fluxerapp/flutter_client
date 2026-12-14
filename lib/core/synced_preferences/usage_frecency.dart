import 'dart:convert';
import 'dart:math' as math;

import 'package:fixnum/fixnum.dart';
import 'package:flutter/foundation.dart' show immutable, listEquals, mergeSort;
import 'package:fluxer_app/core/synced_preferences/generated/fluxer/user/preferences/v1/pickers.pb.dart'
    as pickers_pb;

const int kMaxRecentUses = 10;
const int kMaxSavedUsageKeys = 100;
const int kMaxUsageCount = 100000;
const int kMaxUsageKeyLength = 256;
const int _kMaxPendingUses = 1000;

const int _kDayMs = 24 * 60 * 60 * 1000;
const List<(int, int)> _kUseWeightByMaxAgeDays = [
  (3, 100),
  (15, 70),
  (30, 50),
  (45, 30),
  (80, 10),
];
const int _kOldestUseWeight = 1;

@immutable
class UsageEntry {
  const UsageEntry({required this.count, required this.recentUsesMs});

  final int count;
  final List<int> recentUsesMs;

  int get lastUsedMs => recentUsesMs.isEmpty ? 0 : recentUsesMs.last;

  @override
  bool operator ==(Object other) =>
      other is UsageEntry &&
      other.count == count &&
      listEquals(other.recentUsesMs, recentUsesMs);

  @override
  int get hashCode => Object.hash(count, Object.hashAll(recentUsesMs));

  @override
  String toString() => 'UsageEntry($count, $recentUsesMs)';
}

@immutable
class PendingUse {
  const PendingUse(this.key, this.atMs);

  final String key;
  final int atMs;

  @override
  bool operator ==(Object other) =>
      other is PendingUse && other.key == key && other.atMs == atMs;

  @override
  int get hashCode => Object.hash(key, atMs);

  @override
  String toString() => 'PendingUse($key, $atMs)';
}

typedef UsageIdentity = ({String key, String identity});

typedef UsageKeyNormalizer = UsageIdentity? Function(String key);

enum UsageRankFormula { general, reaction }

@immutable
class UsageRanking {
  const UsageRanking({
    required this.rankedKeys,
    required this.scoreByIdentity,
    required this.rankByIdentity,
  });

  static const empty = UsageRanking(
    rankedKeys: [],
    scoreByIdentity: {},
    rankByIdentity: {},
  );

  final List<String> rankedKeys;
  final Map<String, int> scoreByIdentity;
  final Map<String, int> rankByIdentity;
}

bool isValidUsageKey(String key) =>
    key.isNotEmpty && key.length <= kMaxUsageKeyLength;

UsageIdentity? normalizePlainUsageKey(String key) =>
    isValidUsageKey(key) ? (key: key, identity: key) : null;

int _useWeight(int usedAtMs, int nowMs) {
  final int ageDays = math.max(0, nowMs - usedAtMs) ~/ _kDayMs;
  for (final (int maxAgeDays, int weight) in _kUseWeightByMaxAgeDays) {
    if (ageDays <= maxAgeDays) {
      return weight;
    }
  }
  return _kOldestUseWeight;
}

int usageScore(UsageEntry entry, int nowMs) => entry.recentUsesMs.fold(
  0,
  (int sum, int at) => sum + _useWeight(at, nowMs),
);

int _generalRank(UsageEntry entry, int score) =>
    (entry.count * score / entry.recentUsesMs.length).ceil();

int _reactionRank(UsageEntry entry, int score, int maxCount) =>
    (1000 * (0.2 * (entry.count / maxCount) + 0.8 * (score / 1000))).truncate();

List<int> _newestUses(Iterable<int> uses) {
  final List<int> sorted = uses.toList()..sort();
  return sorted.length > kMaxRecentUses
      ? sorted.sublist(sorted.length - kMaxRecentUses)
      : sorted;
}

UsageEntry _recordUse(UsageEntry? existing, int usedAtMs) => UsageEntry(
  count: math.min((existing?.count ?? 0) + 1, kMaxUsageCount),
  recentUsesMs: _newestUses([...?existing?.recentUsesMs, usedAtMs]),
);

UsageEntry _mergeEntries(UsageEntry a, UsageEntry b) => UsageEntry(
  count: math.min(a.count + b.count, kMaxUsageCount),
  recentUsesMs: _newestUses([...a.recentUsesMs, ...b.recentUsesMs]),
);

class _UsageIdentityIndex {
  _UsageIdentityIndex(Map<String, UsageEntry> usage, this._normalize) {
    for (final String key in usage.keys) {
      final UsageIdentity? normalized = _normalize(key);
      if (normalized != null) {
        _keyByIdentity[normalized.identity] = key;
      }
    }
  }

  final UsageKeyNormalizer _normalize;
  final Map<String, String> _keyByIdentity = {};

  String? resolve(String key) {
    final UsageIdentity? normalized = _normalize(key);
    if (normalized == null) {
      return null;
    }
    return _keyByIdentity.putIfAbsent(
      normalized.identity,
      () => normalized.key,
    );
  }
}

List<PendingUse> _addPendingUse(List<PendingUse> pending, PendingUse use) {
  final List<PendingUse> next = [...pending, use];
  return next.length > _kMaxPendingUses
      ? next.sublist(next.length - _kMaxPendingUses)
      : next;
}

typedef RecordedUses = ({
  Map<String, UsageEntry> usage,
  List<PendingUse> pending,
  List<String> invalidKeys,
});

RecordedUses recordUses(
  Map<String, UsageEntry> usage,
  List<PendingUse> pending,
  Iterable<String> keys,
  int usedAtMs,
  UsageKeyNormalizer normalize,
) {
  final index = _UsageIdentityIndex(usage, normalize);
  final next = Map<String, UsageEntry>.of(usage);
  final invalidKeys = <String>[];
  var nextPending = pending;
  for (final String rawKey in keys) {
    final String? key = index.resolve(rawKey);
    if (key == null) {
      invalidKeys.add(rawKey);
      continue;
    }
    next[key] = _recordUse(next[key], usedAtMs);
    nextPending = _addPendingUse(nextPending, PendingUse(key, usedAtMs));
  }
  return (usage: next, pending: nextPending, invalidKeys: invalidKeys);
}

UsageEntry? _sanitizeEntry({
  required int count,
  required int lastUsedMs,
  required Iterable<int> recentUsesMs,
  required int nowMs,
}) {
  if (count < 1) {
    return null;
  }
  final int cappedCount = math.min(count, kMaxUsageCount);
  List<int> uses = [
    for (final int at in recentUsesMs)
      if (at > 0) math.min(at, nowMs),
  ];
  if (uses.isEmpty) {
    if (lastUsedMs <= 0) {
      return null;
    }
    uses = List<int>.filled(
      math.min(cappedCount, kMaxRecentUses),
      math.min(lastUsedMs, nowMs),
    );
  }
  final List<int> newest = _newestUses(uses);
  return UsageEntry(
    count: math.max(cappedCount, newest.length),
    recentUsesMs: newest,
  );
}

Map<String, UsageEntry> _collectByIdentity(
  Iterable<(String, UsageEntry?)> entries,
  UsageKeyNormalizer normalize,
) {
  final byIdentity = <String, ({String key, UsageEntry entry})>{};
  for (final (String rawKey, UsageEntry? entry) in entries) {
    final UsageIdentity? normalized = isValidUsageKey(rawKey)
        ? normalize(rawKey)
        : null;
    if (normalized == null || entry == null) {
      continue;
    }
    final ({String key, UsageEntry entry})? existing =
        byIdentity[normalized.identity];
    byIdentity[normalized.identity] = existing == null
        ? (key: normalized.key, entry: entry)
        : (
            key: normalized.key.length > existing.key.length
                ? normalized.key
                : existing.key,
            entry: _mergeEntries(existing.entry, entry),
          );
  }
  return {
    for (final (:String key, :UsageEntry entry) in byIdentity.values)
      key: entry,
  };
}

Map<String, UsageEntry> sanitizeUsageMap(
  Map<String, UsageEntry> input,
  int nowMs,
  UsageKeyNormalizer normalize,
) => _collectByIdentity([
  for (final MapEntry(:key, :value) in input.entries)
    (
      key,
      _sanitizeEntry(
        count: value.count,
        lastUsedMs: 0,
        recentUsesMs: value.recentUsesMs,
        nowMs: nowMs,
      ),
    ),
], normalize);

Map<String, UsageEntry> readUsageMap(
  Map<String, pickers_pb.UsageStat> wire,
  int nowMs,
  UsageKeyNormalizer normalize,
) => _collectByIdentity([
  for (final MapEntry(:key, :value) in wire.entries)
    (
      key,
      _sanitizeEntry(
        count: value.count,
        lastUsedMs: value.lastUsedMs.toInt(),
        recentUsesMs: value.recentUsesMs.map((Int64 at) => at.toInt()),
        nowMs: nowMs,
      ),
    ),
], normalize);

Map<String, UsageEntry> capUsageMap(Map<String, UsageEntry> usage) {
  final List<String> keys = [
    for (final MapEntry(:key, :value) in usage.entries)
      if (value.recentUsesMs.isNotEmpty) key,
  ];
  if (keys.length <= kMaxSavedUsageKeys) {
    return keys.length == usage.length
        ? usage
        : {for (final String key in keys) key: usage[key]!};
  }
  final List<(int, String)> ordered = keys.indexed.toList()
    ..sort((a, b) {
      final int byLastUse = usage[b.$2]!.lastUsedMs.compareTo(
        usage[a.$2]!.lastUsedMs,
      );
      return byLastUse != 0 ? byLastUse : a.$1.compareTo(b.$1);
    });
  final Set<String> kept = {
    for (final (_, String key) in ordered.take(kMaxSavedUsageKeys)) key,
  };
  return {
    for (final String key in keys)
      if (kept.contains(key)) key: usage[key]!,
  };
}

void writeUsageMapToWire(
  Map<String, pickers_pb.UsageStat> wire,
  Map<String, UsageEntry> usage,
) {
  wire
    ..clear()
    ..addAll({
      for (final MapEntry(:key, :value) in capUsageMap(usage).entries)
        key: pickers_pb.UsageStat(
          count: value.count,
          lastUsedMs: Int64(value.lastUsedMs),
          score: usageScore(value, value.lastUsedMs).toDouble(),
          recentUsesMs: value.recentUsesMs.map(Int64.new),
        ),
    });
}

List<PendingUse> _uncoveredPendingUses(
  Map<String, UsageEntry> usage,
  List<PendingUse> pending,
  UsageKeyNormalizer normalize,
) {
  final index = _UsageIdentityIndex(usage, normalize);
  final remainingByKey = <String, Map<int, int>>{};
  final resolved = <PendingUse>[];
  var lastSaved = -1;
  for (final PendingUse use in pending) {
    final String? key = index.resolve(use.key);
    if (key == null) {
      continue;
    }
    final UsageEntry? entry = usage[key];
    if (entry != null) {
      final Map<int, int> remaining = remainingByKey.putIfAbsent(key, () {
        final counts = <int, int>{};
        for (final int at in entry.recentUsesMs) {
          counts[at] = (counts[at] ?? 0) + 1;
        }
        return counts;
      });
      final int matches = remaining[use.atMs] ?? 0;
      if (matches > 0) {
        remaining[use.atMs] = matches - 1;
        lastSaved = resolved.length;
      }
    }
    resolved.add(PendingUse(key, use.atMs));
  }
  while (lastSaved >= 0 &&
      lastSaved + 1 < resolved.length &&
      resolved[lastSaved + 1].atMs == resolved[lastSaved].atMs) {
    lastSaved++;
  }
  return resolved.sublist(lastSaved + 1);
}

Map<String, UsageEntry> replayPendingUses(
  Map<String, UsageEntry> usage,
  List<PendingUse> pending,
  UsageKeyNormalizer normalize,
) {
  final replayed = Map<String, UsageEntry>.of(usage);
  for (final PendingUse use in _uncoveredPendingUses(
    usage,
    pending,
    normalize,
  )) {
    replayed[use.key] = _recordUse(replayed[use.key], use.atMs);
  }
  return replayed;
}

List<PendingUse> prunePushedUses(
  List<PendingUse> pending,
  Map<String, UsageEntry> pushed,
  UsageKeyNormalizer normalize,
) => _uncoveredPendingUses(pushed, pending, normalize);

List<int> _unionUseTimes(List<int> a, List<int> b) {
  final counts = <int, int>{};
  for (final int at in a) {
    counts[at] = (counts[at] ?? 0) + 1;
  }
  final union = [...a];
  for (final int at in b) {
    final int left = counts[at] ?? 0;
    if (left > 0) {
      counts[at] = left - 1;
      continue;
    }
    union.add(at);
  }
  return _newestUses(union);
}

Map<String, UsageEntry> mergeSavedUsage(
  Map<String, UsageEntry> local,
  Map<String, UsageEntry> incoming,
  UsageKeyNormalizer normalize,
) {
  final localByIdentity = <String, UsageEntry>{};
  for (final MapEntry(:key, :value) in local.entries) {
    final UsageIdentity? normalized = normalize(key);
    if (normalized != null) {
      localByIdentity[normalized.identity] = value;
    }
  }
  final merged = <String, UsageEntry>{};
  for (final MapEntry(:key, :value) in incoming.entries) {
    final String? identity = normalize(key)?.identity;
    final UsageEntry? localEntry = identity == null
        ? null
        : localByIdentity.remove(identity);
    if (localEntry == null) {
      merged[key] = value;
      continue;
    }
    merged[key] = UsageEntry(
      count: math.max(value.count, localEntry.count),
      recentUsesMs: _unionUseTimes(value.recentUsesMs, localEntry.recentUsesMs),
    );
  }
  for (final MapEntry(:key, :value) in local.entries) {
    final String? identity = normalize(key)?.identity;
    if (identity == null || !localByIdentity.containsKey(identity)) {
      continue;
    }
    merged[key] = value;
  }
  return capUsageMap(merged);
}

UsageRanking rankUsageMap(
  Map<String, UsageEntry> usage,
  int nowMs,
  UsageRankFormula formula,
  UsageKeyNormalizer normalize,
) {
  var maxCount = 0;
  for (final UsageEntry entry in usage.values) {
    if (entry.recentUsesMs.isNotEmpty) {
      maxCount = math.max(maxCount, entry.count);
    }
  }
  final ranked = <({String key, int rank})>[];
  final scoreByIdentity = <String, int>{};
  final rankByIdentity = <String, int>{};
  for (final MapEntry(:key, :value) in usage.entries) {
    final int score = usageScore(value, nowMs);
    if (score <= 0) {
      continue;
    }
    final UsageIdentity? normalized = normalize(key);
    if (normalized == null) {
      continue;
    }
    final int rank = switch (formula) {
      UsageRankFormula.general => _generalRank(value, score),
      UsageRankFormula.reaction => _reactionRank(value, score, maxCount),
    };
    scoreByIdentity[normalized.identity] = score;
    rankByIdentity[normalized.identity] = rank;
    ranked.add((key: key, rank: rank));
  }
  mergeSort(ranked, compare: (a, b) => b.rank.compareTo(a.rank));
  return UsageRanking(
    rankedKeys: [for (final (:key, rank: _) in ranked) key],
    scoreByIdentity: scoreByIdentity,
    rankByIdentity: rankByIdentity,
  );
}

bool usageMapsEqual(Map<String, UsageEntry> a, Map<String, UsageEntry> b) {
  if (a.length != b.length) {
    return false;
  }
  for (final MapEntry(:key, :value) in a.entries) {
    if (b[key] != value) {
      return false;
    }
  }
  return true;
}

List<String> dedupeBoundedIds(Iterable<String> ids, int maxIds) {
  final deduped = <String>[];
  final seen = <String>{};
  for (final id in ids) {
    if (!isValidUsageKey(id) || !seen.add(id)) {
      continue;
    }
    deduped.add(id);
    if (deduped.length >= maxIds) {
      break;
    }
  }
  return deduped;
}

String encodeUsageMapJson(Map<String, UsageEntry> usage) => jsonEncode({
  for (final MapEntry(:key, :value) in usage.entries)
    key: [value.count, value.recentUsesMs],
});

Map<String, UsageEntry> decodeUsageMapJson(String? encoded) {
  final Object? decoded = _tryDecodeJson(encoded);
  if (decoded is! Map<String, Object?>) {
    return const {};
  }
  final int nowMs = DateTime.now().millisecondsSinceEpoch;
  final usage = <String, UsageEntry>{};
  for (final MapEntry(:key, :value) in decoded.entries) {
    final UsageEntry? entry = switch (value) {
      [final int count, final List<Object?> uses] => _sanitizeEntry(
        count: count,
        lastUsedMs: 0,
        recentUsesMs: uses.whereType<int>(),
        nowMs: nowMs,
      ),
      [final int count, final int lastUsedMs, ...] => _sanitizeEntry(
        count: count,
        lastUsedMs: lastUsedMs,
        recentUsesMs: const [],
        nowMs: nowMs,
      ),
      _ => null,
    };
    if (entry != null) {
      usage[key] = entry;
    }
  }
  return usage;
}

Map<String, List<PendingUse>> decodePendingUsesByKindJson(String? encoded) {
  final Object? decoded = _tryDecodeJson(encoded);
  if (decoded is! Map<String, Object?>) {
    return const {};
  }
  return {
    for (final MapEntry(:key, :value) in decoded.entries)
      key: _decodePendingUses(value),
  };
}

String encodePendingUsesByKindJson(Map<String, List<PendingUse>> byKind) =>
    jsonEncode({
      for (final MapEntry(:key, :value) in byKind.entries)
        if (value.isNotEmpty)
          key: [
            for (final PendingUse use in value) [use.key, use.atMs],
          ],
    });

List<PendingUse> _decodePendingUses(Object? decoded) {
  if (decoded is! List<Object?>) {
    return const [];
  }
  final pending = <PendingUse>[
    for (final Object? item in decoded)
      if (item case [
        final String key,
        final int atMs,
      ] when isValidUsageKey(key) && atMs > 0)
        PendingUse(key, atMs),
  ];
  return pending.length > _kMaxPendingUses
      ? pending.sublist(pending.length - _kMaxPendingUses)
      : pending;
}

Object? _tryDecodeJson(String? encoded) {
  if (encoded == null || encoded.isEmpty) {
    return null;
  }
  try {
    return jsonDecode(encoded);
  } on FormatException {
    return null;
  }
}
