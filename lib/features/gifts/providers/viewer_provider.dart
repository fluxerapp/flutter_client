import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/premium/current_user_entitlements_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/gifts/utils/claim_rules.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'viewer_provider.g.dart';

@riverpod
Map<String, String> joinedGuildNames(Ref ref) {
  final List<Guild> guilds = ref.watch(
    guildListViewModelProvider.select(
      (GuildListViewState state) => state.guilds,
    ),
  );
  return <String, String>{
    for (final Guild guild in guilds) guild.id: guild.name,
  };
}

@riverpod
GiftViewer giftViewer(Ref ref) {
  return GiftViewer(
    userId: accountUserIdOrNull(ref, watch: true),
    hasPremium: ref.watch(isEffectivelyPremiumProvider),
    guildNames: ref.watch(joinedGuildNamesProvider),
  );
}
