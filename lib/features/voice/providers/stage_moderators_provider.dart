import 'package:fluxer_app/core/permissions/channel_permission_resolver.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/chat/data/composer_autocomplete_members.dart';
import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/voice/utils/stage/permissions.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_moderators_provider.g.dart';

@riverpod
Future<Map<String, bool>> stageModerators(
  Ref ref,
  String guildId,
  String channelId,
  String userIdsKey,
) async {
  if (userIdsKey.isEmpty) {
    return const <String, bool>{};
  }
  final ViewChannelFilterContext? context = await loadViewChannelFilterContext(
    database: ref.read(fluxerDatabaseProvider),
    channelId: channelId,
    guildId: guildId,
  );
  if (context == null) {
    return const <String, bool>{};
  }
  final List<Member> members = await ref
      .read(memberRepositoryProvider)
      .getCachedMembersByUserIds(guildId, userIdsKey.split(','));
  return <String, bool>{
    for (final Member member in members)
      member.id: resolveStagePermissions(
        evaluateChannelEffectivePermissionBits(
          guildOwnerId: context.guildOwnerId,
          guildId: guildId,
          currentUserId: member.id,
          everyonePermissions: context.everyonePermissions,
          memberRoles: member.roles,
          memberRecordPresent: true,
          overwriteJsonLayersRootToLeaf: context.overwriteJsonLayersRootToLeaf,
        ),
      ).canModerate,
  };
}
