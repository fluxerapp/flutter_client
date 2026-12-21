import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/domain/location_tab_description.dart';
import 'package:fluxer_app/features/shell/domain/tab_split.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/split_view/header.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

class _Tabs extends LocationTabs {
  final List<String> calls = <String>[];

  @override
  LocationTabsState build() => const LocationTabsState(
    tabs: <LocationTab>[
      LocationTab(id: 'left', route: '/channels/1/2'),
      LocationTab(id: 'right', route: '/channels/1/3'),
    ],
    activeId: 'left',
    split: TabSplit(leftId: 'left', rightId: 'right'),
  );

  @override
  void openRightAsMain() => calls.add('main');

  @override
  void exitSplit() => calls.add('exit');
}

void main() {
  Future<_Tabs> pump(WidgetTester tester) async {
    final _Tabs tabs = _Tabs();
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [locationTabsProvider.overrideWith(() => tabs)],
        child: const Scaffold(
          body: Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: 480,
              child: SplitPaneHeader(
                tabId: 'right',
                description: LocationTabChannelDescription(
                  name: 'general',
                  type: ChannelType.guildText,
                ),
                label: 'general',
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    return tabs;
  }

  testWidgets('shows the conversation name as a heading', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pump(tester);
    expect(find.text('general'), findsOneWidget);
    expect(
      tester.getSemantics(find.text('general')),
      matchesSemantics(label: 'general', isHeader: true),
    );
    handle.dispose();
  });

  testWidgets('the buttons open as main view and exit split view', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final _Tabs tabs = await pump(tester);
    expect(find.bySemanticsLabel(testL10n.tabsSplitOptions), findsOneWidget);

    await tester.tap(find.bySemanticsLabel(testL10n.tabsSplitOpenAsMain));
    await tester.tap(find.bySemanticsLabel(testL10n.tabsSplitExit));
    await tester.pump();

    expect(tabs.calls, <String>['main', 'exit']);
    handle.dispose();
  });

  testWidgets('is as tall as the channel header', (tester) async {
    await pump(tester);
    final BuildContext context = tester.element(find.byType(SplitPaneHeader));
    expect(
      tester.getSize(find.byType(SplitPaneHeader)).height,
      context.layout.headerHeight,
    );
  });
}
