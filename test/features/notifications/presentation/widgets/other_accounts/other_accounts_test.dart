import 'package:flutter/services.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/account_sessions/session.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_switcher_order_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart'
    show ChannelType;
import 'package:fluxer_app/features/notifications/domain/account_inbox_activity.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/channel_row.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/link.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/loading_row.dart';
import 'package:fluxer_app/features/notifications/presentation/widgets/other_accounts/section.dart';
import 'package:fluxer_app/features/notifications/providers/other_accounts_inbox_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/account_entries_override.dart';
import '../../../../../helpers/open_test_device_database.dart';
import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

const AccountInboxChannel _general = AccountInboxChannel(
  channelId: 'c1',
  type: ChannelType.guildText,
  name: 'general',
  mentionCount: 2,
  lastMessageId: '10',
  guildId: 'g1',
  guildName: 'Book club',
);

const AccountInboxChannel _chat = AccountInboxChannel(
  channelId: 'd1',
  type: ChannelType.dm,
  name: 'Mia',
  mentionCount: 0,
  lastMessageId: '9',
);

const AccountInboxMention _mention = AccountInboxMention(
  messageId: '10',
  channelId: 'c1',
  authorId: 'u1',
  authorName: 'Noah',
  preview: 'see you at eight',
  channelName: 'general',
  guildId: 'g1',
  guildName: 'Book club',
);

class _Inbox extends OtherAccountsInbox {
  _Inbox(this.activity);

  final Map<String, AccountInboxActivity> activity;
  final List<(String, String)> read = <(String, String)>[];
  final List<String> retried = <String>[];

  @override
  Map<String, AccountInboxActivity> build() => activity;

  @override
  void retryMentions(String accountId) => retried.add(accountId);

  @override
  Future<void> markRead(String accountId, AccountInboxChannel channel) async =>
      read.add((accountId, channel.channelId));
}

