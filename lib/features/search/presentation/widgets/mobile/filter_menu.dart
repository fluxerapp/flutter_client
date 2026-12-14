import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/domain/sort_filter.dart';
import 'package:fluxer_app/features/search/domain/token_kind.dart';
import 'package:fluxer_app/features/search/utils/autocomplete.dart';
import 'package:fluxer_app/features/search/utils/icons.dart';
import 'package:fluxer_app/features/search/utils/labels.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> showChannelSearchFilterMenu(
  BuildContext context, {
  required bool isGuildChannel,
  required bool hidePersonalInformation,
  required MessageSearchSortFilter sort,
  required MessageSearchScopeFilter scope,
  required ValueChanged<SearchTokenKind> onFilter,
  required ValueChanged<MessageSearchSortFilter> onSort,
  required ValueChanged<MessageSearchScopeFilter> onScope,
}) => FluxerBottomSheet.show<void>(
  context,
  variant: FluxerBottomSheetVariant.menu,
  builder: (BuildContext sheetContext, VoidCallback close) {
    void pick(VoidCallback action) {
      Navigator.of(sheetContext).pop();
      action();
    }

    return ChannelSearchFilterMenu(
      isGuildChannel: isGuildChannel,
      hidePersonalInformation: hidePersonalInformation,
      sort: sort,
      scope: scope,
      onFilter: (SearchTokenKind kind) => pick(() => onFilter(kind)),
      onSort: (MessageSearchSortFilter value) => pick(() => onSort(value)),
      onScope: (MessageSearchScopeFilter value) => pick(() => onScope(value)),
    );
  },
);

class ChannelSearchFilterMenu extends StatelessWidget {
  const ChannelSearchFilterMenu({
    required this.isGuildChannel,
    required this.hidePersonalInformation,
    required this.sort,
    required this.scope,
    required this.onFilter,
    required this.onSort,
    required this.onScope,
    super.key,
  });

  final bool isGuildChannel;
  final bool hidePersonalInformation;
  final MessageSearchSortFilter sort;
  final MessageSearchScopeFilter scope;
  final ValueChanged<SearchTokenKind> onFilter;
  final ValueChanged<MessageSearchSortFilter> onSort;
  final ValueChanged<MessageSearchScopeFilter> onScope;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return ListView(
      shrinkWrap: true,
      padding: FluxerBottomSheet.scrollViewPadding(context),
      children: <Widget>[
        FluxerBottomSheetGroupColumn(
          children: <Widget>[
            FluxerBottomSheetSection(
              title: l10n.channelSearchFilterMenuTitle,
              child: FluxerMenuGroup(
                children: <Widget>[
                  for (final SearchTokenKind kind in searchMenuFilters(
                    isGuildChannel: isGuildChannel,
                    hidePersonalInformation: hidePersonalInformation,
                  ))
                    FluxerBottomSheetMenuItem(
                      key: ValueKey<String>('search-menu-${kind.key}'),
                      label: searchFilterLabel(l10n, kind),
                      icon: searchFilterIcon(kind),
                      onTap: () => onFilter(kind),
                    ),
                ],
              ),
            ),
            FluxerBottomSheetSection(
              title: l10n.channelDetailsSearchSortBy,
              child: FluxerMenuGroup(
                children: <Widget>[
                  for (final MessageSearchSortFilter value
                      in MessageSearchSortFilter.values)
                    FluxerBottomSheetMenuItem(
                      label: searchSortLabel(l10n, value),
                      icon: searchSortIcon(value),
                      isSelected: value == sort,
                      onTap: () => onSort(value),
                    ),
                ],
              ),
            ),
            FluxerBottomSheetSection(
              title: l10n.channelDetailsSearchIn,
              child: FluxerMenuGroup(
                children: <Widget>[
                  for (final MessageSearchScopeFilter value
                      in searchScopeOptions(isGuildChannel: isGuildChannel))
                    FluxerBottomSheetMenuItem(
                      label: searchScopeLabel(
                        l10n,
                        value,
                        isGuildChannel: isGuildChannel,
                      ),
                      icon: searchScopeIcon(value),
                      isSelected: value == scope,
                      onTap: () => onScope(value),
                    ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
