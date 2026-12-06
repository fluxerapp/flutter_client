import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:fluxer_app/core/audio/notification_sound_cooldown.dart';
import 'package:fluxer_app/core/push/notification/payload.dart';
import 'package:path_provider/path_provider.dart';

const int kPushConversationHistoryMaxLines = 10;

@immutable
class PushConversationLine {
  const PushConversationLine({
    required this.messageId,
    required this.senderName,
    required this.senderKey,
    required this.body,
    required this.timestampMs,
    this.authorId,
    this.avatarUrl,
    this.avatarPath,
    this.imagePath,
  });

  final String messageId;
  final String senderName;
  final String senderKey;
  final String body;
  final int timestampMs;
  final String? authorId;
  final String? avatarUrl;
  final String? avatarPath;
  final String? imagePath;

  PushConversationLine withMedia({
    required String? avatarPath,
    required String? imagePath,
  }) {
    return PushConversationLine(
      messageId: messageId,
      senderName: senderName,
      senderKey: senderKey,
      body: body,
      timestampMs: timestampMs,
      authorId: authorId,
      avatarUrl: avatarUrl,
      avatarPath: avatarPath,
      imagePath: imagePath,
    );
  }

  Map<String, Object?> toJson() => <String, Object?>{
    'messageId': messageId,
    'senderName': senderName,
    'senderKey': senderKey,
    'body': body,
    'timestampMs': timestampMs,
    if (authorId != null) 'authorId': authorId,
    if (avatarUrl != null) 'avatarUrl': avatarUrl,
    if (avatarPath != null) 'avatarPath': avatarPath,
    if (imagePath != null) 'imagePath': imagePath,
  };

  static PushConversationLine? fromJson(Object? raw) {
    if (raw is! Map) {
      return null;
    }
    final String? messageId = _nonEmpty(raw['messageId']?.toString());
    final String? senderName = _nonEmpty(raw['senderName']?.toString());
    final String? senderKey = _nonEmpty(raw['senderKey']?.toString());
    final String? body = raw['body']?.toString();
    final Object? timestamp = raw['timestampMs'];
    if (messageId == null ||
        senderName == null ||
        senderKey == null ||
        body == null ||
        timestamp is! num) {
      return null;
    }
    return PushConversationLine(
      messageId: messageId,
      senderName: senderName,
      senderKey: senderKey,
      body: body,
      timestampMs: timestamp.toInt(),
      authorId: _nonEmpty(raw['authorId']?.toString()),
      avatarUrl: _nonEmpty(raw['avatarUrl']?.toString()),
      avatarPath: _nonEmpty(raw['avatarPath']?.toString()),
      imagePath: _nonEmpty(raw['imagePath']?.toString()),
    );
  }
}

@immutable
class PushConversationState {
  const PushConversationState({
    required this.lines,
    required this.payload,
    this.lastSoundAtMs,
  });

  final List<PushConversationLine> lines;
  final Map<String, String> payload;
  final int? lastSoundAtMs;
}

final class AndroidPushConversationHistoryStore {
  AndroidPushConversationHistoryStore._();

  static const String _historyFileName = 'push_conversation_history.json';

  static Future<({PushConversationState state, bool alert})> appendLine({
    required String conversationTag,
    required PushConversationLine line,
    required Map<String, String> payload,
    int soundCooldownMs = 0,
    int? nowMs,
  }) {
    return _serial(() async {
      final int now = nowMs ?? DateTime.now().millisecondsSinceEpoch;
      final Map<String, String> enriched = enrichPushPayload(payload);
      final Map<String, PushConversationState> store = await _readStore();
      final PushConversationState existing =
          store[conversationTag] ??
          const PushConversationState(
            lines: <PushConversationLine>[],
            payload: <String, String>{},
          );
      final List<PushConversationLine> lines = List<PushConversationLine>.from(
        existing.lines,
      );
      final int lineIndex = lines.indexWhere(
        (PushConversationLine entry) => entry.messageId == line.messageId,
      );
      if (lineIndex >= 0) {
        lines[lineIndex] = _mergeConversationLineMedia(
          line,
          previous: lines[lineIndex],
          existing: lines,
        );
      } else {
        lines.add(_inheritSenderAvatar(line, existing: lines));
      }
      lines.sort(
        (PushConversationLine left, PushConversationLine right) =>
            left.timestampMs.compareTo(right.timestampMs),
      );
      while (lines.length > kPushConversationHistoryMaxLines) {
        lines.removeAt(0);
      }
      final bool alert = !isNotificationSoundCoolingDown(
        lastSoundAtMs: existing.lastSoundAtMs,
        nowMs: now,
        cooldownMs: soundCooldownMs,
      );
      final PushConversationState next = PushConversationState(
        lines: lines,
        payload: Map<String, String>.from(enriched),
        lastSoundAtMs: alert ? now : existing.lastSoundAtMs,
      );
      store[conversationTag] = next;
      await _writeStore(store);
      return (state: next, alert: alert);
    });
  }

