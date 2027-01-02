import 'dart:math' as math;

import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/features/shell/foldable/device_fold_posture.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

abstract final class Breakpoints {
  static const double mobile = 600;

  static const double tablet = 1100;

  static const double compactWide = 700;

  static const double pinnedShellMinWidth = 660;

  static const double pinnedChannelSidebarMinWidth = 220;

  static const double pinnedChatPaneMinWidth = 320;

  static const double guildListWidth = 72;

  static const double channelSidebarWidth = 270;

  static const double minShellChatWidth = 800;

  static const double shellMinWidth =
      guildListWidth + channelSidebarWidth + 1 + minShellChatWidth;

  static const double guildBannerMaxViewportHeightFraction = 0.3;

  static const double guildBannerAspectRatio = 16 / 9;
}

enum LayoutMode { mobile, tablet, desktop }

LayoutMode layoutModeOf(double referenceExtent) {
  if (referenceExtent < Breakpoints.mobile) {
    return LayoutMode.mobile;
  }
  if (referenceExtent < Breakpoints.tablet) {
    return LayoutMode.tablet;
  }
  return LayoutMode.desktop;
}

double layoutReferenceExtentOf(Size size) => math.min(size.width, size.height);

LayoutMode layoutModeOfSize(Size size, {bool desktopPointer = false}) {
  if (desktopPointer) {
    return size.width < kDesktopPointerUiMinWidth
        ? LayoutMode.mobile
        : LayoutMode.desktop;
  }
  final LayoutMode mode = layoutModeOf(layoutReferenceExtentOf(size));
  if (mode != LayoutMode.mobile && size.width < Breakpoints.shellMinWidth) {
    return LayoutMode.mobile;
  }
  return mode;
}

LayoutMode layoutModeOfContext(BuildContext context) => layoutModeOfSize(
  MediaQuery.sizeOf(context),
  desktopPointer: usesDesktopPointerUi(context),
);

bool isMobileLayout(BuildContext context) =>
    layoutModeOfContext(context) == LayoutMode.mobile;

bool isTabletLayout(BuildContext context) =>
    layoutModeOfContext(context) == LayoutMode.tablet;

bool isDesktopLayout(BuildContext context) =>
    layoutModeOfContext(context) == LayoutMode.desktop;

bool isWideLayout(BuildContext context) => !isMobileLayout(context);

bool isPointerDesktopLayout(BuildContext context) =>
    isDesktopLayout(context) && usesDesktopPointerUi(context);

bool isForumHandheldLayout(BuildContext context) =>
    !isPointerDesktopLayout(context);

bool isPhoneVoiceOverlay(BuildContext context) {
  return layoutReferenceExtentOf(MediaQuery.sizeOf(context)) <
      Breakpoints.mobile;
}

bool isSidewaysPhone(BuildContext context) =>
    isPhoneVoiceOverlay(context) &&
    MediaQuery.orientationOf(context) == Orientation.landscape;

bool isHandheldVoiceOverlay(BuildContext context) =>
    !usesDesktopPointerUi(context);

bool shellUsesPhoneChatSlideTransition(BuildContext context) {
  if (!isMobileLayout(context)) {
    return false;
  }
  if (isPinnedSidebarLayout(context)) {
    return false;
  }
  return true;
}

bool isPinnedSidebarLayoutSize(Size size) {
  if (layoutReferenceExtentOf(size) < Breakpoints.mobile) {
    return false;
  }
  if (layoutModeOfSize(size) != LayoutMode.mobile) {
    return false;
  }
  return size.width >= Breakpoints.pinnedShellMinWidth;
}

bool isPinnedSidebarLayout(BuildContext context) =>
    isMobileLayout(context) &&
    isPinnedSidebarLayoutSize(MediaQuery.sizeOf(context));

bool isCompactWideMobileLayout(BuildContext context) {
  final Size size = MediaQuery.sizeOf(context);
  if (size.width < Breakpoints.compactWide || !isMobileLayout(context)) {
    return false;
  }
  return layoutReferenceExtentOf(size) >= Breakpoints.mobile;
}

bool isPinnedSidebarSplitAtHinge(BuildContext context) {
  final DeviceFoldPosture posture = deviceFoldPostureOf(context);
  return posture.splitSidebarAtHinge && posture.hingeBounds != null;
}

bool channelSidebarHasFixedWidth(BuildContext context) {
  if (!isMobileLayout(context)) {
    return true;
  }
  if (!isPinnedSidebarLayout(context)) {
    return false;
  }
  return !isPinnedSidebarSplitAtHinge(context);
}

double mobileDrawerPeekWidth(
  BuildContext context, {
  double? channelSidebarWidth,
}) {
  final FluxerLayoutTheme? layout = Theme.of(
    context,
  ).extension<FluxerLayoutTheme>();
  if (layout != null) {
    final double sidebar = channelSidebarWidth ?? layout.sidebarWidth;
    return layout.guildListWidth + sidebar;
  }
  return Breakpoints.guildListWidth +
      (channelSidebarWidth ?? Breakpoints.channelSidebarWidth);
}

double wideSettingsModalHorizontalInset(
  BuildContext context, {
  double maxModalWidth = 1400,
}) {
  if (isMobileLayout(context)) {
    return 0;
  }
  final double width = MediaQuery.sizeOf(context).width;
  if (width >= maxModalWidth) {
    return 0;
  }
  return isTabletLayout(context) ? 60 : 44;
}

EdgeInsets wideSettingsModalInsets(
  BuildContext context, {
  double maxModalWidth = 1400,
}) {
  final double horizontal = wideSettingsModalHorizontalInset(
    context,
    maxModalWidth: maxModalWidth,
  );
  if (horizontal <= 0) {
    return EdgeInsets.zero;
  }
  const double vertical = 36;
  return EdgeInsets.fromLTRB(horizontal, vertical, horizontal, vertical);
}

class ResponsiveLayout extends StatelessWidget {
  final Widget Function(BuildContext context, LayoutMode mode) builder;

  const ResponsiveLayout({required this.builder, super.key});

  @override
  Widget build(BuildContext context) {
    return builder(context, layoutModeOfContext(context));
  }
}
