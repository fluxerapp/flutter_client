import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/features/settings/domain/guild/invite_entry.dart';
import 'package:fluxer_app/features/settings/domain/guild/invites_state.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'invites_provider.g.dart';

@riverpod
class ChannelInvites extends _$ChannelInvites {
  @override
  Future<GuildInvitesState> build(String channelId) {
    return _loadState();
  }

  Future<void> reload() async {
    state = const AsyncLoading<GuildInvitesState>();
    final GuildInvitesState loaded = await _loadState();
    if (ref.mounted) {
      state = AsyncData<GuildInvitesState>(loaded);
    }
  }

  Future<void> revokeInvite(String code) async {
    final GuildInvitesState? current = state.value;
    if (current == null || current.revokingCode != null) {
      return;
    }
    state = AsyncData<GuildInvitesState>(current.copyWith(revokingCode: code));
    try {
      await ref
          .read(fluxerClientProvider)
          .invites
          .deleteInvite(inviteCode: code);
      final List<GuildInviteEntry> updatedInvites = current.invites
          .where((GuildInviteEntry entry) => entry.code != code)
          .toList();
      if (!ref.mounted) {
        return;
      }
      state = AsyncData<GuildInvitesState>(
        current.copyWith(invites: updatedInvites, clearRevokingCode: true),
      );
    } on Object {
      if (ref.mounted) {
        state = AsyncData<GuildInvitesState>(
          current.copyWith(clearRevokingCode: true),
        );
      }
      rethrow;
    }
  }

  Future<GuildInvitesState> _loadState() async {
    try {
      final List<InviteMetadataResponseSchema> response = await ref
          .read(fluxerClientProvider)
          .invites
          .listChannelInvites(channelId: channelId);
      final List<GuildInviteEntry> invites = response
          .map(GuildInviteEntry.fromResponse)
          .toList();
      return GuildInvitesState(
        loadStatus: GuildInvitesLoadStatus.success,
        invites: invites,
      );
    } on Object {
      return const GuildInvitesState(
        loadStatus: GuildInvitesLoadStatus.error,
        invites: <GuildInviteEntry>[],
      );
    }
  }
}
