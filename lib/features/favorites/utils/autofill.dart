import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_dart/export.dart' as sdk;

const int _kFavoriteTagMaxLength = 30;
const int kFavoriteNameMaxLength = 100;
const int kFavoriteAltTextMaxLength = 500;

const int _kAutoNameMax = 64;
const int _kAutoTagLimit = 5;

final RegExp _noiseName = RegExp(
  r'^(img|image|dsc|dscn|dcim|pxl|vid|video|mvimg|photo|pic|file|download|unknown|untitled|screenshot|screen shot|screen_shot|capture|clip|media|attachment|gif|tenor|giphy|klipy)?[\s_.-]*(\d[\d\s_.:-]*)?(at|from)?[\s_.:-]*(\d[\d\s_.:-]*)?$',
  caseSensitive: false,
);
final RegExp _hashName = RegExp(r'^[a-f0-9-]{12,}$', caseSensitive: false);
final RegExp _providerSlugId = RegExp(
  r'-(gif|sticker)?-?[a-z0-9]{0,4}\d+[a-z0-9]*$',
  caseSensitive: false,
);
final RegExp _letter = RegExp(r'\p{L}', unicode: true);
final RegExp _wordSplit = RegExp(r'[^\p{L}\p{N}]+', unicode: true);
final RegExp _digitsOnly = RegExp(r'^\d+$');

const Set<String> _stopWords = <String>{
  'and',
  'the',
  'for',
  'with',
  'from',
  'that',
  'this',
  'you',
  'your',
  'are',
  'was',
  'but',
  'not',
  'its',
  'into',
  'over',
  'gif',
  'png',
  'jpg',
  'jpeg',
  'webp',
  'mp4',
  'webm',
  'mov',
  'image',
  'video',
  'audio',
  'sticker',
  'link',
};

class FavoriteNameHints {
  const FavoriteNameHints({
    required this.kind,
    this.embedTitle,
    this.stickerName,
    this.attachmentTitle,
    this.description,
    this.providerSlug,
    this.filename,
    this.authorName,
  });

  final sdk.FavoriteKind kind;
  final String? embedTitle;
  final String? stickerName;
  final String? attachmentTitle;
  final String? description;
  final String? providerSlug;
  final String? filename;
  final String? authorName;
}

class AutoFavoriteName {
  const AutoFavoriteName({
    required this.name,
    required this.nameGenerated,
    required this.tagHints,
  });

  final String name;
  final bool nameGenerated;
  final List<String> tagHints;
}

String _clip(String value) {
  final String trimmed = value.replaceAll(RegExp(r'\s+'), ' ').trim();
  if (trimmed.length <= _kAutoNameMax) {
    return trimmed;
  }
  final String cut = trimmed.substring(0, _kAutoNameMax);
  final int space = cut.lastIndexOf(' ');
  return (space > _kAutoNameMax / 2 ? cut.substring(0, space) : cut).trim();
}

String _capitalise(String value) =>
    value.isEmpty ? value : value[0].toUpperCase() + value.substring(1);

String _firstSentence(String value) {
  final Match? match = RegExp(r'^(.+?[.!?])(\s|$)').firstMatch(value.trim());
  return (match?.group(1) ?? value).replaceAll(RegExp(r'[.!?]+$'), '');
}

String? _nameFromSlug(String slug) {
  final String words = slug
      .replaceAll(_providerSlugId, '')
      .replaceAll(RegExp('[-_]+'), ' ')
      .trim();
  return words.isEmpty ? null : _capitalise(words);
}

