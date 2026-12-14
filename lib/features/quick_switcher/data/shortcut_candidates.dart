import 'package:fluxer_app/features/quick_switcher/domain/build_input.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/settings_target.dart';
import 'package:fluxer_app/features/quick_switcher/domain/virtual_guild_type.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/nav_l10n.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/search_index.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_field_registry.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

List<QuickSwitcherVirtualGuildCandidate> virtualGuildCandidates(
  QuickSwitcherBuildInput input,
) {
  final FluxerLocalizations l10n = input.l10n;
  return <QuickSwitcherVirtualGuildCandidate>[
    if (!input.directMessagesDisabled)
      QuickSwitcherVirtualGuildCandidate(
        id: 'home',
        title: l10n.quickSwitcherHomeLabel,
        subtitle: l10n.quickSwitcherDirectMessagesLabel,
        virtualGuildType: QuickSwitcherVirtualGuildType.home,
      ),
    if (input.hasFavorites)
      QuickSwitcherVirtualGuildCandidate(
        id: 'favorites',
        title: input.favoritesEnabled
            ? l10n.favoritesChannelsTitle
            : l10n.quickSwitcherFavoritesLabel,
        virtualGuildType: QuickSwitcherVirtualGuildType.favorites,
      ),
  ];
}

List<QuickSwitcherSettingsCandidate> settingsCandidates(
  QuickSwitcherBuildInput input,
) {
  final FluxerLocalizations l10n = input.l10n;
  return <QuickSwitcherSettingsCandidate>[
    QuickSwitcherSettingsCandidate(
      id: 'user-settings',
      title: l10n.quickSwitcherUserSettingsLabel,
      target: QuickSwitcherSettingsTarget.userSettings,
    ),
    QuickSwitcherSettingsCandidate(
      id: 'notifications',
      title: l10n.quickSwitcherNotificationsLabel,
      target: QuickSwitcherSettingsTarget.notifications,
    ),
    QuickSwitcherSettingsCandidate(
      id: 'bookmarks',
      title: l10n.quickSwitcherBookmarksLabel,
      target: QuickSwitcherSettingsTarget.bookmarks,
    ),
    QuickSwitcherSettingsCandidate(
      id: 'mentions',
      title: l10n.quickSwitcherMentionsLabel,
      target: QuickSwitcherSettingsTarget.mentions,
    ),
    ..._settingsSectionCandidates(input),
  ];
}

List<QuickSwitcherSettingsCandidate> _settingsSectionCandidates(
  QuickSwitcherBuildInput input,
) {
  if (input.settingsSections.isEmpty) {
    return const <QuickSwitcherSettingsCandidate>[];
  }
  final List<QuickSwitcherSettingsCandidate> candidates =
      <QuickSwitcherSettingsCandidate>[];
  final Set<String> seen = <String>{};
  for (final UserSettingsSearchDescriptor descriptor
      in userSettingsSearchDescriptors()) {
    final UserSettingsSection section = descriptor.section;
    if (!input.settingsSections.contains(section)) {
      continue;
    }
    final bool? favoritesOnly = descriptor.favoritesOnly;
    if (favoritesOnly != null && favoritesOnly != input.favoritesEnabled) {
      continue;
    }
    final String? fieldId = descriptor.fieldId;
    final bool isTab = descriptor.id.startsWith('section:') && fieldId == null;
    final bool isSubtab = descriptor.id.startsWith('field:') && fieldId != null;
    if (!isTab && !isSubtab) {
      continue;
    }
    if (isSubtab &&
        !isUserSettingsScrollFieldVisible(
          isTouchPrimary: input.isTouchPrimary,
          section: section,
          scrollFieldId: fieldId,
        )) {
      continue;
    }
    final String label = descriptor.label(
      input.l10n,
      productName: input.productName,
    );
    final String sectionLabel = userSettingsSectionLabel(input.l10n, section);
    if (label.isEmpty || (isSubtab && label == sectionLabel)) {
      continue;
    }
    if (!seen.add('${section.name}:${label.toLowerCase()}')) {
      continue;
    }
    candidates.add(
      QuickSwitcherSettingsCandidate(
        id: isTab
            ? 'settings:${section.name}'
            : 'settings:${section.name}:$fieldId',
        title: label,
        subtitle: isTab ? null : sectionLabel,
        target: QuickSwitcherSettingsTarget.section,
        section: section,
        fieldId: fieldId,
      ),
    );
  }
  return candidates;
}
