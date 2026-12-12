import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/deep_links/user_settings_deep_link.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_nav.dart';
import 'package:fluxer_app/features/settings/utils/commerce/user_settings_billing_nav.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/deep_link_scope.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/nav_l10n.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/open_user_settings_deep_link.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_field_registry.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

typedef _SettingsSubtab = ({String fieldId, String label});

Future<void> showSettingsMenu(
  BuildContext context,
  WidgetRef ref, {
  required Offset position,
}) {
  final bool touch = !usesDesktopPointerUi(context);
  return FluxerActionMenu.showReactive(
    context,
    position: position,
    sheetTitle: FluxerLocalizations.of(context).userAreaUserSettings,
    builder:
        (BuildContext menuContext, WidgetRef menuRef, VoidCallback close) =>
            buildSettingsMenuItems(
              FluxerLocalizations.of(menuContext),
              menuRef,
              hostContext: context,
              hostRef: ref,
              close: close,
              includeSubtabs: !touch,
            ),
  );
}

List<Widget> buildSettingsMenuItems(
  FluxerLocalizations l10n,
  WidgetRef ref, {
  required BuildContext hostContext,
  required WidgetRef hostRef,
  required VoidCallback close,
  bool includeSubtabs = true,
}) {
  void open(UserSettingsSection section, {String? fieldId}) {
    close();
    if (!hostContext.mounted) {
      return;
    }
    unawaited(
      openUserSettingsDeepLink(
        hostContext,
        hostRef,
        UserSettingsDeepLinkTarget(
          section: section,
          tab: fieldId == null ? null : userSettingsDeepLinkTabForPage(section),
          fieldId: fieldId,
        ),
      ),
    );
  }

  final List<UserSettingsDesktopNavEntry> nav = buildUserSettingsDesktopNav(
    showBilling: userSettingsShowBillingNav(ref),
    showGifts: userSettingsShowGiftBillingNav(ref),
    showGiveFeedback: false,
    showHelp: false,
    showJoinFluxerLabs: false,
    showWhatsNew: false,
    isTouchPrimary: isTouchPrimaryInput(ref),
    showFavorites: ref.watch(favoritesEnabledProvider),
  );
  final List<List<Widget>> groups = <List<Widget>>[<Widget>[]];
  for (final UserSettingsDesktopNavEntry entry in nav) {
    if (entry.isSeparator) {
      groups.add(<Widget>[]);
      continue;
    }
    final UserSettingsSection? section = entry.section;
    if (section == null || section == UserSettingsSection.appLicenses) {
      continue;
    }
    final String label = userSettingsSectionLabel(l10n, section);
    final List<_SettingsSubtab> subtabs = includeSubtabs
        ? _subtabsFor(l10n, section)
        : const <_SettingsSubtab>[];
    final IconData? icon = entry.icon;
    groups.last.add(
      subtabs.isEmpty
          ? FluxerMenuItem(
              label: label,
              icon: icon is PhosphorIconData ? icon : null,
              onPressed: () => open(section),
            )
          : FluxerMenuSubmenuItem(
              label: label,
              onTriggerSelect: (FluxerKeyModifiers _) => open(section),
              submenuBuilder: (BuildContext _) => <Widget>[
                for (final _SettingsSubtab subtab in subtabs)
                  FluxerMenuItem(
                    label: subtab.label,
                    onPressed: () => open(section, fieldId: subtab.fieldId),
                  ),
              ],
            ),
    );
  }
  return fluxerMenuGroups(groups);
}

List<_SettingsSubtab> _subtabsFor(
  FluxerLocalizations l10n,
  UserSettingsSection section,
) {
  final String? tab = userSettingsDeepLinkTabForPage(section);
  if (tab == null) {
    return const <_SettingsSubtab>[];
  }
  final Set<String> seen = <String>{};
  final List<_SettingsSubtab> subtabs = <_SettingsSubtab>[];
  for (final String fieldId in knownUserSettingsFieldIdsForTab(tab)) {
    final String? scrollId = normalizeUserSettingsScrollFieldId(tab, fieldId);
    final String? label = userSettingsFieldLabel(l10n, tab, fieldId);
    if (scrollId == null || label == null || !seen.add(scrollId)) {
      continue;
    }
    subtabs.add((fieldId: fieldId, label: label));
  }
  return subtabs.length > 1 ? subtabs : const <_SettingsSubtab>[];
}
