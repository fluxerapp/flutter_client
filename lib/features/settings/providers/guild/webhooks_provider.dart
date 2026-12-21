import 'dart:async';

import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/features/settings/providers/guild/webhook_live_refresh_provider.dart';
import 'package:fluxer_app/features/settings/utils/guild/webhook_updates.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'webhooks_provider.g.dart';

@riverpod
class GuildWebhooks extends _$GuildWebhooks {
  @override
  Future<List<WebhookResponse>> build(String guildId) {
    ref.listen(webhookLiveRefreshProvider, (previous, next) {
      if (next.guildId == guildId &&
          (previous == null || next.generation != previous.generation)) {
        unawaited(refreshQuietly());
      }
    });
    return _loadWebhooks();
  }

  Future<void> refreshQuietly() async {
    try {
      final List<WebhookResponse> loaded = await _loadWebhooks();
      if (!ref.mounted) {
        return;
      }
      state = AsyncData<List<WebhookResponse>>(loaded);
    } on Object {
      // Keep the last successful list if a live refresh fails
    }
  }

  Future<void> reload() async {
    if (!ref.mounted) {
      return;
    }
    state = const AsyncLoading<List<WebhookResponse>>();
    final List<WebhookResponse> loaded = await _loadWebhooks();
    if (ref.mounted) {
      state = AsyncData<List<WebhookResponse>>(loaded);
    }
  }

  Future<void> deleteWebhook(String webhookId) async {
    await ref
        .read(fluxerClientProvider)
        .webhooks
        .deleteWebhook(webhookId: webhookId);
    await reload();
  }

  Future<void> applyPendingUpdates({
    required List<WebhookResponse> originals,
    required GuildWebhookUpdates updates,
  }) async {
    for (final WebhookPendingUpdate move in updates.channelMoves(originals)) {
      await updateWebhook(webhookId: move.id, channelId: move.channelId);
    }
    for (final WebhookPendingUpdate update in updates.basicUpdates(originals)) {
      await updateWebhook(
        webhookId: update.id,
        name: update.name,
        avatar: update.clearAvatar ? '' : update.avatar,
      );
    }
    updates.reset();
    await reload();
  }

  Future<WebhookResponse> updateWebhook({
    required String webhookId,
    String? name,
    String? avatar,
    String? channelId,
  }) async {
    final WebhookResponse response = await ref
        .read(fluxerClientProvider)
        .webhooks
        .updateWebhook(
          webhookId: webhookId,
          body: WebhookUpdateRequest(
            name: name,
            channelId: channelId,
            avatar: avatar == null
                ? const JsonNullable.undefined()
                : JsonNullable.of(avatar.isEmpty ? null : avatar),
          ),
        );
    final List<WebhookResponse>? current = ref.mounted ? state.value : null;
    if (current != null) {
      state = AsyncData<List<WebhookResponse>>(
        current
            .map(
              (WebhookResponse webhook) =>
                  webhook.id == webhookId ? response : webhook,
            )
            .toList(),
      );
    }
    return response;
  }

  Future<List<WebhookResponse>> _loadWebhooks() {
    return ref
        .read(fluxerClientProvider)
        .webhooks
        .listGuildWebhooks(guildId: guildId);
  }
}
