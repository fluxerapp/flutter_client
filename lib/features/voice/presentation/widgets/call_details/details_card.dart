import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

class CallDetailsCard extends StatelessWidget {
  const CallDetailsCard({
    required this.title,
    required this.children,
    this.note,
    this.isList = false,
    super.key,
  });

  static const double _kTitleSize = 11;
  static const double _kNoteSize = 12;
  static const double _kFillWeight = 0.55;

  final String title;
  final String? note;
  final bool isList;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final bool inSheet = FluxerBottomSheet.isInSheet(context);
    return Container(
      padding: EdgeInsets.symmetric(vertical: inSheet ? layout.s3 : layout.s2),
      decoration: BoxDecoration(
        color: inSheet
            ? FluxerBottomSheet.cardColorOf(context)
            : fluxerCssColorMix(
                colors.backgroundModifierHover,
                Colors.transparent,
                _kFillWeight,
              ),
        borderRadius: inSheet ? layout.radiusXxl : layout.radiusLg,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: layout.s2,
        children: <Widget>[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: layout.s3),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              spacing: layout.s2,
              children: <Widget>[
                Expanded(
                  child: Semantics(
                    header: true,
                    label: title,
                    excludeSemantics: true,
                    child: Text(
                      title.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.smallText.copyWith(
                        fontSize: _kTitleSize,
                        height: 16 / _kTitleSize,
                        fontWeight: FontWeight.w700,
                        letterSpacing: _kTitleSize * 0.02,
                        color: colors.textTertiary,
                      ),
                    ),
                  ),
                ),
                if (note case final String note)
                  Flexible(
                    child: Text(
                      note,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyles.timestamp.copyWith(
                        fontSize: _kNoteSize,
                        height: 16 / _kNoteSize,
                        color: colors.textTertiary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isList ? layout.s1 : layout.s3,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}
