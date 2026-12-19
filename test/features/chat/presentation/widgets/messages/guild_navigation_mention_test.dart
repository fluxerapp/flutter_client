import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart';
import 'package:fluxer_app/core/router/route_names.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/topic_dialog.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/embeds/embed_rich.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_markdown.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_mention.dart';
import 'package:fluxer_app/features/chat/utils/embeds/gallery_utils.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/roles_view.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_roles_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../../../../../helpers/core_test_provider_overrides.dart';
import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/test_l10n.dart';
import '../../../../../helpers/wide_layout_test_sizes.dart';

const String _guildId = '100';
const String _channelId = '200';
const String _rolesMention = '<id:roles>';
const Key _rolesPageKey = ValueKey<String>('roles-page');

ThemeData _theme() {
  final colorTheme = buildDarkColorTheme();
  return buildFluxerTheme(
    colorTheme: colorTheme,
    textTheme: FluxerTextTheme.fromColors(colorTheme),
    layoutTheme: FluxerLayoutTheme.scaled(),
  );
}

Future<void> _pumpInChannel(
  WidgetTester tester, {
  required Widget child,
  required Size size,
  bool inGuild = true,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final FluxerDatabase database = openTestDatabase();
  if (inGuild) {
    await database.channelDao.upsertChannel(
      ChannelsCompanion.insert(
        id: _channelId,
        guildId: _guildId,
        name: 'general',
      ),
    );
  }
  final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    routes: <RouteBase>[
      ShellRoute(
        builder: (_, _, Widget page) => page,
        routes: <RouteBase>[
          GoRoute(
            path: '/',
            builder: (_, _) => Scaffold(body: Center(child: child)),
          ),
          GoRoute(
            path: RoutePaths.guildRoles(_guildId),
            builder: (_, _) => const SizedBox(key: _rolesPageKey),
          ),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: coreTestProviderOverrides(
        database: database,
        extra: [
          selfAssignableRolesEntryVisibleProvider.overrideWith(
            (ref, guildId) => guildId == _guildId,
          ),
          selfAssignableRolesProvider.overrideWith((ref, guildId) => null),
        ],
      ),
      child: MaterialApp.router(
        routerConfig: router,
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: _theme(),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Widget _app({required bool visible}) {
  return ProviderScope(
    overrides: [
      selfAssignableRolesEntryVisibleProvider.overrideWith(
        (ref, guildId) => visible,
      ),
    ],
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: _theme(),
      home: const Scaffold(
        body: Center(child: GuildNavigationMention(guildId: _guildId)),
      ),
    ),
  );
}

void main() {
  testWidgets('announces an interactive roles mention as a button', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(_app(visible: true));
    await tester.pumpAndSettle();

    expect(
      tester.getSemantics(
        find.bySemanticsLabel(testL10n.selfAssignableRolesPageTitle),
      ),
      isSemantics(
        label: testL10n.selfAssignableRolesPageTitle,
        hint: testL10n.selfAssignableRolesPageLinkHint,
        isButton: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('announces a plain label when the page is unavailable', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(_app(visible: false));
    await tester.pumpAndSettle();

    expect(
      tester.getSemantics(
        find.bySemanticsLabel(testL10n.selfAssignableRolesPageTitle),
      ),
      isSemantics(
        label: testL10n.selfAssignableRolesPageTitle,
        isButton: false,
        hasTapAction: false,
      ),
    );
    handle.dispose();
  });

  const Size mobile = Size(390, 844);
  const Widget message = MessageMarkdown(
    data: _rolesMention,
    channelId: _channelId,
  );

  testWidgets('a roles mention in a message opens the sheet on mobile', (
    WidgetTester tester,
  ) async {
    await _pumpInChannel(tester, child: message, size: mobile);

    await tester.tap(find.text(testL10n.selfAssignableRolesPageTitle));
    await tester.pumpAndSettle();

    final SelfAssignableRolesView view = tester.widget(
      find.byType(SelfAssignableRolesView),
    );
    expect(view.guildId, _guildId);
    expect(view.variant, SelfAssignableRolesViewVariant.sheet);
    expect(find.byKey(_rolesPageKey), findsNothing);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('a roles mention in a message opens the page on wide screens', (
    WidgetTester tester,
  ) async {
    await _pumpInChannel(tester, child: message, size: kWideTestViewportSize);

    await tester.tap(find.text(testL10n.selfAssignableRolesPageTitle));
    await tester.pumpAndSettle();

    expect(find.byKey(_rolesPageKey), findsOneWidget);
    expect(find.byType(SelfAssignableRolesView), findsNothing);
    await releaseTestWidgetTree(tester);
  });

  for (final (String part, Embed embed) in const <(String, Embed)>[
    ('title', Embed(type: EmbedType.rich, title: _rolesMention)),
    ('description', Embed(type: EmbedType.rich, description: _rolesMention)),
    (
      'field name',
      Embed(
        type: EmbedType.rich,
        fields: <EmbedField>[EmbedField(name: _rolesMention, value: 'Value')],
      ),
    ),
    (
      'field value',
      Embed(
        type: EmbedType.rich,
        fields: <EmbedField>[EmbedField(name: 'Field', value: _rolesMention)],
      ),
    ),
  ]) {
    testWidgets('a roles mention in an embed $part opens the page', (
      WidgetTester tester,
    ) async {
      await _pumpInChannel(
        tester,
        size: kWideTestViewportSize,
        child: EmbedRich(
          embed: embed,
          galleryIndex: EmbedGalleryIndex(<Embed>[embed]),
          embedIndex: 0,
          channelId: _channelId,
        ),
      );

      await tester.tap(find.text(testL10n.selfAssignableRolesPageTitle));
      await tester.pumpAndSettle();

      expect(find.byKey(_rolesPageKey), findsOneWidget);
      await releaseTestWidgetTree(tester);
    });
  }

  testWidgets('a roles mention in the topic dialog closes the dialog', (
    WidgetTester tester,
  ) async {
    await _pumpInChannel(
      tester,
      size: kWideTestViewportSize,
      child: Builder(
        builder: (BuildContext context) => TextButton(
          onPressed: () => unawaited(
            showChannelTopicDialog(
              context,
              channelName: 'general',
              topic: _rolesMention,
              channelId: _channelId,
            ),
          ),
          child: const Text('topic'),
        ),
      ),
    );
    await tester.tap(find.text('topic'));
    await tester.pumpAndSettle();

    await tester.tap(find.text(testL10n.selfAssignableRolesPageTitle));
    await tester.pumpAndSettle();

    expect(find.byKey(_rolesPageKey), findsOneWidget);
    expect(rootNavigatorKey.currentState!.canPop(), isFalse);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('a roles mention outside a community does nothing', (
    WidgetTester tester,
  ) async {
    await _pumpInChannel(
      tester,
      child: message,
      size: kWideTestViewportSize,
      inGuild: false,
    );

    await tester.tap(find.text(testL10n.selfAssignableRolesPageTitle));
    await tester.pumpAndSettle();

    expect(find.byKey(_rolesPageKey), findsNothing);
    expect(find.text(testL10n.selfAssignableRolesPageTitle), findsOneWidget);
    await releaseTestWidgetTree(tester);
  });
}
