import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:archive/archive_io.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/manifest.dart';
import 'package:fluxer_app/features/favorites/providers/transfer_provider.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_app/features/favorites/utils/files.dart';
import 'package:fluxer_app/features/favorites/utils/map_limited.dart';
import 'package:fluxer_dart/export.dart' as sdk;
import 'package:path/path.dart' as p;

const int _kFetchConcurrency = 2;
const String _kArchiveName = 'archive.zip';
const Set<String> _kKinds = <String>{
  'image',
  'gif',
  'video',
  'audio',
  'sticker',
  'link',
};
final RegExp _kGifUrl = RegExp(r'\.gif(?:$|[?#])', caseSensitive: false);
final RegExp _kWhitespace = RegExp(r'\s+');

typedef FavoritesFileSource =
    Future<bool> Function(FavoriteItemWire wire, String target);

typedef _ArchiveEntry = ({
  FavoritesManifestItem item,
  String path,
  String source,
});

enum FavoritesArchiveErrorReason { unreadable, notFavorites, newerVersion }

class FavoritesArchiveError implements Exception {
  const FavoritesArchiveError(this.reason);

  final FavoritesArchiveErrorReason reason;

  @override
  String toString() => 'FavoritesArchiveError(${reason.name})';
}

class FavoritesExportResult {
  const FavoritesExportResult({
    required this.exported,
    required this.missingFiles,
    required this.path,
  });

  final int exported;
  final int missingFiles;
  final String path;
}

class FavoritesParsedArchive {
  const FavoritesParsedArchive({
    required this.items,
    required this.files,
    required this.skipped,
    this.hashes = const <String, String>{},
  });

  final List<FavoritesManifestItem> items;
  final Map<String, Uint8List> files;
  final Map<String, String> hashes;
  final int skipped;
}

Future<FavoritesExportResult> buildFavoritesArchive(
  List<FavoriteItemWire> wires, {
  required FavoritesFileSource fetch,
  required FavoritesTransferToken token,
  required String workDir,
  FavoritesFileSource? readLocal,
  void Function()? onStep,
  DateTime? now,
}) async {
  final List<FavoritesManifestItem> items = <FavoritesManifestItem>[];
  final List<_ArchiveEntry> entries = <_ArchiveEntry>[];
  int missingFiles = 0;
  await mapLimited<int>(
    List<int>.generate(wires.length, (int index) => index),
    _kFetchConcurrency,
    (int index) async {
      final FavoriteItemWire wire = wires[index];
      final String source = p.join(workDir, '$index');
      bool stored = false;
      if (wire.kind != sdk.FavoriteKind.link || wire.proxyUrl != null) {
        stored =
            await _tryStore(readLocal, wire, source) ||
            await _tryStore(fetch, wire, source);
      }
      if (token.cancelled) {
        return;
      }
      if (stored) {
        entries.add((
          item: favoriteManifestItem(wire),
          path: favoriteArchivePath(wire),
          source: source,
        ));
      } else {
        if (wire.kind != sdk.FavoriteKind.link) {
          missingFiles++;
        }
        items.add(favoriteManifestItem(wire));
      }
      onStep?.call();
    },
    cancelled: () => token.cancelled,
  );
  token.check();
  final String path = p.join(workDir, _kArchiveName);
  final int exported = await _writeArchiveInBackground(
    path: path,
    entries: entries,
    items: items,
    exportedAt: (now ?? DateTime.now()).toUtc().toIso8601String(),
  );
  return FavoritesExportResult(
    exported: exported,
    missingFiles: missingFiles,
    path: path,
  );
}

Future<bool> _tryStore(
  FavoritesFileSource? source,
  FavoriteItemWire wire,
  String target,
) async {
  if (source == null) {
    return false;
  }
  try {
    return await source(wire, target);
  } on Object {
    return false;
  }
}

int _writeArchiveSync({
  required String path,
  required List<_ArchiveEntry> entries,
  required List<FavoritesManifestItem> items,
  required String exportedAt,
}) {
  final ZipFileEncoder encoder = ZipFileEncoder()..create(path);
  final List<FavoritesManifestItem> manifestItems = <FavoritesManifestItem>[
    ...items,
  ];
  for (final _ArchiveEntry entry in entries) {
    final File source = File(entry.source);
    final Uint8List data = source.readAsBytesSync();
    manifestItems.add(
      entry.item.withFile(
        entry.path,
        sha256: sha256Hex(data),
        size: data.length,
      ),
    );
    encoder.addArchiveFile(
      ArchiveFile.noCompress(entry.path, data.length, data),
    );
    source.deleteSync();
  }
  manifestItems.sort(compareManifestNewestFirst);
  final List<int> manifest = utf8.encode(
    const JsonEncoder.withIndent('\t').convert(
      favoritesManifestJson(items: manifestItems, exportedAt: exportedAt),
    ),
  );
  encoder
    ..addArchiveFile(
      ArchiveFile.noCompress(kFavoritesManifestName, manifest.length, manifest),
    )
    ..closeSync();
  return manifestItems.length;
}

