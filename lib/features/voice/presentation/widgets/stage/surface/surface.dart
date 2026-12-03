import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/voice/domain/stage_panel_kind.dart';
import 'package:fluxer_app/features/voice/domain/stage_speaker.dart';
import 'package:fluxer_app/features/voice/domain/stage_window_actions.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_grid/participant_grid.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/canvas.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/chat_panel.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/controls/strip.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/corner_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/header/header.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/invite_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/invite_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/pip_slot.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/prejoin/prejoin.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/requests/panel.dart';
import 'package:fluxer_app/features/voice/providers/stage_panel_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_speakers_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_call_display_preferences_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStageSurface extends ConsumerWidget {
  const VoiceStageSurface({
    required this.guildId,
    required this.channel,
    required this.connected,
    required this.mobile,
    this.onBack,
    this.onOpenChat,
    this.windowActions,
    this.chatTargetMessageId,
    this.showControlStrip = true,
    super.key,
  });

  final String guildId;
  final Channel channel;
  final bool connected;
  final bool mobile;
  final VoidCallback? onBack;
  final VoidCallback? onOpenChat;
  final StageWindowActions? windowActions;
  final String? chatTargetMessageId;
  final bool showControlStrip;

  static const double _kPanelWidth = 340;
  static const double _kNarrowWidth = 672;

  static (bool, int) _mediaSummary(
    List<StageSpeaker> speakers, {
    required bool onlyVideos,
  }) {
    bool media = false;
    int tiles = 0;
    for (final StageSpeaker speaker in speakers) {
      final VoiceState state = speaker.voiceState;
      media = media || state.selfVideo || state.selfStream;
      if (!onlyVideos || state.selfVideo) {
        tiles++;
      }
      if (state.selfStream) {
        tiles++;
      }
    }
    return (media, tiles);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final StagePanelKind? panel = mobile
        ? null
        : ref.watch(stageOpenPanelProvider(channel.id));
    final bool onlyVideos = ref.watch(
      voiceCallDisplayPreferencesProvider.select(
        (VoiceCallDisplayPreferencesState s) => s.onlyShowVideos,
      ),
    );
    final (bool hasMedia, int mediaTiles) = connected
        ? ref.watch(
            stageSpeakersProvider(guildId, channel.id).select(
              (List<StageSpeaker> speakers) =>
                  _mediaSummary(speakers, onlyVideos: onlyVideos),
            ),
          )
        : (false, 0);
    final bool light = Theme.of(context).brightness == Brightness.light;
    return ColoredBox(
      color: context.colors.backgroundPrimary,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                final StageWindowActions? window = windowActions;
                final bool narrow =
                    !mobile &&
                    !(window?.fullScreen ?? false) &&
                    constraints.maxWidth < _kNarrowWidth;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    VoiceStageHeader(
                      channel: channel,
                      mobile: mobile,
                      onBack: onBack,
                      onOpenChat: onOpenChat,
                      windowActions: narrow ? window : null,
                    ),
                    if (connected && !usesDesktopPointerUi(context))
                      const VoiceStageInviteCard(),
                    Expanded(
                      child: connected
                          ? VoiceStagePipSlot(
                              child: VoiceStageCanvas(
                                guildId: guildId,
                                channel: channel,
                                mobile: mobile,
                                mediaFilmstrip:
                                    mediaTiles > 1 &&
                                    !usesDesktopPointerUi(context),
                                media: hasMedia
                                    ? RepaintBoundary(
                                        child: VoiceParticipantGrid(
                                          key: const ValueKey<String>(
                                            'stage-media-grid',
                                          ),
                                          guildId: guildId,
                                          channelId: channel.id,
                                          compact: true,
                                          embedded: true,
                                        ),
                                      )
                                    : null,
                              ),
                            )
                          : VoiceStagePrejoin(
                              guildId: guildId,
                              channel: channel,
                              mobile: mobile,
                            ),
                    ),
                    if (connected && showControlStrip)
                      VoiceStageControlStrip(
                        mobile: mobile,
                        leading: mobile || narrow
                            ? null
                            : VoiceStageInviteButton(channel: channel),
                        trailing: mobile || narrow || window == null
                            ? null
                            : VoiceStageCornerButton(
                                icon: window.fullScreen
                                    ? PhosphorIconsFill.cornersIn
                                    : PhosphorIconsFill.cornersOut,
                                label: window.fullScreen
                                    ? l10n.stageExitFullScreen
                                    : l10n.stageFullScreen,
                                onPressed: window.toggleFullScreen,
                              ),
                      ),
                  ],
                );
              },
            ),
          ),
          if (panel != null)
            Container(
              width: _kPanelWidth,
              decoration: BoxDecoration(
                color: light
                    ? context.colors.backgroundPrimary
                    : context.colors.backgroundSecondary,
                border: BorderDirectional(
                  start: BorderSide(
                    color: context.colors.backgroundModifierAccent,
                  ),
                ),
              ),
              child: switch (panel) {
                StagePanelKind.requests => VoiceStageRequestsPanel(
                  channel: channel,
                ),
                StagePanelKind.chat => VoiceStageChatPanel(
                  channel: channel,
                  targetMessageId: chatTargetMessageId,
                ),
              },
            ),
        ],
      ),
    );
  }
}
