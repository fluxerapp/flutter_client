import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/channels/providers/channel_unread_or_last_known_provider.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/chat_back_button.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_back_button_unread_provider.dart';
import 'package:fluxer_app/features/ui/background/starfield_dark_theme.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_menu_placement.dart';
import 'package:fluxer_app/features/voice/domain/stage_panel_kind.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/desktop_hud/stage_hud_item.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/counts.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/options_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/voice_chat_unread_badge.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_panel_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageHeader extends ConsumerWidget {
  const VoiceStageHeader({
    required this.channel,
    required this.mobile,
    this.onBack,
    this.onOpenChat,
    this.hudPinned = true,
    super.key,
  });

  final Channel channel;
  final bool mobile;
  final VoidCallback? onBack;
  final VoidCallback? onOpenChat;
  final bool hudPinned;

  static const double _kHeight = 56;
  static const double _kMobileHeight = 64;
  static const double _kCountsMinWidth = 576;
  static const double _kTopicMinWidth = 384;
  static const double _kIconSize = 24;
  static const double _kTitleSize = 16;
  static const double _kTopicSize = 14;
  static const double _kLineHeight = 20;
  static const double _kTitleMaxFraction = 0.5;
  static const double _kDividerWidth = 1;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return StarfieldDarkTheme(
      child: Builder(builder: (BuildContext context) => _build(context, ref)),
    );
  }

  Widget _build(BuildContext context, WidgetRef ref) {
    final StageInstance? instance = ref.watch(
      stageInstanceProvider(channel.id),
    );
    final bool live = instance != null;
    final bool canManage = ref.watch(
      stagePermissionsProvider(channel.id).select((p) => p.canManageSpeakers),
    );
    final double topInset = mobile ? MediaQuery.paddingOf(context).top : 0;
    final double buttonSize = VoiceStageHeaderButton.sizeFor(mobile: mobile);
    final VoidCallback? onBack = this.onBack;
    final String? topic = !mobile && instance != null && instance.topic != ''
        ? instance.topic
        : null;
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
        border: mobile
            ? null
            : Border(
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
              SizedBox(width: context.layout.s3),
            ],
            Expanded(
              child: _lead(
                context,
                live: live,
                topic: constraints.maxWidth > _kTopicMinWidth ? topic : null,
                counts: constraints.maxWidth > _kCountsMinWidth,
              ),
            ),
            SizedBox(width: mobile ? context.layout.s4 : context.layout.s3),
            VoiceDesktopStageHudItem(
              pinned: hudPinned,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: context.layout.s2,
                children: <Widget>[
                  if (canManage && live)
                    VoiceStageRequestsButton(channel: channel, mobile: mobile)
                  else if (canManage)
                    SizedBox.square(dimension: buttonSize),
                  if (!mobile)
                    _chatButton(
                      context,
                      ref,
                      onPressed: () => ref
                          .read(stagePanelsProvider.notifier)
                          .toggle(channel.id, StagePanelKind.chat),
                    )
                  else if (onOpenChat case final VoidCallback open)
                    _chatButton(context, ref, onPressed: open),
                  VoiceStageMenuButton(
                    channel: channel,
                    placement: StageMenuPlacement.header,
                    mobile: mobile,
                    onOpenChat: mobile ? onOpenChat : null,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _lead(
    BuildContext context, {
    required bool live,
    required String? topic,
    required bool counts,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String title = channel.name;
    final double gap = context.layout.s2;
    final TextStyle titleStyle = context.textStyles.bodyMedium.copyWith(
      color: context.colors.textPrimary,
      fontSize: _kTitleSize,
      fontWeight: FontWeight.w600,
      height: _kLineHeight / _kTitleSize,
    );
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double titleMax = constraints.maxWidth * _kTitleMaxFraction;
        final TextPainter painter = TextPainter(
          text: TextSpan(text: title, style: titleStyle),
          maxLines: 1,
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
        )..layout();
        final double titleWidth = min(titleMax, painter.width);
        painter.dispose();
        final double dividerWidth = _kDividerWidth + context.layout.s1 * 2;
        final double countsMax = max(
          0,
          constraints.maxWidth -
              _kIconSize -
              titleWidth -
              dividerWidth -
              context.layout.s1 -
              gap * 4,
        );
        return Row(
          spacing: gap,
          children: <Widget>[
            ChannelIcon(
              type: channel.type,
              channel: channel,
              size: _kIconSize,
              color: live
                  ? context.colors.statusOnline
                  : context.colors.textPrimaryMuted,
            ),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: titleMax),
              child: Semantics(
                header: true,
                label: live ? l10n.stageA11yTitleLive(title) : title,
                excludeSemantics: true,
                child: Text(
                  title,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: titleStyle,
                ),
              ),
            ),
            if (topic != null) ...<Widget>[
              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.layout.s1),
                child: SizedBox(
                  width: _kDividerWidth,
                  height: _kLineHeight,
                  child: ColoredBox(
                    color: context.colors.backgroundModifierAccent,
                  ),
                ),
              ),
              Flexible(
                child: FluxerTooltip(
                  message: topic,
                  position: FluxerTooltipPosition.below,
                  child: Text(
                    topic,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.bodyMedium.copyWith(
                      color: context.colors.textSecondary,
                      fontSize: _kTopicSize,
                      fontWeight: FontWeight.w500,
                      height: _kLineHeight / _kTopicSize,
                    ),
                  ),
                ),
              ),
              if (counts)
                Padding(
                  padding: EdgeInsetsDirectional.only(start: context.layout.s1),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: countsMax),
                    child: VoiceStageHeaderCounts(
                      guildId: channel.guildId,
                      channelId: channel.id,
                    ),
                  ),
                ),
            ],
          ],
        );
      },
    );
  }

  Widget _chatButton(
    BuildContext context,
    WidgetRef ref, {
    required VoidCallback onPressed,
  }) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool chatOpen =
        !mobile &&
        ref.watch(stageOpenPanelProvider(channel.id)) == StagePanelKind.chat;
    return Stack(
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
          onPressed: onPressed,
        ),
        if (!chatOpen)
          IgnorePointer(child: VoiceChatUnreadBadge(channelId: channel.id)),
      ],
    );
  }
}
