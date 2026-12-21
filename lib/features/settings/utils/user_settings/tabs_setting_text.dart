import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

bool get isPhoneScreen {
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

String accountsSettingLabel(FluxerLocalizations l10n) =>
    isPhoneScreen ? l10n.tabsSettingLabelPhone : l10n.accountsSettingLabel;

String accountsSettingDescription(FluxerLocalizations l10n) => isPhoneScreen
    ? l10n.tabsSettingDescriptionPhone
    : l10n.accountsSettingDescription;

String tabsSettingDescription(FluxerLocalizations l10n) => isFluxerDesktopOs
    ? l10n.tabsSettingTitleBarDescription
    : l10n.tabsSettingScreenDescription;

String navigationButtonsSettingDescription(FluxerLocalizations l10n) =>
    isFluxerDesktopOs
    ? l10n.navigationButtonsSettingTitleBarDescription
    : l10n.navigationButtonsSettingScreenDescription;
