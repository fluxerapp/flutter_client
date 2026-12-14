import 'dart:math' as math;

import 'package:fluxer_app/features/search/presentation/widgets/header/popup.dart';
import 'package:fluxer_app/material_ui.dart';

class HeaderSearchPopupPlacement {
  const HeaderSearchPopupPlacement({
    this.openUpward = false,
    this.alignRight = true,
  });

  factory HeaderSearchPopupPlacement.resolve(
    MediaQueryData media,
    RenderBox? anchor,
  ) {
    if (anchor == null || !anchor.hasSize) {
      return const HeaderSearchPopupPlacement();
    }
    final Rect bounds = _bounds(anchor);
    final double spaceBelow = _screenBottom(media) - bounds.bottom - _kGap;
    final double spaceAbove = bounds.top - _screenTop(media) - _kGap;
    final double spaceRight = _screenRight(media) - bounds.left - _kGap;
    final double spaceLeft = bounds.right - _screenLeft(media) - _kGap;
    return HeaderSearchPopupPlacement(
      openUpward: spaceBelow < _kFlipThreshold && spaceAbove > spaceBelow,
      alignRight:
          spaceLeft >= HeaderSearchSuggestionPopup.absoluteMaxWidth ||
          spaceLeft >= spaceRight,
    );
  }

  static const double _kGap = 8;
  static const double _kMargin = 12;
  static const double _kFlipThreshold = 240;
  static const double _kMinWidth = 160;

  final bool openUpward;
  final bool alignRight;

  static Rect _bounds(RenderBox anchor) =>
      anchor.localToGlobal(Offset.zero) & anchor.size;

  static double _screenTop(MediaQueryData media) =>
      media.padding.top + _kMargin;

  static double _screenBottom(MediaQueryData media) =>
      media.size.height - media.padding.bottom - _kMargin;

  static double _screenLeft(MediaQueryData media) =>
      media.padding.left + _kMargin;

  static double _screenRight(MediaQueryData media) =>
      media.size.width - media.padding.right - _kMargin;

  Alignment get targetAnchor => openUpward
      ? (alignRight ? Alignment.topRight : Alignment.topLeft)
      : (alignRight ? Alignment.bottomRight : Alignment.bottomLeft);

  Alignment get followerAnchor => openUpward
      ? (alignRight ? Alignment.bottomRight : Alignment.bottomLeft)
      : (alignRight ? Alignment.topRight : Alignment.topLeft);

  Offset get offset => Offset(0, openUpward ? -_kGap : _kGap);

  Alignment get alignment =>
      alignRight ? Alignment.topRight : Alignment.topLeft;

  double maxHeight(MediaQueryData media, RenderBox? anchor) {
    const double absoluteMax = HeaderSearchSuggestionPopup.absoluteMaxHeight;
    if (anchor == null || !anchor.hasSize) {
      return math.min(absoluteMax, media.size.height * 0.55);
    }
    final Rect bounds = _bounds(anchor);
    final double available = openUpward
        ? bounds.top - _screenTop(media) - _kGap
        : _screenBottom(media) - bounds.bottom - _kGap;
    if (available <= 0) {
      return math.min(absoluteMax, media.size.height * 0.4);
    }
    return math.min(absoluteMax, available);
  }

  double maxWidth(MediaQueryData media, RenderBox? anchor) {
    const double absoluteMax = HeaderSearchSuggestionPopup.absoluteMaxWidth;
    if (anchor == null || !anchor.hasSize) {
      return absoluteMax;
    }
    final Rect bounds = _bounds(anchor);
    final double available = alignRight
        ? bounds.right - _screenLeft(media) - _kGap
        : _screenRight(media) - bounds.left - _kGap;
    if (available <= 0) {
      return HeaderSearchSuggestionPopup.absoluteMinWidth;
    }
    return math.min(absoluteMax, available).clamp(_kMinWidth, absoluteMax);
  }
}
