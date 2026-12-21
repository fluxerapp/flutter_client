import 'package:flutter/painting.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/shell/domain/tab_split.dart';

typedef SplitDropBounds = ({Rect rect, double startInset, bool rtl});

class SplitDropArea {
  static const double kZoneShare = 0.25;
  static const double kStripGap = 16;

  SplitDropBounds? Function()? reader;

  void unregister(SplitDropBounds? Function() read) {
    if (identical(reader, read)) {
      reader = null;
    }
  }

  SplitSide? sideAt(Offset global, {required double stripBottom}) {
    final SplitDropBounds? bounds = reader?.call();
    if (bounds == null || global.dy < stripBottom + kStripGap) {
      return null;
    }
    final Rect rect = bounds.rtl
        ? Rect.fromLTRB(
            bounds.rect.left,
            bounds.rect.top,
            bounds.rect.right - bounds.startInset,
            bounds.rect.bottom,
          )
        : Rect.fromLTRB(
            bounds.rect.left + bounds.startInset,
            bounds.rect.top,
            bounds.rect.right,
            bounds.rect.bottom,
          );
    if (global.dy > rect.bottom ||
        rect.width <= 0 ||
        global.dx < rect.left ||
        global.dx > rect.right) {
      return null;
    }
    final double zone = rect.width * kZoneShare;
    if (global.dx >= rect.right - zone) {
      return bounds.rtl ? SplitSide.left : SplitSide.right;
    }
    if (global.dx <= rect.left + zone) {
      return bounds.rtl ? SplitSide.right : SplitSide.left;
    }
    return null;
  }
}

final Provider<SplitDropArea> splitDropAreaProvider = Provider<SplitDropArea>(
  (Ref ref) => SplitDropArea(),
);

final NotifierProvider<SplitDropPreview, SplitSide?> splitDropPreviewProvider =
    NotifierProvider<SplitDropPreview, SplitSide?>(SplitDropPreview.new);

class SplitDropPreview extends Notifier<SplitSide?> {
  @override
  SplitSide? build() => null;

  void show(SplitSide? side) {
    if (state != side) {
      state = side;
    }
  }
}
