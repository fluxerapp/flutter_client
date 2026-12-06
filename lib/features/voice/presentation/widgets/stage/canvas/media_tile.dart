import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/desktop_tile_presentation.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/domain/stage_tile.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_call_data.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_card_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/grid_tile_actions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/participant_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/tile_scope.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/surface/surface.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_layout_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_pip_providers.dart';
import 'package:fluxer_app/features/voice/providers/voice_screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/grid_tile.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageMediaTile extends ConsumerWidget {
  const VoiceStageMediaTile({
    required this.guildId,
    required this.channelId,
    required this.tile,
    required this.size,
    required this.focused,
    required this.moderator,
    this.filmstrip = false,
    this.unfocusable = true,
    super.key,
  });

  final String guildId;
  final String channelId;
  final StageTile tile;
  final Size size;
  final bool focused;
  final bool moderator;
  final bool filmstrip;
  final bool unfocusable;

  static const double _kUnfocusSize = 32;
  static const double _kUnfocusIconSize = 18;
  static const double _kDiscAlpha = 0.72;
  static const double _kDiscHoverAlpha = 0.88;

  VoiceChannelParticipantData _participant(WidgetRef ref) {
    final String identity = tile.speaker.identity;
    final VoiceChannelParticipantData? match = ref.watch(
      voiceChannelParticipantsProvider(
        voiceChannelParticipantsFamilyKey(guildId, channelId),
      ).select((List<VoiceChannelParticipantData> participants) {
        for (final VoiceChannelParticipantData p in participants) {
          if (voiceParticipantIdentity(p.voice, userId: p.userId) == identity) {
            return p;
          }
        }
        return null;
      }),
    );
    return match ??
        VoiceChannelParticipantData(
          userId: tile.speaker.userId,
          voice: tile.speaker.voiceState,
        );
  }

  VoiceGridCallData _call(WidgetRef ref) => VoiceGridCallData(
    embedded: true,
    guildId: guildId,
    channelId: channelId,
    media: ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.media),
    ),
    currentUserId: ref.watch(currentUserIdProvider),
    localConnectionId: ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.activeConnectionId,
      ),
    ),
    baseUrl: ref.watch(fluxerBaseUrlProvider),
    isConnected: ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.isConnected),
    ),
    watchedTileIds: ref.watch(voiceScreenShareWatchTileProvider),
    screenShareExpanded: false,
    featuredTileId: null,
    pipPhase: ref.watch(voicePipOverlayPhaseProvider),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final VoiceGridTile gridTile = VoiceGridTile(
      data: _participant(ref),
      source: tile.stream
          ? VoiceParticipantTileSource.screenShare
          : VoiceParticipantTileSource.camera,
    );
    final bool desktop = usesDesktopPointerUi(context);
    final Size? unfocusMinSize = desktop
        ? null
        : Size.square(context.layout.touchTargetMin);
    final double unfocusOutset = unfocusMinSize == null
        ? 0
        : math.max(0, (unfocusMinSize.width - _kUnfocusSize) / 2);
    final VoiceGridCardSlot slot = filmstrip
        ? const VoiceGridCardSlot.filmstrip()
        : desktop
        ? VoiceGridCardSlot.desktop(
            focused
                ? VoiceDesktopTilePresentation.focusMain
                : VoiceDesktopTilePresentation.grid,
            size: size,
          )
        : VoiceGridCardSlot(isFocusMain: focused, size: size);
    return ClipRRect(
      borderRadius: context.layout.radiusXl,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          VoiceStageTileScope(
            stream: tile.stream,
            moderator: moderator && !tile.stream,
            child: VoiceParticipantCard(
              tile: gridTile,
              slot: slot,
              call: _call(ref),
              actions: VoiceGridTileActions(
                ref: ref,
                guildId: guildId,
                channelId: channelId,
              ),
            ),
          ),
          if (focused && unfocusable)
            PositionedDirectional(
              end: context.layout.s2 - unfocusOutset,
              bottom: context.layout.s2 - unfocusOutset,
              child: FluxerTooltip(
                message: l10n.voiceParticipantMenuUnfocus,
                child: FluxerTappable(
                  semanticLabel: l10n.voiceParticipantMenuUnfocus,
                  excludeChildSemantics: true,
                  minSize: unfocusMinSize,
                  focusRingRadius: context.layout.radiusMd,
                  onTap: ref.read(voiceCallLayoutProvider.notifier).unpin,
                  builder: (BuildContext context, Set<WidgetState> states) =>
                      Center(
                        widthFactor: 1,
                        heightFactor: 1,
                        child: Container(
                          width: _kUnfocusSize,
                          height: _kUnfocusSize,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: VoiceStageSurface.kCanvas.withValues(
                              alpha: states.contains(WidgetState.hovered)
                                  ? _kDiscHoverAlpha
                                  : _kDiscAlpha,
                            ),
                            borderRadius: context.layout.radiusMd,
                          ),
                          child: Icon(
                            PhosphorIconsFill.cornersIn,
                            size: _kUnfocusIconSize,
                            color: context.colors.textPrimary,
                          ),
                        ),
                      ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
