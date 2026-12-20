import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/new_tab_click_area.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_enabled_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/pump_fluxer_app.dart';

class _Tabs extends LocationTabs {
  final List<String> opened = <String>[];

  @override
  LocationTabsState build() => const LocationTabsState();

  @override
  OpenTabResult openInBackground(String route) {
    opened.add(route);
    return OpenTabResult.opened;
  }
}

void main() {
  late _Tabs tabs;
  late int taps;

  Future<void> pump(
    WidgetTester tester, {
    bool tabsShown = true,
    String? route = '/channels/1/2',
    Future<String?> Function()? resolve,
  }) async {
    tabs = _Tabs();
    taps = 0;
    final Widget child = FluxerTappable(
      onTap: () => taps++,
      semanticLabel: 'row',
      builder: (_, _) => const SizedBox(width: 200, height: 40),
    );
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          locationTabsEnabledProvider.overrideWithValue(tabsShown),
          locationTabsProvider.overrideWith(() => tabs),
        ],
        child: Scaffold(
          body: Center(
            child: resolve == null
                ? NewTabClickArea(route: route, child: child)
                : NewTabClickArea.resolved(resolve: resolve, child: child),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  Future<void> click(WidgetTester tester, {int buttons = kPrimaryButton}) =>
      tester.tap(
        find.byType(FluxerTappable),
        buttons: buttons,
        kind: PointerDeviceKind.mouse,
      );

  Future<void> clickWithModifier(WidgetTester tester) async {
    final LogicalKeyboardKey key =
        debugDefaultTargetPlatformOverride == TargetPlatform.macOS
        ? LogicalKeyboardKey.metaLeft
        : LogicalKeyboardKey.controlLeft;
    await tester.sendKeyDownEvent(key);
    await click(tester);
    await tester.sendKeyUpEvent(key);
  }

  testWidgets('a plain click keeps its meaning', (tester) async {
    await pump(tester);
    await click(tester);
    await tester.pump();
    expect(taps, 1);
    expect(tabs.opened, isEmpty);
  });

  testWidgets('middle click and the command key open a tab', (tester) async {
    await pump(tester);
    await click(tester, buttons: kMiddleMouseButton);
    await clickWithModifier(tester);
    await tester.pump();
    expect(taps, 0);
    expect(tabs.opened, <String>['/channels/1/2', '/channels/1/2']);
  }, variant: TargetPlatformVariant.desktop());

  testWidgets('looks up the place only when it is needed', (tester) async {
    int lookups = 0;
    await pump(
      tester,
      resolve: () async {
        lookups++;
        return '/channels/3/4';
      },
    );
    await click(tester);
    expect(lookups, 0);
    await click(tester, buttons: kMiddleMouseButton);
    await tester.pump();
    expect(lookups, 1);
    expect(tabs.opened, <String>['/channels/3/4']);
  });

  testWidgets('a link inside a row opens only the link', (tester) async {
    tabs = _Tabs();
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          locationTabsEnabledProvider.overrideWithValue(true),
          locationTabsProvider.overrideWith(() => tabs),
        ],
        child: const Scaffold(
          body: NewTabClickArea(
            route: '/channels/1/row',
            child: Center(
              child: NewTabClickArea(
                route: '/channels/1/link',
                child: Text('link'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(
      find.text('link'),
      buttons: kMiddleMouseButton,
      kind: PointerDeviceKind.mouse,
    );
    await tester.pump();
    expect(tabs.opened, <String>['/channels/1/link']);
  });

  testWidgets('does nothing special without tabs or a route', (tester) async {
    await pump(tester, tabsShown: false);
    await clickWithModifier(tester);
    expect(taps, 1);
    expect(tabs.opened, isEmpty);

    await tester.pumpWidget(const SizedBox.shrink());
    await pump(tester, route: null);
    await clickWithModifier(tester);
    expect(taps, 1);
    expect(tabs.opened, isEmpty);
  });
}
