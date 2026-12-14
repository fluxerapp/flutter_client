import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:fluxer_app/core/api/api_exception.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/features/guilds/domain/self_assignable_role_section.dart';
import 'package:fluxer_dart/export.dart';

class SelfAssignableRoleSectionInput {
  const SelfAssignableRoleSectionInput({
    required this.id,
    required this.content,
    required this.roles,
    required this.maxRoles,
    required this.requiredRoleIds,
  });

  final String? id;
  final String content;
  final List<SelfAssignableRole> roles;
  final int? maxRoles;
  final List<String> requiredRoleIds;

  GuildSelfAssignableRoleSectionsUpdateRequestSections toRequest() {
    return GuildSelfAssignableRoleSectionsUpdateRequestSections(
      id: id,
      content: content,
      roles: <GuildSelfAssignableRoleSectionsUpdateRequestSectionsRoles>[
        for (final SelfAssignableRole role in roles)
          GuildSelfAssignableRoleSectionsUpdateRequestSectionsRoles(
            id: role.id,
            description: role.description,
          ),
      ],
      maxRoles: maxRoles,
      requiredRoleIds: requiredRoleIds,
    );
  }
}

class SelfAssignableRoleRepository {
  const SelfAssignableRoleRepository(this._client, this._db);

  final FluxerClient _client;
  final FluxerDatabase _db;

  Future<void> updateSections(
    String guildId,
    List<SelfAssignableRoleSectionInput> sections,
  ) async {
    final GuildSelfAssignableRoleSectionListResponse response;
    try {
      response = await _client.guilds.updateGuildSelfAssignableRoles(
        guildId: guildId,
        body: GuildSelfAssignableRoleSectionsUpdateRequest(
          sections: <GuildSelfAssignableRoleSectionsUpdateRequestSections>[
            for (final SelfAssignableRoleSectionInput section in sections)
              section.toRequest(),
          ],
        ),
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
    await _db.guildDao.updateSelfAssignableRoleSections(
      guildId,
      jsonEncode(<Map<String, Object?>>[
        for (final GuildSelfAssignableRoleSectionResponse section in response)
          SelfAssignableRoleSection.fromSdk(section).toJson(),
      ]),
    );
  }
}
