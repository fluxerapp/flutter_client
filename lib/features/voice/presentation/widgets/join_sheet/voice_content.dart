import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/domain/join_privacy.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/header.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/join_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/people_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/warning.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_privacy_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/join_block_message.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/join_privacy_label.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceJoinSheetVoiceContent extends ConsumerWidget {
  const VoiceJoinSheetVoiceContent({
    required this.guildId,
    required this.channelId,
    required this.channelName,
    super.key,
  });

  final String guildId;
  final String channelId;
  final String channelName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoiceJoinEligibility? eligibility = ref
        .watch(voiceJoinEligibilityProvider(channelId))
        .value;
    final String? blocked = joinBlockMessage(l10n, eligibility, stage: false);
    final JoinPrivacy privacy = ref.watch(
      joinPrivacyProvider(guildId, channelId),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: context.layout.s4,
      children: <Widget>[
        VoiceJoinSheetHeader(
          channelId: channelId,
          type: ChannelType.guildVoice,
          title: channelName,
          subtitle: joinPrivacyLabel(l10n, privacy),
        ),
        VoiceJoinSheetPeopleCard(
          guildId: guildId,
          channelId: channelId,
          full: eligibility?.blockReason == VoiceJoinBlockReason.userLimit,
        ),
        if (privacy == JoinPrivacy.broken)
          VoiceJoinSheetWarning(message: l10n.voiceChannelE2eeBroken),
        if (blocked != null) VoiceJoinSheetWarning(message: blocked),
        VoiceJoinSheetBar(
          label: l10n.userProfileVoiceJoin,
          enabled: blocked == null,
        ),
      ],
    );
  }
}
