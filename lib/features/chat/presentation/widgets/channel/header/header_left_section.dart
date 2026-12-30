import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/permissions/channel_permission_cache_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/dm_header_avatar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/title_menu.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/topic_dialog.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_markdown.dart';
import 'package:fluxer_app/features/chat/utils/channel_details_handheld.dart';
import 'package:fluxer_app/features/chat/utils/channel_header_utils.dart';
import 'package:fluxer_app/features/chat/utils/messages/accessibility_summary.dart';
import 'package:fluxer_app/features/dm/domain/channel_types.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/presentation/edit_group_dm_flow.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/e2ee_display.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';

class ChannelHeaderLeftSection extends ConsumerStatefulWidget {
  const ChannelHeaderLeftSection({
    required this.channelId,
    required this.channel,
    required this.dm,
    required this.isPersonalNotes,
    required this.highContrast,
    this.callInfo,
    super.key,
  });

  final String channelId;
  final Channel? channel;
  final DmConversation? dm;
  final bool isPersonalNotes;
  final bool highContrast;
  final Widget? callInfo;

  static const double _kCallInfoMaxWidth = 416;

  @override
  ConsumerState<ChannelHeaderLeftSection> createState() =>
      _ChannelHeaderLeftSectionState();
}

class _ChannelHeaderLeftSectionState
    extends ConsumerState<ChannelHeaderLeftSection> {
  bool _hoveringTitle = false;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool touchPrimary = isTouchPrimaryInput(ref);
    final bool showGroupPencil =
        widget.dm != null &&
        widget.dm!.isGroup &&
        (touchPrimary || _hoveringTitle);
    final String title = resolveChannelHeaderTitle(
      ref,
      channelId: widget.channelId,
      l10n: l10n,
      channel: widget.channel,
      dm: widget.dm,
      isPersonalNotes: widget.isPersonalNotes,
    );
    final String? topic = widget.channel?.topic?.trim();
    final bool hasTopic = topic != null && topic.isNotEmpty;
    final Color primaryColor = widget.highContrast
        ? Colors.white
        : context.colors.textPrimary;
    final Color mutedColor = widget.highContrast
        ? Colors.white.withValues(alpha: 0.8)
        : context.colors.textTertiary;

    final bool wideLayout = isWideLayout(context);
    final bool titleTappable =
        !wideLayout ||
        (widget.dm != null &&
            (widget.dm!.isGroup ||
                (!widget.dm!.isGroup && !widget.dm!.isPersonalNotes)));

    final bool hasTitleMenu =
        usesDesktopPointerUi(context) &&
        !widget.isPersonalNotes &&
        (widget.channel != null || widget.dm != null);
    final String? titleHint = !titleTappable
        ? null
        : !wideLayout
        ? l10n.channelHeaderOpenDetails
        : widget.dm != null && widget.dm!.isGroup
        ? l10n.dmEditGroup
        : l10n.dmViewProfile;

    final Widget titleContent = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
      child: Row(
        mainAxisSize: usesDesktopPointerUi(context)
            ? MainAxisSize.min
            : MainAxisSize.max,
        children: [
          ExcludeSemantics(child: _buildLeadingIcon(context)),
          const SizedBox(width: 8),
          Flexible(
            child: Semantics(
              container: true,
              header: true,
              button: titleTappable ? true : null,
              hint: titleHint,
              onTap: titleTappable ? () => _handleTitleTap(context) : null,
              customSemanticsActions: hasTitleMenu
                  ? <CustomSemanticsAction, VoidCallback>{
                      CustomSemanticsAction(label: l10n.a11yMoreOptions): () =>
                          _openTitleMenuAtCenter(context),
                    }
                  : null,
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      title,
                      style: context.textStyles.channelName.copyWith(
                        color: primaryColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (showGroupPencil) ...[
                    const SizedBox(width: 4),
                    PhosphorIcon(
                      PhosphorIconsFill.pencilSimple,
                      size: 16,
                      color: mutedColor,
                    ),
                  ],
                  if (widget.dm != null &&
                      isBotOrSystemDmRecipient(widget.dm!)) ...[
                    const SizedBox(width: 6),
                    FluxerUserTag(isSystem: widget.dm!.isSystem),
                  ],
                ],
              ),
            ),
          ),
          if (hasTopic) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: ExcludeSemantics(
                child: Text(
                  '•',
                  style: context.textStyles.bodySmall.copyWith(
                    color: mutedColor,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
            Flexible(
              flex: 2,
              child: Semantics(
                container: true,
                button: true,
                label: l10n.channelSettingsTopic,
                value: plainTextFromMessageContent(topic, l10n).trim(),
                excludeSemantics: true,
                onTap: () => _showTopic(context, title: title, topic: topic),
                child: FluxerGestureDetector(
                  behavior: HitTestBehavior.opaque,
                  excludeFromSemantics: true,
                  onTap: () => _showTopic(context, title: title, topic: topic),
                  child: IgnorePointer(
                    child: MessageMarkdown(
                      data: topic,
                      channelId: widget.channel!.id,
                      guildId: widget.channel!.guildId,
                      markdownContext:
                          FluxerMarkdownContext.restrictedInlineReply,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      baseStyle: context.textStyles.bodySmall.copyWith(
                        color: mutedColor,
                        fontSize: 13,
                        height: 18 / 13,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );

    final Widget titleRegion = MouseRegion(
      onEnter: (_) => setState(() => _hoveringTitle = true),
      onExit: (_) => setState(() => _hoveringTitle = false),
      cursor: titleTappable ? SystemMouseCursors.click : MouseCursor.defer,
      child: FluxerGestureDetector(
        excludeFromSemantics: true,
        onSecondaryTapUp: hasTitleMenu
            ? (TapUpDetails details) =>
                  _openTitleMenu(context, details.globalPosition)
            : null,
        child: titleTappable
            ? InkWell(
                excludeFromSemantics: true,
                onTap: () => _handleTitleTap(context),
                borderRadius: BorderRadius.circular(6),
                child: titleContent,
              )
            : titleContent,
      ),
    );
    if (!usesDesktopPointerUi(context)) {
      return titleRegion;
    }
    final Widget? callInfo = widget.callInfo;
    if (callInfo != null) {
      return LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) => Row(
          spacing: 8,
          children: <Widget>[
            Flexible(child: titleRegion),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: math.min(
                  constraints.maxWidth / 2,
                  ChannelHeaderLeftSection._kCallInfoMaxWidth,
                ),
              ),
              child: callInfo,
            ),
          ],
        ),
      );
    }
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: titleRegion,
    );
  }

  void _showTopic(
    BuildContext context, {
    required String title,
    required String topic,
  }) {
    unawaited(
      showChannelTopicDialog(
        context,
        channelName: title,
        topic: topic,
        channelId: widget.channel!.id,
      ),
    );
  }

  void _openTitleMenu(BuildContext context, Offset position) {
    unawaited(
      showChannelHeaderTitleMenu(
        context,
        ref,
        position: position,
        channel: widget.channel,
        dm: widget.dm,
      ),
    );
  }

  void _openTitleMenuAtCenter(BuildContext context) {
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return;
    }
    _openTitleMenu(context, box.localToGlobal(box.size.center(Offset.zero)));
  }

  void _handleTitleTap(BuildContext context) {
    if (!isWideLayout(context)) {
      unawaited(
        openHandheldChannelDetailsAndJump(
          context,
          ref: ref,
          container: ref.container,
          channel: widget.channel,
          dm: widget.dm,
        ),
      );
      return;
    }
    final DmConversation? dm = widget.dm;
    if (dm != null && dm.isGroup) {
      unawaited(EditGroupDmFlow.show(context, dm: dm));
      return;
    }
    if (dm != null && !dm.isGroup && !dm.isPersonalNotes) {
      unawaited(FluxerUserProfileSheet.show(context, userId: dm.recipientId));
      return;
    }
  }

  Widget _buildLeadingIcon(BuildContext context) {
    if (widget.isPersonalNotes) {
      return SizedBox(
        width: 32,
        height: 32,
        child: Center(
          child: PhosphorIcon(
            PhosphorIconsFill.notePencil,
            size: 20,
            color: widget.highContrast
                ? Colors.white
                : context.colors.interactiveNormal,
          ),
        ),
      );
    }
    final Channel? channel = widget.channel;
    if (channel != null) {
      final int? effectivePermissionBits = ref.watch(
        channelPermissionCacheProvider(
          watchAccountUserId(ref),
        ).select((m) => m[channel.id]),
      );
      final VoiceSessionState voice = ref.watch(voiceSessionProvider);
      final Map<String, VoiceState> voiceStates = ref.watch(
        voiceStatesMapProvider(readAccountUserId(ref)),
      );
      final bool isVoiceChannel = channel.type.isVoiceLike;
      final Guild? guild = ref
          .watch(guildListViewModelProvider)
          .guilds
          .where((Guild g) => g.id == channel.guildId)
          .firstOrNull;
      final bool e2eeEncrypted =
          isVoiceChannel &&
          isVoiceChannelE2eeEncryptedForIcon(
            voiceStates: voiceStates,
            guildId: channel.guildId,
            channelId: channel.id,
            connectedVoiceGuildId: voice.guildId,
            connectedVoiceChannelId: voice.channelId,
            guildHasVoiceE2ee: guild?.hasVoiceE2ee ?? false,
          );
      return ChannelIcon(
        type: channel.type,
        channel: channel,
        effectivePermissionBits: effectivePermissionBits,
        e2eeEncrypted: e2eeEncrypted,
      );
    }
    final DmConversation? dm = widget.dm;
    if (dm != null) {
      return DmHeaderAvatar(dm: dm);
    }
    return PhosphorIcon(
      PhosphorIconsFill.chatCircle,
      size: 20,
      color: context.colors.interactiveNormal,
    );
  }
}
