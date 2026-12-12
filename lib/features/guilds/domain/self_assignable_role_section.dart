import 'dart:convert';

import 'package:flutter/foundation.dart' show immutable, listEquals;
import 'package:fluxer_dart/export.dart';

@immutable
class SelfAssignableRole {
  const SelfAssignableRole({required this.id, this.description = ''});

  final String id;
  final String description;

  factory SelfAssignableRole.fromJson(Map<String, Object?> json) {
    return SelfAssignableRole(
      id: json['id'] as String? ?? '',
      description: json['description'] as String? ?? '',
    );
  }

  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    'description': description,
  };

  SelfAssignableRole copyWith({String? description}) =>
      SelfAssignableRole(id: id, description: description ?? this.description);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SelfAssignableRole &&
          other.id == id &&
          other.description == description;

  @override
  int get hashCode => Object.hash(id, description);
}

@immutable
class SelfAssignableRoleSection {
  const SelfAssignableRoleSection({
    required this.id,
    this.content = '',
    this.roles = const <SelfAssignableRole>[],
    this.maxRoles,
    this.requiredRoleIds = const <String>[],
  });

  final String id;
  final String content;
  final List<SelfAssignableRole> roles;
  final int? maxRoles;
  final List<String> requiredRoleIds;

  factory SelfAssignableRoleSection.fromSdk(
    GuildSelfAssignableRoleSectionResponse sdk,
  ) {
    return SelfAssignableRoleSection(
      id: sdk.id,
      content: sdk.content,
      roles: <SelfAssignableRole>[
        for (final GuildSelfAssignableRoleResponse role in sdk.roles)
          SelfAssignableRole(id: role.id, description: role.description),
      ],
      maxRoles: sdk.maxRoles,
      requiredRoleIds: List<String>.unmodifiable(sdk.requiredRoleIds),
    );
  }

  factory SelfAssignableRoleSection.fromJson(Map<String, Object?> json) {
    final Object? roles = json['roles'];
    final Object? required = json['required_role_ids'];
    return SelfAssignableRoleSection(
      id: json['id'] as String? ?? '',
      content: json['content'] as String? ?? '',
      roles: roles is List
          ? <SelfAssignableRole>[
              for (final Object? role in roles)
                if (role is Map<String, Object?>)
                  SelfAssignableRole.fromJson(role),
            ]
          : const <SelfAssignableRole>[],
      maxRoles: (json['max_roles'] as num?)?.toInt(),
      requiredRoleIds: required is List
          ? required.whereType<String>().toList(growable: false)
          : const <String>[],
    );
  }

  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    'content': content,
    'roles': <Map<String, Object?>>[
      for (final SelfAssignableRole role in roles) role.toJson(),
    ],
    'max_roles': maxRoles,
    'required_role_ids': requiredRoleIds,
  };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SelfAssignableRoleSection &&
          other.id == id &&
          other.content == content &&
          listEquals(other.roles, roles) &&
          other.maxRoles == maxRoles &&
          listEquals(other.requiredRoleIds, requiredRoleIds);

  @override
  int get hashCode => Object.hash(
    id,
    content,
    Object.hashAll(roles),
    maxRoles,
    Object.hashAll(requiredRoleIds),
  );
}

String encodeSelfAssignableRoleSections(
  List<GuildSelfAssignableRoleSectionResponse> sections,
) {
  return jsonEncode(<Map<String, Object?>>[
    for (final GuildSelfAssignableRoleSectionResponse section in sections)
      SelfAssignableRoleSection.fromSdk(section).toJson(),
  ]);
}

List<SelfAssignableRoleSection> decodeSelfAssignableRoleSections(String? json) {
  if (json == null || json.isEmpty) {
    return const <SelfAssignableRoleSection>[];
  }
  try {
    final Object? decoded = jsonDecode(json);
    if (decoded is! List) {
      return const <SelfAssignableRoleSection>[];
    }
    return List<SelfAssignableRoleSection>.unmodifiable(
      <SelfAssignableRoleSection>[
        for (final Object? section in decoded)
          if (section is Map<String, Object?>)
            SelfAssignableRoleSection.fromJson(section),
      ],
    );
  } on FormatException {
    return const <SelfAssignableRoleSection>[];
  }
}
