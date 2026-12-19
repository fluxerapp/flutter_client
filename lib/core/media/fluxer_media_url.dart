import 'package:fluxer_app/core/constants/media_proxy_sizes.dart';
import 'package:fluxer_app/core/media/fluxer_media_cdn.dart';
import 'package:fluxer_app/core/media/fluxer_media_hash.dart';

enum GuildMemberMediaType {
  avatar('avatars'),
  banner('banners');

  const GuildMemberMediaType(this.path);

  final String path;
}

abstract final class FluxerMediaUrl {
  FluxerMediaUrl._();

  static const int defaultAvatarCount = 6;

  static const List<int> _defaultAvatarPrimaryColors = <int>[
    0x4641d9,
    0xf0b100,
    0x00bba7,
    0x2b7fff,
    0xad46ff,
    0x6a7282,
  ];

  static String? defaultAvatar({required String userId, String? staticCdn}) {
    final int? index = _defaultAvatarIndex(userId);
    if (index == null) {
      return null;
    }
    return '${staticCdn ?? fluxerStaticCdn}/avatars/$index.png';
  }

  static int? defaultAvatarPrimaryColor(String userId) {
    final int? index = _defaultAvatarIndex(userId);
    return index == null ? null : _defaultAvatarPrimaryColors[index];
  }

  static int? _defaultAvatarIndex(String userId) {
    if (userId.isEmpty) {
      return null;
    }
    final int? index = _decimalMod(userId, defaultAvatarCount);
    if (index != null) {
      return index;
    }
    try {
      return (BigInt.parse(userId) % BigInt.from(defaultAvatarCount)).toInt();
    } on FormatException {
      return null;
    }
  }

  static int? _decimalMod(String value, int divisor) {
    int remainder = 0;
    for (int i = 0; i < value.length; i++) {
      final int digit = value.codeUnitAt(i) - 0x30;
      if (digit < 0 || digit > 9) {
        return null;
      }
      remainder = (remainder * 10 + digit) % divisor;
    }
    return remainder;
  }

  static String? userAvatar({
    required String userId,
    required String? hash,
    int size = MediaProxySizes.avatarDefault,
    bool animated = false,
    String? mediaBaseUrl,
  }) {
    if (hash == null || hash.isEmpty) {
      return null;
    }
    if (animated && isAnimatedMediaHash(hash)) {
      return _url(
        path: 'avatars/$userId/$hash.gif',
        query: <String, String>{'animated': 'true', 'size': '$size'},
        baseUrl: mediaBaseUrl,
      );
    }
    final String normalizedHash = normalizeMediaHash(hash);
    return _url(
      path: 'avatars/$userId/$normalizedHash.webp',
      query: <String, String>{'size': '$size'},
      baseUrl: mediaBaseUrl,
    );
  }

  static String? userBanner({
    required String userId,
    required String? hash,
    int size = MediaProxySizes.profileBannerModal,
    bool animated = false,
  }) {
    if (hash == null || hash.isEmpty) {
      return null;
    }
    if (animated && isAnimatedMediaHash(hash)) {
      return _url(
        path: 'banners/$userId/$hash.gif',
        query: <String, String>{'animated': 'true', 'size': '$size'},
      );
    }
    final String normalizedHash = normalizeMediaHash(hash);
    return _url(
      path: 'banners/$userId/$normalizedHash.webp',
      query: <String, String>{'size': '$size'},
    );
  }

  static String? guildIcon({
    required String guildId,
    required String? hash,
    int size = MediaProxySizes.iconDefault,
    bool animated = false,
  }) {
    if (hash == null || hash.isEmpty) {
      return null;
    }
    if (animated && isAnimatedMediaHash(hash)) {
      return _url(
        path: 'icons/$guildId/$hash.gif',
        query: <String, String>{'animated': 'true', 'size': '$size'},
      );
    }
    if (isAnimatedMediaHash(hash)) {
      return _url(
        path: 'icons/$guildId/$hash.webp',
        query: <String, String>{'animated': 'false', 'size': '$size'},
      );
    }
    return _url(
      path: 'icons/$guildId/$hash.png',
      query: <String, String>{'size': '$size'},
    );
  }

