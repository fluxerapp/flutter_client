import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/desktop_settings_text.dart';
import 'package:fluxer_app/material_ui.dart';

class BookmarksStateMessage extends StatelessWidget {
  const BookmarksStateMessage({
    required this.icon,
    required this.title,
    this.description,
    this.action,
    this.liveRegion = false,
    this.scrollController,
    super.key,
  });

  final IconData icon;
  final String title;
  final String? description;
  final Widget? action;
  final bool liveRegion;
  final ScrollController? scrollController;

  static const double _kMinHeight = 400;
  static const double _kIconSize = 80;
  static const double _kGap = 4;
  static const double _kActionGap = 12;
  static const double _kHorizontalPadding = 16;

  @override
  Widget build(BuildContext context) {
    final String? description = this.description;
    final Widget? action = this.action;
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) =>
          SingleChildScrollView(
            controller: scrollController,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight.isFinite
                    ? constraints.maxHeight
                    : _kMinHeight,
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: _kHorizontalPadding,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    spacing: _kGap,
                    children: <Widget>[
                      ExcludeSemantics(
                        child: Icon(
                          icon,
                          size: _kIconSize,
                          color: context.colors.textPrimaryMuted,
                        ),
                      ),
                      Semantics(
                        header: true,
                        liveRegion: liveRegion,
                        child: Text(
                          title,
                          textAlign: TextAlign.center,
                          style: desktopSettingsTitleStyle(context),
                        ),
                      ),
                      if (description != null)
                        Text(
                          description,
                          textAlign: TextAlign.center,
                          style: desktopSettingsSubtitleStyle(context),
                        ),
                      if (action != null)
                        Padding(
                          padding: const EdgeInsets.only(top: _kActionGap),
                          child: action,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
    );
  }
}
