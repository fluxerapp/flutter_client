import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/data/channel_pins_repository.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/channel_details_sheet.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/channel_header.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/pins_overlay_button.dart';
import 'package:fluxer_app/features/chat/providers/channel/details_providers.dart';
import 'package:fluxer_app/features/chat/providers/channel/pins_open_request_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/dm/domain/dm_conversation.dart';
import 'package:fluxer_app/features/dm/providers/dm_view_model.dart';
import 'package:fluxer_app/features/favorites/providers/channels_provider.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/members/providers/member_list_subscription_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../../helpers/core_test_provider_overrides.dart';
import '../../../../../../helpers/input_modality_override.dart';
import '../../../../../../helpers/test_l10n.dart';

const String _channelId = 'channel-1';
const String _guildId = 'guild-1';

class _Chat extends ChatViewModel {
  _Chat(this.channelId);

  final String channelId;

  @override
  ChatViewState build() => ChatViewState.empty.copyWith(channelId: channelId);
}

class _NoPins extends ChannelPins {
  @override
  Future<ChannelPinsState> build(String channelId) async =>
      const ChannelPinsState(items: <PinnedMessageEntry>[], hasMore: false);
}

class _NoGuilds extends GuildListViewModel {
  @override
  GuildListViewState build() => const GuildListViewState(guilds: []);
}

class _IdleVoice extends VoiceSession {
  @override
  VoiceSessionState build() => const VoiceSessionState();
}

class _Dms extends DmViewModel {
  _Dms(this.conversations);

  final List<DmConversation> conversations;

  @override
  DmViewState build() => DmViewState(
    conversations: conversations,
    friendsList: const [],
    activeTab: FriendsTab.online,
    searchQuery: '',
  );
}

void main() {
  Future<void> requestPins(
    WidgetTester tester, {
    ChannelType? type = ChannelType.guildText,
    String chatChannelId = _channelId,
    Size size = const Size(390, 844),
  }) async {
    debugSetFluxerRuntimeMobileFormFactor(value: true);
    addTearDown(() => debugSetFluxerRuntimeMobileFormFactor(value: null));
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final Channel? channel = type == null
        ? null
        : Channel(
            id: _channelId,
            guildId: _guildId,
            name: 'general',
            type: type,
          );
    final ProviderContainer container = ProviderContainer(
      overrides: coreTestProviderOverrides(
        extra: [
          inputModalityOverride(touch: true),
          guildListViewModelProvider.overrideWith(_NoGuilds.new),
          voiceSessionProvider.overrideWith(_IdleVoice.new),
          chatViewModelProvider.overrideWith(() => _Chat(chatChannelId)),
          channelPinsProvider(_channelId).overrideWith(_NoPins.new),
          channelByIdProvider(
            _channelId,
          ).overrideWithValue(AsyncData<Channel?>(channel)),
          dmViewModelProvider.overrideWith(
            () => _Dms(<DmConversation>[
              if (channel == null)
                DmConversation(
                  id: _channelId,
                  type: ChannelType.dm.wireValue,
                  recipientId: '1000000000000000009',
                  recipientName: 'Mira',
                  lastMessage: '',
                  lastMessageTime: DateTime.utc(2024),
                ),
            ]),
          ),
          shouldShowMatureContentGateProvider(
            _channelId,
          ).overrideWith((Ref ref) => false),
          favoriteChannelProvider(
            _channelId,
          ).overrideWith((Ref ref) => Stream<db.FavoriteChannel?>.value(null)),
          memberListDetailsSubscriptionProvider(
            _guildId,
            _channelId,
            true,
          ).overrideWith((Ref ref) {}),
        ],
      ),
    );
    addTearDown(container.dispose);
    final colors = buildDarkColorTheme();
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          locale: kTestLocale,
          localizationsDelegates: fluxerLocalizationsDelegates,
          supportedLocales: FluxerLocalizations.supportedLocales,
          theme: buildFluxerTheme(
            colorTheme: colors,
            textTheme: FluxerTextTheme.fromColors(colors),
            layoutTheme: FluxerLayoutTheme.scaled(),
          ),
          home: const Scaffold(
            body: Align(
              alignment: Alignment.topCenter,
              child: ChannelHeader(channelId: _channelId),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    container.read(channelPinsOpenRequestProvider.notifier).open();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('the phone header opens pins for its own chat', (
    WidgetTester tester,
  ) async {
    await requestPins(tester);
    expect(find.byType(ChannelDetailsSheet), findsOne);
    expect(find.text(testL10n.channelPinsEmptyTitle), findsOne);
  });

  testWidgets('the phone header opens pins in a direct message', (
    WidgetTester tester,
  ) async {
    await requestPins(tester, type: null);
    expect(find.byType(ChannelDetailsSheet), findsOne);
    expect(find.text(testL10n.channelPinsEmptyTitle), findsOne);
  });

  testWidgets('a chat opened over the header answers for itself', (
    WidgetTester tester,
  ) async {
    await requestPins(tester, chatChannelId: 'voice-1');
    expect(find.byType(ChannelDetailsSheet), findsNothing);
  });

  testWidgets('a voice channel header leaves pins to its chat', (
    WidgetTester tester,
  ) async {
    await requestPins(tester, type: ChannelType.guildVoice);
    expect(find.byType(ChannelDetailsSheet), findsNothing);
  });

  group('on a tablet', () {
    const Size tablet = Size(1194, 834);

    testWidgets('the header opens pins for its own chat', (
      WidgetTester tester,
    ) async {
      await requestPins(tester, size: tablet);
      expect(find.byType(ChannelPinsOverlayButton), findsOne);
      expect(find.byType(ChannelDetailsSheet), findsOne);
    });

    testWidgets('a chat opened over the header answers for itself', (
      WidgetTester tester,
    ) async {
      await requestPins(tester, size: tablet, chatChannelId: 'voice-1');
      expect(find.byType(ChannelPinsOverlayButton), findsOne);
      expect(find.byType(ChannelDetailsSheet), findsNothing);
    });

    testWidgets('a voice channel header leaves pins to its chat', (
      WidgetTester tester,
    ) async {
      await requestPins(tester, size: tablet, type: ChannelType.guildVoice);
      expect(find.byType(ChannelPinsOverlayButton), findsOne);
      expect(find.byType(ChannelDetailsSheet), findsNothing);
    });
  });
}
