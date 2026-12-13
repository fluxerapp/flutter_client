import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class FavoritesEmptyState extends StatelessWidget {
  const FavoritesEmptyState({
    required this.icon,
    required this.title,
    this.text,
    this.action,
    super.key,
  });

  static const double _kIconSize = 56;
  static const double _kTitleSize = 20;
  static const double _kTextSize = 16;
  static const double _kTextMaxWidth = 280;

  final PhosphorIconData icon;
  final String title;
  final String? text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final String? text = this.text;
    final Widget? action = this.action;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) =>
          SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight.isFinite
                    ? constraints.maxHeight
                    : 0,
                minWidth: constraints.maxWidth,
              ),
              child: Padding(
                padding: EdgeInsets.all(layout.s6),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: layout.s2,
                  children: <Widget>[
                    ExcludeSemantics(
                      child: PhosphorIcon(
                        icon,
                        size: _kIconSize,
                        color: colors.textPrimaryMuted,
                      ),
                    ),
                    Semantics(
                      header: true,
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        style: context.textStyles.channelName.copyWith(
                          color: colors.textPrimary,
                          fontSize: _kTitleSize,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (text != null)
                      ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: _kTextMaxWidth,
                        ),
                        child: Text(
                          text,
                          textAlign: TextAlign.center,
                          style: context.textStyles.bodyMedium.copyWith(
                            color: colors.textSecondary,
                            fontSize: _kTextSize,
                          ),
                        ),
                      ),
                    if (action != null)
                      Padding(
                        padding: EdgeInsets.only(top: layout.s2),
                        child: action,
                      ),
                  ],
                ),
              ),
            ),
          ),
    );
  }
}
