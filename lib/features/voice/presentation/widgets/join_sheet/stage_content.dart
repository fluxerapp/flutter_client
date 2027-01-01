import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/domain/join_privacy.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_permissions.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/stage_speakers_sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/header.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/join_bar.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/note.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/role_picker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/speakers_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/join_sheet/warning.dart';
import 'package:fluxer_app/features/voice/providers/join_audio_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_privacy_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_watch_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/join_block_message.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/join_privacy_label.dart';
import 'package:fluxer_app/features/voice/utils/stage/speaker_order.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class VoiceJoinSheetStageContent extends ConsumerStatefulWidget {
  const VoiceJoinSheetStageContent({
    required this.guildId,
    required this.channelId,
    required this.channelName,
    super.key,
  });

  final String guildId;
  final String channelId;
  final String channelName;

  @override
  ConsumerState<VoiceJoinSheetStageContent> createState() =>
      _VoiceJoinSheetStageContentState();
}

class _VoiceJoinSheetStageContentState
    extends ConsumerState<VoiceJoinSheetStageContent> {
  bool _asSpeaker = true;

  Future<void> _seeAll() async {
    final bool join = await showStageSpeakersSheet(
      context,
      guildId: widget.guildId,
      channelId: widget.channelId,
    );
    if (join && mounted) {
      VoiceJoinSheetBar.join(context, ref.read(joinAudioProvider));
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String guildId = widget.guildId;
    final String channelId = widget.channelId;
    ref.watch(stageWatchSubscriptionProvider(guildId, channelId));
    final StageInstance? instance =
        ref.watch(stageHidesStageProvider(channelId))
        ? null
        : ref.watch(stageInstanceProvider(channelId));
    final bool live = instance != null;
    final String topic = instance?.topic.trim() ?? '';
    final bool ended = ref.watch(stageHasEndedProvider(channelId));
    final StagePermissions permissions = ref.watch(
      stagePermissionsProvider(channelId),
    );
    final List<StageSpeaker> speakers = orderStageSpeakers(
      ref.watch(stageSpeakersProvider(guildId, channelId)),
    );
    final int listeners = ref.watch(
      stageShownListenerCountProvider(guildId, channelId),
    );
    final String? blocked = joinBlockMessage(
      l10n,
      ref.watch(voiceJoinEligibilityProvider(channelId)).value,
      stage: true,
    );
    final JoinPrivacy privacy = ref.watch(
      joinPrivacyProvider(guildId, channelId),
    );
    final String? privacyLabel = joinPrivacyLabel(l10n, privacy);
    final bool picksRole = permissions.canManageSpeakers;
    final bool asSpeaker = picksRole && _asSpeaker;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: context.layout.s4,
      children: <Widget>[
        VoiceJoinSheetHeader(
          channelId: channelId,
          type: ChannelType.guildStageVoice,
          title: topic.isEmpty ? widget.channelName : topic,
          live: live,
          subtitle: !live
              ? (ended ? l10n.stageEnded : l10n.stageNotStarted)
              : topic.isEmpty
              ? VoiceJoinSheetHeader.kLiveSlot
              : l10n.stageJoinSheetLiveIn(
                  VoiceJoinSheetHeader.kLiveSlot,
                  widget.channelName,
                ),
        ),
        if (picksRole)
          VoiceJoinSheetRolePicker(
            asSpeaker: asSpeaker,
            speakerNames: <String>[
              for (final StageSpeaker speaker in speakers) speaker.displayName,
            ],
            listeners: listeners,
            onChanged: (bool value) => setState(() => _asSpeaker = value),
          )
        else if (live || speakers.isNotEmpty)
          VoiceJoinSheetSpeakersCard(
            speakers: speakers,
            onSeeAll: () => unawaited(_seeAll()),
          ),
        if (!live)
          VoiceJoinSheetNote(
            icon: PhosphorIconsFill.clock,
            text: permissions.canModerate
                ? l10n.stageWaitingModerator
                : ended
                ? l10n.stageJoinAndWait
                : l10n.stageJoinSheetWaiting,
          )
        else if (!picksRole)
          VoiceJoinSheetNote(
            icon: PhosphorIconsFill.ear,
            text: permissions.canRequestToSpeak
                ? l10n.stageJoinSheetListeningRaiseHand(
                    l10n.stageAudienceCount(listeners),
                  )
                : l10n.stageAudienceCount(listeners),
          ),
        if (privacyLabel != null)
          VoiceJoinSheetNote(
            icon: PhosphorIconsFill.lockSimple,
            text: privacyLabel,
          ),
        if (privacy == JoinPrivacy.broken)
          VoiceJoinSheetWarning(message: l10n.voiceChannelE2eeBroken),
        if (blocked != null) VoiceJoinSheetWarning(message: blocked),
        VoiceJoinSheetBar(
          label: !picksRole
              ? l10n.stageJoin
              : asSpeaker
              ? l10n.stageJoinAsSpeaker
              : l10n.stageJoinAsAudience,
          enabled: blocked == null,
          speaks: asSpeaker,
          asSpeaker: asSpeaker,
        ),
      ],
    );
  }
}
