import 'dart:math' as math;

import 'package:fluxer_app/features/ui/media_viewer/hud/nav_button.dart';
import 'package:fluxer_app/features/ui/media_viewer/hud/thumbnail_carousel.dart';
import 'package:fluxer_app/material_ui.dart';

class MediaViewerHudLayout {
  const MediaViewerHudLayout._({
    required this.safeArea,
    required this.inlineOffset,
    required this.topOffset,
    required this.bottomOffset,
    required this.fitSize,
  });

  factory MediaViewerHudLayout.desktop({
    required Size size,
    required EdgeInsets safeArea,
    required bool hasCarousel,
    required bool hasSideNav,
  }) {
    final double padding = viewportPadding(size);
    final double sideOverlay = hasSideNav
        ? math.max(0, _kSideNavReserve - padding)
        : 0;
    return MediaViewerHudLayout._resolve(
      size: size,
      safeArea: safeArea,
      inlineInset: math.max(padding, sideOverlay),
      inlineOffset: (padding * 0.24).clamp(10, 16).roundToDouble(),
      topOffset: (padding * 0.22).clamp(10, 16).roundToDouble(),
      bottomOffset: (padding * 0.28).clamp(12, 22).roundToDouble(),
      topReserve: hasCarousel ? math.max(_kCarouselHeight, 54) : 0,
      bottomReserve: _kDesktopBottomReserve,
      gap: _kDesktopGap,
    );
  }

  factory MediaViewerHudLayout.compact({
    required Size size,
    required EdgeInsets safeArea,
    required double bottomReserve,
  }) {
    return MediaViewerHudLayout._resolve(
      size: size,
      safeArea: safeArea,
      inlineInset: viewportPadding(size),
      inlineOffset: _kCompactOffset,
      topOffset: _kCompactOffset,
      bottomOffset: 0,
      topReserve: _kCompactTopReserve,
      bottomReserve: bottomReserve,
      gap: _kCompactGap,
    );
  }

  factory MediaViewerHudLayout._resolve({
    required Size size,
    required EdgeInsets safeArea,
    required double inlineInset,
    required double inlineOffset,
    required double topOffset,
    required double bottomOffset,
    required double topReserve,
    required double bottomReserve,
    required double gap,
  }) {
    final double blockInset = math.max(
      safeArea.top + topOffset + topReserve + gap,
      safeArea.bottom + bottomOffset + bottomReserve + gap,
    );
    return MediaViewerHudLayout._(
      safeArea: safeArea,
      inlineOffset: inlineOffset,
      topOffset: topOffset,
      bottomOffset: bottomOffset,
      fitSize: Size(
        math.max(0, size.width - inlineInset * 2),
        math.max(0, size.height - blockInset * 2),
      ),
    );
  }

  static const double _kCompactOffset = 12;
  static const double _kCompactTopReserve = 46;
  static const double _kCompactGap = 8;
  static const double _kDesktopGap = 12;
  static const double _kDesktopBottomReserve = 44;
  static const double _kSideNavInset = 8;
  static const double _kSideNavReserve =
      _kSideNavInset + MediaViewerNavButton.kSize + _kSideNavInset;
  static final double _kCarouselHeight = MediaViewerThumbnailCarousel.kExtent
      .ceilToDouble();

  final EdgeInsets safeArea;
  final double inlineOffset;
  final double topOffset;
  final double bottomOffset;
  final Size fitSize;

  double get safeTop => safeArea.top + topOffset;
  double get safeBottom => safeArea.bottom + bottomOffset;
  double get safeLeft => safeArea.left + inlineOffset;
  double get safeRight => safeArea.right + inlineOffset;

  static double viewportPadding(Size size) =>
      (size.shortestSide * 0.05).clamp(16, 64).roundToDouble();
}
