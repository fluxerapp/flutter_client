import 'dart:async';

import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/features/members/providers/guild_member_role_repository_provider.dart';
import 'package:fluxer_app/features/members/providers/member_providers.dart';
import 'package:fluxer_app/features/settings/domain/guild/roles/role_hierarchy.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'own_role_edits_provider.g.dart';

@riverpod
class OwnRoleEdits extends _$OwnRoleEdits {
  final Set<String> _inFlight = <String>{};
  final Map<String, bool> _queued = <String, bool>{};
  Set<String> _confirmed = const <String>{};

  @override
  Map<String, bool> build(String guildId) {
    ref.listen(currentUserMemberIdentityProvider(guildId), (
      AsyncValue<CurrentUserMemberIdentity?>? _,
      AsyncValue<CurrentUserMemberIdentity?> next,
    ) {
      _confirmed = parseCurrentUserRoleIds(next.value?.roleIdsJson);
      _prune();
    });
    _confirmed = parseCurrentUserRoleIds(
      ref.read(currentUserMemberIdentityProvider(guildId)).value?.roleIdsJson,
    );
    return const <String, bool>{};
  }

  void submit(
    String roleId, {
    required bool hasRole,
    required void Function(Object error) onError,
  }) {
    state = <String, bool>{...state, roleId: hasRole};
    if (_inFlight.contains(roleId)) {
      _queued[roleId] = hasRole;
      return;
    }
    unawaited(_send(roleId, hasRole, onError));
  }

  Future<void> _send(
    String roleId,
    bool hasRole,
    void Function(Object error) onError,
  ) async {
    _inFlight.add(roleId);
    try {
      await ref
          .read(guildMemberRoleRepositoryProvider)
          .setOwnRole(guildId: guildId, roleId: roleId, hasRole: hasRole);
    } on Object catch (error, stackTrace) {
      talker.error('[OwnRoleEdits] set role failed: $error', error, stackTrace);
      if (!ref.mounted) {
        return;
      }
      _queued.remove(roleId);
      _inFlight.remove(roleId);
      state = <String, bool>{...state}..remove(roleId);
      onError(error);
      return;
    }
    if (!ref.mounted) {
      return;
    }
    _inFlight.remove(roleId);
    final bool? queued = _queued.remove(roleId);
    if (queued != null && queued != hasRole) {
      unawaited(_send(roleId, queued, onError));
      return;
    }
    _prune();
  }

  void _prune() {
    final Map<String, bool> next = <String, bool>{
      for (final MapEntry<String, bool> entry in state.entries)
        if (_inFlight.contains(entry.key) ||
            _confirmed.contains(entry.key) != entry.value)
          entry.key: entry.value,
    };
    if (next.length != state.length) {
      state = next;
    }
  }
}