String? nameFromFilename(String? filename) {
  if (filename == null || filename.isEmpty) {
    return null;
  }
  final String stem = filename
      .replaceAll(RegExp(r'\.[a-z0-9]{1,5}$', caseSensitive: false), '')
      .trim();
  if (stem.isEmpty || _noiseName.hasMatch(stem) || _hashName.hasMatch(stem)) {
    return null;
  }
  final String spaced = stem
      .replaceAll(RegExp('[_-]+'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  if (!_letter.hasMatch(spaced)) {
    return null;
  }
  return _capitalise(spaced);
}

String _typedName(
  FluxerLocalizations l10n,
  sdk.FavoriteKind kind,
  String? authorName,
) {
  final String? name = authorName?.trim();
  final bool named = name != null && name.isNotEmpty;
  return switch (kind) {
    sdk.FavoriteKind.gif =>
      named
          ? l10n.favoriteItemsAutoNameGifFrom(name)
          : l10n.favoriteItemsKindGif,
    sdk.FavoriteKind.video =>
      named
          ? l10n.favoriteItemsAutoNameVideoFrom(name)
          : l10n.favoriteItemsKindVideo,
    sdk.FavoriteKind.audio =>
      named
          ? l10n.favoriteItemsAutoNameAudioFrom(name)
          : l10n.favoriteItemsKindAudio,
    sdk.FavoriteKind.sticker =>
      named
          ? l10n.favoriteItemsAutoNameStickerFrom(name)
          : l10n.favoriteItemsKindSticker,
    sdk.FavoriteKind.link =>
      named
          ? l10n.favoriteItemsAutoNameLinkFrom(name)
          : l10n.favoriteItemsKindLink,
    _ =>
      named
          ? l10n.favoriteItemsAutoNameImageFrom(name)
          : l10n.favoriteItemsKindImage,
  };
}

AutoFavoriteName autoFavoriteName(
  FluxerLocalizations l10n,
  FavoriteNameHints hints,
) {
  final String? description = hints.description;
  final String? slug = hints.providerSlug;
  final List<String?> candidates = <String?>[
    hints.embedTitle,
    hints.stickerName,
    hints.attachmentTitle,
    if (description == null || description.isEmpty)
      null
    else
      _firstSentence(description),
    if (slug == null || slug.isEmpty) null else _nameFromSlug(slug),
    nameFromFilename(hints.filename),
  ];
  for (final String? candidate in candidates) {
    final String? value = candidate?.trim();
    if (value != null && value.isNotEmpty) {
      return AutoFavoriteName(
        name: _clip(value),
        nameGenerated: false,
        tagHints: const <String>[],
      );
    }
  }
  return AutoFavoriteName(
    name: _clip(_typedName(l10n, hints.kind, hints.authorName)),
    nameGenerated: true,
    tagHints:
        hints.authorName
            ?.split(RegExp(r'\s+'))
            .where((String word) => word.isNotEmpty)
            .toList() ??
        const <String>[],
  );
}

List<String> autoFavoriteTags(
  String name, [
  Iterable<String> extra = const <String>[],
]) {
  final List<String> tags = <String>[];
  void add(String word) {
    String tag = word.toLowerCase();
    if (tag.length > _kFavoriteTagMaxLength) {
      tag = tag.substring(0, _kFavoriteTagMaxLength);
    }
    if (tag.length < 3 ||
        _stopWords.contains(tag) ||
        _digitsOnly.hasMatch(tag) ||
        tags.contains(tag)) {
      return;
    }
    tags.add(tag);
  }

  extra.forEach(add);
  for (final String word in name.split(_wordSplit)) {
    if (tags.length >= _kAutoTagLimit) {
      break;
    }
    add(word);
  }
  return tags.length > _kAutoTagLimit ? tags.sublist(0, _kAutoTagLimit) : tags;
}

sdk.FavoriteKind kindOfContentType(String? contentType) {
  final String type = (contentType ?? '').split(';').first.trim().toLowerCase();
  if (type.startsWith('video/')) {
    return sdk.FavoriteKind.video;
  }
  if (type.startsWith('audio/')) {
    return sdk.FavoriteKind.audio;
  }
  if (type == 'image/gif') {
    return sdk.FavoriteKind.gif;
  }
  return sdk.FavoriteKind.image;
}

List<String> normalizeFavoriteTags(Iterable<String> tags, int limit) {
  final List<String> normalized = <String>[];
  for (final String raw in tags) {
    String tag = raw.trim();
    if (tag.length > _kFavoriteTagMaxLength) {
      tag = tag.substring(0, _kFavoriteTagMaxLength);
    }
    if (tag.isEmpty || normalized.contains(tag)) {
      continue;
    }
    normalized.add(tag);
    if (normalized.length >= limit) {
      break;
    }
  }
  return normalized;
}

bool sameFavoriteTags(List<String> a, List<String> b) {
  if (a.length != b.length) {
    return false;
  }
  for (int i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}

List<String> parseFavoriteTags(String value, int limit) =>
    normalizeFavoriteTags(
      value.split(',').map((String tag) => tag.toLowerCase()),
      limit,
    );
