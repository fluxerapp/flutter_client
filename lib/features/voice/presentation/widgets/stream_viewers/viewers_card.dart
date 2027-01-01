import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_viewers/viewer_row.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/stream_viewers_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';

class VoiceStreamViewersCard extends StatelessWidget {
  const VoiceStreamViewersCard({
    required this.stream,
    required this.viewers,
    this.maxHeight = kMaxHeight,
    this.onBusyChanged,
    super.key,
  });

  static const double kMaxHeight = 320;
  static const double _kWidth = 220;
  static const double _kRadius = 4;

  final VoiceState stream;
  final StreamViewers viewers;
  final double maxHeight;
  final ViewerRowBusyChanged? onBusyChanged;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    return Container(
      width: _kWidth,
      constraints: BoxConstraints(maxHeight: maxHeight),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colors.backgroundPrimary,
        border: Border.all(color: colors.backgroundModifierAccent),
        borderRadius: BorderRadius.circular(_kRadius),
        boxShadow: fluxerDesktopPanelShadow(context),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
            child: Semantics(
              header: true,
              child: Text(
                l10n.voiceStreamSpectatorsHeader(viewers.count),
                style: context.textStyles.smallText.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colors.textPrimaryMuted,
                ),
              ),
            ),
          ),
          Flexible(
            child: Semantics(
              container: true,
              label: l10n.voiceStreamSpectators,
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.fromLTRB(4, 0, 4, 4),
                children: <Widget>[
                  for (final VoiceChannelParticipantData person
                      in viewers.people)
                    VoiceStreamViewerRow(
                      key: ValueKey<String?>(person.voice.connectionId),
                      person: person,
                      guildId: stream.guildId,
                      channelId: stream.channelId!,
                      onBusyChanged: onBusyChanged,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
