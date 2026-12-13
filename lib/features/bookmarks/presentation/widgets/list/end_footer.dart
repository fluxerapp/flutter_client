import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/desktop_settings_text.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class BookmarksEndFooter extends StatelessWidget {
  const BookmarksEndFooter({super.key});

  static const double _kMinHeight = 200;
  static const double _kIconSize = 48;
  static const double _kGap = 8;
  static const double _kTextGap = 4;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _kMinHeight),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: _kGap,
          children: <Widget>[
            ExcludeSemantics(
              child: Icon(
                PhosphorIconsFill.flagCheckered,
                size: _kIconSize,
                color: context.colors.textPrimaryMuted,
              ),
            ),
            MergeSemantics(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                spacing: _kTextGap,
                children: <Widget>[
                  Text(
                    l10n.bookmarksEndTitle,
                    textAlign: TextAlign.center,
                    style: desktopSettingsTitleStyle(context),
                  ),
                  Text(
                    l10n.bookmarksEndText,
                    textAlign: TextAlign.center,
                    style: desktopSettingsSubtitleStyle(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