  static String? guildBanner({
    required String guildId,
    required String? hash,
    int size = MediaProxySizes.guildBannerDefault,
    bool animated = false,
  }) {
    if (hash == null || hash.isEmpty) {
      return null;
    }
    if (animated && isAnimatedMediaHash(hash)) {
      return _url(
        path: 'banners/$guildId/$hash.gif',
        query: <String, String>{'animated': 'true', 'size': '$size'},
      );
    }
    return _url(
      path: 'banners/$guildId/$hash.png',
      query: <String, String>{'size': '$size'},
    );
  }

  static String guildMemberMedia({
    required String guildId,
    required String userId,
    required GuildMemberMediaType type,
    required String hash,
    int size = MediaProxySizes.avatarProfile,
    bool animated = false,
    String? mediaBaseUrl,
  }) {
    if (animated && isAnimatedMediaHash(hash)) {
      return _url(
        path: 'guilds/$guildId/users/$userId/${type.path}/$hash.gif',
        query: <String, String>{'animated': 'true', 'size': '$size'},
        baseUrl: mediaBaseUrl,
      );
    }
    final String normalizedHash = normalizeMediaHash(hash);
    return _url(
      path: 'guilds/$guildId/users/$userId/${type.path}/$normalizedHash.webp',
      query: <String, String>{'size': '$size'},
      baseUrl: mediaBaseUrl,
    );
  }

  static String customEmoji({
    required String id,
    bool animated = false,
    int? size,
  }) {
    final Map<String, String> query = <String, String>{};
    if (animated) {
      query['animated'] = 'true';
    }
    // Lossy animated emoji come back as VP8+ALPH, which Flutter cannot decode: https://feedback.fluxer.com/p/2156
    query['quality'] = 'lossless';
    if (size != null) {
      query['size'] = '$size';
    }
    return _url(path: 'emojis/$id.webp', query: query);
  }

  static String sticker({
    required String id,
    bool animated = false,
    int size = 320,
  }) {
    final int safeSize = size == 320 ? 320 : 160;
    final Map<String, String> query = <String, String>{'size': '$safeSize'};
    if (animated) {
      query['animated'] = 'true';
    }
    return _url(path: 'stickers/$id.webp', query: query);
  }

  static String? guildSplash({
    required String guildId,
    required String? hash,
    int size = MediaProxySizes.guildBannerDefault,
  }) {
    if (hash == null || hash.isEmpty) {
      return null;
    }
    return _url(
      path: 'splashes/$guildId/$hash.png',
      query: <String, String>{'size': '$size'},
    );
  }

  static String? guildEmbedSplash({
    required String guildId,
    required String? hash,
    int size = MediaProxySizes.guildEmbedSplashDefault,
  }) {
    if (hash == null || hash.isEmpty) {
      return null;
    }
    return _url(
      path: 'embed-splashes/$guildId/$hash.webp',
      query: <String, String>{'size': '$size'},
    );
  }

  static String? roleIcon({
    required String roleId,
    required String? hash,
    required double cssSize,
    double devicePixelRatio = 2,
  }) {
    if (hash == null || hash.isEmpty) {
      return null;
    }
    if (hash.startsWith('data:')) {
      return hash;
    }
    final int requested = (cssSize * devicePixelRatio * 2).round();
    final int size = requested.clamp(
      MediaProxySizes.roleIconMin,
      MediaProxySizes.roleIconMax,
    );
    final String normalizedHash = normalizeMediaHash(hash);
    return _url(
      path: 'role-icons/$roleId/$normalizedHash.webp',
      query: <String, String>{'size': '$size'},
    );
  }

  static String _url({
    required String path,
    Map<String, String> query = const <String, String>{},
    String? baseUrl,
  }) {
    final String base = baseUrl ?? fluxerMediaCdn;
    if (query.isEmpty) {
      return '$base/$path';
    }
    final String queryString = query.entries
        .map((MapEntry<String, String> entry) => '${entry.key}=${entry.value}')
        .join('&');
    return '$base/$path?$queryString';
  }
}
