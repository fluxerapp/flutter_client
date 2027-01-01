import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'guild_active_provider.g.dart';

@riverpod
bool guildHasSoundboard(Ref ref, String? guildId) => ref
    .watch(soundboardGuildsProvider)
    .any((Guild guild) => guild.id == guildId);
