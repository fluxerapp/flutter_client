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
import 'package:fluxer_app/features/voice/providers/active_speakers_provider.dart';
import 'package:fluxer_app/features/voice/utils/audio/speaking_match.dart';
import 'package:fluxer_app/features/voice/utils/menu_anchor.dart';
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

  static const double _kInset = 8;
  static const double _kAvatarLift = 8;
  static const double _kNameHeight = 24;
  static const double _kNameSize = 13;
  static const double _kNameIconSize = 14;
  static const double _kNameAlpha = 0.7;
  static const double _kRingWidth = 2;
  static const Duration _kRingFade = Duration(milliseconds: 120);

  static double avatarSizeFor(double tileHeight) {
    if (tileHeight >= 320) {
      return 128;
    }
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
      focusRingRadius: context.layout.radiusXl,
      onTap: () => unawaited(
        FluxerUserProfileSheet.show(
          context,
          userId: speaker.userId,
          guildId: guildId,
        ),
      ),
      onSecondaryTapUp: (TapUpDetails details) =>
          unawaited(menu(details.globalPosition)),
      onLongPress: () => unawaited(menu(voiceMenuAnchor(context))),
      builder: (BuildContext context, Set<WidgetState> states) => ClipRRect(
        borderRadius: context.layout.radiusXl,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            VoiceStageSpeakerBackdrop(avatarColor: speaker.tileColor),
            Padding(
              padding: const EdgeInsets.only(bottom: _kAvatarLift * 2),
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
              start: _kInset,
              end: _kInset,
              bottom: _kInset,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: _namePill(context, l10n, muted: muted),
              ),
            ),
            IgnorePointer(
              child: AnimatedOpacity(
                opacity: speaking ? 1 : 0,
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : _kRingFade,
                curve: Curves.easeOut,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: context.layout.radiusXl,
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

  Widget _namePill(
    BuildContext context,
    FluxerLocalizations l10n, {
    required bool muted,
  }) {
    return Container(
      constraints: BoxConstraints(
        minHeight: MediaQuery.textScalerOf(context).scale(_kNameHeight),
      ),
      padding: const EdgeInsets.symmetric(horizontal: _kInset),
      decoration: BoxDecoration(
        color: context.colors.backgroundPrimary.withValues(alpha: _kNameAlpha),
        borderRadius: context.layout.radiusMd,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: context.layout.s1,
        children: <Widget>[
          if (moderator)
            FluxerTooltip(
              message: l10n.stageModerator,
              child: Icon(
                PhosphorIconsFill.shieldStar,
                size: _kNameIconSize,
                color: context.colors.brandPrimaryLight,
              ),
            ),
          if (muted)
            Icon(
              PhosphorIconsFill.microphoneSlash,
              size: _kNameIconSize,
              color: speaker.serverMuted
                  ? context.colors.statusDanger
                  : context.colors.textSecondary,
            ),
          Flexible(
            child: Text(
              speaker.displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.bodyMedium.copyWith(
                color: context.colors.textPrimary,
                fontSize: _kNameSize,
                fontWeight: FontWeight.w600,
                height: 16 / _kNameSize,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
