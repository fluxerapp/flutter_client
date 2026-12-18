import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/local_day_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/poll_result.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/crosspost_community_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/message_reactions_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/item/mention_highlight.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/long_press_highlight.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_row_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/result_card.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/poll/text.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/reactions_bar.dart';
import 'package:fluxer_app/features/chat/utils/messages/system_message_text.dart';
import 'package:fluxer_app/features/chat/utils/messages/timestamp_format.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/raise_hand_actions.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/connection_actions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/providers/member_role_color.dart';
import 'package:fluxer_app/shared/utils/user_date_formatting.dart';

const Color _kSystemMessageOnlineIconColor = Color(0xFF22C55E);
const Color _kSystemMessageRemoveIconColor = Color(0xFFEF4444);
const double _kSystemMessageIconOpacity = 0.6;
const Duration _kSystemMessageLongPressDuration = Duration(milliseconds: 500);
const double _kSystemMessageLongPressMoveTolerance = 18;

class SystemMessage extends ConsumerWidget {
  final Message message;
  final String? guildId;
  final VoidCallback? onJumpToPinnedMessage;
  final VoidCallback? onViewAllPins;
  final Future<void> Function()? onLongPress;
  final ReactionToggleCallback? onReaction;
  final bool canAddReactions;
  final bool hideMentionHighlight;

  const SystemMessage({
    required this.message,
    this.guildId,
    this.onJumpToPinnedMessage,
    this.onViewAllPins,
    this.onLongPress,
    this.onReaction,
    this.canAddReactions = false,
    this.hideMentionHighlight = false,
    super.key,
  });

