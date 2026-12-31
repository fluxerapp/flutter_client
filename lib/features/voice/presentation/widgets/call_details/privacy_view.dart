import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/call_details/privacy_tab.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/direct_controls.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class CallPrivacyView extends StatelessWidget {
  const CallPrivacyView({required this.onBack, super.key});

  static const double _kHeaderHeight = 36;
  static const double _kButtonHeight = 28;
  static const double _kIconSize = 16;
  static const double _kTitleSize = 14;

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Container(
          constraints: BoxConstraints(
            minHeight: usesDesktopPointerUi(context)
                ? _kHeaderHeight
                : layout.touchTargetMin,
          ),
          padding: EdgeInsets.symmetric(horizontal: layout.s2),
          alignment: AlignmentDirectional.centerStart,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: context.colors.backgroundModifierAccent,
              ),
            ),
          ),
          child: _back(context),
        ),
        Flexible(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              layout.s3,
              layout.s3,
              layout.s3,
              layout.s3 + FluxerBottomSheet.scrollBottomPaddingOf(context),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                CallPrivacyTab(),
                DirectControls(compact: true),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _back(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final String title = FluxerLocalizations.of(context).voiceDetailsPrivacy;
    return FluxerTappable(
      onTap: onBack,
      semanticLabel:
          '${MaterialLocalizations.of(context).backButtonTooltip}, $title',
      excludeChildSemantics: true,
      focusRingRadius: layout.radiusMd,
      minSize: usesDesktopPointerUi(context)
          ? null
          : Size(0, layout.touchTargetMin),
      builder: (BuildContext context, Set<WidgetState> states) => Container(
        height: _kButtonHeight,
        padding: EdgeInsetsDirectional.only(start: layout.s1, end: layout.s2),
        decoration: BoxDecoration(
          color: states.contains(WidgetState.hovered)
              ? colors.backgroundModifierHover
              : null,
          borderRadius: layout.radiusMd,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: layout.s1,
          children: <Widget>[
            PhosphorIcon(
              Directionality.of(context) == TextDirection.rtl
                  ? PhosphorIconsBold.caretRight
                  : PhosphorIconsBold.caretLeft,
              size: _kIconSize,
              color: colors.textSecondary,
            ),
            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.label.copyWith(
                  fontSize: _kTitleSize,
                  height: 20 / _kTitleSize,
                  fontWeight: FontWeight.w600,
                  color: colors.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
