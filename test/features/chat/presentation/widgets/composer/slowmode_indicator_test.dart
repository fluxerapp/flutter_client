import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/slowmode_indicator.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_immunity_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_tracker.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../../../../helpers/test_l10n.dart';

Widget _slowmodeTestApp({
  required ProviderContainer container,
  required Widget child,
}) {
  final FluxerColorTheme colorTheme = buildDarkColorTheme();
  return UncontrolledProviderScope(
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
      home: Builder(
        builder: (BuildContext context) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: Scaffold(body: child),
        ),
      ),
    ),
  );
}

ProviderContainer _makeSlowmodeContainer() {
  final ProviderContainer container = ProviderContainer(
    overrides: [
      chatViewModelProvider.overrideWithValue(_chatState()),
      channelByIdProvider('channel-1').overrideWith(
        (ref) => Stream<Channel?>.value(
          const Channel(
            id: 'channel-1',
            guildId: 'guild-1',
            name: 'general',
            rateLimitPerUser: 30,
          ),
        ),
      ),
      isSlowmodeImmuneProvider(
        'channel-1',
      ).overrideWith((ref) => Future<bool>.value(false)),
    ],
  );
  addTearDown(container.dispose);
  return container;
}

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

void main() {
  testWidgets('wide slowmode indicator does not show immune while loading', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = ProviderContainer(
      overrides: [
        chatViewModelProvider.overrideWithValue(_chatState()),
        channelByIdProvider('channel-1').overrideWith(
          (ref) => Stream<Channel?>.value(
            const Channel(
              id: 'channel-1',
              guildId: 'guild-1',
              name: 'general',
              rateLimitPerUser: 30,
            ),
          ),
        ),
        isSlowmodeImmuneProvider(
          'channel-1',
        ).overrideWith((ref) => Completer<bool>().future),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      _slowmodeTestApp(container: container, child: const SlowmodeIndicator()),
    );
    await tester.pump();

    expect(find.byIcon(PhosphorIconsFill.clock), findsOneWidget);
    await tester.longPress(find.byIcon(PhosphorIconsFill.clock));
    await tester.pumpAndSettle();
    expect(
      find.text('Slowmode is set to 30 sec for this channel.'),
      findsOneWidget,
    );
    expect(find.textContaining('immune'), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });

  testWidgets('wide slowmode indicator falls back to the duration label', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer container = _makeSlowmodeContainer();
    await tester.pumpWidget(
      _slowmodeTestApp(container: container, child: const SlowmodeIndicator()),
    );
    await tester.pumpAndSettle();

    expect(find.text('Slowmode is enabled'), findsNothing);
    expect(find.text('30 sec'), findsOneWidget);
    expect(find.bySemanticsLabel('Slowmode is enabled'), findsOneWidget);
    expect(find.byIcon(PhosphorIconsFill.clock), findsOneWidget);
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
    expect(find.byType(FluxerTooltip), findsOneWidget);
    await tester.longPress(find.text('30 sec'));
    await tester.pumpAndSettle();
    expect(
      find.text('Slowmode is set to 30 sec for this channel.'),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    semantics.dispose();
  });

  testWidgets('wide slowmode indicator shows the active countdown', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    final ProviderContainer container = _makeSlowmodeContainer();
    container
        .read(slowmodeTrackerProvider.notifier)
        .updateCooldownRemaining('channel-1', 30_000);
    await tester.pumpWidget(
      _slowmodeTestApp(container: container, child: const SlowmodeIndicator()),
    );
    await tester.pumpAndSettle();

    expect(find.text('00:30'), findsOneWidget);
    expect(find.bySemanticsLabel('Slowmode is active (00:30)'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    semantics.dispose();
  });

  testWidgets(
    'wide slowmode indicator shows only the clock when space runs out',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(120, 600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final ProviderContainer container = _makeSlowmodeContainer();
      await tester.pumpWidget(
        _slowmodeTestApp(
          container: container,
          child: const SlowmodeIndicator(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(PhosphorIconsFill.clock), findsOneWidget);
      expect(find.text('30 sec'), findsNothing);
      expect(find.text('Slowmode is enabled'), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump();
    },
  );

  testWidgets('wide slowmode indicator puts the clock before the label', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = _makeSlowmodeContainer();
    await tester.pumpWidget(
      _slowmodeTestApp(container: container, child: const SlowmodeIndicator()),
    );
    await tester.pumpAndSettle();

    final Rect icon = tester.getRect(find.byIcon(PhosphorIconsFill.clock));
    final Rect label = tester.getRect(find.text('30 sec'));
    expect(label.left - icon.right, 4);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });

  testWidgets('touch tap shows and hides the slowmode tooltip', (
    WidgetTester tester,
  ) async {
    final ProviderContainer container = _makeSlowmodeContainer();
    await tester.pumpWidget(
      _slowmodeTestApp(container: container, child: const SlowmodeIndicator()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(PhosphorIconsFill.clock));
    await tester.pumpAndSettle();
    expect(
      find.text('Slowmode is set to 30 sec for this channel.'),
      findsOneWidget,
    );
    await tester.tap(find.byIcon(PhosphorIconsFill.clock));
    await tester.pumpAndSettle();
    expect(
      find.text('Slowmode is set to 30 sec for this channel.'),
      findsNothing,
    );
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}
