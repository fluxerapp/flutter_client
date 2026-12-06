import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/corner_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:phosphor_flutter/phosphor_flutter.dart';

class VoiceStagePanelHeader extends StatefulWidget {
  const VoiceStagePanelHeader({
    required this.title,
    required this.onClose,
    this.icon,
    this.count,
    this.autofocus = false,
    super.key,
  });

  final String title;
  final VoidCallback onClose;
  final IconData? icon;
  final int? count;
  final bool autofocus;

  @override
  State<VoiceStagePanelHeader> createState() => _VoiceStagePanelHeaderState();
}

class _VoiceStagePanelHeaderState extends State<VoiceStagePanelHeader> {
  static const double _kHeight = 56;
  static const double _kTitleSize = 16;
  static const double _kCountSize = 14;
  static const double _kIconSize = 20;
  static const double _kLineHeight = 20;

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
    final IconData? icon = widget.icon;
    final int? count = widget.count;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Container(
      constraints: const BoxConstraints(minHeight: _kHeight),
      padding: EdgeInsets.symmetric(horizontal: context.layout.s4),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.userAreaDividerColor),
        ),
      ),
      child: Row(
        spacing: context.layout.s2,
        children: <Widget>[
          Expanded(
            child: Semantics(
              header: true,
              label: count == null
                  ? title
                  : l10n.stageA11yHeadingCount(title, count),
              excludeSemantics: true,
              child: Row(
                spacing: context.layout.s2,
                children: <Widget>[
                  if (icon != null)
                    Icon(
                      icon,
                      size: _kIconSize,
                      color: context.colors.textSecondary,
                    ),
                  Flexible(
                    child: Text(
                      title,
                      maxLines: 1,
                      softWrap: false,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.bodyMedium.copyWith(
                        color: context.colors.textPrimary,
                        fontSize: _kTitleSize,
                        fontWeight: FontWeight.w600,
                        height: _kLineHeight / _kTitleSize,
                      ),
                    ),
                  ),
                  if (count != null)
                    Text(
                      NumberFormat.decimalPattern(
                        l10n.localeName,
                      ).format(count),
                      maxLines: 1,
                      style: context.textStyles.bodyMedium.copyWith(
                        color: context.colors.textTertiary,
                        fontSize: _kCountSize,
                        fontWeight: FontWeight.w500,
                        height: _kLineHeight / _kCountSize,
                        fontFeatures: const <FontFeature>[
                          FontFeature.tabularFigures(),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          VoiceStageCornerButton(
            icon: PhosphorIconsBold.x,
            label: l10n.uiClose,
            onPressed: widget.onClose,
            focusNode: _closeFocus,
          ),
        ],
      ),
    );
  }
}
