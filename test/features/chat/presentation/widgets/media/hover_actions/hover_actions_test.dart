import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/features/chat/domain/fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/media/hover_actions/hover_actions.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../../helpers/input_modality_override.dart';
import '../../../../../../helpers/open_test_database.dart';
import '../../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../../helpers/test_l10n.dart';
import '../../../../../../helpers/tooltip_finders.dart';
import '../../../../../favorites/support/favorite_fixtures.dart';

const Size _kMediaSize = Size(320, 240);

const Attachment _attachment = Attachment(
  id: '30',
  filename: 'cat.png',
  url: 'https://cdn.example.com/attachments/1/cat.png',
  proxyUrl: 'https://media.example.com/cat.png',
  contentType: 'image/png',
  width: 320,
  height: 240,
);

final Message _message = Message(
  id: '20',
  channelId: '10',
  authorId: '5',
  authorName: 'Rin',
  content: '',
  timestamp: DateTime.utc(2026, 12),
  attachments: const <Attachment>[_attachment],
);

const MessageActionPermissions _permissions = MessageActionPermissions(
  isOwnMessage: false,
  isDmChannel: false,
  canDelete: false,
  canReport: false,
  canAddReactions: false,
  canPinMessage: false,
  canManageMessages: false,
  canSendMessages: true,
  developerMode: false,
);

Widget _harness({
  required List<Override> overrides,
  bool favoritesRolloutOnly = false,
}) => pumpFluxerApp(
  overrides: <Override>[
    inputModalityOverride(touch: false),
    fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
    ...overrides,
  ],
  child: MediaQuery(
    data: const MediaQueryData(size: Size(1400, 800), disableAnimations: true),
    child: DesktopPointerUiScope(
      child: Material(
        child: Center(
          child: MediaHoverActions(
            size: _kMediaSize,
            filename: _attachment.filename,
            actionScope: MessageMediaActionScope(
              message: _message,
              permissions: _permissions,
              callbacks: const MessageActionCallbacks(),
            ),
            attachment: _attachment,
            favoritesRolloutOnly: favoritesRolloutOnly,
            child: SizedBox.fromSize(
              size: _kMediaSize,
              child: const ColoredBox(color: Color(0xFF336699)),
            ),
          ),
        ),
      ),
    ),
  ),
);

Future<void> _hover(WidgetTester tester) async {
  final TestGesture gesture = await tester.createGesture(
    kind: PointerDeviceKind.mouse,
  );
  await gesture.addPointer(location: Offset.zero);
  addTearDown(gesture.removePointer);
  await gesture.moveTo(tester.getCenter(find.byType(MediaHoverActions)));
  await tester.pump();
}

Future<void> _drainTimers(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 10));
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump(const Duration(seconds: 10));
}

void main() {
  testWidgets('the hover star adds the attachment to Favorites', (
    WidgetTester tester,
  ) async {
    final FakeFavoriteItemsRepository repository =
        FakeFavoriteItemsRepository(state: favoritesStateFixture())
          ..onFavorite = (FavoriteTarget target, String nonce) =>
              favoriteWireFromJson(
                favoriteWireJsonFixture(id: '900', url: target.url),
              );
    await tester.pumpWidget(
      _harness(
        overrides: <Override>[
          favoritesEnabledProvider.overrideWithValue(true),
          favoriteItemsRepositoryProvider.overrideWithValue(repository),
        ],
      ),
    );
    await tester.pump();
    expect(
      findTooltipMessage(testL10n.favoriteItemsAddToFavorites),
      findsNothing,
    );

    await _hover(tester);
    expect(
      findTooltipMessage(testL10n.favoriteItemsAddToFavorites),
      findsOneWidget,
    );

    await tester.tap(findTooltipMessage(testL10n.favoriteItemsAddToFavorites));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(repository.favorited, hasLength(1));
    final FavoriteTarget target = repository.favorited.single.target;
    expect(target.source, isA<FavoriteAttachmentSource>());
    expect(target.url, _attachment.url);
    expect(
      findTooltipMessage(testL10n.favoriteItemsRemoveFromFavorites),
      findsOneWidget,
    );
    await _drainTimers(tester);
  });

  testWidgets('the hover star removes an existing favorite', (
    WidgetTester tester,
  ) async {
    final FavoriteItemWire existing = favoriteWireFromJson(
      favoriteWireJsonFixture(id: '700', url: _attachment.url),
    );
    final FakeFavoriteItemsRepository repository = FakeFavoriteItemsRepository(
      state: favoritesStateFixture(total: 1),
      bootItems: <FavoriteItemWire>[existing],
    );
    await tester.pumpWidget(
      _harness(
        overrides: <Override>[
          favoritesEnabledProvider.overrideWithValue(true),
          favoriteItemsRepositoryProvider.overrideWithValue(repository),
        ],
      ),
    );
    final ProviderContainer container = ProviderScope.containerOf(
      tester.element(find.byType(MediaHoverActions)),
    );
    await container.read(favoriteItemsProvider.notifier).ensureLoaded();
    await tester.pump();

    await _hover(tester);
    await tester.tap(
      findTooltipMessage(testL10n.favoriteItemsRemoveFromFavorites),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(repository.unfavorited, <String>['700']);
    expect(
      findTooltipMessage(testL10n.favoriteItemsAddToFavorites),
      findsOneWidget,
    );
    await _drainTimers(tester);
  });

  testWidgets('rollout-only hover actions stay hidden when favorites is off', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _harness(
        favoritesRolloutOnly: true,
        overrides: <Override>[
          favoritesEnabledProvider.overrideWithValue(false),
        ],
      ),
    );
    await tester.pump();
    await _hover(tester);
    expect(findTooltipMessage(testL10n.favoritesAddToFavorites), findsNothing);
    expect(
      findTooltipMessage(testL10n.favoriteItemsAddToFavorites),
      findsNothing,
    );
  });
}
