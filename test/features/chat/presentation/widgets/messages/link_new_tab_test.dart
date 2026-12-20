import 'package:drift/drift.dart' show Value;
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show ChannelsCompanion, FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_markdown.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_enabled_provider.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/pump_fluxer_app.dart';

const String _guild = '1000000000000000001';
const String _text = '1000000000000000002';
const String _link = '1000000000000000003';
const String _missing = '1000000000000000004';
const String _message = '1000000000000000005';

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

  Future<void> pump(WidgetTester tester, String markdown) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(1200, 800);
    addTearDown(tester.view.reset);
    final FluxerDatabase database = openTestDatabase();
    for (final (String id, ChannelType type) in <(String, ChannelType)>[
      (_text, ChannelType.guildText),
      (_link, ChannelType.guildLink),
    ]) {
      await database.channelDao.upsertChannel(
        ChannelsCompanion.insert(
          id: id,
          guildId: _guild,
          name: 'channel',
          type: Value<int>(type.wireValue),
        ),
      );
    }
    tabs = _Tabs();
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: [
          fluxerDatabaseProvider.overrideWithValue(database),
          locationTabsEnabledProvider.overrideWithValue(true),
          locationTabsProvider.overrideWith(() => tabs),
        ],
        child: Scaffold(
          body: Center(child: MessageMarkdown(data: markdown)),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> middleClick(WidgetTester tester) async {
    await tester.tap(
      find.textContaining('see', findRichText: true),
      buttons: kMiddleMouseButton,
      kind: PointerDeviceKind.mouse,
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();
  }

  Future<void> commandClick(WidgetTester tester) async {
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.tap(
      find.textContaining('see', findRichText: true),
      kind: PointerDeviceKind.mouse,
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
  }

  testWidgets('a named message link opens in a new tab', (tester) async {
    await pump(
      tester,
      '[see](https://fluxer.app/channels/$_guild/$_text/$_message)',
    );
    await middleClick(tester);
    expect(tabs.opened, <String>['/channels/$_guild/$_text/$_message']);
    await commandClick(tester);
    expect(tabs.opened, hasLength(2));
  });

  for (final (String name, String channel) in <(String, String)>[
    ('a link channel', _link),
    ('an unknown channel', _missing),
  ]) {
    testWidgets('a link to $name never opens a tab', (tester) async {
      await pump(
        tester,
        '[see](https://fluxer.app/channels/$_guild/$channel/$_message)',
      );
      await middleClick(tester);
      expect(tabs.opened, isEmpty);
    });
  }
}
