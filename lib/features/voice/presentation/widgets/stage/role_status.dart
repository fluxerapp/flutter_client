import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageRoleStatus extends ConsumerWidget {
  const VoiceStageRoleStatus({
    required this.guildId,
    required this.channelId,
    required this.role,
    super.key,
  });

  static const double _kFontSize = 13;

  final String guildId;
  final String channelId;
  final StageRole role;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool videoLimited =
        role == StageRole.speaker &&
        !ref.watch(stageVideoAllowedProvider(guildId, channelId));
    final String text = videoLimited
        ? l10n.stageVideoLimit(ref.watch(stageMaxVideoUsersProvider(guildId)))
        : switch (role) {
            StageRole.speaker => l10n.stageYouAreSpeaker,
            StageRole.requesting => l10n.stageYouAskedToSpeak,
            StageRole.invited ||
            StageRole.audience => l10n.stageYouAreListening,
          };
    return Semantics(
      liveRegion: true,
      child: Text(
        text,
        style: context.textStyles.bodySmall.copyWith(
          color: context.colors.textSecondary,
          fontSize: _kFontSize,
          height: 18 / _kFontSize,
        ),
      ),
    );
  }
}
