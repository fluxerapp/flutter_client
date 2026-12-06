import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/close_button.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageDialogFrame extends StatelessWidget {
  const VoiceStageDialogFrame({
    required this.children,
    required this.actions,
    required this.onClose,
    this.stretchActions = false,
    super.key,
  });

  final List<Widget> children;
  final List<Widget> actions;
  final VoidCallback onClose;
  final bool stretchActions;

  static const double _kMobileMaxWidth = 400;
  static const double _kFooterPadding = 16;
  static const double _kFooterGap = 8;

  @override
  Widget build(BuildContext context) {
    final bool mobile = isMobileLayout(context);
    final bool column = stretchActions || mobile;
    final Widget footer = Padding(
      padding: const EdgeInsets.all(_kFooterPadding),
      child: column
          ? Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: _kFooterGap,
              children: stretchActions ? actions : actions.reversed.toList(),
            )
          : Wrap(
              alignment: WrapAlignment.end,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: _kFooterGap,
              runSpacing: _kFooterGap,
              children: actions,
            ),
    );
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: mobile ? _kMobileMaxWidth : double.infinity,
      ),
      child: ClipRRect(
        borderRadius: context.layout.radiusLg,
        child: Stack(
          children: <Widget>[
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[...children, footer],
            ),
            PositionedDirectional(
              top: VoiceStageDialogCloseButton.inset,
              end: VoiceStageDialogCloseButton.inset,
              child: VoiceStageDialogCloseButton(onTap: onClose),
            ),
          ],
        ),
      ),
    );
  }
}
