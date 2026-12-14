// Root ProviderScope built by a helper; the lint only exempts a
// ProviderScope written inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:drift/drift.dart' show Value;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase, MembersCompanion, UsersCompanion;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/instance/well_known_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_bar/mention_icon.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_bar/mention_pill.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_bar/mention_tooltip.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/reply_preview.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/services/guild_member_hydration_service.dart';

import '../../../../../../helpers/fake_well_known.dart';
import '../../../../../../helpers/input_modality_override.dart';
import '../../../../../../helpers/instance_runtime_config_override.dart';
import '../../../../../../helpers/noop_guild_member_hydration_service.dart';
import '../../../../../../helpers/open_test_database.dart';
import '../../../../../../helpers/test_l10n.dart';

const String _kAuthorId = '1001';
const String _kGuildId = 'g1';
const String _kAuthorName = 'Sample User';

late FluxerDatabase _database;

void main() {
  setUp(() {
    _database = openTestDatabase();
  });

  group('desktop pill', () {
    testWidgets('a strict preference locks the toggle and warns first', (
      tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await _seed(userFlags: 1);
      await _pump(tester, desktop: true, mentioning: true);

      expect(_lockColor(tester), _colors.statusDanger);
      expect(_tooltipLines(tester, find.byType(ReplyMentionPill)), <String>[
        testL10n.chatReplyMentionWantsMentionTooltip(_kAuthorName),
        testL10n.chatReplyMentionConfirmTurnOffTooltip,
        testL10n.chatReplyMentionDisableTooltip,
      ]);
      expect(
        tester.getSemantics(_toggleSemantics()).hint,
        '${testL10n.chatReplyMentionWantsMentionTooltip(_kAuthorName)} '
        '${testL10n.chatReplyMentionConfirmTurnOffTooltip}',
      );
      await releaseTestWidgetTree(tester);
      semantics.dispose();
    });

    testWidgets('an overridden strict preference mutes the lock', (
      tester,
    ) async {
      await _seed(userFlags: 1);
      await _pump(tester, desktop: true, mentioning: false);

      expect(_lockColor(tester), _colors.textPrimaryMuted);
      expect(_tooltipLines(tester, find.byType(ReplyMentionPill)), <String>[
        testL10n.chatReplyMentionWantsMentionTooltip(_kAuthorName),
        testL10n.chatReplyMentionEnableTooltip,
      ]);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('a preference without a warning shows no lock', (tester) async {
      await _seed(userFlags: 5);
      await _pump(tester, desktop: true, mentioning: true);

      expect(_lock(), findsNothing);
      expect(_tooltipLines(tester, find.byType(ReplyMentionPill)), <String>[
        testL10n.chatReplyMentionLikesMentionTooltip(_kAuthorName),
        testL10n.chatReplyMentionDisableTooltip,
      ]);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('no preference keeps the plain toggle', (tester) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await _seed();
      await _pump(tester, desktop: true, mentioning: true);

      expect(_lock(), findsNothing);
      expect(_tooltipLines(tester, find.byType(ReplyMentionPill)), <String>[
        testL10n.chatReplyMentionDisableTooltip,
      ]);
      expect(tester.getSemantics(_toggleSemantics()).hint, isEmpty);
      await releaseTestWidgetTree(tester);
      semantics.dispose();
    });

    testWidgets('the community preference wins over the account one', (
      tester,
    ) async {
      await _seed(userFlags: 5, memberFlags: 2);
      await _pump(tester, desktop: true, mentioning: true);

      expect(_lockColor(tester), _colors.textPrimaryMuted);
      expect(
        _tooltipLines(tester, find.byType(ReplyMentionPill)).first,
        testL10n.chatReplyMentionWantsNoMentionTooltip(_kAuthorName),
      );
      await releaseTestWidgetTree(tester);
    });
  });

  group('touch', () {
    testWidgets('mobile header shows the lock and confirms the override', (
      tester,
    ) async {
      await _seed(userFlags: 2);
      final List<bool> toggles = <bool>[];
      await _pump(
        tester,
        desktop: false,
        mentioning: false,
        onToggle: toggles.add,
      );

      expect(_lockColor(tester), _colors.statusDanger);
      expect(_tooltipLines(tester, _mentionTooltip()), <String>[
        testL10n.chatReplyMentionWantsNoMentionTooltip(_kAuthorName),
        testL10n.chatReplyMentionConfirmTurnOnTooltip,
        testL10n.chatReplyMentionEnableTooltip,
      ]);

      await tester.tap(find.text(testL10n.chatReplyMentionOff));
      await tester.pumpAndSettle();
      expect(find.text(testL10n.chatReplyMentionOverrideTitle), findsOneWidget);
      expect(toggles, isEmpty);

      await tester.tap(find.text(testL10n.chatReplyMentionIgnorePreference));
      await tester.pumpAndSettle();
      expect(toggles, <bool>[true]);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('a preference without a warning toggles straight away', (
      tester,
    ) async {
      await _seed(userFlags: 6);
      final List<bool> toggles = <bool>[];
      await _pump(
        tester,
        desktop: false,
        mentioning: false,
        onToggle: toggles.add,
      );

      expect(_lock(), findsNothing);
      await tester.tap(find.text(testL10n.chatReplyMentionOff));
      await tester.pumpAndSettle();
      expect(find.text(testL10n.chatReplyMentionOverrideTitle), findsNothing);
      expect(toggles, <bool>[true]);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('wide touch layout keeps the lock', (tester) async {
      await _seed(userFlags: 1);
      await _pump(tester, desktop: false, wide: true, mentioning: true);

      expect(find.byType(ReplyMentionPill), findsNothing);
      expect(_lockColor(tester), _colors.statusDanger);
      await releaseTestWidgetTree(tester);
    });
  });
}

final FluxerColorTheme _colors = buildDarkColorTheme();

Finder _lock() => find.byKey(const ValueKey<String>('reply-mention-lock'));

Color? _lockColor(WidgetTester tester) => tester
    .widget<PhosphorIcon>(
      find.descendant(of: _lock(), matching: find.byType(PhosphorIcon)),
    )
    .color;

Finder _mentionTooltip() => find.ancestor(
  of: find.byType(ReplyMentionIcon),
  matching: find.byType(FluxerTooltip),
);

Finder _toggleSemantics() =>
    find.bySemanticsLabel(testL10n.chatReplyMentionAccessibilityLabel);

List<String> _tooltipLines(WidgetTester tester, Finder scope) {
  final FluxerTooltip tooltip = tester.widget<FluxerTooltip>(
    find
        .descendant(
          of: scope,
          matching: find.byType(FluxerTooltip),
          matchRoot: true,
        )
        .first,
  );
  return (tooltip.richMessage! as ReplyMentionTooltipContent).lines;
}

Future<void> _seed({int? userFlags, int? memberFlags}) async {
  await _database.userDao.upsertUser(
    UsersCompanion.insert(
      id: _kAuthorId,
      username: 'sample',
      globalName: const Value(_kAuthorName),
      mentionFlags: Value(userFlags),
    ),
  );
  if (memberFlags != null) {
    await _database.memberDao.upsertMember(
      MembersCompanion.insert(
        userId: _kAuthorId,
        guildId: _kGuildId,
        mentionFlags: Value(memberFlags),
      ),
    );
  }
}

Future<void> _pump(
  WidgetTester tester, {
  required bool desktop,
  required bool mentioning,
  bool wide = false,
  ValueChanged<bool>? onToggle,
}) async {
  tester.view.physicalSize = desktop || wide
      ? const Size(1200, 800)
      : const Size(390, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        fluxerDatabaseProvider.overrideWithValue(_database),
        currentUserIdProvider.overrideWithValue('me'),
        guildMemberHydrationServiceProvider.overrideWithValue(
          NoopGuildMemberHydrationService(database: _database),
        ),
        inputModalityOverride(touch: !desktop),
        wellKnownProvider.overrideWith(FakeWellKnown.new),
        instanceRuntimeConfigOverride(),
      ],
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: _colors,
          textTheme: FluxerTextTheme.fromColors(_colors),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(
          body: Align(
            alignment: Alignment.bottomCenter,
            child: ReplyInputBar(
              replyTo: Message(
                id: 'parent-1',
                channelId: 'channel-1',
                authorId: _kAuthorId,
                authorName: _kAuthorName,
                content: 'hello',
                timestamp: DateTime.utc(2026),
              ),
              guildId: _kGuildId,
              shouldReplyMention: mentioning,
              onToggleMention: onToggle ?? (_) {},
              onCancel: () {},
              wideComposerAction: desktop || wide,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}
