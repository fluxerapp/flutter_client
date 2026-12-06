// ProviderScope lives in a helper; the lint only exempts one written
// inline in pumpWidget.
// ignore_for_file: riverpod_lint/scoped_providers_should_specify_dependencies

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/channel_header_overflow_layout.dart';
import 'package:fluxer_app/features/chat/domain/channel_header_overflow_slot.dart';
import 'package:fluxer_app/features/chat/domain/channel_header_search_size.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/channel_header.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_icon_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/channel_header_search_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/overflow_button.dart';
import 'package:fluxer_app/features/favorites/providers/favorite_channels_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/mature_content/providers/mature_content_agreements_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../../helpers/core_test_provider_overrides.dart';
import '../../../../../../helpers/input_modality_override.dart';
import '../../../../../../helpers/test_l10n.dart';
import '../../../../../../helpers/wide_layout_test_sizes.dart';

const String _channelId = 'channel-1';

const Channel _channel = Channel(
  id: _channelId,
  guildId: 'guild-1',
  name: 'general',
);

class _Expectation {
  const _Expectation({
    required this.width,
    required this.visible,
    required this.showsMore,
    required this.search,
  });

  final double width;
  final Set<ChannelHeaderOverflowSlot> visible;
  final bool showsMore;
  final ChannelHeaderSearchSize search;
}

const Set<ChannelHeaderOverflowSlot> _allSlots = <ChannelHeaderOverflowSlot>{
  ChannelHeaderOverflowSlot.threads,
  ChannelHeaderOverflowSlot.pins,
  ChannelHeaderOverflowSlot.notifications,
  ChannelHeaderOverflowSlot.members,
  ChannelHeaderOverflowSlot.favorites,
};

const List<_Expectation> _expectations = <_Expectation>[
  _Expectation(
    width: 900,
    visible: _allSlots,
    showsMore: false,
    search: ChannelHeaderSearchSize.full,
  ),
  _Expectation(
    width: 700,
    visible: _allSlots,
    showsMore: false,
    search: ChannelHeaderSearchSize.medium,
  ),
  _Expectation(
    width: 560,
    visible: _allSlots,
    showsMore: false,
    search: ChannelHeaderSearchSize.icon,
  ),
  _Expectation(
    width: 450,
    visible: <ChannelHeaderOverflowSlot>{
      ChannelHeaderOverflowSlot.threads,
      ChannelHeaderOverflowSlot.pins,
    },
    showsMore: true,
    search: ChannelHeaderSearchSize.icon,
  ),
  _Expectation(
    width: 380,
    visible: <ChannelHeaderOverflowSlot>{},
    showsMore: true,
    search: ChannelHeaderSearchSize.icon,
  ),
];

