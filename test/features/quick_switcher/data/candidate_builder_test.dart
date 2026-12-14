import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/candidate_sets.dart';
import 'package:fluxer_app/features/quick_switcher/domain/settings_target.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';

import '../../../helpers/test_l10n.dart';
import '../quick_switcher_fixtures.dart';

void main() {
  group('buildQuickSwitcherCandidateSets', () {
    test('includes home and guild candidates', () {
      final QuickSwitcherCandidateSets sets = testCandidateSets(
        guilds: const <Guild>[Guild(id: 'g1', name: 'Test Guild')],
      );

      expect(sets.virtualGuilds, hasLength(1));
      expect(sets.virtualGuilds.first.id, 'home');
      expect(sets.guilds.single.title, 'Test Guild');
      expect(sets.settings.where((c) => c.section != null), isEmpty);
    });

    for (final bool favoritesEnabled in <bool>[false, true]) {
      test(
        'names the favorites shortcut for favorites on: $favoritesEnabled',
        () {
          final QuickSwitcherCandidateSets sets = testCandidateSets(
            hasFavorites: true,
            favoritesEnabled: favoritesEnabled,
          );

          final QuickSwitcherVirtualGuildCandidate favorites = sets
              .virtualGuilds
              .singleWhere(
                (QuickSwitcherVirtualGuildCandidate candidate) =>
                    candidate.id == 'favorites',
              );
          expect(
            favorites.title,
            favoritesEnabled
                ? testL10n.favoritesChannelsTitle
                : testL10n.quickSwitcherFavoritesLabel,
          );
        },
      );
    }

    test('builds a tab for every visible settings section', () {
      final Set<UserSettingsSection> visible = <UserSettingsSection>{
        UserSettingsSection.profile,
        UserSettingsSection.chat,
        UserSettingsSection.notifications,
      };
      final QuickSwitcherCandidateSets sets = testCandidateSets(
        settingsSections: visible,
      );

      final Set<UserSettingsSection?> tabs = <UserSettingsSection?>{
        for (final QuickSwitcherSettingsCandidate candidate in sets.settings)
          if (candidate.target == QuickSwitcherSettingsTarget.section &&
              candidate.fieldId == null)
            candidate.section,
      };
      expect(tabs, visible);
      expect(
        sets.settings.where(
          (QuickSwitcherSettingsCandidate candidate) =>
              candidate.section == UserSettingsSection.advanced,
        ),
        isEmpty,
      );
    });
  });
}
