import 'package:fluxer_app/features/members/domain/member.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/voice/domain/stage_request_member.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_request_member_provider.g.dart';

@riverpod
Future<StageRequestMember> stageRequestMember(
  Ref ref,
  String guildId,
  String userId,
) async {
  final List<Member> members = await ref
      .read(memberRepositoryProvider)
      .getCachedMembersByUserIds(guildId, <String>[userId]);
  final Member? member = members.firstOrNull;
  if (member == null) {
    return (color: null, roleName: null);
  }
  final List<MemberRole> roles =
      member.roles.where((MemberRole r) => r.id != guildId).toList()..sort(
        (MemberRole a, MemberRole b) => b.position.compareTo(a.position),
      );
  final MemberRole? colored = roles
      .where((MemberRole r) => r.color != 0)
      .firstOrNull;
  return (
    color: colored == null ? null : 0xFF000000 | colored.color,
    roleName: roles.firstOrNull?.name,
  );
}
