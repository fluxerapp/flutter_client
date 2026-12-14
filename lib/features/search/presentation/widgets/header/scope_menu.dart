import 'package:fluxer_app/features/search/domain/scope_filter.dart';
import 'package:fluxer_app/features/search/utils/icons.dart';
import 'package:fluxer_app/features/search/utils/labels.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

Future<MessageSearchScopeFilter?> showHeaderSearchScopeMenu(
  BuildContext context, {
  required Rect anchorRect,
  required bool isGuildChannel,
  required MessageSearchScopeFilter current,
}) {
  final List<MessageSearchScopeFilter> options = searchScopeOptions(
    isGuildChannel: isGuildChannel,
  );
  return usesDesktopPointerUi(context)
      ? _showActionMenu(
          context,
          anchorRect: anchorRect,
          options: options,
          isGuildChannel: isGuildChannel,
          current: current,
        )
      : _showBottomSheet(
          context,
          options: options,
          isGuildChannel: isGuildChannel,
          current: current,
        );
}

Future<MessageSearchScopeFilter?> _showActionMenu(
  BuildContext context, {
  required Rect anchorRect,
  required List<MessageSearchScopeFilter> options,
  required bool isGuildChannel,
  required MessageSearchScopeFilter current,
}) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final bool isRtl = Directionality.of(context) == TextDirection.rtl;
  MessageSearchScopeFilter? selected;
  await FluxerActionMenu.show(
    context,
    position: anchorRect.bottomCenter,
    anchorRect: anchorRect,
    placement: isRtl
        ? FluxerDesktopPlacement.belowStart
        : FluxerDesktopPlacement.belowEnd,
    builder: (BuildContext menuContext, VoidCallback close) => <Widget>[
      for (final MessageSearchScopeFilter value in options)
        FluxerMenuRadioItem(
          label: searchScopeLabel(l10n, value, isGuildChannel: isGuildChannel),
          icon: searchScopeIcon(value),
          isSelected: current == value,
          onPressed: () {
            selected = value;
            close();
          },
        ),
    ],
  );
  return selected;
}

Future<MessageSearchScopeFilter?> _showBottomSheet(
  BuildContext context, {
  required List<MessageSearchScopeFilter> options,
  required bool isGuildChannel,
  required MessageSearchScopeFilter current,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return FluxerBottomSheet.show<MessageSearchScopeFilter>(
    context,
    title: l10n.channelDetailsSearchIn,
    variant: FluxerBottomSheetVariant.menu,
    builder: (BuildContext sheetContext, VoidCallback close) {
      return FluxerBottomSheetContent(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            for (final MessageSearchScopeFilter value in options)
              ListTile(
                leading: PhosphorIcon(searchScopeIcon(value)),
                title: Text(
                  searchScopeLabel(l10n, value, isGuildChannel: isGuildChannel),
                ),
                subtitle: Text(
                  searchScopeDescription(
                    l10n,
                    value,
                    isGuildChannel: isGuildChannel,
                  ),
                ),
                selected: current == value,
                onTap: () => Navigator.of(sheetContext).pop(value),
              ),
          ],
        ),
      );
    },
  );
}