void main() {
  final AccountEntry ada = testAccountEntry('ada', name: 'Ada', current: true);
  final AccountEntry ben = testAccountEntry('ben', name: 'Ben', mentions: 3);
  final AccountEntry cy = testAccountEntry(
    'cy',
    name: 'Cy',
    unread: true,
    loadState: AccountLoadState.unloaded,
  );
  late _Inbox inbox;

  Future<void> pump(
    WidgetTester tester, {
    required Widget child,
    List<AccountEntry>? entries,
    Map<String, AccountInboxActivity> activity =
        const <String, AccountInboxActivity>{
          'ben': AccountInboxActivity(
            channels: <AccountInboxChannel>[_general, _chat],
            mentions: <AccountInboxMention>[_mention],
          ),
        },
    double textScale = 1,
    bool tabs = true,
  }) async {
    final List<AccountEntry> shown = entries ?? <AccountEntry>[ada, ben, cy];
    inbox = _Inbox(activity);
    await tester.pumpWidget(
      pumpFluxerApp(
        overrides: <Override>[
          ...accountEntriesOverrides(shown),
          otherAccountsInboxProvider.overrideWith(() => inbox),
          accountSessionsProvider.overrideWithValue(null),
          deviceDatabaseProvider.overrideWithValue(openTestDeviceDatabase()),
          switcherAccountsProvider.overrideWithValue(<StoredAccount>[
            for (final AccountEntry entry in shown) entry.account,
          ]),
          accountTabsEnabledProvider.overrideWithValue(tabs),
        ],
        child: Builder(
          builder: (BuildContext context) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: Scaffold(body: Center(child: child)),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  const Widget section = SizedBox(
    width: 600,
    child: OtherAccountsInboxSection(maxHeight: 405),
  );

  testWidgets('sums up the other accounts and lists what is new', (
    tester,
  ) async {
    await pump(tester, child: section);

    expect(
      findTestText(testL10n.inboxOtherAccountsMentions(3, 1)),
      findsOneWidget,
    );
    expect(findTestText('general'), findsOneWidget);
    expect(findTestText('Book club'), findsOneWidget);
    expect(findTestText('see you at eight'), findsOneWidget);
    expect(
      findTestText(testL10n.inboxMentionPlace('general', 'Book club')),
      findsOneWidget,
    );
    expect(findTestText('Cy'), findsOneWidget);
    expect(findTestText('Ada'), findsNothing);
  });

  testWidgets('takes no room without news', (tester) async {
    await pump(
      tester,
      child: section,
      entries: <AccountEntry>[ada, testAccountEntry('ben')],
    );

    expect(tester.getSize(find.byType(OtherAccountsInboxSection)).height, 0);
  });

  testWidgets('stays away while accounts side by side is off', (tester) async {
    await pump(tester, child: section, tabs: false);

    expect(tester.getSize(find.byType(OtherAccountsInboxSection)).height, 0);
  });

  testWidgets('stays collapsed after it was collapsed', (tester) async {
    await pump(tester, child: section);
    await tester.tap(findTestText(testL10n.inboxOtherAccountsMentions(3, 1)));
    await tester.pumpAndSettle();

    expect(find.byType(OtherAccountChannelRow), findsNothing);
    expect(tester.getSize(find.byType(OtherAccountsInboxSection)).height, 49);
  });

  testWidgets('marks one channel as read', (tester) async {
    await pump(tester, child: section);
    await tester.tap(
      find.bySemanticsLabel(testL10n.inboxMarkChannelRead('general', 'Ben')),
    );

    expect(inbox.read, <(String, String)>[('ben', 'c1')]);
  });

  testWidgets('offers another try when mentions fail to load', (tester) async {
    await pump(
      tester,
      child: section,
      activity: const <String, AccountInboxActivity>{
        'ben': AccountInboxActivity(
          mentionsState: AccountMentionsState.failed,
          hidesMentions: true,
        ),
      },
    );
    expect(findTestText(testL10n.inboxMentionsHidden), findsOneWidget);
    await tester.tap(findTestText(testL10n.inboxMentionsTryAgain));

    expect(inbox.retried, <String>['ben']);
  });

  testWidgets('shows a placeholder while mentions load', (tester) async {
    await pump(
      tester,
      child: section,
      activity: const <String, AccountInboxActivity>{
        'ben': AccountInboxActivity(
          mentionsState: AccountMentionsState.loading,
        ),
      },
    );

    expect(find.byType(OtherAccountLoadingRow), findsOneWidget);
  });

  testWidgets('reads every row out with its account', (tester) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await pump(tester, child: section);

    expect(
      tester.getSemantics(
        find.bySemanticsLabel(testL10n.inboxOtherAccountsMentions(3, 1)),
      ),
      isSemantics(
        isButton: true,
        hasExpandedState: true,
        isExpanded: true,
        hint: testL10n.inboxOtherAccountsHide,
      ),
    );
    for (final String label in <String>[
      <String>[
        testL10n.inboxChannelOnAccount('general', 'Book club', 'Ben'),
        testL10n.accountsRailMentions(2),
      ].join(', '),
      <String>[
        testL10n.inboxConversationOnAccount('Mia', 'Ben'),
        testL10n.accountsRailUnread,
      ].join(', '),
      testL10n.inboxMentionFrom('Noah', 'general', 'Ben'),
      testL10n.inboxSwitchTo('Ben'),
      testL10n.inboxSwitchTo('Cy'),
    ]) {
      expect(find.bySemanticsLabel(label), findsOneWidget, reason: label);
    }
    handle.dispose();
  });

  testWidgets('arrow keys move between rows', (tester) async {
    await pump(tester, child: section);
    bool focused(String label) =>
        Focus.of(tester.element(find.text(label).first)).hasPrimaryFocus;
    for (int i = 0; i < 12 && !focused('general'); i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pump();
    }
    expect(focused('general'), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(focused('Mia'), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.end);
    await tester.pump();
    expect(focused('Noah'), isTrue);
  });

  testWidgets('fits a narrow phone with large text', (tester) async {
    await pump(
      tester,
      textScale: 2,
      child: const SizedBox(
        width: 320,
        child: OtherAccountsInboxSection(maxHeight: 400),
      ),
    );

    expect(tester.takeException(), isNull);
  });

  testWidgets('on phones the summary opens a sheet', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pump(tester, child: const OtherAccountsInboxLink());
    expect(find.byType(OtherAccountChannelRow), findsNothing);

    await tester.tap(findTestText(testL10n.inboxOtherAccountsMentions(3, 1)));
    await tester.pumpAndSettle();

    expect(findTestText(testL10n.inboxOtherAccounts), findsOneWidget);
    expect(find.byType(OtherAccountChannelRow), findsNWidgets(2));
    expect(
      tester
          .getSize(
            find.bySemanticsLabel(
              testL10n.inboxMarkChannelRead('general', 'Ben'),
            ),
          )
          .shortestSide,
      greaterThanOrEqualTo(44),
    );
  });
}
