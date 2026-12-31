import 'package:fluxer_app/features/settings/presentation/widgets/media_cache/clear_row.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/media_cache/keep_select.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/media_cache/limit_select.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart'
    show isMobileLayout;
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class MediaCacheSection extends StatelessWidget {
  const MediaCacheSection({super.key});

  static const List<Widget> _kRows = <Widget>[
    MediaCacheLimitSelect(),
    MediaCacheKeepSelect(),
    MediaCacheClearRow(),
  ];

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerSettingsSection(
      sectionId: 'advanced-settings-media-cache',
      title: l10n.advancedSettingsCategoryMediaCache,
      description: l10n.advancedSettingsMediaCacheSectionDescription,
      children: isMobileLayout(context)
          ? const <Widget>[FluxerMenuGroup(children: _kRows)]
          : _kRows,
    );
  }
}
