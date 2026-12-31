import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/animation/fluxer_fade_switcher.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_truncated_tooltip_text.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_status/display_options_menu.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/utils/connection/session_navigation.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class ConnectionChannelLink extends ConsumerWidget {
  const ConnectionChannelLink({required this.label, super.key});

  static const double _kTouchHeight = 28;
  static const double _kFontSize = 14;

  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool light = Theme.of(context).brightness == Brightness.light;
    final colors = context.colors;
    final bool desktop = usesDesktopPointerUi(context);
    return FluxerTappable(
      link: true,
      onTap: () => navigateToActiveVoiceSession(
        context,
        voice: ref.read(voiceSessionProvider),
      ),
      onSecondaryTapUp: desktop
          ? (TapUpDetails details) => unawaited(
              showConnectionDisplayOptions(
                context,
                ref,
                details.globalPosition,
              ),
            )
          : null,
      semanticLabel: FluxerLocalizations.of(context).voiceJumpToChannel(label),
      excludeChildSemantics: true,
      minSize: desktop ? null : const Size(0, _kTouchHeight),
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool hovered = states.contains(WidgetState.hovered);
        final Color color = hovered
            ? colors.textPrimary
            : light
            ? colors.textSecondary
            : colors.textTertiary;
        return Align(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: 1,
          heightFactor: 1,
          child: FluxerFadeSwitcher(
            value: label,
            child: FluxerTruncatedTooltipText(
              label,
              style: context.textStyles.bodyMedium.copyWith(
                fontSize: _kFontSize,
                height: 18 / _kFontSize,
                fontWeight: FontWeight.w400,
                color: color,
                decoration: hovered ? TextDecoration.underline : null,
                decorationColor: color,
              ),
            ),
          ),
        );
      },
    );
  }
}
