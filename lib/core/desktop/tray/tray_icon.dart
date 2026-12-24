import 'dart:io';
import 'dart:math' as math;

import 'package:dbus/dbus.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/services.dart';
import 'package:fluxer_app/core/build/app_build_config.dart';
import 'package:fluxer_app/core/build/app_build_environment.dart';
import 'package:fluxer_app/core/desktop/windows/windows_registry.dart';
import 'package:fluxer_app/features/settings/providers/preferences/desktop_behavior_preferences_provider.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

const double _kGlyphCutoutStart = 0.1;
const double _kGlyphCutoutEnd = 0.5;
const int _kMinGlyphContrast = 32;
const List<int> _kWindowsIconSizes = <int>[16, 20, 24, 32, 40, 48, 64];
const Duration _kPortalSettingsTimeout = Duration(seconds: 2);

enum DesktopTrayBadge { none, unread, inCall, muted, deafened }

DesktopTrayBadge resolveDesktopTrayBadge({
  required bool inVoice,
  required bool selfMute,
  required bool selfDeaf,
  required int unreadCount,
}) {
  if (inVoice) {
    if (selfDeaf) {
      return DesktopTrayBadge.deafened;
    }
    if (selfMute) {
      return DesktopTrayBadge.muted;
    }
    return DesktopTrayBadge.inCall;
  }
  return unreadCount > 0 ? DesktopTrayBadge.unread : DesktopTrayBadge.none;
}

@visibleForTesting
bool? parseLinuxPortalColorScheme(DBusValue value) {
  DBusValue current = value;
  while (current is DBusVariant) {
    current = current.value;
  }
  if (current is! DBusUint32) {
    return null;
  }
  return switch (current.value) {
    1 => true,
    2 => false,
    _ => null,
  };
}

Future<bool?> _readLinuxPortalPrefersDark() async {
  final DBusClient client = DBusClient.session();
  try {
    final DBusMethodSuccessResponse reply =
        await DBusRemoteObject(
              client,
              name: 'org.freedesktop.portal.Desktop',
              path: DBusObjectPath('/org/freedesktop/portal/desktop'),
            )
            .callMethod(
              'org.freedesktop.portal.Settings',
              'ReadOne',
              const <DBusValue>[
                DBusString('org.freedesktop.appearance'),
                DBusString('color-scheme'),
              ],
              replySignature: DBusSignature('v'),
            )
            .timeout(_kPortalSettingsTimeout);
    if (reply.values.isEmpty) {
      return null;
    }
    return parseLinuxPortalColorScheme(reply.values.first);
  } on Object {
    return null;
  } finally {
    client.close().ignore();
  }
}

String _trayChannel() =>
    AppBuildConfig.environment == AppBuildEnvironment.canary
    ? 'canary'
    : 'stable';

String _trayAssetDirectory() => 'assets/images/tray/${_trayChannel()}';

String desktopTrayIconAsset() {
  final String directory = _trayAssetDirectory();
  if (Platform.isMacOS) {
    return '$directory/FluxerTrayTemplate.png';
  }
  if (Platform.isWindows) {
    return '$directory/icon.ico';
  }
  return '$directory/256x256.png';
}

enum _TrayGlyphTone { white, black }

Future<_TrayGlyphTone> _autoTone() async {
  if (Platform.isWindows) {
    final int? lightTaskbar = readCurrentUserRegistryDword(
      r'Software\Microsoft\Windows\CurrentVersion\Themes\Personalize',
      'SystemUsesLightTheme',
    );
    return lightTaskbar == 1 ? _TrayGlyphTone.black : _TrayGlyphTone.white;
  }
  if (Platform.isLinux) {
    final bool? prefersDark = await _readLinuxPortalPrefersDark();
    return prefersDark == false ? _TrayGlyphTone.black : _TrayGlyphTone.white;
  }
  return _TrayGlyphTone.white;
}

Future<String> resolveDesktopTrayIcon(
  DesktopBehaviorPreferencesState preferences, {
  DesktopTrayBadge badge = DesktopTrayBadge.none,
}) async {
  if (Platform.isMacOS ||
      (preferences.coloredTrayIcon && badge == DesktopTrayBadge.none)) {
    return desktopTrayIconAsset();
  }
  final _TrayGlyphTone? tone = preferences.coloredTrayIcon
      ? null
      : switch (preferences.monochromeTrayIconTone) {
          MonochromeTrayIconTone.white => _TrayGlyphTone.white,
          MonochromeTrayIconTone.black => _TrayGlyphTone.black,
          MonochromeTrayIconTone.auto => await _autoTone(),
        };
  try {
    return await _renderTrayIcon(tone: tone, badge: badge);
  } on Object {
    return desktopTrayIconAsset();
  }
}

