import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/features/quick_switcher/domain/settings_target.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_nav.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

IconData settingsResultIcon(QuickSwitcherSettingsResult result) =>
    switch (result.target) {
      QuickSwitcherSettingsTarget.userSettings => PhosphorIconsFill.userGear,
      QuickSwitcherSettingsTarget.notifications => PhosphorIconsFill.bell,
      QuickSwitcherSettingsTarget.bookmarks => PhosphorIconsFill.bookmark,
      QuickSwitcherSettingsTarget.mentions => PhosphorIconsFill.at,
      QuickSwitcherSettingsTarget.section => _sectionIcon(result.section),
    };

IconData _sectionIcon(UserSettingsSection? section) {
  if (section == null) {
    return PhosphorIconsFill.gear;
  }
  return iconForUserSettingsSection(
        section,
        showBilling: true,
        showGiveFeedback: false,
        showJoinFluxerLabs: false,
        isTouchPrimary: false,
      ) ??
      PhosphorIconsFill.gear;
}
