import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/channels/providers/channel_unread_or_last_known_provider.dart';
import 'package:fluxer_app/features/channels/utils/channel_invite_capability.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/chat_back_button.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_back_button_unread_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_panel_kind.dart';
import 'package:fluxer_app/features/voice/domain/stage_window_actions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/counts.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/options_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_chat_unread_badge.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_panel_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/stage/invite.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageHeader extends ConsumerWidget {
  const VoiceStageHeader({
    required this.channel,
    required this.mobile,
    this.onBack,
    this.onOpenChat,
    this.windowActions,
    super.key,
  });

  final Channel channel;
  final bool mobile;
  final VoidCallback? onBack;
  final VoidCallback? onOpenChat;
  final StageWindowActions? windowActions;

  static const double _kHeight = 56;
  static const double _kMobileHeight = 64;
  static const double _kCountsMinWidth = 576;
  static const double _kIconSize = 24;
  static const double _kTitleSize = 16;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StageInstance? instance = ref.watch(
      stageInstanceProvider(channel.id),
    );
    final bool live = instance != null;
    final bool canManage = ref.watch(
      stagePermissionsProvider(channel.id).select((p) => p.canManageSpeakers),
    );
    final bool joined = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.isInVoice && s.channelId == channel.id,
      ),
    );
    final bool chatOpen =
        ref.watch(stageOpenPanelProvider(channel.id)) == StagePanelKind.chat;
    final ChannelInviteCapability inviteCapability = watchStageInviteCapability(
      ref,
      channel,
    );
    final bool showTopic = live && !joined;
    final String title = showTopic ? instance.topic : channel.name;
    final double topInset = mobile ? MediaQuery.paddingOf(context).top : 0;
    final double buttonSize = VoiceStageHeaderButton.sizeFor(mobile: mobile);
    final VoidCallback? onBack = this.onBack;
    return Container(
      constraints: BoxConstraints(
        minHeight: (mobile ? _kMobileHeight : _kHeight) + topInset,
      ),
      padding: EdgeInsets.fromLTRB(
        context.layout.s4,
        topInset,
        context.layout.s4,
        0,
      ),
      decoration: BoxDecoration(
        color: context.colors.backgroundPrimary,
        border: Border(
          bottom: BorderSide(color: context.colors.userAreaDividerColor),
        ),
      ),
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) => Row(
          children: <Widget>[
            if (mobile && onBack != null) ...<Widget>[
              ChatBackButton(
                unreadCount: ref.watch(
                  chatBackButtonUnreadCountProvider(channel.id),
                ),
                badgeCutoutColor: context.colors.backgroundPrimary,
                onPressed: onBack,
              ),
              SizedBox(width: context.layout.s2),
            ],
            Expanded(
              child: Row(
                spacing: context.layout.s2,
                children: <Widget>[
                  ChannelIcon(
                    type: channel.type,
                    channel: channel,
                    size: _kIconSize,
                    color: live
                        ? context.colors.statusOnline
                        : context.colors.textPrimaryMuted,
                  ),
                  Flexible(
                    child: FluxerTooltip(
                      message: title,
                      excludeFromSemantics: true,
                      position: FluxerTooltipPosition.below,
                      child: Semantics(
                        header: true,
                        label: live ? l10n.stageA11yTitleLive(title) : title,
                        excludeSemantics: true,
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyles.bodyMedium.copyWith(
                            color: context.colors.textPrimary,
                            fontSize: _kTitleSize,
                            fontWeight: FontWeight.w600,
                            height: 20 / _kTitleSize,
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (!mobile &&
                      showTopic &&
                      constraints.maxWidth > _kCountsMinWidth)
                    VoiceStageHeaderCounts(
                      guildId: channel.guildId,
                      channelId: channel.id,
                    ),
                ],
              ),
            ),
            SizedBox(width: mobile ? context.layout.s4 : context.layout.s3),
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: context.layout.s2,
              children: <Widget>[
                if (canManage && live)
                  VoiceStageRequestsButton(channel: channel, mobile: mobile)
                else if (canManage)
                  SizedBox.square(dimension: buttonSize),
                if (!mobile || onOpenChat != null)
                  Stack(
                    clipBehavior: Clip.none,
                    children: <Widget>[
                      VoiceStageHeaderButton(
                        icon: PhosphorIconsFill.chatCircle,
                        label: l10n.stageChat,
                        semanticLabel: chatOpen
                            ? l10n.stageChat
                            : voiceChatAccessibilityLabel(
                                l10n: l10n,
                                unread: ref.watch(
                                  channelUnreadOrLastKnownProvider(channel.id),
                                ),
                              ),
                        mobile: mobile,
                        selected: chatOpen,
                        expanded: mobile ? null : chatOpen,
                        onPressed: mobile
                            ? onOpenChat
                            : () => ref
                                  .read(stagePanelsProvider.notifier)
                                  .toggle(channel.id, StagePanelKind.chat),
                      ),
                      if (!chatOpen)
                        IgnorePointer(
                          child: VoiceChatUnreadBadge(channelId: channel.id),
                        ),
                    ],
                  ),
                VoiceStageHeaderButton(
                  icon: PhosphorIconsBold.dotsThree,
                  label: l10n.stageMoreOptions,
                  mobile: mobile,
                  onPressed: null,
                  onPressedAt: (Offset position) => unawaited(
                    showVoiceStageOptionsMenu(
                      context,
                      ref,
                      channel: channel,
                      position: position,
                      inviteCapability: inviteCapability,
                      windowActions: windowActions,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
