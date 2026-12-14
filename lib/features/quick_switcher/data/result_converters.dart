import 'package:fluxer_app/features/quick_switcher/domain/candidate.dart';
import 'package:fluxer_app/features/quick_switcher/domain/result.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

QuickSwitcherResult candidateToQuickSwitcherResult(
  QuickSwitcherCandidate candidate,
  FluxerLocalizations l10n, {
  String? viewContext,
}) {
  return switch (candidate) {
    QuickSwitcherUserCandidate(
      :final title,
      :final subtitle,
      :final userId,
      :final dmChannelId,
      :final avatar,
      :final avatarColor,
    ) =>
      QuickSwitcherUserResult(
        title: title,
        subtitle: subtitle,
        userId: userId,
        dmChannelId: dmChannelId,
        avatar: avatar,
        avatarColor: avatarColor,
      ),
    QuickSwitcherGroupDmCandidate(
      :final title,
      :final subtitle,
      :final channelId,
      :final icon,
      :final groupMembers,
    ) =>
      QuickSwitcherGroupDmResult(
        title: title,
        subtitle: subtitle,
        channelId: channelId,
        icon: icon,
        groupMembers: groupMembers,
      ),
    QuickSwitcherChannelCandidate(
      :final title,
      :final subtitle,
      :final channelId,
      :final guildId,
      isVoice: true,
    ) =>
      QuickSwitcherVoiceChannelResult(
        title: title,
        subtitle: _resolveChannelSubtitle(subtitle, l10n, viewContext),
        channelId: channelId,
        guildId: guildId,
      ),
    QuickSwitcherChannelCandidate(
      :final title,
      :final subtitle,
      :final channelId,
      :final guildId,
      :final channelType,
      isVoice: false,
    ) =>
      QuickSwitcherTextChannelResult(
        title: title,
        subtitle: _resolveChannelSubtitle(subtitle, l10n, viewContext),
        channelId: channelId,
        guildId: guildId,
        channelType: channelType,
      ),
    QuickSwitcherGuildCandidate(:final title, :final subtitle, :final guild) =>
      QuickSwitcherGuildResult(title: title, subtitle: subtitle, guild: guild),
    QuickSwitcherVirtualGuildCandidate(
      :final title,
      :final subtitle,
      :final virtualGuildType,
    ) =>
      QuickSwitcherVirtualGuildResult(
        title: title,
        subtitle: subtitle,
        virtualGuildType: virtualGuildType,
      ),
    QuickSwitcherSettingsCandidate(
      :final title,
      :final subtitle,
      :final target,
      :final section,
      :final fieldId,
    ) =>
      QuickSwitcherSettingsResult(
        title: title,
        subtitle: subtitle,
        target: target,
        section: section,
        fieldId: fieldId,
      ),
  };
}

String? _resolveChannelSubtitle(
  String? subtitle,
  FluxerLocalizations l10n,
  String? viewContext,
) {
  if (viewContext == 'favorites') {
    return l10n.quickSwitcherFavoritesLabel;
  }
  return subtitle;
}
