import 'package:fluxer_app/core/permissions/thread_permissions.dart';
import 'package:fluxer_app/features/profile/presentation/menus/items/scope.dart';
import 'package:fluxer_app/features/threads/data/threads_repository.dart';
import 'package:fluxer_app/features/threads/providers/thread_member_list_provider.dart';
import 'package:fluxer_app/features/threads/providers/thread_ui_providers.dart';
import 'package:fluxer_app/features/threads/utils/thread_actions.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/gateway.dart';

Widget? buildRemoveFromThreadItem(
  UserMenuScope scope, {
  required String threadId,
  required String guildId,
}) {
  if (scope.state.isSelf) {
    return null;
  }
  final ThreadActorContext? actor = scope.ref.read(
    threadActorContextProvider(threadId),
  );
  if (actor == null || canRemoveThreadMember(actor) != null) {
    return null;
  }
  final List<ThreadMemberEntry>? members = scope.ref.read(
    threadMemberListProvider(threadId),
  );
  final bool isMember =
      members?.any(
        (ThreadMemberEntry entry) => entry.userId == scope.state.userId,
      ) ??
      false;
  if (!isMember) {
    return null;
  }
  return FluxerMenuItem(
    label: scope.l10n.userMenuRemoveFromThread,
    icon: PhosphorIconsFill.userMinus,
    isDanger: true,
    onPressed: scope.run(
      (BuildContext host) => runThreadAction(
        host,
        scope.ref,
        (ThreadsRepository repository) => repository.removeMember(
          guildId: guildId,
          threadId: threadId,
          userId: scope.state.userId,
        ),
      ),
    ),
  );
}
