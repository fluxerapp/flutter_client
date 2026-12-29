import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_guild_icon_avatar.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class SoundGuildIcon extends ConsumerWidget {
  static const double _kGlyphRatio = 0.6;
  static const double _kCornerRatio = 0.32;

  const SoundGuildIcon({required this.guildId, required this.size, super.key});

  final String? guildId;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Guild? guild = guildId == null
        ? null
        : ref.watch(
            soundboardGuildsProvider.select(
              (List<Guild> guilds) => guilds
                  .where((Guild guild) => guild.id == guildId)
                  .firstOrNull,
            ),
          );
    return ExcludeSemantics(
      child: guild != null
          ? FluxerGuildIconAvatar(
              name: guild.name,
              imageUrl: guild.iconUrl,
              size: size,
            )
          : Container(
              width: size,
              height: size,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: context.colors.serverIconBackground,
                borderRadius: BorderRadius.circular(size * _kCornerRatio),
              ),
              child: PhosphorIcon(
                PhosphorIconsBold.waveform,
                size: size * _kGlyphRatio,
                color: context.colors.textTertiary,
              ),
            ),
    );
  }
}