Future<String> _renderTrayIcon({
  required _TrayGlyphTone? tone,
  required DesktopTrayBadge badge,
}) async {
  final Directory support = await getApplicationSupportDirectory();
  final String extension = Platform.isWindows ? 'ico' : 'png';
  final String styleTag = tone == null ? 'colored' : tone.name;
  final String badgeTag = badge == DesktopTrayBadge.none
      ? ''
      : '-${badge.name}';
  final File target = File(
    p.join(
      support.path,
      'tray',
      'tray-${_trayChannel()}-$styleTag$badgeTag.$extension',
    ),
  );
  final ByteData data = await rootBundle.load(
    '${_trayAssetDirectory()}/256x256.png',
  );
  final img.Image? source = img.decodePng(data.buffer.asUint8List());
  if (source == null) {
    return desktopTrayIconAsset();
  }
  final img.Image rgba = source.convert(numChannels: 4);
  final img.Image rendered = tone == null
      ? rgba
      : _paintMonochromeGlyph(rgba, tone);
  if (badge != DesktopTrayBadge.none) {
    paintDesktopTrayBadge(rendered, badge);
  }
  final Uint8List bytes = Platform.isWindows
      ? _encodeWindowsIcon(rendered)
      : img.encodePng(rendered);
  await target.parent.create(recursive: true);
  await target.writeAsBytes(bytes, flush: true);
  return target.path;
}

@visibleForTesting
void paintDesktopTrayBadge(img.Image image, DesktopTrayBadge badge) {
  final (int r, int g, int b)? color = switch (badge) {
    DesktopTrayBadge.none => null,
    DesktopTrayBadge.inCall => (0x22, 0xC5, 0x5E),
    DesktopTrayBadge.muted => (0xF5, 0x9E, 0x0B),
    DesktopTrayBadge.deafened || DesktopTrayBadge.unread => (0xEF, 0x44, 0x44),
  };
  if (color == null || image.width <= 0 || image.height <= 0) {
    return;
  }
  final double edge = math.min(image.width, image.height).toDouble();
  final double cx = image.width * 0.77;
  final double cy = image.height * 0.77;
  final double outerRadius = edge * 0.21;
  final double innerRadius = edge * 0.155;
  final int minX = math.max(0, (cx - outerRadius - 2).floor());
  final int maxX = math.min(image.width - 1, (cx + outerRadius + 2).ceil());
  final int minY = math.max(0, (cy - outerRadius - 2).floor());
  final int maxY = math.min(image.height - 1, (cy + outerRadius + 2).ceil());

  for (int y = minY; y <= maxY; y++) {
    final double dy = y + 0.5 - cy;
    for (int x = minX; x <= maxX; x++) {
      final double dx = x + 0.5 - cx;
      final double dist = math.sqrt(dx * dx + dy * dy);
      if (dist >= outerRadius + 1) {
        continue;
      }
      if (dist <= innerRadius) {
        image.setPixelRgba(x, y, color.$1, color.$2, color.$3, 255);
      } else if (dist <= outerRadius) {
        image.setPixelRgba(x, y, 18, 18, 22, 235);
      } else {
        final double coverage = (outerRadius + 1 - dist).clamp(0.0, 1.0);
        final img.Pixel dst = image.getPixel(x, y);
        final double inv = 1 - coverage;
        image.setPixelRgba(
          x,
          y,
          (18 * coverage + dst.r * inv).round(),
          (18 * coverage + dst.g * inv).round(),
          (22 * coverage + dst.b * inv).round(),
          math.max(dst.a.toInt(), (235 * coverage).round()),
        );
      }
    }
  }
}

Uint8List _encodeWindowsIcon(img.Image glyph) {
  final List<img.Image> frames = <img.Image>[
    for (final int size in _kWindowsIconSizes)
      img.copyResize(
        glyph,
        width: size,
        height: size,
        interpolation: img.Interpolation.average,
      ),
  ];
  final img.Image icon = frames.first;
  for (final img.Image frame in frames.skip(1)) {
    icon.addFrame(frame);
  }
  return img.encodeIco(icon);
}

double _luminance(img.Pixel pixel) =>
    0.0722 * pixel.b + 0.7152 * pixel.g + 0.2126 * pixel.r;

img.Image _paintMonochromeGlyph(img.Image image, _TrayGlyphTone tone) {
  final List<int> histogram = List<int>.filled(256, 0);
  int opaque = 0;
  double highlight = 0;
  for (final img.Pixel pixel in image) {
    final double luminance = _luminance(pixel);
    if (pixel.a >= 128 && luminance > highlight) {
      highlight = luminance;
    }
    if (pixel.a == 255) {
      histogram[luminance.round().clamp(0, 255)]++;
      opaque++;
    }
  }
  int? body;
  int seen = 0;
  for (int level = 0; level < 256 && opaque > 0; level++) {
    seen += histogram[level];
    if (seen * 2 >= opaque) {
      body = level;
      break;
    }
  }
  final double contrast = body == null ? 0 : highlight - body;
  final int glyph = tone == _TrayGlyphTone.white ? 0xff : 0x1c;
  for (final img.Pixel pixel in image) {
    double alpha = pixel.a.toDouble();
    if (body != null && contrast >= _kMinGlyphContrast) {
      final double position = (_luminance(pixel) - body) / contrast;
      final double cutout =
          ((position - _kGlyphCutoutStart) /
                  (_kGlyphCutoutEnd - _kGlyphCutoutStart))
              .clamp(0.0, 1.0);
      alpha = alpha * (1 - cutout);
    }
    pixel
      ..r = glyph
      ..g = glyph
      ..b = glyph
      ..a = alpha.round();
  }
  return image;
}
