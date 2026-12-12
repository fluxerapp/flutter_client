import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/unread_dividers.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/user_date_formatting.dart';

class MessageDateSeparator extends StatelessWidget {
  const MessageDateSeparator({super.key, required this.date});

  static const double _kLineHeight = 2;
  static const double _kLineAlphaFactor = 0.3;
  static const EdgeInsets _kPadding = EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 8,
  );
  static const EdgeInsets _kLabelPadding = EdgeInsets.symmetric(horizontal: 12);
  static const double _kLabelFontSize = 12;

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final String formatted = formatUserFullDate(
      date.toLocal(),
      Localizations.localeOf(context).toString(),
    );
    final Color accent = context.colors.backgroundModifierAccent;
    final Widget line = Container(
      height: _kLineHeight,
      color: accent.withValues(alpha: accent.a * _kLineAlphaFactor),
    );
    return Semantics(
      container: true,
      header: true,
      label: FluxerLocalizations.of(context).messageA11yDateDivider(formatted),
      excludeSemantics: true,
      child: Padding(
        padding: _kPadding,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: kDateDividerContentHeight,
          ),
          child: Row(
            children: [
              Expanded(child: line),
              Padding(
                padding: _kLabelPadding,
                child: Text(
                  formatted,
                  maxLines: 1,
                  softWrap: false,
                  style: context.textStyles.smallText.copyWith(
                    fontSize: _kLabelFontSize,
                    fontWeight: FontWeight.w500,
                    color: context.colors.textTertiary,
                  ),
                ),
              ),
              Expanded(child: line),
            ],
          ),
        ),
      ),
    );
  }
}
