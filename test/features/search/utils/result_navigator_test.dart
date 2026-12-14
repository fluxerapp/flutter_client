import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/dm/data/dm_repository.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_providers.dart';
import 'package:fluxer_app/features/search/utils/result_navigator.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../helpers/open_test_database.dart';
import '../../../helpers/test_l10n.dart';

class _FailingDmRepository implements DmRepository {
  final List<String> reopened = <String>[];

  @override
  Future<String> ensureDmChannel(String userId) {
    reopened.add(userId);
    return Future<String>.error(Exception('closed for good'));
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Message _message() => Message(
  id: '100000000000000101',
  channelId: 'dm_closed',
  authorId: '100000000000000009',
  authorName: 'Author',
  content: 'hello',
  timestamp: DateTime.utc(2024),
);

DmConversation _dm({int type = 1}) => DmConversation(
  id: 'dm_closed',
  type: type,
  recipientId: '100000000000000009',
  recipientName: 'Author',
  lastMessage: '',
  lastMessageTime: DateTime.utc(2024),
);

Future<ProviderContainer> _pump(
  WidgetTester tester,
  _FailingDmRepository repository,
) async {
  final ProviderContainer container = ProviderContainer(
    overrides: [
      fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
      dmRepositoryProvider.overrideWithValue(repository),
    ],
  );
  addTearDown(container.dispose);
  final colorTheme = buildDarkColorTheme();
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
        home: const Scaffold(body: SizedBox.expand()),
      ),
    ),
  );
  return container;
}

void main() {
  testWidgets('a closed DM is reopened before jumping, and failure is shown', (
    tester,
  ) async {
    final _FailingDmRepository repository = _FailingDmRepository();
    final ProviderContainer container = await _pump(tester, repository);
    final BuildContext context = tester.element(find.byType(Scaffold));

    await tester.runAsync(() async {
      unawaited(
        openSearchResultMessage(
          container: container,
          context: context,
          message: _message(),
          dm: _dm(),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await tester.pumpAndSettle();

    expect(repository.reopened, <String>['100000000000000009']);
    expect(find.text(testL10n.channelSearchOpenFailedTitle), findsOneWidget);
    expect(find.text(testL10n.channelSearchOpenFailedBody), findsOneWidget);
  });

  testWidgets('a group DM the user left cannot be opened', (tester) async {
    final _FailingDmRepository repository = _FailingDmRepository();
    final ProviderContainer container = await _pump(tester, repository);
    final BuildContext context = tester.element(find.byType(Scaffold));

    await tester.runAsync(() async {
      unawaited(
        openSearchResultChannel(
          container: container,
          context: context,
          channelId: 'dm_closed',
          dm: _dm(type: 3),
        ),
      );
      await Future<void>.delayed(const Duration(milliseconds: 300));
    });
    await tester.pumpAndSettle();

    expect(repository.reopened, isEmpty);
    expect(find.text(testL10n.channelSearchOpenFailedTitle), findsOneWidget);
  });
}
