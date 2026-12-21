import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/item/mention_highlight.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/reactions_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/system_message.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/providers/member_role_color.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';

import '../../../../../helpers/rendered_text_test_helpers.dart';
import '../../../../../helpers/test_l10n.dart';

const List<int> _systemMessageTypes = <int>[
  messageTypeRecipientAdd,
  messageTypeRecipientRemove,
  messageTypeCall,
  messageTypeChannelNameChange,
  messageTypeChannelIconChange,
  messageTypeChannelPinnedMessage,
  messageTypeUserJoin,
];

class _FakeVoiceSession extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _FakeUserSettings extends UserSettingsViewModel {
  @override
  UserSettingsViewState build() => const UserSettingsViewState(
    userId: 'viewer',
    username: 'viewer',
    displayName: 'viewer',
    discriminator: '0001',
    avatar: null,
    avatarColor: null,
    memberSince: null,
    status: 'online',
    messageDisplayCompact: false,
    developerMode: false,
    trustedDomains: <String>[],
  );
}

class _RenderReactionsOff extends UserSettingsViewModel {
  @override
  UserSettingsViewState build() => const UserSettingsViewState(
    userId: 'viewer',
    username: 'viewer',
    displayName: 'viewer',
    discriminator: '0001',
    avatar: null,
    avatarColor: null,
    memberSince: null,
    status: 'online',
    messageDisplayCompact: false,
    developerMode: false,
    trustedDomains: <String>[],
    renderReactions: false,
  );
}

AsyncValue<GuildUserDisplay?> _mentionedUserDisplay(String userId) {
  return AsyncValue.data(
    GuildUserDisplay(
      displayName: userId,
      avatarUrl: null,
      avatarColor: null,
      accountDisplayName: userId,
    ),
  );
}

Message _systemMessage(
  int type, {
  List<Reaction> reactions = const [],
  String content = '',
  List<String> mentionedUserIds = const [],
  MessageCall? call,
  bool isMentioned = false,
}) => Message(
  id: '1',
  channelId: 'c1',
  authorId: 'u1',
  authorName: 'Sample User',
  content: content,
  timestamp: DateTime(2026),
  type: type,
  reactions: reactions,
  mentionedUserIds: mentionedUserIds,
  call: call,
  isMentioned: isMentioned,
);

const MessageCall _sampleCall = MessageCall(
  participants: <String>['u1', 'viewer'],
);

Future<void> _pumpSystemMessage(
  WidgetTester tester, {
  required Message message,
  Color? roleColor,
  bool canAddReactions = false,
  ReactionToggleCallback? onReaction,
  VoidCallback? onJumpToPinnedMessage,
  VoidCallback? onViewAllPins,
  UserSettingsViewModel Function()? userSettingsOverride,
  bool hideMentionHighlight = false,
}) async {
  final colorTheme = buildDarkColorTheme();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        voiceSessionProvider.overrideWith(_FakeVoiceSession.new),
        channelByIdProvider('c1').overrideWith(
          (ref) => Stream<Channel?>.value(
            const Channel(id: 'c1', guildId: 'g1', name: 'general'),
          ),
        ),
        channelGuildIdProvider(
          'c1',
        ).overrideWith((ref) => Stream<String?>.value('g1')),
        activeChannelIdProvider.overrideWithValue('c1'),
        contextualGuildIdProvider.overrideWithValue('g1'),
        guildUserDisplayProvider(('u1', 'g1')).overrideWith(
          (ref) => const AsyncValue.data(
            GuildUserDisplay(
              displayName: 'Sample User',
              avatarUrl: null,
              avatarColor: null,
              accountDisplayName: 'Sample User',
            ),
          ),
        ),
        for (final String userId in message.mentionedUserIds)
          guildUserDisplayProvider((
            userId,
            'g1',
          )).overrideWith((ref) => _mentionedUserDisplay(userId)),
        memberRoleColorProvider(('u1', 'g1')).overrideWith((ref) => roleColor),
        userSettingsViewModelProvider.overrideWith(
          userSettingsOverride ?? _FakeUserSettings.new,
        ),
        use12HourTimeFormatProvider.overrideWithValue(false),
      ],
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
          body: SystemMessage(
            message: message,
            guildId: 'g1',
            canAddReactions: canAddReactions,
            onReaction: onReaction,
            onJumpToPinnedMessage: onJumpToPinnedMessage,
            onViewAllPins: onViewAllPins,
            hideMentionHighlight: hideMentionHighlight,
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.pump(const Duration(milliseconds: 1));
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 1));
  });
}

