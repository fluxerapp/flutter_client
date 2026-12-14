import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderListenable;
import 'package:fluxer_app/core/router/route_kind.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/providers/channel/details_drawer_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_panel.dart';
import 'package:fluxer_app/features/shell/navigation/back_handler.dart';
import 'package:fluxer_app/features/shell/navigation/back_resolver.dart';
import 'package:fluxer_app/features/shell/navigation/chat_back.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/providers/drawer/reveal_side_provider.dart';
import 'package:fluxer_app/features/shell/providers/layout/manual_gesture_block_provider.dart';
import 'package:fluxer_app/features/shell/providers/layout/popup_overlay_provider.dart';
import 'package:fluxer_app/features/threads/providers/entered_from_parent_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/pip/phone_call_layout.dart';
import 'package:fluxer_app/material_ui.dart';

void invokeShellBack(BuildContext context, WidgetRef ref) {
  handleShellBack(context, ref);
}

void handleShellBack(
  BuildContext context,
  WidgetRef ref, {
  bool isSystemBack = false,
}) {
  applyShellBackAction(
    context: context,
    container: ref.container,
    action: _resolveShellBack(
      context,
      ref,
      read: ref.read,
      isSystemBack: isSystemBack,
    ),
    closeExpressionPanel: () {
      ref.read(expressionPanelProvider.notifier).close();
      ref.read(attachmentPanelProvider.notifier).close();
    },
  );
}

bool watchSystemBackLeavesApp(BuildContext context, WidgetRef ref) {
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
    return false;
  }
  final String location = ref.watch(shellLocationProvider);
  ref
    ..watch(
      voiceSessionProvider.select(
        (VoiceSessionState voice) =>
            (voice.isInVoice, voice.guildId, voice.channelId),
      ),
    )
    ..watch(threadEnteredFromParentProvider);
  final String? channelId = extractChannelId(location);
  if (channelId != null) {
    ref.watch(
      channelByIdProvider(
        channelId,
      ).select((AsyncValue<Channel?> channel) => channel.value?.isThread),
    );
  }
  return _resolveShellBack(context, ref, read: ref.watch, isSystemBack: true) ==
      ShellBackAction.exitApp;
}

ShellBackAction _resolveShellBack(
  BuildContext context,
  WidgetRef ref, {
  required T Function<T>(ProviderListenable<T> provider) read,
  required bool isSystemBack,
}) {
  final ShellChatBackContext chatBack = shellChatBackContext(context, ref);
  return resolveShellBackAction(
    hasPopupOverlay: read(shellHasPopupOverlayProvider),
    hasManualGestureBlock: read(shellManualGestureBlockProvider),
    hasExpressionPanelOpen: isComposerPanelOpen(
      expressionPanelOpen: read(expressionPanelProvider),
      attachmentPanelOpen: read(attachmentPanelProvider),
    ),
    hasChannelDetailsDrawerOpen: read(channelDetailsDrawerIsOpenProvider),
    revealSide: read(currentRevealSideProvider),
    shellLocation: read(shellLocationProvider),
    minimizePhoneVoiceCall: shouldMinimizePhoneVoiceCall(context, ref),
    isSystemBack: isSystemBack,
    pinnedSidebar: isPinnedSidebarLayout(context),
    chatShowsConcurrentChannelList: chatBack.showsConcurrentChannelList,
    isThreadChat: chatBack.isThread,
  );
}
