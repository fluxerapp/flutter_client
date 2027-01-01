import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/navigate_to_content.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/utils/channel_jump_link.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/utils/navigation/link_channel_navigator.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/utils/channel_jump_navigator.dart';
import 'package:fluxer_app/features/mature_content/utils/channel_gate_navigator.dart';
import 'package:fluxer_app/features/quick_switcher/providers/recent_channel_visits_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/threads/data/threads_repository.dart';
import 'package:fluxer_app/features/voice/domain/channel_join_sheet_result.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/channel_chat_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/channel_join_bottom_sheet.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

Future<void> navigateToChannelContent({
  required BuildContext context,
  required WidgetRef ref,
  required String channelId,
  String? guildId,
  Channel? channel,
  String? messageId,
}) async {
  final bool isDm = guildId == null || guildId.isEmpty;
  if (isDm) {
    await navigateToDmChannelContent(
      context: context,
      ref: ref,
      channelId: channelId,
      messageId: messageId,
    );
    return;
  }

  Channel? resolvedChannel =
      channel ?? await loadGuildChannelById(ref, channelId);
  resolvedChannel ??= await ref
      .read(threadsRepositoryProvider)
      .loadCachedThread(guildId: guildId, threadId: channelId);
  if (!context.mounted) {
    return;
  }
  if (resolvedChannel != null) {
    final String chatPath = _guildChannelRoutePath(
      guildId: guildId,
      channelId: resolvedChannel.id,
      messageId: messageId,
    );
    await openGuildChannelContent(
      context: context,
      ref: ref,
      guildId: guildId,
      channel: resolvedChannel,
      chatPath: chatPath,
      targetMessageId: messageId,
    );
    return;
  }

  await navigateToChannelJumpLinkFromContext(
    context: context,
    link: ChannelJumpLink(scope: guildId, channelId: channelId),
  );
}

Future<void> navigateToDmChannelContent({
  required BuildContext context,
  required WidgetRef ref,
  required String channelId,
  String? messageId,
}) async {
  final bool canProceed = await promptForChannelGateIfNeeded(
    context: context,
    container: ref.container,
    channelId: channelId,
  );
  if (!context.mounted || !canProceed) {
    return;
  }
  final String path = messageId == null || messageId.isEmpty
      ? RoutePaths.dmChannel(channelId)
      : RoutePaths.dmChannelMessage(channelId, messageId);
  ref
      .read(recentChannelVisitsProvider.notifier)
      .recordVisit(channelId: channelId);
  ref
      .read(chatPanesProvider.notifier)
      .switchMainAhead(channelId, targetMessageId: messageId);
  navigateToContent(context, path);
}

void navigateToDmFriendsContent(BuildContext context) {
  navigateToContent(context, RoutePaths.meFriends);
}

Future<void> navigateToGuildChannelContent({
  required BuildContext context,
  required WidgetRef ref,
  required String guildId,
  required Channel channel,
  String? messageId,
  int? effectivePermissionBits,
}) async {
  final String chatPath = _guildChannelRoutePath(
    guildId: guildId,
    channelId: channel.id,
    messageId: messageId,
  );
  await openGuildChannelContent(
    context: context,
    ref: ref,
    guildId: guildId,
    channel: channel,
    chatPath: chatPath,
    effectivePermissionBits: effectivePermissionBits,
    targetMessageId: messageId,
  );
}

bool shouldPresentVoiceChannelJoinSheet({
  required bool isVoiceChannel,
  required bool isTouchPrimary,
}) {
  return isVoiceChannel && isTouchPrimary;
}

String _guildChannelRoutePath({
  required String guildId,
  required String channelId,
  String? messageId,
}) {
  if (messageId == null || messageId.isEmpty) {
    return RoutePaths.guildChannel(guildId, channelId);
  }
  return RoutePaths.guildChannelMessage(guildId, channelId, messageId);
}

