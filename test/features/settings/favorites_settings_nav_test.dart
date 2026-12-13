import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/deep_links/user_settings_deep_link.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/presentation/user_settings_nav.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/user_settings_search.dart';

import '../../helpers/test_l10n.dart';

List<UserSettingsSection?> _sections({
  required bool showFavorites,
}) => <UserSettingsSection?>[
  for (final UserSettingsDesktopNavEntry entry in buildUserSettingsDesktopNav(
    showBilling: false,
    showGiveFeedback: false,
    showHelp: false,
    showJoinFluxerLabs: false,
    isTouchPrimary: false,
    showFavorites: showFavorites,
  ))
    entry.section,
];

void main() {
  test('the Favorites tab follows Messages and media only when enabled', () {
    final List<UserSettingsSection?> enabled = _sections(showFavorites: true);
    final int chat = enabled.indexOf(UserSettingsSection.chat);
    expect(enabled[chat + 1], UserSettingsSection.favorites);
    expect(
      _sections(showFavorites: false),
      isNot(contains(UserSettingsSection.favorites)),
    );
    expect(
      indexForUserSettingsSection(
        UserSettingsSection.favorites,
        showBilling: false,
        showGiveFeedback: false,
        showHelp: false,
        showJoinFluxerLabs: false,
        isTouchPrimary: false,
      ),
      isNull,
    );
  });

  test('settings search finds favorites sections only when enabled', () {
    List<UserSettingsSearchHit> search(String query, {required bool on}) =>
        searchVisibleUserSettings(
          l10n: testL10n,
          query: query,
          showBilling: false,
          isTouchPrimary: false,
          showFavorites: on,
        );

    final List<UserSettingsSearchHit> hits = search(
      testL10n.favoriteItemsKeywordExport,
      on: true,
    );
    expect(
      hits.any(
        (UserSettingsSearchHit hit) =>
            hit.section == UserSettingsSection.favorites &&
            hit.fieldId == 'favorites-transfer',
      ),
      isTrue,
    );
    expect(
      search(testL10n.favoriteItemsKeywordExport, on: false).any(
        (UserSettingsSearchHit hit) =>
            hit.section == UserSettingsSection.favorites,
      ),
      isFalse,
    );
    expect(
      search(testL10n.advancedSettingSaveGifFavoritesLabel, on: true).any(
        (UserSettingsSearchHit hit) =>
            hit.label == testL10n.advancedSettingSaveGifFavoritesLabel,
      ),
      isFalse,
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
