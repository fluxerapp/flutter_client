import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/sheets/bottom_sheet.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/app_locale_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

void showTabLimitToast(WidgetRef ref) => ref
    .read(toastProvider.notifier)
    .show(
      FluxerToast(message: ref.read(appLocalizationsProvider).tabsLimitToast),
    );

void openRouteInBackgroundTab(WidgetRef ref, String route) {
  final OpenTabResult result = ref
      .read(locationTabsProvider.notifier)
      .openInBackground(route);
  if (result == OpenTabResult.limitReached) {
    showTabLimitToast(ref);
  }
}

Future<void> openNewLocationTab(WidgetRef ref) async {
  final BuildContext? context = rootNavigatorKey.currentContext;
  if (context == null || !context.mounted) {
    return;
  }
  if (ref.read(quickSwitcherProvider).isOpen) {
    await QuickSwitcherBottomSheet.toggle(context, ref);
    return;
  }
  if (ref.read(locationTabsProvider).atLimit) {
    showTabLimitToast(ref);
    return;
  }
  ref.read(locationTabsProvider.notifier).requestNewTab();
  await QuickSwitcherBottomSheet.show(context, ref);
}

Future<void> showLocationTabMenu(
  WidgetRef ref,
  LocationTab tab, {
  required Offset position,
}) async {
  final BuildContext? host = rootNavigatorKey.currentContext;
  if (host == null || !host.mounted) {
    return;
  }
  final FluxerLocalizations l10n = FluxerLocalizations.of(host);
  final LocationTabsState state = ref.read(locationTabsProvider);
  final LocationTabs tabs = ref.read(locationTabsProvider.notifier);
  final int index = state.tabs.indexWhere((LocationTab t) => t.id == tab.id);
  final bool hasOthers = state.tabs.any(
    (LocationTab other) => other.id != tab.id && !other.pinned,
  );
  final bool hasRight = state.tabs
      .skip(index + 1)
      .any((LocationTab other) => !other.pinned);
  await FluxerActionMenu.show(
    host,
    position: position,
    builder: (BuildContext context, VoidCallback close) {
      VoidCallback run(VoidCallback action) => () {
        close();
        action();
      };
      return <Widget>[
        FluxerMenuItem(
          label: tab.pinned ? l10n.tabsUnpin : l10n.tabsPin,
          icon: tab.pinned
              ? PhosphorIconsFill.pushPinSlash
              : PhosphorIconsFill.pushPin,
          onPressed: run(() => tabs.togglePin(tab.id)),
        ),
        FluxerMenuItem(
          label: l10n.tabsClose,
          icon: PhosphorIconsBold.x,
          enabled: state.canClose(tab.id, evenIfPinned: true),
          onPressed: run(() => tabs.close(tab.id, evenIfPinned: true)),
        ),
        FluxerMenuItem(
          label: l10n.tabsCloseOthers,
          enabled: hasOthers,
          onPressed: run(() => tabs.closeOthers(tab.id)),
        ),
        FluxerMenuItem(
          label: l10n.tabsCloseRight,
          enabled: hasRight,
          onPressed: run(() => tabs.closeToRight(tab.id)),
        ),
      ];
    },
  );
}
