import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/test_l10n.dart';

Widget _app(Widget child, {Size size = const Size(400, 800)}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    child: MediaQuery(
      data: MediaQueryData(size: size),
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(body: SingleChildScrollView(child: child)),
      ),
    ),
  );
}

void main() {
  group('FluxerReorderableMenuGroup', () {
    final List<String> labels = <String>[
      testL10n.selfAssignableRolesRolesLabel,
      testL10n.selfAssignableRolesRequiredRolesLabel,
      testL10n.selfAssignableRolesRoleLimitLabel,
    ];

    Widget group({
      required List<String> items,
      void Function(int, int)? onReorder,
    }) => FluxerReorderableMenuGroup(
      itemCount: items.length,
      onReorderItem: onReorder ?? (_, _) {},
      footer: <Widget>[
        FluxerBottomSheetMenuItem(
          label: testL10n.selfAssignableRolesAddRole,
          onTap: () {},
        ),
      ],
      itemBuilder: (BuildContext context, int index) =>
          FluxerBottomSheetMenuItem(
            key: ValueKey<String>(items[index]),
            label: items[index],
            onTap: () {},
          ),
    );

    testWidgets('renders items and footer separated by dividers', (
      tester,
    ) async {
      await tester.pumpWidget(_app(group(items: labels)));

      for (final String label in labels) {
        expect(find.text(label), findsOneWidget);
      }
      expect(find.text(testL10n.selfAssignableRolesAddRole), findsOneWidget);
      expect(find.byType(Divider), findsNWidgets(labels.length));
    });

    testWidgets('renders only the footer when there are no items', (
      tester,
    ) async {
      await tester.pumpWidget(_app(group(items: const <String>[])));

      expect(find.byType(ReorderableListView), findsNothing);
      expect(find.byType(Divider), findsNothing);
      expect(find.text(testL10n.selfAssignableRolesAddRole), findsOneWidget);
    });

    testWidgets('forwards reorders to the caller', (tester) async {
      final List<(int, int)> moves = <(int, int)>[];
      await tester.pumpWidget(
        _app(
          group(
            items: labels,
            onReorder: (int from, int to) => moves.add((from, to)),
          ),
        ),
      );

      final ReorderableListView list = tester.widget(
        find.byType(ReorderableListView),
      );
      list.onReorderItem!(0, 2);

      expect(moves, <(int, int)>[(0, 2)]);
    });

    testWidgets('marks rows as part of a menu group', (tester) async {
      late bool grouped;
      await tester.pumpWidget(
        _app(
          FluxerReorderableMenuGroup(
            itemCount: 0,
            onReorderItem: (_, _) {},
            footer: <Widget>[
              Builder(
                builder: (BuildContext context) {
                  grouped = FluxerMenuGroup.isGrouped(context);
                  return const SizedBox.shrink();
                },
              ),
            ],
            itemBuilder: (BuildContext context, int index) =>
                const SizedBox.shrink(),
          ),
        ),
      );

      expect(grouped, isTrue);
    });
  });

  group('FluxerBottomSheetMenuItem', () {
    testWidgets('semanticLabel replaces the spoken label', (tester) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      final String spoken = testL10n.selfAssignableRolesAddRoleToSection(2);
      await tester.pumpWidget(
        _app(
          FluxerMenuGroup(
            children: <Widget>[
              FluxerBottomSheetMenuItem(
                label: testL10n.selfAssignableRolesAddRole,
                semanticLabel: spoken,
                onTap: () {},
              ),
            ],
          ),
        ),
      );

      expect(find.bySemanticsLabel(spoken), findsOneWidget);
      expect(
        find.bySemanticsLabel(testL10n.selfAssignableRolesAddRole),
        findsNothing,
      );
      handle.dispose();
    });
  });

  group('FluxerSettingsCompactSelectRow', () {
    testWidgets('forceSheet keeps the sheet row on wide layouts', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1400, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final String label = testL10n.selfAssignableRolesRoleLimitLabel;

      Widget row({required bool forceSheet}) =>
          FluxerSettingsCompactSelectRow<int>(
            label: label,
            value: 0,
            forceSheet: forceSheet,
            items: <FluxerSelectItem<int>>[
              FluxerSelectItem<int>(
                value: 0,
                label: testL10n.selfAssignableRolesRolesLabel,
              ),
            ],
            onChanged: (_) {},
          );

      await tester.pumpWidget(
        _app(row(forceSheet: false), size: const Size(1400, 900)),
      );
      expect(find.byType(FluxerBottomSheetMenuItem), findsNothing);

      await tester.pumpWidget(
        _app(row(forceSheet: true), size: const Size(1400, 900)),
      );
      expect(find.byType(FluxerBottomSheetMenuItem), findsOneWidget);
    });
  });
}
