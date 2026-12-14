import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/suggestion_mode.dart';

typedef SearchChannelSuggestionPlan = ({
  SearchDmSuggestionMode dmMode,
  SearchGuildSuggestionMode guildMode,
});

SearchChannelSuggestionPlan searchChannelSuggestionPlan(
  MessageSearchScopeFilter scope, {
  required String? currentGuildId,
}) => switch (scope) {
  MessageSearchScopeFilter.current =>
    currentGuildId != null
        ? (
            dmMode: SearchDmSuggestionMode.none,
            guildMode: SearchGuildSuggestionMode.currentGuild,
          )
        : (
            dmMode: SearchDmSuggestionMode.current,
            guildMode: SearchGuildSuggestionMode.none,
          ),
  MessageSearchScopeFilter.allDms => (
    dmMode: SearchDmSuggestionMode.all,
    guildMode: SearchGuildSuggestionMode.none,
  ),
  MessageSearchScopeFilter.openDms => (
    dmMode: SearchDmSuggestionMode.open,
    guildMode: SearchGuildSuggestionMode.none,
  ),
  MessageSearchScopeFilter.all => (
    dmMode: SearchDmSuggestionMode.all,
    guildMode: SearchGuildSuggestionMode.allGuilds,
  ),
  MessageSearchScopeFilter.openDmsAndAllGuilds => (
    dmMode: SearchDmSuggestionMode.open,
    guildMode: SearchGuildSuggestionMode.allGuilds,
  ),
  MessageSearchScopeFilter.allGuilds => (
    dmMode: SearchDmSuggestionMode.none,
    guildMode: SearchGuildSuggestionMode.allGuilds,
  ),
};

SearchGuildSuggestionMode searchUserSuggestionMode(
  MessageSearchScopeFilter scope, {
  required String? currentGuildId,
}) => switch (scope) {
  MessageSearchScopeFilter.current =>
    currentGuildId == null
        ? SearchGuildSuggestionMode.none
        : SearchGuildSuggestionMode.currentGuild,
  MessageSearchScopeFilter.allGuilds ||
  MessageSearchScopeFilter.all ||
  MessageSearchScopeFilter.openDmsAndAllGuilds =>
    SearchGuildSuggestionMode.allGuilds,
  MessageSearchScopeFilter.allDms ||
  MessageSearchScopeFilter.openDms => SearchGuildSuggestionMode.none,
};
