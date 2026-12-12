import 'package:fluxer_app/features/chat/domain/reply_mention_lock.dart';
import 'package:fluxer_app/features/chat/utils/composer/mention_reply_preference_utils.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

class ReplyMentionHint {
  const ReplyMentionHint({
    required this.tooltipLines,
    required this.semanticHint,
    required this.lock,
    required this.rule,
  });

  factory ReplyMentionHint.resolve({
    required FluxerLocalizations l10n,
    required MentionReplyRule rule,
    required bool shouldMention,
    required String authorNickname,
  }) {
    final bool nextClickConflicts = rule.conflictsWith(
      mentioning: !shouldMention,
    );
    final String? preferenceText = switch ((rule.defaultMention, rule.strict)) {
      (null, _) => null,
      (true, true) => l10n.chatReplyMentionWantsMentionTooltip(authorNickname),
      (false, true) => l10n.chatReplyMentionWantsNoMentionTooltip(
        authorNickname,
      ),
      (true, false) => l10n.chatReplyMentionLikesMentionTooltip(authorNickname),
      (false, false) => l10n.chatReplyMentionLikesNoMentionTooltip(
        authorNickname,
      ),
    };
    final String? confirmText = !nextClickConflicts
        ? null
        : shouldMention
        ? l10n.chatReplyMentionConfirmTurnOffTooltip
        : l10n.chatReplyMentionConfirmTurnOnTooltip;
    final String actionText = shouldMention
        ? l10n.chatReplyMentionDisableTooltip
        : l10n.chatReplyMentionEnableTooltip;
    final List<String> descriptionLines = <String>[
      ?preferenceText,
      ?confirmText,
    ];
    return ReplyMentionHint(
      tooltipLines: <String>[...descriptionLines, actionText],
      semanticHint: descriptionLines.isEmpty
          ? null
          : descriptionLines.join(' '),
      lock: !rule.strict
          ? ReplyMentionLock.none
          : nextClickConflicts
          ? ReplyMentionLock.active
          : ReplyMentionLock.overridden,
      rule: rule,
    );
  }

  final List<String> tooltipLines;
  final String? semanticHint;
  final ReplyMentionLock lock;
  final MentionReplyRule rule;
}
