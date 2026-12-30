import 'dart:async';

import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/clipboard_utils.dart';

class CopyCodeButton extends StatefulWidget {
  const CopyCodeButton({
    required this.code,
    this.alignment = AlignmentDirectional.centerEnd,
    super.key,
  });

  static const double kSize = 32;

  final String code;
  final AlignmentGeometry alignment;

  @override
  State<CopyCodeButton> createState() => _CopyCodeButtonState();
}

class _CopyCodeButtonState extends State<CopyCodeButton> {
  static const Duration _kCopiedShown = Duration(seconds: 2);
  static const double _kIconSize = 16;
  static const double _kRadius = 8;

  Timer? _timer;
  bool _copied = false;

  Future<void> _copy() async {
    await copyToClipboard(context: context, value: widget.code);
    if (!mounted) {
      return;
    }
    _timer?.cancel();
    setState(() => _copied = true);
    _timer = Timer(_kCopiedShown, () => setState(() => _copied = false));
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final String label = _copied
        ? l10n.giftSettingsCopied
        : l10n.voicePrivacyCopyCode;
    final bool touch = !usesDesktopPointerUi(context);
    return Tooltip(
      message: label,
      excludeFromSemantics: true,
      child: FluxerTappable(
        semanticLabel: label,
        excludeChildSemantics: true,
        minSize: touch ? const Size.square(kMinInteractiveDimension) : null,
        onTap: () => unawaited(_copy()),
        builder: (BuildContext context, Set<WidgetState> states) => Align(
          alignment: widget.alignment,
          widthFactor: 1,
          heightFactor: 1,
          child: Container(
            width: CopyCodeButton.kSize,
            height: CopyCodeButton.kSize,
            decoration: BoxDecoration(
              color: states.contains(WidgetState.hovered)
                  ? colors.backgroundModifierHover
                  : fluxerFormSurfaceBackground(context),
              border: Border.all(color: colors.backgroundModifierAccent),
              borderRadius: BorderRadius.circular(_kRadius),
            ),
            child: Center(
              child: PhosphorIcon(
                _copied ? PhosphorIconsBold.check : PhosphorIconsBold.copy,
                size: _kIconSize,
                color: _copied ? colors.statusOnline : colors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