  static Future<PushConversationState?> trimAck({
    required String conversationTag,
    String? upToMessageId,
  }) {
    return _serial(() async {
      final Map<String, PushConversationState> store = await _readStore();
      final PushConversationState? existing = store[conversationTag];
      if (existing == null) {
        return null;
      }
      if (existing.lines.isEmpty) {
        return null;
      }
      final List<PushConversationLine> remaining = existing.lines
          .where(
            (PushConversationLine line) =>
                !pushMessageIsCoveredByAck(line.messageId, upToMessageId),
          )
          .toList(growable: false);
      if (remaining.isEmpty) {
        store.remove(conversationTag);
        await _writeStore(store);
        return null;
      }
      if (remaining.length == existing.lines.length) {
        return existing;
      }
      final PushConversationState next = PushConversationState(
        lines: remaining,
        payload: existing.payload,
      );
      store[conversationTag] = next;
      await _writeStore(store);
      return next;
    });
  }

  static Future<({bool changed, PushConversationState? remaining})>
  removeLines({
    required String conversationTag,
    required Set<String> messageIds,
  }) {
    return _serial(() async {
      final Map<String, PushConversationState> store = await _readStore();
      final PushConversationState? existing = store[conversationTag];
      if (existing == null) {
        return (changed: false, remaining: null);
      }
      final List<PushConversationLine> remaining = existing.lines
          .where(
            (PushConversationLine line) => !messageIds.contains(line.messageId),
          )
          .toList(growable: false);
      if (remaining.length == existing.lines.length) {
        return (changed: false, remaining: existing);
      }
      if (remaining.isEmpty) {
        store.remove(conversationTag);
        await _writeStore(store);
        return (changed: true, remaining: null);
      }
      final PushConversationState next = PushConversationState(
        lines: remaining,
        payload: existing.payload,
        lastSoundAtMs: existing.lastSoundAtMs,
      );
      store[conversationTag] = next;
      await _writeStore(store);
      return (changed: true, remaining: next);
    });
  }

  static Future<void> retainConversations(Set<String> activeTags) {
    return _serial(() async {
      final Map<String, PushConversationState> store = await _readStore();
      final int before = store.length;
      store.removeWhere((String tag, _) => !activeTags.contains(tag));
      if (store.length != before) {
        await _writeStore(store);
      }
    });
  }

  static Future<PushConversationState?> readState(String conversationTag) {
    return _serial(() async {
      return (await _readStore())[conversationTag];
    });
  }

  static Future<void> clearAll() async {
    await _serial(() async {
      await _writeStore(<String, PushConversationState>{});
    });
  }

  @visibleForTesting
  static Directory? testRoot;

  static Future<void> _tail = Future<void>.value();

  static Future<T> _serial<T>(Future<T> Function() action) {
    final Future<T> result = _tail.then((_) => action());
    _tail = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }

  static Future<Map<String, PushConversationState>> _readStore() async {
    final File file = await _historyFile();
    if (!file.existsSync()) {
      return <String, PushConversationState>{};
    }
    try {
      final String raw = await file.readAsString();
      if (raw.isEmpty) {
        return <String, PushConversationState>{};
      }
      final Object? decoded = jsonDecode(raw);
      if (decoded is! Map) {
        return <String, PushConversationState>{};
      }
      final Map<String, PushConversationState> store =
          <String, PushConversationState>{};
      for (final MapEntry<dynamic, dynamic> entry in decoded.entries) {
        final String tag = entry.key.toString();
        if (tag.isEmpty) {
          continue;
        }
        final PushConversationState? state = _decodeEntry(entry.value);
        if (state != null && state.lines.isNotEmpty) {
          store[tag] = state;
        }
      }
      return store;
    } on Object {
      return <String, PushConversationState>{};
    }
  }