  static bool showsMentionHighlight(Message message) =>
      message.isMentioned && !isStageSystemMessageType(message.type);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (message.type == messageTypeCall && message.call == null) {
      return const SizedBox.shrink();
    }
    final String? resolvedGuildId = guildId;
    final String? currentUserId = ref.watch(currentUserIdProvider);
    final Color? authorRoleColor = resolvedGuildId == null
        ? null
        : ref.watch(
            memberRoleColorProvider((message.authorId, resolvedGuildId)),
          );
    final String authorName = watchMessageAuthorDisplay(
      ref: ref,
      message: message,
      guildId: resolvedGuildId,
      currentUserId: currentUserId,
    ).displayName;
    final String? mentionedUserName = message.mentionedUserIds.isEmpty
        ? null
        : watchMentionUserDisplayName(
            ref: ref,
            userId: message.mentionedUserIds.first,
            channelId: message.channelId,
          );
    final textStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textTertiaryMuted,
      fontSize: kSystemMessageBodyFontSize,
    );
    final usernameStyle = context.textStyles.bodySmall.copyWith(
      color: authorRoleColor ?? context.colors.textChat,
      fontWeight: FontWeight.bold,
      fontSize: kSystemMessageBodyFontSize,
    );
    final linkStyle = context.textStyles.label.copyWith(
      color: context.colors.textPrimary,
      fontSize: kSystemMessageBodyFontSize,
    );
    final newNameStyle = context.textStyles.label.copyWith(
      color: context.colors.textPrimary,
      fontSize: kSystemMessageBodyFontSize,
    );
    final (IconData icon, Color iconColor, bool flipIcon) = _iconAndColor(
      message: message,
      currentUserId: currentUserId,
      mutedColor: context.colors.textTertiaryMuted,
    );
    final PollResult? pollResult = message.type == messageTypePollResult
        ? PollResult.fromEmbeds(message.embeds)
        : null;
    final String pollChannelId =
        message.messageReference?.channelId ?? message.channelId;
    final List<InlineSpan> textSpans = buildSystemMessageTextSpans(
      l10n: FluxerLocalizations.of(context),
      message: message,
      authorName: authorName,
      mentionedUserName: mentionedUserName,
      textStyle: textStyle,
      usernameStyle: usernameStyle,
      newNameStyle: newNameStyle,
      linkStyle: linkStyle,
      onAuthorTap: message.authorId.isNotEmpty
          ? () => unawaited(
              FluxerUserProfileSheet.show(
                context,
                userId: message.authorId,
                guildId: resolvedGuildId,
              ),
            )
          : null,
      onMentionedUserTap: message.mentionedUserIds.isNotEmpty
          ? () => unawaited(
              FluxerUserProfileSheet.show(
                context,
                userId: message.mentionedUserIds.first,
                guildId: resolvedGuildId,
              ),
            )
          : null,
      onMessageLinkTap: onJumpToPinnedMessage,
      onAllPinsLinkTap: onViewAllPins,
      pollQuestionSpan: pollResult == null
          ? null
          : WidgetSpan(
              alignment: PlaceholderAlignment.baseline,
              baseline: TextBaseline.alphabetic,
              child: PollText(
                text: pollResult.question,
                channelId: pollChannelId,
                maxLines: 1,
                style: linkStyle,
              ),
            ),
      onJoinCallTap: _joinCallTapHandler(
        ref: ref,
        context: context,
        guildId: resolvedGuildId,
      ),
      onSourceTap: message.type == messageTypeChannelFollowAdd
          ? () => unawaited(
              CrosspostCommunitySheet.show(
                context,
                channelId: message.channelId,
                messageId: message.id,
              ),
            )
          : null,
      currentUserId: currentUserId,
    );
    final String timestampText = isStageSystemMessageType(message.type)
        ? formatUserTime(
            message.timestamp.toLocal(),
            Localizations.localeOf(context).toString(),
            use12Hour: ref.watch(use12HourTimeFormatProvider),
          )
        : formatMessageTimestamp(
            message.timestamp.toLocal(),
            FluxerLocalizations.of(context),
            Localizations.localeOf(context).toString(),
            use12Hour: ref.watch(use12HourTimeFormatProvider),
            now: ref.watch(localDayProvider),
          );
    final TextStyle timestampStyle = context.textStyles.timestamp.copyWith(
      color: context.colors.textTertiaryMuted,
      fontSize: kSystemMessageTimestampFontSize,
    );
    final List<InlineSpan> spansWithTimestamp = <InlineSpan>[
      ...textSpans,
      TextSpan(
        text: '$kSystemMessageTimestampLeading$timestampText',
        style: timestampStyle,
      ),
    ];
    final bool renderReactions = ref.watch(
      userSettingsViewModelProvider.select((s) => s.renderReactions),
    );
    final bool showReactions = renderReactions && message.reactions.isNotEmpty;
    final bool messageDisplayCompact = ref.watch(
      userSettingsViewModelProvider.select((s) => s.messageDisplayCompact),
    );
    final bool use12Hour = ref.watch(use12HourTimeFormatProvider);
    final String locale = Localizations.localeOf(context).toString();
    Widget content;
    if (messageDisplayCompact) {
      final String compactTime = formatUserTime(
        message.timestamp.toLocal(),
        locale,
        use12Hour: use12Hour,
      );
      final TextStyle compactTimestampStyle = compactTimestampTextStyle(
        base: context.textStyles.timestamp,
        color: context.colors.textPrimaryMuted,
      );
      final double timestampColumnWidth = measureCompactTimestampColumnWidth(
        compactTimestampStyle,
        locale,
        use12Hour: use12Hour,
      );
      content = Padding(
        padding: const EdgeInsets.fromLTRB(
          kMessageRowPaddingHorizontal,
          kMessageRowPaddingVertical,
          kMessageRowPaddingHorizontal,
          kMessageRowPaddingVertical,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: timestampColumnWidth,
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      compactTime,
                      style: compactTimestampStyle,
                      softWrap: false,
                      maxLines: 1,
                    ),
                  ),
                ),
                const SizedBox(width: kCompactTimestampGap),
                Opacity(
                  opacity: _kSystemMessageIconOpacity,
                  child: Transform(
                    alignment: Alignment.center,
                    transform: flipIcon
                        ? (Matrix4.identity()..scaleByDouble(-1, 1, 1, 1))
                        : Matrix4.identity(),
                    child: PhosphorIcon(
                      icon,
                      size: kCompactSystemIconSize,
                      color: iconColor,
                    ),
                  ),
                ),
                const SizedBox(width: kCompactTimestampGap),
                Expanded(
                  child: Text.rich(
                    TextSpan(children: textSpans),
                    overflow: TextOverflow.clip,
                  ),
                ),
              ],
            ),
            if (pollResult != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: PollResultCard(
                  result: pollResult,
                  channelId: pollChannelId,
                  onViewPoll: onJumpToPinnedMessage,
                ),
              ),
            if (message.type == messageTypeStageRaiseHand)
              Padding(
                padding: EdgeInsetsDirectional.only(
                  start:
                      timestampColumnWidth +
                      kCompactTimestampGap * 2 +
                      kCompactSystemIconSize,
                ),
                child: VoiceStageRaiseHandActions(messageId: message.id),
              ),
            if (showReactions)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: MessageReactionsBar(
                  message: message,
                  reactions: message.reactions,
                  channelId: message.channelId,
                  onReactionTap: (emoji, {emojiId, animated = false}) =>
                      onReaction?.call(
                        emoji,
                        emojiId: emojiId,
                        animated: animated,
                      ),
                  onReactionLongPress: (reaction) {
                    unawaited(
                      showMessageReactionsSheet(
                        context,
                        message: message,
                        initialReaction: reaction,
                      ),
                    );
                  },
                  showAddReaction: canAddReactions && onReaction != null,
                  isMobile: isMobileLayout(context),
                ),
              ),
          ],
        ),
      );
    } else {
      content = Padding(
        padding: const EdgeInsets.fromLTRB(
          kMessageRowPaddingHorizontal,
          kMessageRowPaddingVertical,
          kMessageRowPaddingHorizontal,
          kMessageRowPaddingVertical,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: kMessageAvatarSize,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: kMessageAvatarTopPadding,
                    ),
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Opacity(
                        opacity: _kSystemMessageIconOpacity,
                        child: Transform(
                          alignment: Alignment.center,
                          transform: flipIcon
                              ? (Matrix4.identity()..scaleByDouble(-1, 1, 1, 1))
                              : Matrix4.identity(),
                          child: PhosphorIcon(
                            icon,
                            size: kSystemMessageIconSize,
                            color: iconColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: kMessageAvatarTextGap),
                Expanded(
                  child: Text.rich(
                    TextSpan(children: spansWithTimestamp),
                    overflow: TextOverflow.clip,
                  ),
                ),
              ],
            ),
            if (pollResult != null)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: kMessageAvatarColumnWidth,
                  top: 4,
                ),
                child: PollResultCard(
                  result: pollResult,
                  channelId: pollChannelId,
                  onViewPoll: onJumpToPinnedMessage,
                ),
              ),
            if (message.type == messageTypeStageRaiseHand)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: kMessageAvatarColumnWidth,
                ),
                child: VoiceStageRaiseHandActions(messageId: message.id),
              ),
            if (showReactions)
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: kMessageAvatarColumnWidth,
                  top: 4,
                ),
                child: MessageReactionsBar(
                  message: message,
                  reactions: message.reactions,
                  channelId: message.channelId,
                  onReactionTap: (emoji, {emojiId, animated = false}) =>
                      onReaction?.call(
                        emoji,
                        emojiId: emojiId,
                        animated: animated,
                      ),
                  onReactionLongPress: (reaction) {
                    unawaited(
                      showMessageReactionsSheet(
                        context,
                        message: message,
                        initialReaction: reaction,
                      ),
                    );
                  },
                  showAddReaction: canAddReactions && onReaction != null,
                  isMobile: isMobileLayout(context),
                ),
              ),
          ],
        ),
      );
    }
    if (!hideMentionHighlight && showsMentionHighlight(message)) {
      content = MessageMentionHighlight(child: content);
    }
    if (onLongPress != null) {
      content = _PointerLongPressDetector(
        onLongPress: onLongPress!,
        child: content,
      );
    }
    return content;
  }

  VoidCallback? _joinCallTapHandler({
    required WidgetRef ref,
    required BuildContext context,
    required String? guildId,
  }) {
    final MessageCall? call = message.call;
    if (call == null || call.isEnded) {
      return null;
    }
    final voice = ref.watch(voiceSessionProvider);
    final bool isConnectedToChannel =
        voice.isInVoice && voice.channelId == message.channelId;
    if (isConnectedToChannel) {
      return null;
    }
    return () {
      unawaited(
        joinVoiceChannelWithConfirmation(
          ref: ref,
          guildId: guildId,
          channelId: message.channelId,
          context: context,
        ),
      );
    };
  }

  (IconData, Color, bool) _iconAndColor({
    required Message message,
    required String? currentUserId,
    required Color mutedColor,
  }) {
    switch (message.type) {
      case messageTypeUserJoin:
      case messageTypeChannelFollowAdd:
        return (
          PhosphorIconsBold.arrowRight,
          _kSystemMessageOnlineIconColor,
          false,
        );
      case messageTypeChannelPinnedMessage:
        return (PhosphorIconsFill.pushPin, mutedColor, false);
      case messageTypeThreadCreated:
        return (PhosphorIconsBold.chatsCircle, mutedColor, false);
      case messageTypeStageStart:
        return (PhosphorIconsFill.broadcast, mutedColor, false);
      case messageTypeStageEnd:
        return (PhosphorIconsFill.stopCircle, mutedColor, false);
      case messageTypeStageSpeaker:
        return (PhosphorIconsFill.microphone, mutedColor, false);
      case messageTypeStageRaiseHand:
        return (PhosphorIconsFill.handPalm, mutedColor, false);
      case messageTypeStageTopic:
        return (PhosphorIconsFill.pencilSimple, mutedColor, false);
      case messageTypeRecipientAdd:
        return (
          PhosphorIconsBold.userPlus,
          _kSystemMessageOnlineIconColor,
          false,
        );
      case messageTypeRecipientRemove:
        return (
          PhosphorIconsBold.userMinus,
          _kSystemMessageRemoveIconColor,
          false,
        );
      case messageTypeCall:
        final MessageCall? call = message.call;
        if (call == null) {
          return (PhosphorIconsFill.phone, mutedColor, false);
        }
        if (!call.isEnded) {
          return (
            PhosphorIconsFill.phone,
            _kSystemMessageOnlineIconColor,
            false,
          );
        }
        final bool includesCurrentUser =
            currentUserId != null && call.participants.contains(currentUserId);
        final bool authorIsCurrentUser =
            currentUserId != null && message.authorId == currentUserId;
        final bool isMissedCall =
            call.isEnded && !includesCurrentUser && !authorIsCurrentUser;
        if (isMissedCall) {
          return (PhosphorIconsFill.phone, mutedColor, true);
        }
        return (PhosphorIconsFill.phone, _kSystemMessageOnlineIconColor, false);
      case messageTypePollResult:
        return (PhosphorIconsFill.chartBarHorizontal, mutedColor, false);
      case messageTypeChannelNameChange:
        return (PhosphorIconsFill.pencilSimple, mutedColor, false);
      case messageTypeChannelIconChange:
        return (PhosphorIconsBold.imageSquare, mutedColor, false);
      default:
        return (PhosphorIconsFill.info, mutedColor, false);
    }
  }
}

