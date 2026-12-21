import 'dart:async';

import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/channels/data/channel_repository.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/guilds/providers/permissions_provider.dart';
import 'package:fluxer_app/features/settings/data/guild_settings_converters.dart';
import 'package:fluxer_app/features/settings/data/guild_settings_repository.dart';
import 'package:fluxer_app/features/settings/domain/guild/settings_details.dart';
import 'package:fluxer_app/features/settings/providers/guild/settings_repository_provider.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';
import 'package:fluxer_dart/export.dart' hide ChannelType;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'settings_tab_providers.g.dart';

Future<AsyncValue<void>> _runGuildSettingsActionWithKeepAlive(
  Ref ref,
  Future<AsyncValue<void>> Function() operation,
) async {
  final keepAlive = ref.keepAlive();
  try {
    final AsyncValue<void> result = await operation();
    final Object? error = result.error;
    if (error != null) {
      unawaited(showApiErrorFromRoot(ApiErrorAction.generic, error));
    }
    return result;
  } finally {
    keepAlive.close();
  }
}

Future<void> _refreshGuildCacheAfterUpdate(Ref ref, String guildId) async {
  await ref.read(guildRepositoryProvider).getServer(guildId);
  if (!ref.mounted) {
    return;
  }
  ref
    ..invalidate(guildByIdProvider(guildId))
    ..invalidate(guildSettingsOverviewProvider(guildId));
  await ref.read(guildSettingsOverviewProvider(guildId).future);
}

@riverpod
Future<List<Channel>> guildSettingsChannels(Ref ref, String guildId) async {
  final ChannelRepository repository = ref.read(channelRepositoryProvider);
  final List<ChannelCategory> categories = await repository.getChannels(
    guildId,
  );
  final List<Channel> channels = <Channel>[];
  for (final ChannelCategory category in categories) {
    if (!category.isUncategorized) {
      channels.add(
        Channel(
          id: category.id,
          guildId: guildId,
          name: category.name,
          type: ChannelType.guildCategory,
        ),
      );
    }
    channels.addAll(category.channels);
  }
  return channels;
}

@riverpod
Future<GuildSettingsDetails> guildSettingsOverview(
  Ref ref,
  String guildId,
) async {
  final GuildSettingsRepository repository = ref.read(
    guildSettingsRepositoryProvider,
  );
  final Guild guild = await ref
      .read(guildRepositoryProvider)
      .getServer(guildId);
  final GuildResponse response = await repository.getGuildDetails(guildId);
  return guildSettingsDetailsFromSdk(response, guild);
}

@riverpod
class GuildSettingsOverviewActions extends _$GuildSettingsOverviewActions {
  @override
  // Action notifier base type for Riverpod mutations.
  // ignore: avoid_futureor_void
  FutureOr<void> build(String guildId) {}

  Future<void> updateGuild(GuildUpdateRequest body) async {
    state = const AsyncLoading<void>();
    final AsyncValue<void> result = await _runGuildSettingsActionWithKeepAlive(
      ref,
      () => AsyncValue.guard(() async {
        await ref
            .read(guildSettingsRepositoryProvider)
            .updateGuild(guildId: guildId, body: body);
        await _refreshGuildCacheAfterUpdate(ref, guildId);
      }),
    );
    if (ref.mounted) {
      state = result;
    }
  }
}

@riverpod
Future<GuildSettingsDetails> guildSettingsModeration(
  Ref ref,
  String guildId,
) async {
  return await ref.watch(guildSettingsOverviewProvider(guildId).future);
}

@riverpod
class GuildSettingsModerationActions extends _$GuildSettingsModerationActions {
  @override
  // Action notifier base type for Riverpod mutations.
  // ignore: avoid_futureor_void
  FutureOr<void> build(String guildId) {}

  Future<void> updateModeration(GuildUpdateRequest body) async {
    state = const AsyncLoading<void>();
    final AsyncValue<void> result = await _runGuildSettingsActionWithKeepAlive(
      ref,
      () => AsyncValue.guard(() async {
        await ref
            .read(guildSettingsRepositoryProvider)
            .updateGuild(guildId: guildId, body: body);
        await _refreshGuildCacheAfterUpdate(ref, guildId);
        if (ref.mounted) {
          ref.invalidate(guildSettingsModerationProvider(guildId));
        }
      }),
    );
    if (ref.mounted) {
      state = result;
    }
  }
}

@riverpod
int guildSettingsPermissions(Ref ref, String guildId) {
  return ref.watch(
        guildPermissionsProvider(watchAccountUserId(ref)),
      )[guildId] ??
      0;
}
