import 'dart:ui';

import 'package:fluxer_app/features/voice/utils/grid_layout/grid_layout_config.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/hangout_layout.dart';

const double voiceFocusFilmstripGap = 10;
const double voiceFocusEmbeddedInset = 8;

int voiceFocusMiniGridColumnCount(double containerWidth) {
  if (containerWidth >= 1040) {
    return 4;
  }
  if (containerWidth >= 760) {
    return 3;
  }
  if (containerWidth >= 620) {
    return 2;
  }
  return 1;
}

bool voiceFocusShouldUseMiniGrid({
  required bool compact,
  required double containerWidth,
  required int secondaryCount,
}) {
  if (compact || secondaryCount <= 0) {
    return false;
  }
  return containerWidth >= 620;
}

double voiceFocusFilmstripCrossAxis({
  required bool compact,
  required bool landscape,
}) {
  if (landscape) {
    return voiceHangoutFilmstripCrossAxis(compact: compact);
  }
  return compact ? 76 : 104;
}

bool voiceFocusEmbeddedLandscape(Size size) =>
    size.width > size.height * voiceGridTileAspectRatio;

double voiceFocusDockedFilmstripExtent() =>
    voiceFocusFilmstripCrossAxis(compact: true, landscape: false) +
    voiceFocusFilmstripGap +
    voiceFocusEmbeddedInset;
