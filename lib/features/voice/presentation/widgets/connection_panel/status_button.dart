import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_fade_switcher.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/popout/fluxer_popout.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/voice/domain/connection_display.dart';
import 'package:fluxer_app/features/voice/domain/connection_quality.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/call_details.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/signal_bars.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_status/display_options_menu.dart';
import 'package:fluxer_app/features/voice/providers/priority_speaking_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/display_labels.dart';
import 'package:fluxer_app/features/voice/utils/connection/tone_color.dart';
import 'package:fluxer_app/features/voice/utils/menu_anchor.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class ConnectionStatusButton extends ConsumerWidget {
  const ConnectionStatusButton({
    required this.display,
    required this.channelLabel,
    required this.priority,
    required this.popoutGap,
    super.key,
  });

  static const double _kTouchHeight = 32;
  static const Offset _kLabelRise = Offset(0, 3);
  static const double _kFontSize = 16;

  final ConnectionDisplay display;
  final String channelLabel;
  final OwnPriority priority;
  final double popoutGap;

  bool get _speaksWithPriority =>
      priority == OwnPriority.active && display.isConnected;

  String _semanticLabel(FluxerLocalizations l10n) => <String>[
    connectionPanelStatus(l10n, display),
    if (channelLabel.isNotEmpty) channelLabel,
    if (display.isFailed) connectFailureReason(l10n, display.failure),
    if (_speaksWithPriority) l10n.voicePanelPriorityOn,
  ].join(', ');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool desktop = usesDesktopPointerUi(context);
    void showOptions(Offset position) =>
        unawaited(showConnectionDisplayOptions(context, ref, position));
    return FluxerPopout(
      semanticLabel: l10n.voiceDetailsTabs,
      position: FluxerPopoutPosition.above,
      gap: popoutGap,
      rises: true,
      backgroundColor: fluxerFormSurfaceBackground(context),
      borderRadius: VoiceCallDetails.kBorderRadius,
      contentBuilder: (BuildContext context, VoidCallback close) =>
          VoiceCallDetails(onClose: close),
      anchorBuilder: (BuildContext context, VoidCallback toggle) =>
          FluxerTappable(
            onTap: toggle,
            onSecondaryTapUp: desktop
                ? (TapUpDetails details) => showOptions(details.globalPosition)
                : null,
            onLongPress: desktop
                ? null
                : () => showOptions(voiceMenuAnchor(context)),
            customSemanticsActions: desktop
                ? null
                : <CustomSemanticsAction, VoidCallback>{
                    CustomSemanticsAction(label: l10n.a11yMoreOptions): () =>
                        showOptions(voiceMenuAnchor(context)),
                  },
            semanticLabel: _semanticLabel(l10n),
            excludeChildSemantics: true,
            focusRingRadius: context.layout.radiusSm,
            minSize: desktop ? null : const Size(0, _kTouchHeight),
            builder: (BuildContext context, Set<WidgetState> states) => _face(
              context,
              l10n,
              hovered: states.contains(WidgetState.hovered),
            ),
          ),
    );
  }

  Widget _face(
    BuildContext context,
    FluxerLocalizations l10n, {
    required bool hovered,
  }) {
    final Color tone = connectionToneColor(context, display.tone);
    final String label = connectionPanelStatus(l10n, display);
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: context.layout.s1,
      children: <Widget>[
        _Signal(display: display, color: tone),
        Flexible(
          child: FluxerFadeSwitcher(
            value: label,
            offset: _kLabelRise,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.categoryName.copyWith(
                fontSize: _kFontSize,
                height: 20 / _kFontSize,
                fontWeight: FontWeight.w600,
                color: tone,
                decoration: hovered ? TextDecoration.underline : null,
                decorationColor: tone,
              ),
            ),
          ),
        ),
        if (priority != OwnPriority.none)
          AnimatedOpacity(
            opacity: _speaksWithPriority ? 1 : 0,
            duration: context.motion.fast,
            child: PhosphorIcon(
              PhosphorIconsFill.megaphoneSimple,
              size: _kFontSize,
              color: context.colors.textPrimary,
            ),
          ),
      ],
    );
  }
}

class _Signal extends StatelessWidget {
  const _Signal({required this.display, required this.color});

  static const double _kWidth = 18;
  static const double _kHeight = 16;
  static const double _kBarWidth = 3;
  static const double _kGap = 2;
  static const List<double> _kBars = <double>[3.9, 7.15, 10.14, 13];
  static const double _kUnlitWeight = 0.32;

  final ConnectionDisplay display;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: _kWidth,
    height: _kHeight,
    child: FluxerFadeSwitcher(
      value: display.isFailed,
      alignment: Alignment.center,
      child: Center(
        child: display.isFailed
            ? PhosphorIcon(
                PhosphorIconsFill.warning,
                size: _kHeight,
                color: color,
              )
            : ConnectionSignalBars(
                lit: display.isLive || display.isStale
                    ? display.quality?.level ?? kBestConnectionLevel
                    : 0,
                color: color,
                unlitColor: fluxerCssColorMix(
                  color,
                  context.colors.panelControlBg,
                  _kUnlitWeight,
                ),
                heights: _kBars,
                barWidth: _kBarWidth,
                gap: _kGap,
              ),
      ),
    ),
  );
}
