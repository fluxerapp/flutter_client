import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/slider/fluxer_slider.dart';
import 'package:fluxer_app/features/ui/voice/control_pill.dart';
import 'package:fluxer_app/features/voice/utils/audio/stream_volume.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';

class VoiceStreamVolume extends ConsumerWidget {
  const VoiceStreamVolume({
    required this.streamKey,
    required this.expanded,
    required this.onExpand,
    this.stretches = false,
    super.key,
  });

  final String streamKey;
  final bool expanded;
  final VoidCallback onExpand;
  final bool stretches;

  static const double _kSliderWidth = 132;
  static const double _kValueWidth = 44;
  static const double _kNormalVolume = 100;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final (:int volume, :int maxVolume, :bool muted) = watchStreamVolume(
      ref,
      streamKey,
    );
    final int shown = muted ? 0 : volume;
    final Widget button = VoiceControlPillButton(
      icon: streamVolumeIcon(volume, muted: muted),
      label: expanded
          ? muted
                ? l10n.voicePanelUnmuteStreamAudio
                : l10n.voicePanelMuteStreamAudio
          : l10n.voiceParticipantMenuStreamVolume,
      toggled: expanded ? muted : null,
      onPressed: expanded ? () => toggleStreamMute(ref, streamKey) : onExpand,
    );
    if (!expanded) {
      return button;
    }
    final Widget slider = FluxerSlider(
      defaultValue: _kNormalVolume,
      value: shown.toDouble(),
      maxValue: maxVolume.toDouble(),
      step: 1,
      mini: true,
      semanticLabel: l10n.voiceParticipantMenuStreamVolume,
      semanticValue: (double value) => l10n.settingsA11yPercent(value.round()),
      asValueChanges: (double value) {
        if ((value - _kNormalVolume).sign != (shown - _kNormalVolume).sign) {
          FluxerHaptics.selection();
        }
        setStreamVolume(ref, streamKey, value);
      },
    );
    return Row(
      mainAxisSize: stretches ? MainAxisSize.max : MainAxisSize.min,
      children: <Widget>[
        button,
        if (stretches)
          Expanded(child: slider)
        else
          Flexible(
            child: SizedBox(width: _kSliderWidth, child: slider),
          ),
        ExcludeSemantics(
          child: SizedBox(
            width: _kValueWidth,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                l10n.settingsA11yPercent(shown),
                maxLines: 1,
                style: context.textStyles.smallText.copyWith(
                  color: context.colors.textPrimary,
                  fontFeatures: const <FontFeature>[
                    FontFeature.tabularFigures(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