  static PushConversationState? _decodeEntry(Object? raw) {
    if (raw is List) {
      final List<PushConversationLine> lines = _decodeLines(raw);
      if (lines.isEmpty) {
        return null;
      }
      return PushConversationState(
        lines: lines,
        payload: const <String, String>{},
      );
    }
    if (raw is! Map) {
      return null;
    }
    final Object? linesRaw = raw['lines'];
    if (linesRaw is! List) {
      return null;
    }
    final List<PushConversationLine> lines = _decodeLines(linesRaw);
    if (lines.isEmpty) {
      return null;
    }
    final Map<String, String> payload = <String, String>{};
    final Object? payloadRaw = raw['payload'];
    if (payloadRaw is Map) {
      for (final MapEntry<dynamic, dynamic> entry in payloadRaw.entries) {
        final String? value = entry.value?.toString();
        if (value != null && value.isNotEmpty) {
          payload[entry.key.toString()] = value;
        }
      }
    }
    final Object? lastSoundAtRaw = raw['lastSoundAtMs'];
    return PushConversationState(
      lines: lines,
      payload: payload,
      lastSoundAtMs: lastSoundAtRaw is num ? lastSoundAtRaw.toInt() : null,
    );
  }

  static List<PushConversationLine> _decodeLines(List<Object?> raw) {
    final List<PushConversationLine> lines = <PushConversationLine>[];
    for (final Object? item in raw) {
      final PushConversationLine? line = PushConversationLine.fromJson(item);
      if (line != null) {
        lines.add(line);
      }
    }
    return lines;
  }

  static Future<void> _writeStore(
    Map<String, PushConversationState> store,
  ) async {
    final File file = await _historyFile();
    final Map<String, Map<String, Object?>> encoded =
        <String, Map<String, Object?>>{};
    for (final MapEntry<String, PushConversationState> entry in store.entries) {
      encoded[entry.key] = <String, Object?>{
        'lines': entry.value.lines
            .map((PushConversationLine line) => line.toJson())
            .toList(growable: false),
        'payload': entry.value.payload,
        if (entry.value.lastSoundAtMs != null)
          'lastSoundAtMs': entry.value.lastSoundAtMs,
      };
    }
    final File staging = File(
      '${file.path}.${DateTime.now().microsecondsSinceEpoch}.tmp',
    );
    await staging.writeAsString(jsonEncode(encoded), flush: true);
    await staging.rename(file.path);
  }

  static Future<File> _historyFile() async {
    final Directory dir = testRoot ?? await getApplicationSupportDirectory();
    return File('${dir.path}/$_historyFileName');
  }
}

String? _nonEmpty(String? value) {
  if (value == null || value.isEmpty) {
    return null;
  }
  return value;
}

PushConversationLine _inheritSenderAvatar(
  PushConversationLine line, {
  required List<PushConversationLine> existing,
}) {
  final String? avatarPath =
      line.avatarPath ?? _avatarPathForSender(line, existing);
  if (avatarPath == line.avatarPath) {
    return line;
  }
  return line.withMedia(avatarPath: avatarPath, imagePath: line.imagePath);
}

PushConversationLine _mergeConversationLineMedia(
  PushConversationLine line, {
  required PushConversationLine previous,
  required List<PushConversationLine> existing,
}) {
  final String? avatarPath =
      line.avatarPath ?? _avatarPathForSender(line, existing);
  final String? imagePath = line.imagePath ?? previous.imagePath;
  if (avatarPath == line.avatarPath && imagePath == line.imagePath) {
    return line;
  }
  return line.withMedia(avatarPath: avatarPath, imagePath: imagePath);
}

String? _avatarPathForSender(
  PushConversationLine line,
  List<PushConversationLine> lines,
) {
  for (final PushConversationLine candidate in lines.reversed) {
    if (candidate.senderKey == line.senderKey &&
        candidate.avatarPath != null &&
        _sameAvatarSource(line, candidate)) {
      return candidate.avatarPath;
    }
  }
  return null;
}

bool _sameAvatarSource(PushConversationLine line, PushConversationLine other) {
  final String? url = line.avatarUrl;
  return url == null || url == other.avatarUrl;
}
