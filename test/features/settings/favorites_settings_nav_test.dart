import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/deep_links/user_settings_deep_link.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_nav.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';

import '../../helpers/test_l10n.dart';

List<UserSettingsSection?> _sections() => <UserSettingsSection?>[
  for (final UserSettingsDesktopNavEntry entry in buildUserSettingsDesktopNav(
    showBilling: false,
    showGiveFeedback: false,
    showHelp: false,
    showJoinFluxerLabs: false,
    isTouchPrimary: false,
  ))
    entry.section,
];

void main() {
  test('the Favorites tab follows Messages and media', () {
    final List<UserSettingsSection?> sections = _sections();
    final int chat = sections.indexOf(UserSettingsSection.chat);
    expect(sections[chat + 1], UserSettingsSection.favorites);
    expect(
      indexForUserSettingsSection(
        UserSettingsSection.favorites,
        showBilling: false,
        showGiveFeedback: false,
        showHelp: false,
        showJoinFluxerLabs: false,
        isTouchPrimary: false,
      ),
      isNotNull,
    );
  });

  test('settings search finds favorites sections', () {
    final List<UserSettingsSearchHit> hits = searchVisibleUserSettings(
      l10n: testL10n,
      query: testL10n.favoriteItemsKeywordExport,
      showBilling: false,
      isTouchPrimary: false,
    );
    expect(
      hits.any(
        (UserSettingsSearchHit hit) =>
            hit.section == UserSettingsSection.favorites &&
            hit.fieldId == 'favorites-transfer',
      ),
      isTrue,
    );
  });

  test('deep links open the favorites tab and its sections', () {
    final UserSettingsDeepLinkTarget? target = parseUserSettingsDeepLink(
      Uri.parse(buildUserSettingsDeepLink('favorites', 'favorites-library')),
    );
    expect(target?.section, UserSettingsSection.favorites);
    expect(target?.fieldId, 'favorites-library');
  });
}
