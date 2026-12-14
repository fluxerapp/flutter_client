import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ChannelSearchClearButton extends StatelessWidget {
  const ChannelSearchClearButton({
    required this.controller,
    required this.hasTokens,
    required this.onClear,
    super.key,
  });

  static const double _kIconSize = 16;
  static const double _kEmptyWidth = 12;

  final TextEditingController controller;
  final bool hasTokens;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (BuildContext context, TextEditingValue value, _) {
        if (value.text.isEmpty && !hasTokens) {
          return const SizedBox(width: _kEmptyWidth);
        }
        return FluxerGestureDetector(
          key: const ValueKey<String>('search-field-clear'),
          behavior: HitTestBehavior.opaque,
          onTap: onClear,
          child: Semantics(
            button: true,
            label: FluxerLocalizations.of(
              context,
            ).channelDetailsSearchClearFilter,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(8, 12, 12, 12),
              child: PhosphorIcon(
                PhosphorIconsFill.xCircle,
                size: _kIconSize,
                color: context.colors.textTertiary,
              ),
            ),
          ),
        );
      },
    );
  }
}
