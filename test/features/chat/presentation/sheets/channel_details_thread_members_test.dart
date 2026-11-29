import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/providers/database_provider.dart';
import 'package:fluxer_app/core/providers/gateway/gateway_connection_provider.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/chat/presentation/sheets/channel_details_sheet.dart';
import 'package:fluxer_app/features/guilds/providers/guild_sync_provider.dart';
import 'package:fluxer_app/features/members/presentation/widgets/member_list_shared_widgets.dart';
import 'package:fluxer_app/features/settings/providers/preferences/appearance_preferences_provider.dart';
import 'package:fluxer_app/features/threads/providers/thread_member_list_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/gateway.dart';
import 'package:fluxer_dart/gateway_client/event_parser.dart';

import '../../../../helpers/open_test_database.dart';
import '../../../../helpers/pump_fluxer_app.dart';
import '../../../../helpers/test_account_user_id.dart';

const String _guildId = 'guild_1';
const String _threadId = 'thread_1';
const Channel _thread = Channel(
  id: _threadId,
  guildId: _guildId,
  name: 'release notes',
  type: ChannelType.publicThread,
  parentId: 'chan_1',
);

class _FakeAppearance extends AppearancePreferences {
  @override
  AppearancePreferencesState build() =>
      const AppearancePreferencesState(showFavorites: false);
}

class _NoGuildSync extends GuildSync {
  @override
  void syncIfNeeded(String guildId, {bool force = false}) {}
}

class _RecordingConnection extends Fake implements GatewayConnection {
  final List<LazyRequestSubscription> sent = <LazyRequestSubscription>[];

  @override
  GatewayState get state => GatewayState.connected;

  @override
  void sendLazyRequest({
    required Map<String, LazyRequestSubscription> subscriptions,
  }) {
    sent.add(subscriptions[_guildId]!);
  }
}

void main() {
  group('ChannelDetailsSheet members tab in a thread', () {
    late _RecordingConnection connection;

    Future<ProviderContainer> pumpThreadDetails(WidgetTester tester) async {
      connection = _RecordingConnection();
      final ScrollController scrollController = ScrollController();
      addTearDown(scrollController.dispose);
      await tester.pumpWidget(
        pumpFluxerApp(
          overrides: [
            fluxerDatabaseProvider.overrideWithValue(openTestDatabase()),
            gatewayConnectionProvider.overrideWithValue(connection),
            guildSyncProvider(
              kTestAccountUserId,
            ).overrideWith(_NoGuildSync.new),
            appearancePreferencesProvider.overrideWith(_FakeAppearance.new),
          ],
          child: Scaffold(
            body: ChannelDetailsSheet(
              channel: _thread,
              dm: null,
              initialTab: ChannelDetailsInitialTab.members,
              openSearchImmediately: false,
              scrollController: scrollController,
              close: () {},
            ),
          ),
        ),
      );
      await pumpFluxerFrames(tester);
      return ProviderScope.containerOf(
        tester.element(find.byType(ChannelDetailsSheet)),
      );
    }

    testWidgets('subscribes to the thread roster, not the guild member list', (
      tester,
    ) async {
      await pumpThreadDetails(tester);

      expect(
        connection.sent.map((s) => s.threadMemberLists),
        contains(equals(<String>[_threadId])),
        reason: 'the gateway only answers thread_member_lists for threads',
      );
      expect(
        connection.sent.where(
          (s) => s.memberListChannels?.containsKey(_threadId) ?? false,
        ),
        isEmpty,
        reason: 'member_list_channels ignores thread ids and never answers',
      );
      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('lists the members from THREAD_MEMBER_LIST_UPDATE', (
      tester,
    ) async {
      final ProviderContainer container = await pumpThreadDetails(tester);

      container
          .read(threadMemberListsProvider(kTestAccountUserId).notifier)
          .apply(
            const EventParser().parse(
                  'THREAD_MEMBER_LIST_UPDATE',
                  <String, dynamic>{
                    'guild_id': _guildId,
                    'thread_id': _threadId,
                    'members': <Map<String, dynamic>>[
                      <String, dynamic>{
                        'user_id': '1000000000000000042',
                        'join_timestamp': '2026-10-19T22:52:22.000Z',
                        'flags': 0,
                        'member': <String, dynamic>{
                          'user': <String, dynamic>{
                            'id': '1000000000000000042',
                            'username': 'ada',
                            'discriminator': '0',
                            'global_name': 'Ada Lovelace',
                            'avatar': null,
                            'flags': 0,
                          },
                          'nick': null,
                          'roles': <String>[],
                          'joined_at': '2026-01-01T00:00:00.000Z',
                          'mute': false,
                          'deaf': false,
                        },
                        'presence': <String, dynamic>{
                          'status': 'online',
                          'mobile': true,
                          'custom_status': null,
                        },
                      },
                    ],
                  },
                )
                as ThreadMemberListUpdateEvent,
          );
      await pumpFluxerFrames(tester);

      expect(find.text('Ada Lovelace'), findsOneWidget);
      expect(find.byType(MemberListSkeletonItem), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });
}
