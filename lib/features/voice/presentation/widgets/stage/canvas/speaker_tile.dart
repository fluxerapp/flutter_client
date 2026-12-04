import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/stage_items.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/speaker_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/speaker_backdrop.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/tile_disc.dart';
import 'package:fluxer_app/features/voice/providers/voice_active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaking_match.dart';
import 'package:fluxer_app/features/voice/utils/stage/semantics.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageSpeakerTile extends ConsumerWidget {
  const VoiceStageSpeakerTile({
    required this.guildId,
    required this.channelId,
    required this.speaker,
    required this.height,
    required this.moderator,
    required this.isSelf,
    super.key,
  });

  final String guildId;
  final String channelId;
  final StageSpeaker speaker;
  final double height;
  final bool moderator;
  final bool isSelf;

  static const double _kRadius = 12;
  static const double _kInset = 8;
  static const double _kNameInset = 12;
  static const double _kNameReserve = 56;
  static const double _kAvatarGap = 16;
  static const double _kNameSize = 14;
  static const double _kRingWidth = 2;

  static double avatarSizeFor(double tileHeight) {
    if (tileHeight >= 160) {
      return 96;
    }
    if (tileHeight >= 136) {
      return 80;
    }
    if (tileHeight >= 104) {
      return 64;
    }
    return 48;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool speaking = ref.watch(
      voiceActiveSpeakersProvider.select(
        (VoiceActiveSpeakersState s) =>
            voiceStateIsSpeaking(s.speakingKeys, speaker.voiceState),
      ),
    );
    final bool muted = speaker.muted;
    Future<void> menu(Offset position) => showVoiceStageSpeakerMenu(
      context,
      ref,
      guildId: guildId,
      channelId: channelId,
      speaker: speaker,
      position: position,
    );
    return FluxerTappable(
      container: true,
      excludeChildSemantics: true,
      semanticLabel: stageSpeakerSemanticsLabel(
        l10n,
        name: speaker.displayName,
        voice: speaker.voiceState,
        moderator: moderator,
        isSelf: isSelf,
      ),
      customSemanticsActions: voiceStageSemanticActions(
        l10n,
        ref,
        guildId: guildId,
        channelId: channelId,
        userId: speaker.userId,
        name: speaker.displayName,
        role: StageRole.speaker,
        isSelf: isSelf,
      ),
      contextMenuSemanticLabel: l10n.a11yMoreOptionsFor(speaker.displayName),
      focusRingRadius: BorderRadius.circular(_kRadius),
      onTap: () => unawaited(
        FluxerUserProfileSheet.show(
          context,
          userId: speaker.userId,
          guildId: guildId,
        ),
      ),
      onSecondaryTapUp: (TapUpDetails details) =>
          unawaited(menu(details.globalPosition)),
      builder: (BuildContext context, Set<WidgetState> states) => ClipRRect(
        borderRadius: BorderRadius.circular(_kRadius),
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            VoiceStageSpeakerBackdrop(avatarColor: speaker.tileColor),
            Padding(
              padding: const EdgeInsets.only(bottom: _kAvatarGap),
              child: Center(
                child: FluxerAvatar.user(
                  userId: speaker.userId,
                  imageUrl: speaker.avatarUrl,
                  fallbackText: speaker.displayName,
                  avatarColor: speaker.avatarColor,
                  size: avatarSizeFor(height),
                  showStatus: false,
                ),
              ),
            ),
            PositionedDirectional(
              start: _kNameInset,
              end: _kNameReserve - _kNameInset,
              bottom: _kNameInset,
              child: Text(
                speaker.displayName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.bodyMedium.copyWith(
                  color: context.colors.textPrimary,
                  fontSize: _kNameSize,
                  fontWeight: FontWeight.w500,
                  height: 18 / _kNameSize,
                ),
              ),
            ),
            if (moderator)
              PositionedDirectional(
                top: _kInset,
                end: _kInset,
                child: FluxerTooltip(
                  message: l10n.stageModerator,
                  child: const VoiceStageTileDisc(
                    icon: PhosphorIconsFill.shieldStar,
                  ),
                ),
              ),
            if (muted)
              PositionedDirectional(
                bottom: _kInset,
                end: _kInset,
                child: VoiceStageTileDisc(
                  icon: PhosphorIconsFill.microphoneSlash,
                  danger: speaker.serverMuted,
                ),
              ),
            IgnorePointer(
              child: AnimatedOpacity(
                opacity: speaking ? 1 : 0,
                duration: context.motion.fast,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(_kRadius),
                    border: Border.all(
                      color: context.colors.statusOnline,
                      width: _kRingWidth,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
