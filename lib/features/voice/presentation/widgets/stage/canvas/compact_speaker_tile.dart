import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/stage_items.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/speaker_menu.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/status_disc.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/surface/surface.dart';
import 'package:fluxer_app/features/voice/providers/voice_active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaking_match.dart';
import 'package:fluxer_app/features/voice/utils/menu_anchor.dart';
import 'package:fluxer_app/features/voice/utils/stage/semantics.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageCompactSpeakerTile extends ConsumerWidget {
  const VoiceStageCompactSpeakerTile({
    required this.guildId,
    required this.channelId,
    required this.speaker,
    required this.moderator,
    required this.isSelf,
    super.key,
  });

  final String guildId;
  final String channelId;
  final StageSpeaker speaker;
  final bool moderator;
  final bool isSelf;

  static const double _kAvatarSize = 64;
  static const double _kRingInset = 4;
  static const double _kRingWidth = 2;
  static const double _kDiscSize = 22;
  static const double _kDiscOffset = _kAvatarSize * 0.14645 - _kDiscSize / 2;
  static const double _kCutout = 3;
  static const Duration _kRingFade = Duration(milliseconds: 120);
  static const double _kNameSize = 14;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Color surface = context.colors.backgroundTertiary;
    final bool speaking = ref.watch(
      voiceActiveSpeakersProvider.select(
        (VoiceActiveSpeakersState s) =>
            voiceStateIsSpeaking(s.speakingKeys, speaker.voiceState),
      ),
    );
    final bool muted = speaker.muted;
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
      focusRingRadius: context.layout.radiusLg,
      onTap: () => unawaited(
        FluxerUserProfileSheet.show(
          context,
          userId: speaker.userId,
          guildId: guildId,
        ),
      ),
      onSecondaryTapUp: (TapUpDetails details) => unawaited(
        showVoiceStageSpeakerMenu(
          context,
          ref,
          guildId: guildId,
          channelId: channelId,
          speaker: speaker,
          position: details.globalPosition,
        ),
      ),
      onLongPress: () => unawaited(
        showVoiceStageSpeakerMenu(
          context,
          ref,
          guildId: guildId,
          channelId: channelId,
          speaker: speaker,
          position: voiceMenuAnchor(context),
        ),
      ),
      builder: (BuildContext context, Set<WidgetState> states) =>
          AnimatedContainer(
            duration: context.motion.fast,
            decoration: BoxDecoration(
              color: states.contains(WidgetState.hovered)
                  ? context.colors.backgroundModifierHover
                  : Colors.transparent,
              borderRadius: context.layout.radiusLg,
            ),
            padding: EdgeInsets.only(top: context.layout.s2),
            child: Column(
              spacing: context.layout.s2,
              children: <Widget>[
                SizedBox.square(
                  dimension: _kAvatarSize,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: <Widget>[
                      FluxerAvatar.user(
                        userId: speaker.userId,
                        imageUrl: speaker.avatarUrl,
                        fallbackText: speaker.displayName,
                        avatarColor: speaker.avatarColor,
                        size: _kAvatarSize,
                        showStatus: false,
                      ),
                      Positioned.fill(
                        left: -_kRingInset,
                        top: -_kRingInset,
                        right: -_kRingInset,
                        bottom: -_kRingInset,
                        child: IgnorePointer(
                          child: AnimatedOpacity(
                            opacity: speaking ? 1 : 0,
                            duration: MediaQuery.disableAnimationsOf(context)
                                ? Duration.zero
                                : _kRingFade,
                            curve: Curves.easeOut,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: context.colors.statusOnline,
                                  width: _kRingWidth,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (moderator)
                        PositionedDirectional(
                          top: _kDiscOffset,
                          end: _kDiscOffset,
                          child: VoiceStageStatusDisc(
                            icon: PhosphorIconsFill.shieldStar,
                            size: _kDiscSize,
                            color: context.colors.textSecondary,
                            background: surface,
                            ring: VoiceStageSurface.kCanvas,
                            ringWidth: _kCutout,
                          ),
                        ),
                      if (muted)
                        PositionedDirectional(
                          bottom: _kDiscOffset,
                          end: _kDiscOffset,
                          child: VoiceStageStatusDisc(
                            icon: PhosphorIconsFill.microphoneSlash,
                            size: _kDiscSize,
                            color: speaker.serverMuted
                                ? context.colors.statusDanger
                                : context.colors.textSecondary,
                            background: surface,
                            ring: VoiceStageSurface.kCanvas,
                            ringWidth: _kCutout,
                          ),
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.layout.s1),
                  child: Text(
                    speaker.displayName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: context.textStyles.bodyMedium.copyWith(
                      color: context.colors.textPrimary,
                      fontSize: _kNameSize,
                      fontWeight: FontWeight.w500,
                      height: 18 / _kNameSize,
                    ),
                  ),
                ),
              ],
            ),
          ),
    );
  }
}