void main() {
  group('ChannelHeaderOverflowLayout', () {
    test('hides favorites first and threads last', () {
      const List<ChannelHeaderOverflowSlot> slots = <ChannelHeaderOverflowSlot>[
        ChannelHeaderOverflowSlot.threads,
        ChannelHeaderOverflowSlot.pins,
        ChannelHeaderOverflowSlot.notifications,
        ChannelHeaderOverflowSlot.members,
        ChannelHeaderOverflowSlot.favorites,
      ];
      ChannelHeaderOverflowLayout at(double width, {int fixed = 0}) =>
          ChannelHeaderOverflowLayout(
            slots: slots,
            fixedCount: fixed,
            headerWidth: width,
          );

      expect(at(520).hiddenSlots, isEmpty);
      expect(at(519).hiddenSlots, <ChannelHeaderOverflowSlot>[
        ChannelHeaderOverflowSlot.favorites,
      ]);
      expect(at(359).hiddenSlots, slots);
      expect(at(360).hiddenSlots, isNot(contains(slots.first)));
      expect(at(519).showsMoreButton, isTrue);
      expect(at(520).showsMoreButton, isFalse);
      expect(at(599).searchSize, ChannelHeaderSearchSize.icon);
      expect(at(600).searchSize, ChannelHeaderSearchSize.medium);
      expect(at(720).searchSize, ChannelHeaderSearchSize.full);
      expect(at(599, fixed: 2).hiddenSlots, <ChannelHeaderOverflowSlot>[
        ChannelHeaderOverflowSlot.favorites,
      ]);
      expect(at(679, fixed: 2).searchSize, ChannelHeaderSearchSize.icon);
    });

    test('keeps everything without a measured width', () {
      const ChannelHeaderOverflowLayout layout = ChannelHeaderOverflowLayout(
        slots: <ChannelHeaderOverflowSlot>[ChannelHeaderOverflowSlot.pins],
        fixedCount: 4,
        headerWidth: null,
      );
      expect(layout.hiddenSlots, isEmpty);
      expect(layout.showsMoreButton, isFalse);
      expect(layout.searchSize, ChannelHeaderSearchSize.full);
    });
  });

  for (final _Expectation expectation in _expectations) {
    testWidgets('renders the header at ${expectation.width.toInt()}px', (
      WidgetTester tester,
    ) async {
      await _pumpHeader(tester, width: expectation.width);
      final FluxerLocalizations l10n = FluxerLocalizations.of(
        tester.element(find.byType(ChannelHeader)),
      );
      final Map<ChannelHeaderOverflowSlot, String> labels =
          <ChannelHeaderOverflowSlot, String>{
            ChannelHeaderOverflowSlot.threads: l10n.threadBrowserTitle,
            ChannelHeaderOverflowSlot.pins: l10n.channelHeaderPinnedMessages,
            ChannelHeaderOverflowSlot.notifications: l10n.notificationSettings,
            ChannelHeaderOverflowSlot.members: l10n.channelHeaderHideMembers,
            ChannelHeaderOverflowSlot.favorites: l10n.favoritesAddToFavorites,
          };

      for (final ChannelHeaderOverflowSlot slot in _allSlots) {
        expect(
          _headerButton(labels[slot]!),
          expectation.visible.contains(slot) ? findsOneWidget : findsNothing,
          reason: '${slot.name} at ${expectation.width}',
        );
      }
      expect(
        find.byType(ChannelHeaderOverflowButton),
        expectation.showsMore ? findsOneWidget : findsNothing,
      );
      expect(
        _headerButton(l10n.uiSearch),
        expectation.search == ChannelHeaderSearchSize.icon
            ? findsOneWidget
            : findsNothing,
      );
      final Finder field = find.byType(ChannelHeaderSearchField);
      if (expectation.search == ChannelHeaderSearchSize.icon) {
        expect(find.byType(TextField), findsNothing);
      } else {
        expect(
          tester.getSize(find.byType(TextField)).width,
          lessThan(
            expectation.search == ChannelHeaderSearchSize.full ? 244 : 144,
          ),
        );
        expect(
          tester.widget<ChannelHeaderSearchField>(field).width,
          expectation.search == ChannelHeaderSearchSize.full ? 244 : 144,
        );
      }
    });
  }

  testWidgets('lists only the hidden buttons in the more menu', (
    WidgetTester tester,
  ) async {
    await _pumpHeader(tester, width: 450);
    final FluxerLocalizations l10n = FluxerLocalizations.of(
      tester.element(find.byType(ChannelHeader)),
    );
    await tester.tap(_headerButton(l10n.a11yMoreOptions));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final Iterable<String> items = tester
        .widgetList<FluxerMenuItem>(find.byType(FluxerMenuItem))
        .map((FluxerMenuItem item) => item.label);
    expect(items, <String>[
      l10n.notificationSettings,
      l10n.channelHeaderHideMembers,
      l10n.favoritesAddToFavorites,
    ]);
    expect(
      tester
          .widget<ChannelHeaderIconButton>(_headerButton(l10n.a11yMoreOptions))
          .isActive,
      isTrue,
    );
  });

  testWidgets('expands the compact search into an overlay field', (
    WidgetTester tester,
  ) async {
    await _pumpHeader(tester, width: 450);
    final FluxerLocalizations l10n = FluxerLocalizations.of(
      tester.element(find.byType(ChannelHeader)),
    );
    await tester.tap(_headerButton(l10n.uiSearch));
    await tester.pump();
    await tester.pump();

    expect(_headerButton(l10n.uiSearch), findsNothing);
    final Finder field = find.byType(ChannelHeaderSearchField);
    expect(tester.widget<ChannelHeaderSearchField>(field).width, 244);
    final EditableText editable = tester.widget<EditableText>(
      find.byType(EditableText),
    );
    expect(editable.focusNode.hasFocus, isTrue);

    editable.focusNode.unfocus();
    await tester.pump();
    expect(_headerButton(l10n.uiSearch), findsOneWidget);
  });
}

Finder _headerButton(String label) => find.byWidgetPredicate(
  (Widget widget) => widget is ChannelHeaderIconButton && widget.label == label,
);

Future<void> _pumpHeader(WidgetTester tester, {required double width}) async {
  tester.view.physicalSize = kWideTestViewportSize;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      overrides: coreTestProviderOverrides(
        extra: [
          inputModalityOverride(touch: false),
          guildListViewModelProvider.overrideWith(_EmptyGuildList.new),
          voiceSessionProvider.overrideWith(_IdleVoiceSession.new),
          channelByIdProvider(
            _channelId,
          ).overrideWith((ref) => Stream<Channel?>.value(_channel)),
          shouldShowMatureContentGateProvider(
            _channelId,
          ).overrideWith((ref) => Future<bool>.value(false)),
          favoriteChannelProvider(
            _channelId,
          ).overrideWith((ref) => Stream<db.FavoriteChannel?>.value(null)),
        ],
      ),
      child: MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: width,
              child: const ChannelHeader(channelId: _channelId),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

class _EmptyGuildList extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(guilds: []);
}

class _IdleVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}
