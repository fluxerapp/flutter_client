import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/guilds/utils/invites/invitable_channel.dart';
import 'package:fluxer_app/features/guilds/utils/invites/invite_people_actions.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';

class CommunityInviteCandidate {
  const CommunityInviteCandidate({
    required this.guildId,
    required this.guildName,
    required this.match,
  });

  final String guildId;
  final String guildName;
  final InvitableChannelMatch match;
}

Future<List<CommunityInviteCandidate>> resolveCommunityInviteCandidates(
  WidgetRef ref,
  String userId,
) async {
  final FluxerDatabase db = ref.read(fluxerDatabaseProvider);
  final List<Guild> guilds = ref.read(guildListViewModelProvider).guilds;
  final List<CommunityInviteCandidate?> resolved = await Future.wait(
    guilds.map((Guild guild) async {
      if (await db.memberDao.getMemberByUserId(userId, guild.id) != null) {
        return null;
      }
      final InvitableChannelMatch? match = await resolveGuildInvitableChannel(
        ref: ref,
        guildId: guild.id,
        preferSelectedChannel: false,
      );
      return match == null
          ? null
          : CommunityInviteCandidate(
              guildId: guild.id,
              guildName: guild.name,
              match: match,
            );
    }),
  );
  return resolved.nonNulls.toList()..sort(
    (CommunityInviteCandidate a, CommunityInviteCandidate b) =>
        a.guildName.toLowerCase().compareTo(b.guildName.toLowerCase()),
  );
}

Future<void> sendCommunityInvite(
  WidgetRef ref,
  FluxerLocalizations l10n, {
  required CommunityInviteCandidate candidate,
  String? channelId,
  String? recipientId,
}) async {
  final Toast toasts = ref.read(toastProvider.notifier);
  try {
    final String url = await communityInviteUrlFor(
      ref: ref,
      match: candidate.match,
    );
    await sendInviteLinkMessage(
      ref: ref,
      channelId: channelId,
      recipientId: recipientId,
      url: url,
    );
    toasts.show(
      FluxerToast(
        message: l10n.dmInviteSentFor(candidate.guildName),
        variant: FluxerToastVariant.success,
      ),
    );
  } on Object catch (error, stackTrace) {
    talker.error('[Invite] community invite failed', error, stackTrace);
    toasts.show(
      FluxerToast(
        message: l10n.dmInviteSendFailed,
        variant: FluxerToastVariant.danger,
      ),
    );
  }
}
