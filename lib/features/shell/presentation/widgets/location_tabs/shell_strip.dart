import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/desktop/window/window.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/strip.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_enabled_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class ShellTabStrip extends ConsumerWidget {
  const ShellTabStrip({required this.child, required this.visible, super.key});

  static const double _kTouchSize = 44;
  static const double _kPointerSize = 28;
  static const double _kPointerRow = 36;

  final Widget child;
  final bool visible;

  static bool get _inTitlebar =>
      isFluxerDesktopOs && !desktopUsesNativeTitleBar;

  static bool isAvailable(BuildContext context, WidgetRef ref) =>
      ref.read(tabStripEnabledProvider) && _hasRoom(context);

  static bool showsTabs(BuildContext context) =>
      ProviderScope.containerOf(
        context,
        listen: false,
      ).read(locationTabsEnabledProvider) &&
      _hasRoom(context);

  static bool _hasRoom(BuildContext context) =>
      _inTitlebar || isWideLayout(context);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool shown =
        visible && !_inTitlebar && ref.watch(tabStripEnabledProvider);
    final bool touch = !isFluxerDesktopOs;
    return Column(
      children: <Widget>[
        if (shown)
          ColoredBox(
            color: context.colors.backgroundSecondary,
            child: SafeArea(
              bottom: false,
              child: SizedBox(
                height: touch ? _kTouchSize : _kPointerRow,
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(start: 8),
                  child: LocationTabStrip(
                    controlSize: touch ? _kTouchSize : _kPointerSize,
                    hitHeight: touch ? _kTouchSize : _kPointerRow,
                    showTabs: ref.watch(locationTabsEnabledProvider),
                    showNavigation: ref.watch(navigationButtonsEnabledProvider),
                    dragGap: 8,
                  ),
                ),
              ),
            ),
          ),
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: shown,
            child: child,
          ),
        ),
      ],
    );
  }
}
