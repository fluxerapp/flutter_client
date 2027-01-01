import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:cryptography/dart.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/manifest.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const int _kNameStemMax = 80;
const int _kHashChunk = 1 << 20;

const Map<sdk.FavoriteKind, String> _kKindFolders = <sdk.FavoriteKind, String>{
  sdk.FavoriteKind.image: 'images',
  sdk.FavoriteKind.gif: 'gifs',
  sdk.FavoriteKind.video: 'videos',
  sdk.FavoriteKind.audio: 'audio',
  sdk.FavoriteKind.sticker: 'stickers',
  sdk.FavoriteKind.link: 'links',
};

const Map<String, String> _kExtensions = <String, String>{
  'image/png': 'png',
  'image/jpeg': 'jpg',
  'image/gif': 'gif',
  'image/webp': 'webp',
  'image/avif': 'avif',
  'image/svg+xml': 'svg',
  'video/mp4': 'mp4',
  'video/webm': 'webm',
  'video/quicktime': 'mov',
  'audio/mpeg': 'mp3',
  'audio/ogg': 'ogg',
  'audio/wav': 'wav',
  'audio/x-wav': 'wav',
  'audio/flac': 'flac',
  'audio/mp4': 'm4a',
  'audio/webm': 'weba',
};

const Map<String, String> _kUploadContentTypes = <String, String>{
  'png': 'image/png',
  'jpg': 'image/jpeg',
  'jpeg': 'image/jpeg',
  'gif': 'image/gif',
  'webp': 'image/webp',
  'avif': 'image/avif',
  'heic': 'image/heic',
  'heif': 'image/heif',
  'apng': 'image/apng',
  'mp4': 'video/mp4',
  'm4v': 'video/x-m4v',
  'webm': 'video/webm',
  'mov': 'video/quicktime',
  'mkv': 'video/x-matroska',
  'mp3': 'audio/mpeg',
  'ogg': 'audio/ogg',
  'oga': 'audio/ogg',
  'opus': 'audio/ogg',
  'wav': 'audio/wav',
  'flac': 'audio/flac',
  'm4a': 'audio/mp4',
  'aac': 'audio/aac',
  'weba': 'audio/webm',
};

final List<String> kFavoriteUploadExtensions = _kUploadContentTypes.keys.toList(
  growable: false,
);

String? favoriteUploadContentType(String filename) {
  final int dot = filename.lastIndexOf('.');
  if (dot < 0 || dot == filename.length - 1) {
    return null;
  }
  return _kUploadContentTypes[filename.substring(dot + 1).toLowerCase()];
}

final RegExp kFavoritesWindowsReserved = RegExp(
  r'^(con|prn|aux|nul|com[1-9]|lpt[1-9])$',
  caseSensitive: false,
);
final RegExp _kUnsafeChars = RegExp(r'[<>:"/\\|?*]');
final RegExp _kSpaces = RegExp(r'\s+');
final RegExp _kTrailingDots = RegExp(r'[. ]+$');
final RegExp _kUrlExtension = RegExp(
  r'\.([a-z0-9]{2,5})(?:$|[?#])',
  caseSensitive: false,
);

String favoriteFileExtension(String? contentType, String url) {
  final String? known = contentType == null
      ? null
      : _kExtensions[contentType.split(';').first.trim().toLowerCase()];
  if (known != null) {
    return known;
  }
  final RegExpMatch? match = _kUrlExtension.firstMatch(url);
  return match == null ? 'bin' : match.group(1)!.toLowerCase();
}

String stripControlCharacters(String value) => String.fromCharCodes(
  value.runes.where((int code) => code >= 32 && code != 127),
);

String safeFavoriteFileStem(String name, String id) {
  String cleaned = stripControlCharacters(
    name.replaceAll(_kUnsafeChars, ' '),
  ).replaceAll(_kSpaces, ' ').trim().replaceAll(_kTrailingDots, '');
  if (cleaned.length > _kNameStemMax) {
    cleaned = cleaned.substring(0, _kNameStemMax);
  }
  cleaned = cleaned.trim().replaceAll(_kTrailingDots, '');
  final String base =
      cleaned.isNotEmpty && !kFavoritesWindowsReserved.hasMatch(cleaned)
      ? cleaned
      : 'favorite';
  final String suffix = id.length > 6 ? id.substring(id.length - 6) : id;
  return '$base $suffix';
}

String favoriteArchivePath(FavoriteItemWire wire) {
  final String folder = _kKindFolders[wire.kind] ?? 'images';
  final String stem = safeFavoriteFileStem(wire.name, wire.id);
  final String extension = favoriteFileExtension(wire.contentType, wire.url);
  return 'files/$folder/$stem.$extension';
}

FavoritesManifestItem favoriteManifestItem(
  FavoriteItemWire wire, {
  String? path,
  String? sha256,
  int? size,
}) {
  final sdk.FavoriteItemResponseSource source = wire.source;
  return FavoritesManifestItem(
    id: wire.id,
    kind: wire.kind.json ?? 'image',
    name: wire.name,
    tags: wire.tags,
    altText: wire.altText,
    file: path,
    sha256: path == null ? wire.contentHash : sha256 ?? wire.contentHash,
    size: path == null ? (wire.size > 0 ? wire.size : null) : size,
    width: wire.width,
    height: wire.height,
    duration: wire.duration,
    contentType: wire.contentType,
    url: wire.url,
    source: FavoritesManifestSource(
      channelId: source.channelId,
      messageId: source.messageId,
      attachmentId: source.attachmentId,
      embedIndex: source.embedIndex,
      provider: source.provider,
      slug: source.slug,
      url: source.url,
    ),
    sendAs: wire.sendAs == 'attachment' ? 'attachment' : 'link',
    favoritedAt: wire.favoritedAt.toUtc().toIso8601String(),
  );
}

String _hex(List<int> bytes) {
  final StringBuffer buffer = StringBuffer();
  for (final int byte in bytes) {
    buffer.write(byte.toRadixString(16).padLeft(2, '0'));
  }
  return buffer.toString();
}

String sha256Hex(List<int> data) =>
    _hex(const DartSha256().hashSync(data).bytes);

String sha256HexOfFileSync(String path) {
  final DartHashSink sink = const DartSha256().newHashSink();
  final RandomAccessFile file = File(path).openSync();
  try {
    final Uint8List buffer = Uint8List(_kHashChunk);
    int read;
    while ((read = file.readIntoSync(buffer)) > 0) {
      sink.addSlice(buffer, 0, read, false);
    }
  } finally {
    file.closeSync();
  }
  sink.close();
  return _hex(sink.hashSync().bytes);
}

Future<String> sha256HexOfFile(String path) =>
    Isolate.run(() => sha256HexOfFileSync(path));