void main() {
  testWidgets('poll results render the question and winner as markdown', (
    tester,
  ) async {
    final SemanticsHandle semantics = tester.ensureSemantics();
    await _pumpSystemMessage(
      tester,
      message: Message(
        id: '1',
        channelId: 'c1',
        authorId: 'u1',
        authorName: 'Sample User',
        content: '',
        timestamp: DateTime(2026),
        type: messageTypePollResult,
        embeds: const <Embed>[
          Embed(
            type: EmbedType.pollResult,
            fields: <EmbedField>[
              EmbedField(name: 'poll_question_text', value: '**Lunch** today?'),
              EmbedField(name: 'total_votes', value: '4'),
              EmbedField(name: 'victor_answer_id', value: '1'),
              EmbedField(name: 'victor_answer_votes', value: '3'),
              EmbedField(
                name: 'victor_answer_text',
                value: '*Pizza* <:blob:9>',
              ),
            ],
          ),
        ],
      ),
    );

    final List<String> texts = renderedTextContents(tester);
    expect(texts, contains('Lunch today?'));
    expect(texts.where((String text) => text.contains('**')), isEmpty);
    expect(texts.where((String text) => text.startsWith('Pizza')), isNotEmpty);
    expect(find.bySemanticsLabel('Pizza :blob:'), findsOneWidget);
    semantics.dispose();
  });

  group('mention highlight', () {
    testWidgets('highlights a poll result that mentions the viewer', (
      tester,
    ) async {
      await _pumpSystemMessage(
        tester,
        message: _systemMessage(messageTypePollResult, isMentioned: true),
      );

      expect(find.byType(MessageMentionHighlight), findsOneWidget);
    });

    testWidgets('leaves poll results without a mention unhighlighted', (
      tester,
    ) async {
      await _pumpSystemMessage(
        tester,
        message: _systemMessage(messageTypePollResult),
      );

      expect(find.byType(MessageMentionHighlight), findsNothing);
    });

    testWidgets('never highlights stage system messages', (tester) async {
      await _pumpSystemMessage(
        tester,
        message: _systemMessage(messageTypeStageStart, isMentioned: true),
      );

      expect(find.byType(MessageMentionHighlight), findsNothing);
    });

    testWidgets('previews can hide the highlight', (tester) async {
      await _pumpSystemMessage(
        tester,
        message: _systemMessage(messageTypePollResult, isMentioned: true),
        hideMentionHighlight: true,
      );

      expect(find.byType(MessageMentionHighlight), findsNothing);
    });
  });

  testWidgets('pin links invoke jump and view-all callbacks', (tester) async {
    var jumped = false;
    var viewedAll = false;
    await _pumpSystemMessage(
      tester,
      message: _systemMessage(messageTypeChannelPinnedMessage),
      onJumpToPinnedMessage: () => jumped = true,
      onViewAllPins: () => viewedAll = true,
    );

    await tester.tap(findAppText('a message'));
    await tester.pump();
    expect(jumped, isTrue);
    expect(viewedAll, isFalse);

    await tester.tap(findAppText('all pinned messages'));
    await tester.pump();
    expect(viewedAll, isTrue);
  });

  testWidgets('colours the system-message author name with the role colour', (
    tester,
  ) async {
    const Color roleColor = Color(0xFF4641D9);
    await _pumpSystemMessage(
      tester,
      message: _systemMessage(messageTypeChannelPinnedMessage),
      roleColor: roleColor,
    );

    expect(findAppText('Sample User'), findsOneWidget);
    final Text authorName = tester.widget<Text>(findAppText('Sample User'));
    expect(authorName.style?.color, roleColor);
  });

  group('reactions', () {
    const reaction = Reaction(emoji: '👍', count: 3);

    for (final type in _systemMessageTypes) {
      testWidgets('displays reactions on system message type $type', (
        tester,
      ) async {
        await _pumpSystemMessage(
          tester,
          message: _systemMessage(
            type,
            reactions: const [reaction],
            call: type == messageTypeCall ? _sampleCall : null,
          ),
        );

        expect(find.byType(MessageReactionsBar), findsOneWidget);
        expect(find.text('3'), findsOneWidget);
      });
    }

    testWidgets('stage system messages show the clock time only', (
      tester,
    ) async {
      await _pumpSystemMessage(
        tester,
        message: _systemMessage(messageTypeStageSpeaker),
      );

      final String rendered = renderedTextContents(tester).join(' ');
      expect(rendered, contains('00:00'));
      expect(rendered, isNot(contains('2026')));
      expect(rendered, isNot(contains('01/01')));
    });

    testWidgets('renders localized recipient add text', (tester) async {
      await _pumpSystemMessage(
        tester,
        message: _systemMessage(
          messageTypeRecipientAdd,
          mentionedUserIds: const <String>['u2'],
        ),
      );

      expect(find.text('Sample User'), findsOneWidget);
      expect(find.text('u2'), findsOneWidget);
      expect(find.textContaining('added'), findsOneWidget);
      expect(find.textContaining('to the group'), findsOneWidget);
    });

    testWidgets('renders localized channel rename with new name', (
      tester,
    ) async {
      await _pumpSystemMessage(
        tester,
        message: _systemMessage(
          messageTypeChannelNameChange,
          content: 'New Group Name',
        ),
      );

      expect(
        find.textContaining('changed the channel name to New Group Name'),
        findsOneWidget,
      );
    });

    testWidgets('hides call system message without call payload', (
      tester,
    ) async {
      await _pumpSystemMessage(
        tester,
        message: _systemMessage(messageTypeCall),
      );

      expect(find.byType(SystemMessage), findsOneWidget);
      expect(find.textContaining('started a call'), findsNothing);
    });

    testWidgets('renders ongoing call with join action', (tester) async {
      await _pumpSystemMessage(
        tester,
        message: _systemMessage(messageTypeCall, call: _sampleCall),
      );

      expect(find.textContaining('started a call.'), findsOneWidget);
      expect(find.text('Join the call'), findsOneWidget);
    });

    testWidgets('renders no reaction view when the message has none', (
      tester,
    ) async {
      await _pumpSystemMessage(
        tester,
        message: _systemMessage(messageTypeUserJoin),
      );

      expect(find.byType(MessageReactionsBar), findsNothing);
    });

    testWidgets('hides reactions when renderReactions is disabled', (
      tester,
    ) async {
      await _pumpSystemMessage(
        tester,
        message: _systemMessage(
          messageTypeUserJoin,
          reactions: const [reaction],
        ),
        userSettingsOverride: _RenderReactionsOff.new,
      );

      expect(find.byType(MessageReactionsBar), findsNothing);
    });

    testWidgets('shows the add reaction button only when reactions can be '
        'added', (tester) async {
      tester.view.physicalSize = const Size(400, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final semantics = tester.ensureSemantics();
      void onReaction(String emoji, {String? emojiId, bool animated = false}) {}

      await _pumpSystemMessage(
        tester,
        message: _systemMessage(
          messageTypeUserJoin,
          reactions: const [reaction],
        ),
        onReaction: onReaction,
      );
      expect(find.byType(MessageReactionsBar), findsOneWidget);
      expect(find.bySemanticsLabel('Add reaction'), findsNothing);

      await _pumpSystemMessage(
        tester,
        message: _systemMessage(
          messageTypeUserJoin,
          reactions: const [reaction],
        ),
        canAddReactions: true,
        onReaction: onReaction,
      );
      expect(find.bySemanticsLabel('Add reaction'), findsOneWidget);

      semantics.dispose();
    });
  });
}
