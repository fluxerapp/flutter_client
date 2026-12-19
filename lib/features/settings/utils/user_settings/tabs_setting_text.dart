import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

bool get _isPhone {
  if (isFluxerDesktopOs) {
    return false;
  }
  final FlutterView? view =
      WidgetsBinding.instance.platformDispatcher.views.firstOrNull;
  if (view == null || view.physicalSize.isEmpty) {
    return false;
  }
  final Size size = view.physicalSize / view.devicePixelRatio;
  return layoutReferenceExtentOf(size) < Breakpoints.mobile;
}

String tabsSettingLabel(FluxerLocalizations l10n) =>
    _isPhone ? l10n.tabsSettingLabelPhone : l10n.tabsSettingLabel;

String tabsSettingDescription(FluxerLocalizations l10n) =>
    _isPhone ? l10n.tabsSettingDescriptionPhone : l10n.tabsSettingDescription;
