import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/corner_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStagePanelHeader extends StatefulWidget {
  const VoiceStagePanelHeader({
    required this.title,
    required this.onClose,
    this.autofocus = false,
    super.key,
  });

  final String title;
  final VoidCallback onClose;
  final bool autofocus;

  @override
  State<VoiceStagePanelHeader> createState() => _VoiceStagePanelHeaderState();
}

class _VoiceStagePanelHeaderState extends State<VoiceStagePanelHeader> {
  static const double _kHeight = 56;
  static const double _kTitleSize = 16;

  final FocusNode _closeFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    if (widget.autofocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _closeFocus.requestFocus();
        }
      });
    }
  }

  @override
  void dispose() {
    _closeFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String title = widget.title;
    return Container(
      constraints: const BoxConstraints(minHeight: _kHeight),
      padding: EdgeInsetsDirectional.only(
        start: context.layout.s4,
        end: context.layout.s2,
      ),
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
            onPressed: widget.onClose,
            focusNode: _closeFocus,
          ),
        ],
      ),
    );
  }
}
