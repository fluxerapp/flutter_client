import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart'
    show FluxerDatabase;
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/bookmarks/data/saved_messages_repository.dart';
import 'package:fluxer_app/features/bookmarks/providers/saved_messages_provider.dart';
import 'package:fluxer_app/features/chat/domain/favorite_meme.dart';
import 'package:fluxer_app/features/chat/domain/fullscreen_video_launch_context.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/message_actions/message_bottom_sheet.dart';
import 'package:fluxer_app/features/chat/providers/messages/saved_message_provider.dart';
import 'package:fluxer_app/features/chat/providers/messages/translation_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/favorite_media_provider.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/built_in_engines.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/category_state.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/engine.dart';
import 'package:fluxer_app/features/settings/domain/search_provider/engines_state.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/features/voice/tts/fluxer_tts_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../helpers/open_test_database.dart';
import '../../../../../helpers/test_l10n.dart';

class _FakeSavedMessagesRepository extends SavedMessagesRepository {
  _FakeSavedMessagesRepository(this._db)
    : super(
        database: _db,
        client: FluxerClient(Dio()),
        currentUserId: 'user-1',
      );

  final FluxerDatabase _db;

  @override
  Future<void> saveMessage({
    required String channelId,
    required String messageId,
  }) async {
    await _db.savedMessageDao.addSavedMessage(messageId);
  }

  @override
  Future<void> unsaveMessage(String messageId) async {
    await _db.savedMessageDao.removeSavedMessage(messageId);
  }
}

class _FakeTtsService extends FluxerTtsService {
  _FakeTtsService({required this.supported});

  final bool supported;
  final List<String> spokenMessageIds = <String>[];

  @override
  FluxerTtsSpeakingState build() => const FluxerTtsSpeakingState();

  @override
  Future<bool> isSupported() async => supported;

  @override
  Future<void> speakMessage({
    required Message message,
    required double rate,
    String? locale,
  }) async {
    spokenMessageIds.add(message.id);
  }
}

