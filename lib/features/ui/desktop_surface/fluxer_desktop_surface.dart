import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart' show kSecondaryButton;
import 'package:flutter/rendering.dart' show RenderProxyBox;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_motion_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/input/providers/keyboard_mode_provider.dart';
import 'package:fluxer_app/features/shell/foldable/crease_overlay_layout.dart';
import 'package:fluxer_app/features/shell/foldable/device_fold_posture.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal_size.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_route_semantics.dart';
import 'package:fluxer_app/features/ui/overlay/opener_scope.dart';
import 'package:fluxer_app/features/ui/slider/fluxer_slider.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_key_modifiers.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

export 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
export 'package:fluxer_app/features/ui/tappable/fluxer_key_modifiers.dart';

part 'fluxer_desktop_elevation.dart';
part 'fluxer_desktop_menu.dart';
part 'fluxer_desktop_menu_navigator.dart';
part 'fluxer_desktop_menu_slider.dart';
part 'fluxer_desktop_route.dart';
part 'fluxer_desktop_submenu.dart';

const double kFluxerDesktopMenuMinWidth = 208;
const double kFluxerDesktopMenuMaxWidth = 344;
const double kFluxerDesktopMenuDefaultWidth = 240;
const double kFluxerDesktopMenuHintMaxWidth = 320;
const double kFluxerDesktopMenuPointerOffset = 4;
const double kFluxerDesktopMenuPadding = 6;
const double kFluxerDesktopMenuRowMinHeight = 32;
const double kFluxerDesktopMenuIconSize = 18;
const double kFluxerDesktopMenuRadioIconSize = 16;
const double kFluxerDesktopMenuCaretSize = 14;
const double kFluxerDesktopSurfaceEdgePadding = 12;
const double _kEdgePadding = kFluxerDesktopSurfaceEdgePadding;
const double _kAnchorGap = 4;
const double _kPopoutAnchorGap = 8;
const double _kPopoutAboveGap = 12;
const double _kPopoutSideGap = 8;
const double _kAnchorMaxWidth = 420;
const double _kAnchorMaxHeight = 160;

enum FluxerDesktopSurface { menu, popout, modal }

enum FluxerDesktopPlacement {
  belowStart,
  belowCenter,
  belowEnd,
  aboveStart,
  aboveCenter,
  aboveEnd,
  rightStart,
  leftStart,
}

class FluxerDesktopPresentation {
  const FluxerDesktopPresentation({
    this.surface,
    this.width,
    this.placement = FluxerDesktopPlacement.belowStart,
    this.anchorContext,
    this.showPanelBorder = true,
    this.borderRadius,
    this.reveal = false,
    this.modalSize,
  });

  final FluxerDesktopSurface? surface;
  final double? width;
  final FluxerModalSize? modalSize;
  final FluxerDesktopPlacement placement;
  final BuildContext? anchorContext;
  final bool showPanelBorder;
  final double? borderRadius;
  final bool reveal;
}

class FluxerDesktopSurfaceScope extends InheritedWidget {
  const FluxerDesktopSurfaceScope({
    required this.surface,
    required super.child,
    super.key,
  });

  final FluxerDesktopSurface surface;

  static FluxerDesktopSurface? maybeOf(BuildContext context) => context
      .getInheritedWidgetOfExactType<FluxerDesktopSurfaceScope>()
      ?.surface;

  static bool isMenu(BuildContext context) =>
      maybeOf(context) == FluxerDesktopSurface.menu;

  @override
  bool updateShouldNotify(FluxerDesktopSurfaceScope oldWidget) =>
      surface != oldWidget.surface;
}