Future<int> _writeArchiveInBackground({
  required String path,
  required List<_ArchiveEntry> entries,
  required List<FavoritesManifestItem> items,
  required String exportedAt,
}) => Isolate.run(
  () => _writeArchiveSync(
    path: path,
    entries: entries,
    items: items,
    exportedAt: exportedAt,
  ),
);

String favoritesArchiveFileName([DateTime? date]) {
  final DateTime day = date ?? DateTime.now();
  final String month = day.month.toString().padLeft(2, '0');
  final String dayOfMonth = day.day.toString().padLeft(2, '0');
  return 'fluxer-favorites-${day.year}-$month-$dayOfMonth.zip';
}

String? _stringOrNull(Object? value, [int max = 2048]) {
  if (value is! String || value.isEmpty) {
    return null;
  }
  return value.length > max ? value.substring(0, max) : value;
}

int? _intOrNull(Object? value) =>
    value is num && value.isFinite && value >= 0 ? value.toInt() : null;

num? _numOrNull(Object? value) =>
    value is num && value.isFinite && value >= 0 ? value : null;

bool isFavoritesHttpUrl(String? value) {
  if (value == null || value.isEmpty) {
    return false;
  }
  final Uri? uri = Uri.tryParse(value);
  return uri != null &&
      (uri.scheme == 'https' || uri.scheme == 'http') &&
      uri.host.isNotEmpty;
}

FavoritesManifestItem? parseImportedManifestItem(Object? raw, int tagLimit) {
  if (raw is! Map) {
    return null;
  }
  final Map<String, Object?> value = raw.cast<String, Object?>();
  final Map<String, Object?> source = value['source'] is Map
      ? (value['source']! as Map).cast<String, Object?>()
      : const <String, Object?>{};
  final String? url = _stringOrNull(value['url']);
  final String? sourceUrl = _stringOrNull(source['url']);
  if (!isFavoritesHttpUrl(url) && !isFavoritesHttpUrl(sourceUrl)) {
    return null;
  }
  final String kind = _kKinds.contains(value['kind'])
      ? value['kind']! as String
      : 'image';
  final List<String> tags = value['tags'] is List
      ? normalizeFavoriteTags(<String>[
          for (final Object? tag in value['tags']! as List<Object?>)
            if (tag is String) tag,
        ], tagLimit)
      : const <String>[];
  final String? favoritedAt = _stringOrNull(value['favorited_at']);
  return FavoritesManifestItem(
    id: _stringOrNull(value['id'], 32) ?? '',
    kind: kind,
    name: (_stringOrNull(value['name'], kFavoriteNameMaxLength) ?? '').trim(),
    tags: tags,
    altText: _stringOrNull(value['alt_text'], kFavoriteAltTextMaxLength),
    file: _stringOrNull(value['file'], 400),
    sha256: _stringOrNull(value['sha256'], 64)?.toLowerCase(),
    size: _intOrNull(value['size']),
    width: _intOrNull(value['width']),
    height: _intOrNull(value['height']),
    duration: _numOrNull(value['duration']),
    contentType: _stringOrNull(value['content_type'], 128),
    url: isFavoritesHttpUrl(url) ? url! : sourceUrl!,
    source: FavoritesManifestSource(
      channelId: _stringOrNull(source['channel_id'], 32),
      messageId: _stringOrNull(source['message_id'], 32),
      attachmentId: _stringOrNull(source['attachment_id'], 32),
      embedIndex: _intOrNull(source['embed_index']),
      provider: _stringOrNull(source['provider'], 32),
      slug: _stringOrNull(source['slug'], 300),
      url: isFavoritesHttpUrl(sourceUrl) ? sourceUrl : null,
    ),
    sendAs: value['send_as'] == 'attachment' ? 'attachment' : 'link',
    favoritedAt: favoritedAt != null && DateTime.tryParse(favoritedAt) != null
        ? favoritedAt
        : DateTime.now().toUtc().toIso8601String(),
  );
}

FavoritesParsedArchive _readLinkList(Uint8List data, DateTime now) {
  final List<String> urls = <String>[];
  final Set<String> seen = <String>{};
  for (final String part
      in utf8.decode(data, allowMalformed: true).split(_kWhitespace)) {
    final String url = part.trim();
    if (isFavoritesHttpUrl(url) && seen.add(url)) {
      urls.add(url);
    }
  }
  if (urls.isEmpty) {
    throw const FavoritesArchiveError(FavoritesArchiveErrorReason.notFavorites);
  }
  return FavoritesParsedArchive(
    items: <FavoritesManifestItem>[
      for (int index = 0; index < urls.length; index++)
        FavoritesManifestItem(
          id: '',
          kind: _kGifUrl.hasMatch(urls[index]) ? 'gif' : 'image',
          name: '',
          tags: const <String>[],
          url: urls[index],
          source: FavoritesManifestSource(url: urls[index]),
          favoritedAt: now
              .subtract(Duration(milliseconds: index))
              .toUtc()
              .toIso8601String(),
        ),
    ],
    files: const <String, Uint8List>{},
    skipped: 0,
  );
}