class _PointerLongPressDetector extends StatefulWidget {
  const _PointerLongPressDetector({
    required this.onLongPress,
    required this.child,
  });

  final Future<void> Function() onLongPress;
  final Widget child;

  @override
  State<_PointerLongPressDetector> createState() =>
      _PointerLongPressDetectorState();
}

class _PointerLongPressDetectorState extends State<_PointerLongPressDetector> {
  Timer? _holdTimer;
  Offset? _pointerDownPosition;
  bool _absorbPointers = false;
  final ValueNotifier<bool> _pressHighlight = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _holdTimer?.cancel();
    _pressHighlight.dispose();
    super.dispose();
  }

  void _cancelHold() {
    _holdTimer?.cancel();
    _holdTimer = null;
    _pointerDownPosition = null;
  }

  void _handlePointerDown(PointerDownEvent event) {
    _cancelHold();
    _pointerDownPosition = event.position;
    _holdTimer = Timer(_kSystemMessageLongPressDuration, () {
      _holdTimer = null;
      unawaited(_fireLongPress());
      setState(() => _absorbPointers = true);
      Future<void>.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          setState(() => _absorbPointers = false);
        }
      });
    });
  }

  Future<void> _fireLongPress() async {
    _pressHighlight.value = true;
    try {
      await widget.onLongPress();
    } finally {
      if (mounted) {
        _pressHighlight.value = false;
      }
    }
  }

  void _handlePointerMove(PointerMoveEvent event) {
    final Offset? origin = _pointerDownPosition;
    if (origin == null) {
      return;
    }
    if ((event.position - origin).distance >
        _kSystemMessageLongPressMoveTolerance) {
      _cancelHold();
    }
  }

  void _fireFromSemantics() {
    unawaited(_fireLongPress());
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
        CustomSemanticsAction(
          label: FluxerLocalizations.of(context).a11yMoreOptions,
        ): _fireFromSemantics,
      },
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: _handlePointerDown,
        onPointerMove: _handlePointerMove,
        onPointerUp: (_) => _cancelHold(),
        onPointerCancel: (_) => _cancelHold(),
        child: Stack(
          children: [
            AbsorbPointer(absorbing: _absorbPointers, child: widget.child),
            Positioned.fill(
              child: ValueListenableBuilder<bool>(
                valueListenable: _pressHighlight,
                builder: (context, active, _) {
                  return MessageLongPressHighlight(active: active);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
