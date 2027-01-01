import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_fade_switcher.dart';
import 'package:fluxer_app/features/voice/domain/local_streams.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/icon_button.dart';
import 'package:fluxer_app/features/voice/utils/connection/display_labels.dart';
import 'package:fluxer_app/features/voice/utils/screen_share/screen_share_actions.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ConnectionStreamRow extends ConsumerWidget {
  const ConnectionStreamRow({required this.streams, super.key});

  static double heightOf(BuildContext context) {
    final TextScaler scaler = MediaQuery.textScalerOf(context);
    return math.max(
      ConnectionPanelIconButton.sizeOf(context),
      scaler.scale(_kTitleSize) * 18 / _kTitleSize +
          scaler.scale(_kSourceSize) * 16 / _kSourceSize,
    );
  }

  static const double _kIconSize = 20;
  static const double _kTitleSize = 14;
  static const double _kSourceSize = 12;

  final LocalStreams streams;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final bool muted = streams.audio == StreamAudio.muted;
    final String source = panelStreamLabel(l10n, streams);
    return Row(
      spacing: context.layout.s1,
      children: <Widget>[
        PhosphorIcon(
          PhosphorIconsFill.monitorArrowUp,
          size: _kIconSize,
          color: colors.textPrimary,
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: context.layout.s1),
            child: Semantics(
              container: true,
              label: '${l10n.voicePanelStreaming}, $source',
              excludeSemantics: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    l10n.voicePanelStreaming,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.label.copyWith(
                      fontSize: _kTitleSize,
                      height: 18 / _kTitleSize,
                      fontWeight: FontWeight.w600,
                      color: colors.textPrimary,
                    ),
                  ),
                  FluxerFadeSwitcher(
                    value: source,
                    child: Text(
                      source,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.timestamp.copyWith(
                        fontSize: _kSourceSize,
                        height: 16 / _kSourceSize,
                        color: Theme.of(context).brightness == Brightness.light
                            ? colors.textSecondary
                            : colors.textTertiary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (streams.audio != StreamAudio.none)
          ConnectionPanelIconButton(
            icon: muted
                ? PhosphorIconsFill.speakerSimpleSlash
                : PhosphorIconsFill.speakerSimpleHigh,
            label: muted
                ? l10n.voicePanelUnmuteStreamAudio
                : l10n.voicePanelMuteStreamAudio,
            onPressed: () => unawaited(
              ref
                  .read(voiceSettingsProvider.notifier)
                  .setShareAudioMuted(value: !muted),
            ),
          ),
        ConnectionPanelIconButton(
          icon: PhosphorIconsFill.stopCircle,
          label: l10n.voiceParticipantMenuStopStreaming,
          isDanger: true,
          onPressed: () => unawaited(stopScreenShare(context, ref)),
        ),
      ],
    );
  }
}
