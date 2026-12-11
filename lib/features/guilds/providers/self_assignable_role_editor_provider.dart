import 'package:flutter/foundation.dart' show immutable, listEquals;
import 'package:fluxer_app/features/guilds/data/self_assignable_role_repository.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_section.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'self_assignable_role_editor_provider.g.dart';

@immutable
class SelfAssignableRoleDraftSection {
  const SelfAssignableRoleDraftSection({
    required this.key,
    required this.id,
    this.content = '',
    this.roles = const <SelfAssignableRole>[],
    this.maxRoles,
    this.requiredRoleIds = const <String>[],
  });

  final String key;
  final String? id;
  final String content;
  final List<SelfAssignableRole> roles;
  final int? maxRoles;
  final List<String> requiredRoleIds;

  List<String> get roleIds => <String>[
    for (final SelfAssignableRole role in roles) role.id,
  ];

  SelfAssignableRoleDraftSection copyWith({
    String? content,
    List<SelfAssignableRole>? roles,
    int? Function()? maxRoles,
    List<String>? requiredRoleIds,
  }) {
    return SelfAssignableRoleDraftSection(
      key: key,
      id: id,
      content: content ?? this.content,
      roles: roles ?? this.roles,
      maxRoles: maxRoles == null ? this.maxRoles : maxRoles(),
      requiredRoleIds: requiredRoleIds ?? this.requiredRoleIds,
    );
  }

  SelfAssignableRoleSectionInput toInput() {
    return SelfAssignableRoleSectionInput(
      id: id,
      content: content.trim(),
      roles: <SelfAssignableRole>[
        for (final SelfAssignableRole role in roles)
          SelfAssignableRole(id: role.id, description: role.description.trim()),
      ],
      maxRoles: maxRoles,
      requiredRoleIds: requiredRoleIds,
    );
  }

  bool samePayloadAs(SelfAssignableRoleDraftSection other) {
    return id == other.id &&
        content.trim() == other.content.trim() &&
        maxRoles == other.maxRoles &&
        listEquals(requiredRoleIds, other.requiredRoleIds) &&
        listEquals(toInput().roles, other.toInput().roles);
  }
}

bool sameSelfAssignableDraftPayload(
  List<SelfAssignableRoleDraftSection> a,
  List<SelfAssignableRoleDraftSection> b,
) {
  if (a.length != b.length) {
    return false;
  }
  for (int i = 0; i < a.length; i++) {
    if (!a[i].samePayloadAs(b[i])) {
      return false;
    }
  }
  return true;
}

@immutable
class SelfAssignableRoleDraft {
  const SelfAssignableRoleDraft({
    required this.initial,
    required this.sections,
    required this.nextKey,
  });

  final List<SelfAssignableRoleDraftSection> initial;
  final List<SelfAssignableRoleDraftSection> sections;
  final int nextKey;
}

@immutable
class SelfAssignableRoleEditorStore {
  const SelfAssignableRoleEditorStore({
    this.drafts = const <String, SelfAssignableRoleDraft>{},
    this.openRequests = const <String>{},
  });

  final Map<String, SelfAssignableRoleDraft> drafts;
  final Set<String> openRequests;
}

@Riverpod(keepAlive: true)
class SelfAssignableRoleEditor extends _$SelfAssignableRoleEditor {
  @override
  SelfAssignableRoleEditorStore build() =>
      const SelfAssignableRoleEditorStore();

  void keepDraft(String guildId, SelfAssignableRoleDraft draft) {
    state = SelfAssignableRoleEditorStore(
      drafts: <String, SelfAssignableRoleDraft>{
        ...state.drafts,
        guildId: draft,
      },
      openRequests: state.openRequests,
    );
  }

  void discardDraft(String guildId) {
    if (!state.drafts.containsKey(guildId)) {
      return;
    }
    state = SelfAssignableRoleEditorStore(
      drafts: <String, SelfAssignableRoleDraft>{...state.drafts}
        ..remove(guildId),
      openRequests: state.openRequests,
    );
  }

  void requestOpen(String guildId) {
    state = SelfAssignableRoleEditorStore(
      drafts: state.drafts,
      openRequests: <String>{...state.openRequests, guildId},
    );
  }

  bool takeOpenRequest(String guildId) {
    if (!state.openRequests.contains(guildId)) {
      return false;
    }
    state = SelfAssignableRoleEditorStore(
      drafts: state.drafts,
      openRequests: <String>{...state.openRequests}..remove(guildId),
    );
    return true;
  }
}
