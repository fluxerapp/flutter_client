import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class BookmarkPoll extends StatelessWidget {
  const BookmarkPoll({required this.question, super.key});

  final String question;

  static const double _kLabelFontSize = 12;
  static const double _kLabelLineHeight = 16;
  static const double _kQuestionFontSize = 15;
  static const double _kQuestionLineHeight = 22;
  static const double _kIconSize = 14;
  static const double _kIconGap = 4;
  static const double _kGap = 8;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final TextStyle labelStyle = context.textStyles.bodySmall.copyWith(
      fontSize: _kLabelFontSize,
      height: _kLabelLineHeight / _kLabelFontSize,
      fontWeight: FontWeight.w500,
      color: colors.textPrimaryMuted,
    );
    final TextStyle questionStyle = context.textStyles.bodyMedium.copyWith(
      fontSize: _kQuestionFontSize,
      height: _kQuestionLineHeight / _kQuestionFontSize,
      fontWeight: FontWeight.w500,
      color: colors.textPrimary,
    );
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            height: _kQuestionLineHeight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                ExcludeSemantics(
                  child: Icon(
                    PhosphorIconsFill.chartBarHorizontal,
                    size: _kIconSize,
                    color: colors.textPrimaryMuted,
                  ),
                ),
                const SizedBox(width: _kIconGap),
                Text(l10n.bookmarksPoll, style: labelStyle),
              ],
            ),
          ),
          const SizedBox(width: _kGap),
          Expanded(child: Text(question, style: questionStyle)),
        ],
      ),
    );
  }
}
