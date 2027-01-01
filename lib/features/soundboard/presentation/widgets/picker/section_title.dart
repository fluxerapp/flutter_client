import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class SoundSectionTitle extends ConsumerWidget {
  const SoundSectionTitle({
    required this.guildId,
    required this.style,
    super.key,
  });

  final String? guildId;
  final TextStyle style;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String title = guildId == null
        ? FluxerLocalizations.of(context).soundboardDefaultSounds
        : ref.watch(
                soundboardGuildsProvider.select(
                  (List<Guild> guilds) => guilds
                      .where((Guild guild) => guild.id == guildId)
                      .firstOrNull
                      ?.name,
                ),
              ) ??
              '';
    return Semantics(
      header: true,
      child: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: style,
      ),
    );
  }
}
