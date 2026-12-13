import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/notifications/domain/inbox_tab.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/inbox_tab_redirect.dart';
import 'package:fluxer_app/features/notifications/providers/inbox_tab_request_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../../helpers/input_modality_override.dart';
import '../../../../helpers/pump_fluxer_app.dart';
import '../../../../helpers/wide_layout_test_sizes.dart';

const Key _pageKey = Key('page');
const Key _meKey = Key('me');

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  required bool favorites,
  required Size size,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final GoRouter router = GoRouter(
    initialLocation: RoutePaths.bookmarksPath,
    routes: <RouteBase>[
      GoRoute(
        path: RoutePaths.bookmarksPath,
        builder: (BuildContext context, GoRouterState state) =>
            const InboxTabRedirect(
              tab: InboxTab.bookmarks,
              child: SizedBox(key: _pageKey),
            ),
      ),
      GoRoute(
        path: RoutePaths.me,
        builder: (BuildContext context, GoRouterState state) =>
            const SizedBox(key: _meKey),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    pumpFluxerApp(
      overrides: [
        favoritesEnabledProvider.overrideWithValue(favorites),
        inputModalityOverride(touch: size.width < 600),
      ],
      child: MediaQuery(
        data: MediaQueryData(size: size),
        child: Router<Object>.withConfig(config: router),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return ProviderScope.containerOf(tester.element(find.byType(Router<Object>)));
}

void main() {
  testWidgets('desktop sends the bookmarks page to the inbox tab', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pump(
      tester,
      favorites: true,
      size: kDesktopTestViewportSize,
    );
    expect(find.byKey(_meKey), findsOneWidget);
    expect(container.read(inboxTabRequestProvider), InboxTab.bookmarks);
  });

  testWidgets('the page stays when favorites is off', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = await _pump(
      tester,
      favorites: false,
      size: kDesktopTestViewportSize,
    );
    expect(find.byKey(_pageKey), findsOneWidget);
    expect(container.read(inboxTabRequestProvider), isNull);
  });

  testWidgets('the page stays in the mobile layout', (
    WidgetTester tester,
  ) async {
    await _pump(tester, favorites: true, size: const Size(390, 844));
    expect(find.byKey(_pageKey), findsOneWidget);
  });
}