void main() {
  final message = Message(
    id: 'msg-1',
    channelId: 'channel-1',
    authorId: 'user-1',
    authorName: 'user',
    content: 'hello',
    timestamp: DateTime(2026, 5, 6, 12),
    attachments: const [
      Attachment(
        id: 'att-1',
        filename: 'image.png',
        url: 'https://x/y',
        contentType: 'image/png',
      ),
      Attachment(
        id: 'att-2',
        filename: 'doc.pdf',
        url: 'https://x/z',
        contentType: 'application/pdf',
      ),
    ],
  );

  List<Override> baseOverrides(
    String messageId, {
    bool translationAvailable = false,
    FluxerDatabase? database,
    List<Override> extra = const [],
  }) {
    return <Override>[
      fluxerDatabaseProvider.overrideWithValue(database ?? openTestDatabase()),
      isMessageSavedProvider(
        messageId,
      ).overrideWith((ref) => Stream<bool>.value(false)),
      favoriteMemesProvider.overrideWith(
        (ref) => Stream<List<FavoriteMeme>>.value(const <FavoriteMeme>[]),
      ),
      messageTranslationAvailableProvider.overrideWith(
        (ref) => Future<bool>.value(translationAvailable),
      ),
      ...extra,
    ];
  }

  Widget buildTestApp({
    required Future<void> Function(BuildContext context) onOpen,
  }) {
    final colorTheme = buildDarkColorTheme();
    return MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: Builder(
        builder: (context) {
          return TextButton(
            onPressed: () => onOpen(context),
            child: const Text('Open'),
          );
        },
      ),
    );
  }

  group('showMessageBottomSheet attachment actions', () {
    testWidgets('opens at the half-screen snap', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: baseOverrides(
            message.id,
            extra: [
              appearancePreferencesProvider.overrideWithValue(
                const AppearancePreferencesState(),
              ),
            ],
          ),
          child: buildTestApp(
            onOpen: (context) => showMessageBottomSheet(
              context,
              message: message,
              isOwnMessage: true,
              isDmChannel: false,
              canDelete: true,
              canReport: false,
              canAddReactions: false,
              canPinMessage: false,
              canManageMessages: false,
              canSendMessages: true,
              developerMode: false,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      final FluxerDraggableScrollableSheet sheet = tester.widget(
        find.byType(FluxerDraggableScrollableSheet),
      );
      expect(sheet.initialChildSize, FluxerBottomSheet.scrollableSheetHalfSize);
      expect(sheet.maxChildSize, FluxerBottomSheet.scrollableSheetSize);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('shows delete and edit alt text for own attachments', (
      tester,
    ) async {
      Attachment? deletedAttachment;

      await tester.pumpWidget(
        ProviderScope(
          overrides: baseOverrides(
            message.id,
            extra: [
              appearancePreferencesProvider.overrideWithValue(
                const AppearancePreferencesState(),
              ),
            ],
          ),
          child: buildTestApp(
            onOpen: (context) => showMessageBottomSheet(
              context,
              message: message,
              isOwnMessage: true,
              isDmChannel: false,
              canDelete: true,
              canReport: false,
              canAddReactions: false,
              canPinMessage: false,
              canManageMessages: false,
              canSendMessages: true,
              developerMode: false,
              attachmentCallbacks: MessageActionCallbacks(
                onDeleteAttachment: (attachment) {
                  deletedAttachment = attachment;
                },
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      final deleteItems = find.text('Delete attachment');
      expect(deleteItems, findsNWidgets(2));

      final editAltTextItems = find.text('Edit alt text');
      expect(editAltTextItems, findsOneWidget);

      await tester.ensureVisible(deleteItems.first);
      await tester.pumpAndSettle();
      await tester.tap(deleteItems.first);
      await tester.pumpAndSettle();

      expect(deletedAttachment, isNotNull);
      expect(deletedAttachment!.id, 'att-1');
      await releaseTestWidgetTree(tester);
    });

    testWidgets('hides delete attachment when preference is disabled', (
      tester,
    ) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: baseOverrides(
            message.id,
            extra: [
              appearancePreferencesProvider.overrideWithValue(
                const AppearancePreferencesState(showMediaDeleteButton: false),
              ),
            ],
          ),
          child: buildTestApp(
            onOpen: (context) => showMessageBottomSheet(
              context,
              message: message,
              isOwnMessage: true,
              isDmChannel: false,
              canDelete: true,
              canReport: false,
              canAddReactions: false,
              canPinMessage: false,
              canManageMessages: false,
              canSendMessages: true,
              developerMode: false,
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text('Delete attachment'), findsNothing);
      await releaseTestWidgetTree(tester);
    });

    for (final (String name, MatureMediaPolicy policy, Matcher matcher)
        in <(String, MatureMediaPolicy, Matcher)>[
          (
            'hides Add to favorites for hidden flagged media',
            const MatureMediaPolicy(
              shouldBlur: true,
              shouldBlock: false,
              canReveal: false,
              appLocked: true,
            ),
            findsNothing,
          ),
          (
            'offers Add to favorites for flagged media the viewer can reveal',
            const MatureMediaPolicy(
              shouldBlur: true,
              shouldBlock: false,
              canReveal: true,
            ),
            findsOneWidget,
          ),
          (
            'offers Add to favorites for flagged media shown as is',
            MatureMediaPolicy.none,
            findsOneWidget,
          ),
        ]) {
      testWidgets(name, (tester) async {
        final Message flagged = Message(
          id: 'msg-flagged',
          channelId: 'channel-1',
          authorId: 'user-2',
          authorName: 'peer',
          content: '',
          timestamp: DateTime(2026, 5, 6, 12),
          attachments: const [
            Attachment(
              id: 'att-flagged',
              filename: 'flagged.png',
              url: 'https://x/flagged',
              contentType: 'image/png',
              nsfw: true,
            ),
          ],
        );
        await tester.pumpWidget(
          ProviderScope(
            overrides: baseOverrides(
              flagged.id,
              extra: [
                appearancePreferencesProvider.overrideWithValue(
                  const AppearancePreferencesState(),
                ),
                matureMediaPolicyProvider(
                  const MatureMediaPolicyRequest(
                    channelId: 'channel-1',
                    isMatureMedia: true,
                  ),
                ).overrideWith((ref) => policy),
              ],
            ),
            child: buildTestApp(
              onOpen: (context) => showMessageBottomSheet(
                context,
                message: flagged,
                isOwnMessage: false,
                isDmChannel: true,
                canDelete: false,
                canReport: false,
                canAddReactions: false,
                canPinMessage: false,
                canManageMessages: false,
                canSendMessages: true,
                developerMode: false,
              ),
            ),
          ),
        );

        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();

        expect(find.text('Add to favorites'), matcher);
        await releaseTestWidgetTree(tester);
      });
    }
  });

  testWidgets('shows Translate under view reactions for other-script text', (
    tester,
  ) async {
    final Message foreignMessage = message.copyWith(
      content: 'こんにちは',
      reactions: const [Reaction(emoji: '👍', count: 1)],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: baseOverrides(
          foreignMessage.id,
          translationAvailable: true,
          extra: [
            appearancePreferencesProvider.overrideWithValue(
              const AppearancePreferencesState(),
            ),
          ],
        ),
        child: buildTestApp(
          onOpen: (context) => showMessageBottomSheet(
            context,
            message: foreignMessage,
            isOwnMessage: true,
            isDmChannel: false,
            canDelete: false,
            canReport: false,
            canAddReactions: true,
            canPinMessage: false,
            canManageMessages: false,
            canSendMessages: true,
            developerMode: false,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.chatMessageTranslate), findsOneWidget);
    final List<String> labels = tester
        .widgetList<FluxerBottomSheetMenuItem>(
          find.byType(FluxerBottomSheetMenuItem),
        )
        .map((FluxerBottomSheetMenuItem item) => item.label)
        .toList();
    expect(
      labels.indexOf(testL10n.chatMessageViewReactions),
      lessThan(labels.indexOf(testL10n.chatMessageTranslate)),
    );
    await releaseTestWidgetTree(tester);
  });

  testWidgets('hides Translate when the message is in the app language', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: baseOverrides(
          message.id,
          translationAvailable: true,
          extra: [
            appearancePreferencesProvider.overrideWithValue(
              const AppearancePreferencesState(),
            ),
            detectedMessageLanguageProvider(
              'hello',
            ).overrideWith((ref) => 'en'),
          ],
        ),
        child: buildTestApp(
          onOpen: (context) => showMessageBottomSheet(
            context,
            message: message,
            isOwnMessage: true,
            isDmChannel: false,
            canDelete: false,
            canReport: false,
            canAddReactions: false,
            canPinMessage: false,
            canManageMessages: false,
            canSendMessages: true,
            developerMode: false,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.chatMessageTranslate), findsNothing);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('hides Translate for a custom-emoji-only message, fixes #698', (
    tester,
  ) async {
    final Message emojiMessage = message.copyWith(
      content: '<:pepe:123> <a:dance:456>',
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: baseOverrides(
          emojiMessage.id,
          translationAvailable: true,
          extra: [
            appearancePreferencesProvider.overrideWithValue(
              const AppearancePreferencesState(),
            ),
            detectedMessageLanguageProvider(
              emojiMessage.content,
            ).overrideWith((ref) => 'fr'),
          ],
        ),
        child: buildTestApp(
          onOpen: (context) => showMessageBottomSheet(
            context,
            message: emojiMessage,
            isOwnMessage: true,
            isDmChannel: false,
            canDelete: false,
            canReport: false,
            canAddReactions: false,
            canPinMessage: false,
            canManageMessages: false,
            canSendMessages: true,
            developerMode: false,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.chatMessageTranslate), findsNothing);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('hides Translate for a klipy gif url-only message', (
    tester,
  ) async {
    final Message gifMessage = message.copyWith(
      content: 'https://klipy.com/gifs/bonjour-chat',
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: baseOverrides(
          gifMessage.id,
          translationAvailable: true,
          extra: [
            appearancePreferencesProvider.overrideWithValue(
              const AppearancePreferencesState(),
            ),
            detectedMessageLanguageProvider(
              gifMessage.content,
            ).overrideWith((ref) => 'fr'),
          ],
        ),
        child: buildTestApp(
          onOpen: (context) => showMessageBottomSheet(
            context,
            message: gifMessage,
            isOwnMessage: true,
            isDmChannel: false,
            canDelete: false,
            canReport: false,
            canAddReactions: false,
            canPinMessage: false,
            canManageMessages: false,
            canSendMessages: true,
            developerMode: false,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.chatMessageTranslate), findsNothing);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('hides Translate when no source is available', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: baseOverrides(
          message.id,
          extra: [
            appearancePreferencesProvider.overrideWithValue(
              const AppearancePreferencesState(),
            ),
            advancedPreferencesProvider.overrideWithValue(
              AdvancedPreferencesState(
                searchEngines: SearchEnginesState(
                  translators: SearchProviderCategoryState(
                    engines: kBuiltInTranslatorEngines
                        .map(
                          (SearchProviderEngine engine) =>
                              engine.copyWith(enabled: false),
                        )
                        .toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
        child: buildTestApp(
          onOpen: (context) => showMessageBottomSheet(
            context,
            message: message,
            isOwnMessage: true,
            isDmChannel: false,
            canDelete: false,
            canReport: false,
            canAddReactions: false,
            canPinMessage: false,
            canManageMessages: false,
            canSendMessages: true,
            developerMode: false,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.chatMessageTranslate), findsNothing);
    await releaseTestWidgetTree(tester);
  });

  group('copy embed text', () {
    Widget sheetFor(Message target) {
      return ProviderScope(
        overrides: baseOverrides(
          target.id,
          extra: [
            appearancePreferencesProvider.overrideWithValue(
              const AppearancePreferencesState(),
            ),
          ],
        ),
        child: buildTestApp(
          onOpen: (context) => showMessageBottomSheet(
            context,
            message: target,
            isOwnMessage: false,
            isDmChannel: false,
            canDelete: false,
            canReport: false,
            canAddReactions: false,
            canPinMessage: false,
            canManageMessages: false,
            canSendMessages: true,
            developerMode: false,
          ),
        ),
      );
    }

    testWidgets('shows the item when an embed carries text', (tester) async {
      final Message embedded = message.copyWith(
        embeds: const [
          Embed(type: EmbedType.link, title: 'Article', description: 'Summary'),
        ],
      );
      await tester.pumpWidget(sheetFor(embedded));
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text(testL10n.chatMessageCopyEmbedText), findsOneWidget);
      await releaseTestWidgetTree(tester);
    });

    testWidgets('hides the item for media-only embeds', (tester) async {
      final Message imageOnly = message.copyWith(
        embeds: const [Embed(type: EmbedType.image, url: 'https://x/y.png')],
      );
      await tester.pumpWidget(sheetFor(imageOnly));
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text(testL10n.chatMessageCopyEmbedText), findsNothing);
      await releaseTestWidgetTree(tester);
    });
  });

  testWidgets('omits Add reaction row when quick reactions are shown', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: baseOverrides(
          message.id,
          extra: [
            appearancePreferencesProvider.overrideWithValue(
              const AppearancePreferencesState(),
            ),
          ],
        ),
        child: buildTestApp(
          onOpen: (context) => showMessageBottomSheet(
            context,
            message: message,
            isOwnMessage: true,
            isDmChannel: false,
            canDelete: true,
            canReport: false,
            canAddReactions: true,
            canPinMessage: false,
            canManageMessages: false,
            canSendMessages: true,
            developerMode: false,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.chatMessageAddReaction), findsNothing);
    await releaseTestWidgetTree(tester);
  });

  testWidgets('own message lists Edit before Reply and Forward', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: baseOverrides(
          message.id,
          extra: [
            appearancePreferencesProvider.overrideWithValue(
              const AppearancePreferencesState(),
            ),
          ],
        ),
        child: buildTestApp(
          onOpen: (context) => showMessageBottomSheet(
            context,
            message: message,
            isOwnMessage: true,
            isDmChannel: false,
            canDelete: true,
            canReport: false,
            canAddReactions: false,
            canPinMessage: false,
            canManageMessages: false,
            canSendMessages: true,
            developerMode: false,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    final List<String> labels = tester
        .widgetList<FluxerBottomSheetMenuItem>(
          find.byType(FluxerBottomSheetMenuItem),
        )
        .map((FluxerBottomSheetMenuItem item) => item.label)
        .toList();
    expect(
      labels.indexOf(testL10n.chatMessageEdit),
      lessThan(labels.indexOf(testL10n.chatMessageReply)),
    );
    expect(
      labels.indexOf(testL10n.chatMessageReply),
      lessThan(labels.indexOf(testL10n.chatMessageForward)),
    );
    expect(
      labels.indexOf(testL10n.chatMessageCopyText),
      lessThan(labels.indexOf(testL10n.chatMessageMarkAsUnread)),
    );
    await releaseTestWidgetTree(tester);
  });

  group('dispatchMessageAction', () {
    testWidgets('defers onForward until the next frame', (tester) async {
      var forwarded = false;
      late WidgetRef capturedRef;
      late BuildContext capturedContext;

      await tester.pumpWidget(
        ProviderScope(
          overrides: baseOverrides(message.id),
          child: MaterialApp(
            locale: kTestLocale,
            localizationsDelegates: fluxerLocalizationsDelegates,
            supportedLocales: FluxerLocalizations.supportedLocales,
            theme: buildFluxerTheme(
              colorTheme: buildDarkColorTheme(),
              textTheme: FluxerTextTheme.fromColors(buildDarkColorTheme()),
              layoutTheme: FluxerLayoutTheme.scaled(),
            ),
            home: Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? child) {
                capturedRef = ref;
                capturedContext = context;
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      final Future<void> dispatched = dispatchMessageAction(
        ref: capturedRef,
        context: capturedContext,
        message: message,
        action: MessageAction.forward,
        callbacks: MessageActionCallbacks(onForward: () => forwarded = true),
      );
      expect(forwarded, isFalse);
      await tester.pump();
      expect(forwarded, isTrue);
      await dispatched;
      await releaseTestWidgetTree(tester);
    });

    testWidgets('bookmarking a message shows a success toast', (tester) async {
      final FluxerDatabase database = openTestDatabase();
      late WidgetRef capturedRef;
      late BuildContext capturedContext;

      await tester.pumpWidget(
        ProviderScope(
          overrides: baseOverrides(
            message.id,
            database: database,
            extra: <Override>[
              savedMessagesRepositoryProvider.overrideWithValue(
                _FakeSavedMessagesRepository(database),
              ),
            ],
          ),
          child: MaterialApp(
            locale: kTestLocale,
            localizationsDelegates: fluxerLocalizationsDelegates,
            supportedLocales: FluxerLocalizations.supportedLocales,
            theme: buildFluxerTheme(
              colorTheme: buildDarkColorTheme(),
              textTheme: FluxerTextTheme.fromColors(buildDarkColorTheme()),
              layoutTheme: FluxerLayoutTheme.scaled(),
            ),
            home: Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? child) {
                capturedRef = ref;
                capturedContext = context;
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      await dispatchMessageAction(
        ref: capturedRef,
        context: capturedContext,
        message: message,
        action: MessageAction.bookmark,
        callbacks: const MessageActionCallbacks(),
      );
      expect(
        capturedRef.read(toastProvider).single.toast.message,
        testL10n.savedMessagesAddedToast,
      );
      await tester.pump(const Duration(seconds: 5));
      await releaseTestWidgetTree(tester);
    });

    for (final bool supported in <bool>[false, true]) {
      testWidgets('speak with speech synthesis '
          '${supported ? 'available speaks' : 'unavailable says so'}', (
        tester,
      ) async {
        final _FakeTtsService tts = _FakeTtsService(supported: supported);
        late WidgetRef capturedRef;
        late BuildContext capturedContext;

        await tester.pumpWidget(
          ProviderScope(
            overrides: baseOverrides(
              message.id,
              extra: <Override>[
                fluxerTtsServiceProvider.overrideWith(() => tts),
              ],
            ),
            child: MaterialApp(
              locale: kTestLocale,
              localizationsDelegates: fluxerLocalizationsDelegates,
              supportedLocales: FluxerLocalizations.supportedLocales,
              theme: buildFluxerTheme(
                colorTheme: buildDarkColorTheme(),
                textTheme: FluxerTextTheme.fromColors(buildDarkColorTheme()),
                layoutTheme: FluxerLayoutTheme.scaled(),
              ),
              home: Consumer(
                builder: (BuildContext context, WidgetRef ref, Widget? child) {
                  capturedRef = ref;
                  capturedContext = context;
                  return const SizedBox();
                },
              ),
            ),
          ),
        );

        await dispatchMessageAction(
          ref: capturedRef,
          context: capturedContext,
          message: message,
          action: MessageAction.speak,
          callbacks: const MessageActionCallbacks(),
        );
        await tester.pump();

        if (supported) {
          expect(tts.spokenMessageIds, <String>[message.id]);
          expect(capturedRef.read(toastProvider), isEmpty);
        } else {
          expect(tts.spokenMessageIds, isEmpty);
          expect(
            capturedRef.read(toastProvider).single.toast.message,
            testL10n.accessibilityTtsUnsupportedDescription,
          );
        }
        await tester.pump(const Duration(seconds: 5));
        await releaseTestWidgetTree(tester);
      });
    }
  });
}