Map<String, Uint8List> _unzip(Uint8List data) {
  final Map<String, Uint8List> files = <String, Uint8List>{};
  Archive? archive;
  try {
    archive = ZipDecoder().decodeBytes(data);
  } on Object catch (error) {
    talker.warning('[Favorites] The archive is damaged: $error');
  }
  if (archive != null) {
    for (final ArchiveFile file in archive.files) {
      if (!file.isFile) {
        continue;
      }
      try {
        final Uint8List? bytes = file.readBytes();
        if (bytes != null) {
          files[file.name] = bytes;
        }
      } on Object catch (error) {
        talker.warning('[Favorites] Skipped a damaged entry: $error');
      }
    }
  }
  if (files.isEmpty) {
    files.addAll(_scanLocalEntries(data));
  }
  return files;
}

Map<String, Uint8List> _scanLocalEntries(Uint8List data) {
  final Map<String, Uint8List> files = <String, Uint8List>{};
  final ByteData view = ByteData.sublistView(data);
  int offset = 0;
  while (offset + 30 <= data.length &&
      view.getUint32(offset, Endian.little) == 0x04034b50) {
    final int flags = view.getUint16(offset + 6, Endian.little);
    final int method = view.getUint16(offset + 8, Endian.little);
    final int compressedSize = view.getUint32(offset + 18, Endian.little);
    final int nameLength = view.getUint16(offset + 26, Endian.little);
    final int extraLength = view.getUint16(offset + 28, Endian.little);
    final int start = offset + 30 + nameLength + extraLength;
    if ((flags & 0x08) != 0 || start > data.length) {
      break;
    }
    final String name = utf8.decode(
      data.sublist(offset + 30, offset + 30 + nameLength),
      allowMalformed: true,
    );
    final int end = start + compressedSize;
    if (end > data.length) {
      break;
    }
    final Uint8List raw = Uint8List.sublistView(data, start, end);
    try {
      if (method == 0) {
        files[name] = Uint8List.fromList(raw);
      } else if (method == 8) {
        files[name] = Inflate(raw).getBytes();
      }
    } on Object {
      talker.warning('[Favorites] Skipped an unreadable entry $name');
    }
    offset = end;
  }
  return files;
}

FavoritesParsedArchive readFavoritesArchive(
  Uint8List data,
  int tagLimit, {
  DateTime? now,
}) {
  final bool isZip = data.length > 3 && data[0] == 0x50 && data[1] == 0x4b;
  if (!isZip) {
    return _readLinkList(data, now ?? DateTime.now());
  }
  final Map<String, Uint8List> entries = _unzip(data);
  final Uint8List? manifestBytes = entries[kFavoritesManifestName];
  if (manifestBytes == null) {
    throw FavoritesArchiveError(
      entries.isNotEmpty
          ? FavoritesArchiveErrorReason.notFavorites
          : FavoritesArchiveErrorReason.unreadable,
    );
  }
  Object? manifest;
  try {
    manifest = jsonDecode(utf8.decode(manifestBytes));
  } on Object {
    throw const FavoritesArchiveError(FavoritesArchiveErrorReason.unreadable);
  }
  final Map<String, Object?> record = manifest is Map
      ? manifest.cast<String, Object?>()
      : const <String, Object?>{};
  if (record['format'] != kFavoritesArchiveFormat || record['items'] is! List) {
    throw const FavoritesArchiveError(FavoritesArchiveErrorReason.notFavorites);
  }
  final Object? version = record['version'];
  if (version is! num || version > kFavoritesArchiveVersion) {
    throw const FavoritesArchiveError(FavoritesArchiveErrorReason.newerVersion);
  }
  final List<FavoritesManifestItem> items = <FavoritesManifestItem>[];
  int skipped = 0;
  for (final Object? raw in record['items']! as List<Object?>) {
    final FavoritesManifestItem? item = parseImportedManifestItem(
      raw,
      tagLimit,
    );
    if (item == null) {
      skipped++;
    } else {
      items.add(item);
    }
  }
  final Map<String, Uint8List> files = <String, Uint8List>{};
  final Map<String, String> hashes = <String, String>{};
  for (final FavoritesManifestItem item in items) {
    final String? file = item.file;
    final Uint8List? bytes = file == null ? null : entries[file];
    if (file != null && bytes != null && !files.containsKey(file)) {
      files[file] = bytes;
      hashes[file] = sha256Hex(bytes);
    }
  }
  return FavoritesParsedArchive(
    items: items,
    files: files,
    hashes: hashes,
    skipped: skipped,
  );
}

Future<FavoritesParsedArchive> parseFavoritesArchive(
  Uint8List data,
  int tagLimit,
) => Isolate.run(() => readFavoritesArchive(data, tagLimit));
