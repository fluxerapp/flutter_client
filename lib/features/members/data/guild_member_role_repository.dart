import 'package:dio/dio.dart';
import 'package:fluxer_app/core/api/api_exception.dart';
import 'package:fluxer_dart/export.dart';

class GuildMemberRoleRepository {
  const GuildMemberRoleRepository(this._client);

  final FluxerClient _client;

  Future<void> addMemberRole({
    required String guildId,
    required String userId,
    required String roleId,
  }) async {
    try {
      await _client.guilds.addGuildMemberRole(
        guildId: guildId,
        userId: userId,
        roleId: roleId,
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  Future<void> removeMemberRole({
    required String guildId,
    required String userId,
    required String roleId,
  }) async {
    try {
      await _client.guilds.removeGuildMemberRole(
        guildId: guildId,
        userId: userId,
        roleId: roleId,
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  Future<void> setOwnRole({
    required String guildId,
    required String roleId,
    required bool hasRole,
  }) async {
    try {
      if (hasRole) {
        await _client.guilds.addCurrentGuildMemberRole(
          guildId: guildId,
          roleId: roleId,
        );
      } else {
        await _client.guilds.removeCurrentGuildMemberRole(
          guildId: guildId,
          roleId: roleId,
        );
      }
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}
