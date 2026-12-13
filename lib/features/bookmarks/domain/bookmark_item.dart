import 'dart:convert';

import 'package:fluxer_dart/export.dart' as sdk;

typedef BookmarkItem = sdk.SavedMessageItemResponse;

Map<String, Object?> bookmarkJson(BookmarkItem item) =>
    jsonDecode(jsonEncode(item.toJson())) as Map<String, Object?>;

BookmarkItem bookmarkFromJson(Map<String, Object?> json) =>
    sdk.SavedMessageItemResponse.fromJson(json);

BookmarkItem bookmarkWithName(BookmarkItem item, String? name) =>
    sdk.SavedMessageItemResponse(
      id: item.id,
      kind: item.kind,
      name: name,
      tags: item.tags,
      savedAt: item.savedAt,
      snapshotAt: item.snapshotAt,
      snapshot: item.snapshot,
      snapshotSource: item.snapshotSource,
      source: item.source,
      available: item.available,
      message: item.message,
      origin: item.origin,
      editedSinceSaved: item.editedSinceSaved,
      contentHidden: item.contentHidden,
    );

bool bookmarkHasFiles(BookmarkItem item) =>
    (item.message?.attachments?.length ?? 0) > 0;

Map<String, Object?> _embedWithoutMedia(Map<String, Object?> embed) {
  Map<String, Object?>? withoutIcon(Object? value) {
    if (value is! Map) {
      return null;
    }
    return <String, Object?>{
      ...value.cast<String, Object?>(),
      'icon_url': null,
      'proxy_icon_url': null,
    };
  }

  return <String, Object?>{
    ...embed,
    'html': null,
    'image': null,
    'thumbnail': null,
    'video': null,
    'audio': null,
    'author': withoutIcon(embed['author']),
    'footer': withoutIcon(embed['footer']),
    'children': null,
  };
}

List<Map<String, Object?>> _maps(Object? value) => <Map<String, Object?>>[
  if (value is List)
    for (final Object? entry in value)
      if (entry is Map) entry.cast<String, Object?>(),
];

BookmarkItem bookmarkWithoutLiveParts(BookmarkItem item) {
  if (!item.available) {
    return item;
  }
  final Map<String, Object?> json = bookmarkJson(item)
    ..remove('edited_since_saved')
    ..['available'] = false;
  final Object? rawMessage = json['message'];
  if (rawMessage is Map) {
    final Map<String, Object?> message = rawMessage.cast<String, Object?>();
    json['message'] = <String, Object?>{
      ...message,
      'attachments': <Map<String, Object?>>[
        for (final Map<String, Object?> attachment in _maps(
          message['attachments'],
        ))
          <String, Object?>{
            ...attachment,
            'url': null,
            'proxy_url': null,
            'expires_at': null,
            'expired': null,
          },
      ],
      'embeds': _maps(message['embeds']).map(_embedWithoutMedia).toList(),
      'message_snapshots': <Map<String, Object?>>[
        for (final Map<String, Object?> forward in _maps(
          message['message_snapshots'],
        ))
          <String, Object?>{
            ...forward,
            'attachments': <Map<String, Object?>>[
              for (final Map<String, Object?> attachment in _maps(
                forward['attachments'],
              ))
                <String, Object?>{
                  ...attachment,
                  'url': null,
                  'proxy_url': null,
                },
            ],
            'embeds': _maps(forward['embeds']).map(_embedWithoutMedia).toList(),
          },
      ],
    };
  }
  final Object? origin = json['origin'];
  if (origin is Map) {
    final Map<String, Object?> originJson = origin.cast<String, Object?>();
    final Object? guild = originJson['guild'];
    json['origin'] = <String, Object?>{
      ...originJson,
      'guild': guild is Map
          ? <String, Object?>{...guild.cast<String, Object?>(), 'icon': null}
          : null,
    };
  }
  return bookmarkFromJson(json);
}
