import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/quick_switcher/domain/scope.dart';
import 'package:fluxer_app/features/quick_switcher/domain/sheet_tab.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/desktop/body.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/widgets/sheet/body.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_open_surface.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class QuickSwitcherBottomSheet {
  QuickSwitcherBottomSheet._();

  static final FluxerOpenSurface _surface = FluxerOpenSurface();

  static bool closeIfOpen() => _surface.closeIfOpen();

  static Future<void> toggle(
    BuildContext context,
    WidgetRef ref, {
    QuickSwitcherScope scope = QuickSwitcherScope.all,
  }) => _surface.toggle(() => show(context, ref, scope: scope));

  static Future<void> show(
    BuildContext context,
    WidgetRef ref, {
    QuickSwitcherScope scope = QuickSwitcherScope.all,
    QuickSwitcherSheetTab initialTab = QuickSwitcherSheetTab.search,
  }) {
    final l10n = FluxerLocalizations.of(context);
    ref.read(quickSwitcherProvider.notifier)
      ..open(l10n, scope: scope)
      ..setActiveTab(initialTab);
    VoidCallback closeWith(VoidCallback close) {
      void closeSheet() {
        ref.read(quickSwitcherProvider.notifier).close();
        close();
      }

      _surface.activeClose = closeSheet;
      return closeSheet;
    }

    final Future<void> sheet = usesDesktopPointerUi(context)
        ? FluxerBottomSheet.show<void>(
            context,
            useRootNavigator: true,
            desktop: const FluxerDesktopPresentation(
              surface: FluxerDesktopSurface.modal,
              width: QuickSwitcherDesktopBody.kWidth,
              borderRadius: 12,
            ),
            builder: (BuildContext sheetContext, VoidCallback close) =>
                QuickSwitcherDesktopBody(onClose: closeWith(close)),
          )
        : FluxerBottomSheet.showScrollable<void>(
            context,
            useRootNavigator: true,
            minChildSize: 0.5,
            builder: (sheetContext, scrollController, close) {
              return QuickSwitcherSheetBody(
                scrollController: scrollController,
                onClose: closeWith(close),
              );
            },
          );
    return _surface.present(
      () => sheet.whenComplete(() {
        if (ref.read(quickSwitcherProvider).isOpen) {
          ref.read(quickSwitcherProvider.notifier).close();
        }
      }),
    );
  }
}
