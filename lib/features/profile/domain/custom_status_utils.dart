import 'dart:convert';

import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway_client/custom_status_storage.dart'
    as gateway_custom_status;

const int kCustomStatusTextLimit = 128;

CustomStatusResponse _customStatusFromLenientMap(Map<String, Object?> map) {
  final Object? text = map['text'];
  final Object? emojiId = map['emoji_id'];
  final Object? emojiName = map['emoji_name'];
  final Object? expiresAt = map['expires_at'];
  return CustomStatusResponse(
    text: text is String ? text : null,
    emojiId: emojiId is String && emojiId.isNotEmpty ? emojiId : null,
    emojiName: emojiName is String && emojiName.isNotEmpty ? emojiName : null,
    expiresAt: expiresAt is String ? DateTime.tryParse(expiresAt) : null,
    emojiAnimated: map['emoji_animated'] == true,
  );
}

String? serializeCustomStatus(CustomStatusResponse? status) {
  return gateway_custom_status.serializeCustomStatusResponse(
    normalizeCustomStatus(status),
  );
}

String? serializeCustomStatusMap(Map<String, dynamic>? map) {
  return gateway_custom_status.serializeCustomStatusMap(map);
}

CustomStatusResponse? parseStoredCustomStatus(String? stored) {
  if (stored == null || stored.isEmpty) {
    return null;
  }
  if (stored.startsWith('{')) {
    final Object? decoded = _tryDecodeJson(stored);
    if (decoded is Map<String, dynamic> && _hasCustomStatusKey(decoded)) {
      return normalizeCustomStatus(
        _customStatusFromLenientMap(decoded.cast<String, Object?>()),
      );
    }
  }
  return normalizeCustomStatus(
    CustomStatusResponse(text: stored, emojiAnimated: false),
  );
}

bool _hasCustomStatusKey(Map<String, dynamic> map) {
  return map.containsKey('text') ||
      map.containsKey('emoji_id') ||
      map.containsKey('emoji_name') ||
      map.containsKey('expires_at') ||
      map.containsKey('emoji_animated');
}

Object? _tryDecodeJson(String value) {
  try {
    return jsonDecode(value);
  } on FormatException {
    return null;
  }
}

bool hasVisibleCustomStatus(String? stored) {
  return parseStoredCustomStatus(stored) != null;
}

String? customStatusSemanticText(String? stored) {
  final CustomStatusResponse? status = parseStoredCustomStatus(stored);
  if (status == null) {
    return null;
  }
  final String text = <String?>[status.emojiName, status.text]
      .whereType<String>()
      .map((String part) => part.trim())
      .where((String part) => part.isNotEmpty)
      .join(' ');
  return text.isEmpty ? null : text;
}

CustomStatusResponse customStatusResponseFromPayload(
  CustomStatusPayload payload,
) {
  final String? expiresAt = payload.expiresAt.value;
  return CustomStatusResponse(
    text: payload.text.value,
    emojiId: payload.emojiId.value,
    emojiName: payload.emojiName.value,
    expiresAt: expiresAt == null ? null : DateTime.tryParse(expiresAt),
    emojiAnimated: false,
  );
}

CustomStatusResponse? normalizeCustomStatus(CustomStatusResponse? status) {
  if (status == null) {
    return null;
  }
  final String? text = status.text?.trim();
  final bool hasEmoji =
      status.emojiId != null ||
      (status.emojiName != null && status.emojiName!.isNotEmpty);
  if ((text == null || text.isEmpty) && !hasEmoji) {
    return null;
  }
  final DateTime? expiresAt = status.expiresAt;
  if (expiresAt != null && !expiresAt.toUtc().isAfter(DateTime.now().toUtc())) {
    return null;
  }
  return status;
}

CustomStatusPayload buildCustomStatusPayload({
  required String? text,
  required String? emojiId,
  required String? emojiName,
  required DateTime? expiresAt,
}) {
  final String? trimmedText = text?.trim();
  return CustomStatusPayload(
    text: JsonNullable.of(
      trimmedText == null || trimmedText.isEmpty ? null : trimmedText,
    ),
    emojiId: JsonNullable.of(emojiId),
    emojiName: JsonNullable.of(emojiId == null ? emojiName : null),
    expiresAt: JsonNullable.of(expiresAt?.toUtc().toIso8601String()),
  );
}
