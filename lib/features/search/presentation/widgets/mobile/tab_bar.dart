import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/search/domain/result_tab.dart';
import 'package:fluxer_app/features/search/presentation/widgets/mobile/tab_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelSearchTabBar extends StatelessWidget {
  const ChannelSearchTabBar({
    required this.selected,
    required this.total,
    required this.onSelect,
    super.key,
  });

  final SearchResultTab selected;
  final int? total;
  final ValueChanged<SearchResultTab> onSelect;

  static String _label(FluxerLocalizations l10n, SearchResultTab tab) =>
      switch (tab) {
        SearchResultTab.messages => l10n.channelSearchTabMessages,
        SearchResultTab.images => l10n.channelSearchTabImages,
        SearchResultTab.pins => l10n.channelSearchTabPins,
        SearchResultTab.links => l10n.channelSearchTabLinks,
        SearchResultTab.files => l10n.channelSearchTabFiles,
      };

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final int? count = total;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: context.colors.backgroundModifierAccent),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: context.layout.s4),
        child: Row(
          children: <Widget>[
            for (final SearchResultTab tab in SearchResultTab.values)
              ChannelSearchTabButton(
                key: ValueKey<String>('search-tab-${tab.name}'),
                label: tab == selected && count != null
                    ? l10n.channelSearchTabCount(_label(l10n, tab), count)
                    : _label(l10n, tab),
                selected: tab == selected,
                onTap: () => onSelect(tab),
              ),
          ],
        ),
      ),
    );
  }
}
