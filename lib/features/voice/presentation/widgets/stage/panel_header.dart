import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/corner_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStagePanelHeader extends StatelessWidget {
  const VoiceStagePanelHeader({
    required this.title,
    required this.onClose,
    super.key,
  });

  final String title;
  final VoidCallback onClose;

  static const double _kHeight = 56;
  static const double _kTitleSize = 16;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: _kHeight,
      padding: EdgeInsets.symmetric(horizontal: context.layout.s4),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.userAreaDividerColor),
        ),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.bodyMedium.copyWith(
                  color: context.colors.textPrimary,
                  fontSize: _kTitleSize,
                  fontWeight: FontWeight.w600,
                  height: 20 / _kTitleSize,
                ),
              ),
            ),
          ),
          VoiceStageCornerButton(
            icon: PhosphorIconsBold.x,
            label: FluxerLocalizations.of(context).uiClose,
            onPressed: onClose,
          ),
        ],
      ),
    );
  }
}
