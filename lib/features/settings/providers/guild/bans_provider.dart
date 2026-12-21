import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/domain/guild/ban_entry.dart';
import 'package:fluxer_app/features/settings/domain/guild/bans_state.dart';
import 'package:fluxer_app/features/settings/providers/guild/known_guild_bans_provider.dart';
import 'package:fluxer_app/features/settings/providers/guild/settings_repository_provider.dart';
import 'package:fluxer_app/features/settings/utils/guild/bans_utils.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'bans_provider.g.dart';

const Duration _kSearchDebounce = Duration(milliseconds: 300);
const Duration _kLiveRefreshDebounce = Duration(milliseconds: 500);

@riverpod
class GuildBans extends _$GuildBans {
  Timer? _searchDebounce;
  Timer? _liveRefreshDebounce;
  int _loadGeneration = 0;

  @override
  Future<GuildBansState> build(String guildId) {
    ref.onDispose(() {
      _searchDebounce?.cancel();
      _liveRefreshDebounce?.cancel();
    });
    ref.listen(
      knownGuildBansProvider.select(
        (Map<String, Set<String>> bans) => bans[guildId] ?? const <String>{},
      ),
      (Set<String>? previous, Set<String> next) {
        final Set<String> previousIds = previous ?? const <String>{};
        if (previousIds.length == next.length &&
            previousIds.containsAll(next)) {
          return;
        }
        _liveRefreshDebounce?.cancel();
        _liveRefreshDebounce = Timer(
          _kLiveRefreshDebounce,
          () => unawaited(refreshQuietly()),
        );
      },
    );
    return _loadState();
  }

  void setSearchQuery(String query) {
    final GuildBansState? current = state.value;
    if (current == null) {
      return;
    }
    state = AsyncData<GuildBansState>(current.copyWith(searchQuery: query));
    _searchDebounce?.cancel();
    _searchDebounce = Timer(_kSearchDebounce, () {
      final GuildBansState? latest = state.value;
      if (latest == null) {
        return;
      }
      final List<int> indices = GuildBansUtils.filterBanIndices(
        latest.bans,
        query,
      );
      state = AsyncData<GuildBansState>(
        latest.copyWith(debouncedSearchQuery: query, filteredIndices: indices),
      );
    });
  }

  Future<void> refreshQuietly() async {
    final int generation = ++_loadGeneration;
    try {
      final GuildBansState loaded = await _loadState();
      if (!ref.mounted || generation != _loadGeneration) {
        return;
      }
      final GuildBansState? current = state.value;
      if (current == null) {
        state = AsyncData<GuildBansState>(loaded);
        return;
      }
      final List<int> indices = GuildBansUtils.filterBanIndices(
        loaded.bans,
        current.debouncedSearchQuery,
      );
      state = AsyncData<GuildBansState>(
        loaded.copyWith(
          searchQuery: current.searchQuery,
          debouncedSearchQuery: current.debouncedSearchQuery,
          filteredIndices: indices,
        ),
      );
    } on Object {
      // Keep the last successful list if a live refresh fails
    }
  }

  Future<void> unban(String userId) async {
    final GuildBansState? current = state.value;
    if (current == null || current.isUnbanningUserId != null) {
      return;
    }
    state = AsyncData<GuildBansState>(
      current.copyWith(isUnbanningUserId: userId),
    );
    try {
      await ref
          .read(guildSettingsRepositoryProvider)
          .unbanMember(guildId: guildId, userId: userId);
      final List<GuildBanEntry> updatedBans = current.bans
          .where((GuildBanEntry entry) => entry.userId != userId)
          .toList();
      final List<int> indices = GuildBansUtils.filterBanIndices(
        updatedBans,
        current.debouncedSearchQuery,
      );
      if (!ref.mounted) {
        return;
      }
      state = AsyncData<GuildBansState>(
        current.copyWith(
          bans: updatedBans,
          filteredIndices: indices,
          hasSuccessfulEmptyLoad: updatedBans.isEmpty,
          clearIsUnbanningUserId: true,
        ),
      );
    } on Object {
      if (ref.mounted) {
        state = AsyncData<GuildBansState>(
          current.copyWith(clearIsUnbanningUserId: true),
        );
      }
      rethrow;
    }
  }

  Future<GuildBansState> _loadState() async {
    final List<GuildBanResponse> response = await ref
        .read(guildSettingsRepositoryProvider)
        .listBans(guildId);
    final List<GuildBanEntry> bans = GuildBansUtils.sortBanEntries(
      response.map(GuildBanEntry.fromResponse).toList(),
    );
    return GuildBansState(
      bans: bans,
      filteredIndices: GuildBansUtils.filterBanIndices(bans, ''),
      searchQuery: '',
      debouncedSearchQuery: '',
      hasSuccessfulEmptyLoad: bans.isEmpty,
    );
  }
}
