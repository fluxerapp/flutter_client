import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/gateway/providers/gateway_event_providers.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/typing_indicator/avatar_overflow_badge.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/typing_indicator/avatar_slot.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/typing_indicator/fitted_label.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/typing_indicator_bar.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/friends/providers/blocked_user_ids_provider.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_typing_dots.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_markdown/fluxer_markdown.dart';
import 'package:material_ui/material_ui.dart' as material;
import 'package:visibility_detector/visibility_detector.dart';

import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/test_l10n.dart';

const String _kTyperUserId = 'user-1';

late ProviderContainer container;

Future<void> _pumpTypingIndicatorBar(
  WidgetTester tester, {
  required bool compact,
  Map<String, String> typers = const <String, String>{_kTyperUserId: 'Typer'},
  double? width,
  bool disableAnimations = true,
}) async {
  container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(_database),
      chatViewModelProvider.overrideWithValue(_chatState()),
      currentUserIdProvider.overrideWithValue('me'),
      contextualGuildIdProvider.overrideWithValue('guild-1'),
      blockedUserIdsProvider.overrideWithValue(const <String>{}),
      for (final MapEntry<String, String> typer in typers.entries)
        guildUserDisplayProvider((typer.key, 'guild-1')).overrideWith(
          (ref) => AsyncValue.data(
            GuildUserDisplay(
              displayName: typer.value,
              avatarUrl: null,
              avatarColor: null,
              accountDisplayName: typer.value,
            ),
          ),
        ),
    ],
  );
  addTearDown(container.dispose);

  final FluxerColorTheme colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: disableAnimations),
          child: Scaffold(
            body: Align(
              alignment: AlignmentDirectional.topStart,
              child: SizedBox(
                width: width,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TypingIndicatorBar(compact: compact),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
  for (final String userId in typers.keys) {
    _addTyper(userId);
  }
  await tester.pump();
}

void _addTyper(String userId) {
  container
      .read(typingIndicatorsProvider(readAccountUserId(container)).notifier)
      .addTyping('channel-1', userId);
}

void _clearTypers() {
  container
      .read(typingIndicatorsProvider(readAccountUserId(container)).notifier)
      .clearAll();
}

String _renderedLabel(WidgetTester tester) => tester
    .widget<material.Text>(
      find.descendant(
        of: find.byType(TypingIndicatorFittedLabel),
        matching: find.byType(material.Text),
      ),
    )
    .textSpan!
    .toPlainText();

Map<String, String> _typers(int count) => <String, String>{
  for (int i = 1; i <= count; i++) 'user-$i': 'Typer $i',
};

ChatViewState _chatState() {
  return const ChatViewState(
    channelId: 'channel-1',
    messages: <Message>[],
    replyingTo: null,
    replyMentioning: true,
    editingMessage: null,
    messageText: '',
    scrollToBottomSignal: 0,
    isLoading: false,
    isSyncingMessages: false,
    isLoadingMore: false,
    isLoadingNewer: false,
    hasMoreMessages: false,
    hasMoreNewerMessages: false,
    errorMessage: null,
  );
}

late FluxerDatabase _database;

void main() {
  setUp(() {
    _database = openTestDatabase();
  });

  setUp(() {
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  tearDown(() {
    VisibilityDetectorController.instance.updateInterval = const Duration(
      milliseconds: 500,
    );
  });

  testWidgets('wide typing indicator uses typing dots without pill chrome', (
    WidgetTester tester,
  ) async {
    await _pumpTypingIndicatorBar(tester, compact: false);

    expect(find.byType(FluxerTypingDots), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (Widget widget) =>
            widget is DecoratedBox &&
            widget.decoration is BoxDecoration &&
            (widget.decoration as BoxDecoration).borderRadius ==
                BorderRadius.circular(16),
      ),
      findsNothing,
    );
    _clearTypers();
  });

  testWidgets('typing indicator label avoids bounded text clipping', (
    WidgetTester tester,
  ) async {
    await _pumpTypingIndicatorBar(tester, compact: false);

    expect(find.textContaining('is typing'), findsOneWidget);
    expect(find.byType(FluxerBoundedTextClip), findsNothing);
    _clearTypers();
  });

  testWidgets('wide typing indicator uses circular avatar outline rings', (
    WidgetTester tester,
  ) async {
    await _pumpTypingIndicatorBar(tester, compact: false);

    expect(find.byType(TypingAvatarSlot), findsOneWidget);
    expect(find.byType(FluxerAvatar), findsOneWidget);
    expect(tester.getSize(find.byType(FluxerAvatar)), const Size.square(12));
    expect(
      tester
          .widgetList<DecoratedBox>(find.byType(DecoratedBox))
          .map((DecoratedBox box) => box.decoration)
          .whereType<BoxDecoration>()
          .where(
            (BoxDecoration decoration) =>
                decoration.shape == BoxShape.circle && decoration.color != null,
          )
          .length,
      greaterThan(0),
    );
    _clearTypers();
  });

  testWidgets('compact typing indicator keeps the typing dots', (
    WidgetTester tester,
  ) async {
    await _pumpTypingIndicatorBar(tester, compact: true);

    expect(find.byType(FluxerTypingDots), findsOneWidget);
    expect(find.byType(TypingAvatarSlot), findsOneWidget);
    _clearTypers();
  });

  testWidgets('three typers show three avatars without an overflow badge', (
    WidgetTester tester,
  ) async {
    await _pumpTypingIndicatorBar(tester, compact: false, typers: _typers(3));

    expect(find.byType(FluxerAvatar), findsNWidgets(3));
    expect(find.byType(TypingAvatarOverflowBadge), findsNothing);
    expect(
      find.text('Typer 1, Typer 2 and Typer 3 are typing...'),
      findsOneWidget,
    );
    _clearTypers();
  });

  testWidgets('four typers show two avatars and a +2 overflow badge', (
    WidgetTester tester,
  ) async {
    await _pumpTypingIndicatorBar(tester, compact: false, typers: _typers(4));

    expect(find.byType(FluxerAvatar), findsNWidgets(2));
    expect(find.byType(TypingAvatarOverflowBadge), findsOneWidget);
    expect(find.text('+2'), findsOneWidget);
    expect(find.text('Several people are typing...'), findsOneWidget);
    _clearTypers();
  });

  testWidgets('overflow badge caps the hidden count at 99', (
    WidgetTester tester,
  ) async {
    await _pumpTypingIndicatorBar(tester, compact: false, typers: _typers(120));

    expect(find.text('+99'), findsOneWidget);
    _clearTypers();
  });

  testWidgets('long names are truncated while the verb stays visible', (
    WidgetTester tester,
  ) async {
    await _pumpTypingIndicatorBar(
      tester,
      compact: false,
      width: 520,
      typers: <String, String>{
        'user-1': 'An extraordinarily long display name for testing',
        'user-2': 'Bo',
      },
    );

    final String text = _renderedLabel(tester);
    expect(text, contains('\u2026 and Bo are typing...'));
    expect(text, isNot(contains('for testing')));
    _clearTypers();
  });

  testWidgets('a single long name is truncated instead of hidden', (
    WidgetTester tester,
  ) async {
    await _pumpTypingIndicatorBar(
      tester,
      compact: false,
      width: 140,
      typers: <String, String>{
        'user-1': 'An extraordinarily long display name for testing',
      },
    );

    final String text = _renderedLabel(tester);
    expect(text, contains('\u2026 is typing...'));
    _clearTypers();
  });

  testWidgets('names that cannot fit fall back to the typer count', (
    WidgetTester tester,
  ) async {
    await _pumpTypingIndicatorBar(
      tester,
      compact: false,
      width: 200,
      typers: _typers(3),
    );

    expect(find.text('3 people are typing...'), findsOneWidget);
    _clearTypers();
  });

  testWidgets('crossing three typers animates the overflow badge in', (
    WidgetTester tester,
  ) async {
    await _pumpTypingIndicatorBar(
      tester,
      compact: false,
      typers: _typers(3),
      disableAnimations: false,
    );
    expect(find.byType(FluxerAvatar), findsNWidgets(3));

    _addTyper('user-4');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));

    expect(find.byType(TypingAvatarOverflowBadge), findsOneWidget);
    expect(find.byType(FluxerAvatar), findsNWidgets(3));
    final Opacity badgeOpacity = tester.widget<Opacity>(
      find
          .ancestor(
            of: find.byType(TypingAvatarOverflowBadge),
            matching: find.byType(Opacity),
          )
          .first,
    );
    expect(badgeOpacity.opacity, inExclusiveRange(0, 1));

    await tester.pumpAndSettle();
    expect(find.byType(FluxerAvatar), findsNWidgets(2));
    expect(
      find.ancestor(
        of: find.byType(TypingAvatarOverflowBadge),
        matching: find.byType(Opacity),
      ),
      findsNothing,
    );
    _clearTypers();
  });

  testWidgets(
    'typing indicator slides up when it appears and down when it leaves',
    (WidgetTester tester) async {
      await _pumpTypingIndicatorBar(
        tester,
        compact: false,
        typers: const <String, String>{},
        disableAnimations: false,
      );
      expect(find.byType(FluxerTypingDots), findsNothing);

      _addTyper(_kTyperUserId);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      final Finder slide = find
          .ancestor(
            of: find.byType(FluxerTypingDots),
            matching: find.byType(SlideTransition),
          )
          .first;
      expect(
        tester.widget<SlideTransition>(slide).position.value.dy,
        greaterThan(0),
      );

      await tester.pumpAndSettle();
      expect(tester.widget<SlideTransition>(slide).position.value, Offset.zero);

      _clearTypers();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.byType(FluxerTypingDots), findsOneWidget);
      expect(
        tester.widget<SlideTransition>(slide).position.value.dy,
        greaterThan(0),
      );

      await tester.pumpAndSettle();
      expect(find.byType(FluxerTypingDots), findsNothing);
      await releaseTestWidgetTree(tester);
    },
  );
}
