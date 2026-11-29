import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/guilds/utils/guild_features.dart';
import 'package:fluxer_app/features/ui/warning_alert/fluxer_warning_alert.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class InvitePausedWarning extends ConsumerWidget {
  const InvitePausedWarning({required this.guildId, super.key});

  final String guildId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Guild? guild = ref.watch(guildByIdProvider(guildId)).value;
    if (guild == null ||
        !hasGuildFeature(guild.features, GuildFeatures.invitesDisabled)) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: EdgeInsets.only(bottom: context.layout.s3),
      child: FluxerWarningAlert(
        message: FluxerLocalizations.of(
          context,
        ).guildNavbarInvitesPausedWarning,
      ),
    );
  }
}