Future<void> openGuildChannelContent({
  required BuildContext context,
  required WidgetRef ref,
  required String guildId,
  required Channel channel,
  required String chatPath,
  int? effectivePermissionBits,
  String? targetMessageId,
}) async {
  if (channel.type == ChannelType.guildLink) {
    await tryOpenLinkChannel(
      context: context,
      container: ref.container,
      channel: channel,
    );
    return;
  }
  if (!context.mounted) {
    return;
  }

  final bool isVoiceChannel = channel.type.isVoiceLike;
  final bool isInCurrentVoiceChannel =
      isVoiceChannel &&
      _isInVoiceChannel(ref, guildId: guildId, channelId: channel.id);

  void recordAndNavigate() => _openGuildChannelRoute(
    context: context,
    ref: ref,
    guildId: guildId,
    channel: channel,
    chatPath: chatPath,
    targetMessageId: targetMessageId,
  );

  Future<void> joinAndOpen({
    bool initialSelfMute = false,
    bool initialSelfDeaf = false,
    bool asSpeaker = false,
    String? watchTileId,
  }) => _joinGuildVoiceChannelAndOpen(
    context: context,
    ref: ref,
    guildId: guildId,
    channel: channel,
    chatPath: chatPath,
    initialSelfMute: initialSelfMute,
    initialSelfDeaf: initialSelfDeaf,
    asSpeaker: asSpeaker,
    watchTileId: watchTileId,
  );

  if (shouldPresentVoiceChannelJoinSheet(
    isVoiceChannel: isVoiceChannel,
    isTouchPrimary: ref.read(inputModalityProvider),
  )) {
    if (isInCurrentVoiceChannel) {
      recordAndNavigate();
      return;
    }
    final VoiceChannelJoinSheetResult? joinResult =
        await showVoiceChannelJoinBottomSheet(
          context,
          channelName: channel.name,
          guildId: guildId,
          channelId: channel.id,
        );
    if (!context.mounted || joinResult == null) {
      return;
    }
    switch (joinResult) {
      case VoiceChannelJoinOpenChat():
        final bool canProceed = await promptForChannelGateIfNeeded(
          context: context,
          container: ref.container,
          channelId: channel.id,
          guildId: guildId,
          channelType: channel.type,
          channel: channel,
        );
        if (!context.mounted || !canProceed) {
          return;
        }
        ref
            .read(recentChannelVisitsProvider.notifier)
            .recordVisit(channelId: channel.id, guildId: guildId);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            unawaited(
              showVoiceChannelChatSheet(
                context,
                channelId: channel.id,
                channelName: channel.name,
              ),
            );
          }
        });
      case VoiceChannelJoinConnectResult(
        :final initialSelfMute,
        :final initialSelfDeaf,
        :final asSpeaker,
        :final watchTileId,
      ):
        await joinAndOpen(
          initialSelfMute: initialSelfMute,
          initialSelfDeaf: initialSelfDeaf,
          asSpeaker: asSpeaker,
          watchTileId: watchTileId,
        );
    }
    return;
  }

  if (isVoiceChannel && !isInCurrentVoiceChannel) {
    final bool voiceChannelJoinRequiresDoubleClick = ref.read(
      advancedPreferencesProvider.select(
        (state) => state.voiceChannelJoinRequiresDoubleClick,
      ),
    );
    final VoiceJoinEligibility eligibility = await _readVoiceJoinEligibility(
      ref,
      channel.id,
    );
    if (!context.mounted) {
      return;
    }
    if (eligibility.canJoin && !voiceChannelJoinRequiresDoubleClick) {
      await joinAndOpen();
      return;
    }
  }

  recordAndNavigate();
}

Future<void> joinGuildVoiceChannelFromList({
  required BuildContext context,
  required WidgetRef ref,
  required String guildId,
  required Channel channel,
}) async {
  if (_isInVoiceChannel(ref, guildId: guildId, channelId: channel.id)) {
    return;
  }
  final VoiceJoinEligibility eligibility = await _readVoiceJoinEligibility(
    ref,
    channel.id,
  );
  if (!context.mounted || !eligibility.canJoin) {
    return;
  }
  await _joinGuildVoiceChannelAndOpen(
    context: context,
    ref: ref,
    guildId: guildId,
    channel: channel,
    chatPath: _guildChannelRoutePath(guildId: guildId, channelId: channel.id),
    skipConfirmation: true,
  );
}

