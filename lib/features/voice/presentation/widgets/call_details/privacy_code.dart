import 'package:fluxer_app/core/theme/fluxer_fonts.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class CallPrivacyCode extends StatelessWidget {
  const CallPrivacyCode({
    required this.code,
    this.compact = false,
    this.groupCount = 6,
    super.key,
  });

  static const int _kColumns = 3;
  static const String _kPlaceholder = '•••••';
  static const double _kColumnGap = 16;
  static const double _kCompactGap = 6;

  final String? code;
  final bool compact;
  final int groupCount;

  @override
  Widget build(BuildContext context) {
    final String? code = this.code;
    final List<String> groups =
        code?.split(' ') ?? List<String>.filled(groupCount, _kPlaceholder);
    final TextStyle style = context.textStyles.bodyMedium.copyWith(
      fontFamily: FluxerFonts.mono,
      fontSize: compact ? 12 : 16,
      height: compact ? 16 / 12 : 24 / 16,
      fontWeight: compact ? FontWeight.w500 : FontWeight.w600,
      color: code == null
          ? context.colors.textTertiary
          : context.colors.textPrimary,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );
    return Semantics(
      label:
          code?.split(' ').join(', ') ??
          FluxerLocalizations.of(context).voicePrivacySettingUp,
      excludeSemantics: true,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: compact
              ? _row(groups, style, _kCompactGap)
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    for (int row = 0; row < groups.length; row += _kColumns)
                      _row(
                        groups.skip(row).take(_kColumns),
                        style,
                        _kColumnGap,
                      ),
                  ],
                ),
        ),
      ),
    );
  }

  Widget _row(Iterable<String> groups, TextStyle style, double gap) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: gap,
    children: <Widget>[
      for (final String group in groups) Text(group, style: style),
    ],
  );
}