bool _isInVoiceChannel(
  WidgetRef ref, {
  required String guildId,
  required String channelId,
}) {
  final VoiceSessionState session = ref.read(voiceSessionProvider);
  return session.isInVoice &&
      session.guildId == guildId &&
      session.channelId == channelId;
}

Future<VoiceJoinEligibility> _readVoiceJoinEligibility(
  WidgetRef ref,
  String channelId,
) async {
  final ProviderSubscription<Future<VoiceJoinEligibility>> subscription = ref
      .listenManual(voiceJoinEligibilityProvider(channelId).future, (_, _) {});
  try {
    return await subscription.read();
  } finally {
    subscription.close();
  }
}

Future<void> _joinGuildVoiceChannelAndOpen({
  required BuildContext context,
  required WidgetRef ref,
  required String guildId,
  required Channel channel,
  required String chatPath,
  bool initialSelfMute = false,
  bool initialSelfDeaf = false,
  bool skipConfirmation = false,
  bool asSpeaker = false,
  String? watchTileId,
}) async {
  final StageCommands? stage = asSpeaker ? StageCommands(ref) : null;
  final VoiceScreenShareWatchTile? watchTiles = watchTileId == null
      ? null
      : ref.read(voiceScreenShareWatchTileProvider.notifier);
  final VoiceJoinResult joinResult = await joinVoiceChannelWithConfirmation(
    ref: ref,
    context: context,
    guildId: guildId,
    channelId: channel.id,
    channel: channel,
    initialSelfMute: initialSelfMute,
    initialSelfDeaf: initialSelfDeaf,
    skipConfirmation: skipConfirmation,
  );
  if (stage != null && joinResult == VoiceJoinResult.succeeded) {
    unawaited(stage.speakOnStageOnceJoined(guildId, channel.id));
  }
  if (watchTileId != null && joinResult == VoiceJoinResult.succeeded) {
    watchTiles?.watch(watchTileId);
  }
  if (joinResult.shouldOpenChannel) {
    _openGuildChannelRoute(
      context: context.mounted ? context : null,
      ref: ref,
      guildId: guildId,
      channel: channel,
      chatPath: chatPath,
    );
  }
}

void _openGuildChannelRoute({
  required BuildContext? context,
  required WidgetRef ref,
  required String guildId,
  required Channel channel,
  required String chatPath,
  String? targetMessageId,
}) {
  if (!channel.type.isVoiceLike) {
    ref
        .read(recentChannelVisitsProvider.notifier)
        .recordVisit(
          channelId: channel.id,
          guildId: guildId,
          isThread: channel.isThread,
        );
  }
  switchChatAheadOfNavigation(
    ref.container,
    channel,
    targetMessageId: targetMessageId,
  );
  if (context != null && context.mounted) {
    navigateToContent(context, chatPath);
    return;
  }
  navigateToContentViaContainer(ref.container, chatPath);
}

/// Switches the chat window before navigation, for channels with a chat view.
void switchChatAheadOfNavigation(
  ProviderContainer container,
  Channel channel, {
  String? targetMessageId,
}) {
  if (!isAnnouncementConvertibleChannel(channel.type) && !channel.isThread) {
    return;
  }
  container
      .read(chatPanesProvider.notifier)
      .switchMainAhead(channel.id, targetMessageId: targetMessageId);
}

Future<Channel?> loadGuildChannelById(WidgetRef ref, String channelId) async {
  final row = await ref
      .read(fluxerDatabaseProvider)
      .channelDao
      .getChannelById(channelId);
  if (row == null) {
    return null;
  }
  return Channel.fromRow(row);
}
