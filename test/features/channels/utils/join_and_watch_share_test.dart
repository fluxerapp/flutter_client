import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/api/fluxer_client_provider.dart';
import 'package:fluxer_app/core/gateway/providers/event_providers.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/channels/utils/navigation/navigate_to_channel_content.dart';
import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/sensitive_content_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_e2ee_status_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/providers/channel_text_chat_provider.dart';
import 'package:fluxer_app/features/voice/providers/join_eligibility_provider.dart';
import 'package:fluxer_app/features/voice/providers/screen_share_watch_tile_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/e2ee/e2ee_status.dart';
import 'package:fluxer_app/material_ui.dart' hide SensitiveContent;
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/gateway.dart' show VoiceState;
import 'package:go_router/go_router.dart';

import '../../../helpers/test_l10n.dart';

const String _guildId = '111111111111111111';
const String _channelId = '222222222222222222';
const Channel _channel = Channel(
  id: _channelId,
  guildId: _guildId,
  name: 'Lounge',
  type: ChannelType.guildVoice,
);
const VoiceState _sharing = VoiceState(
  userId: 'Mara',
  guildId: _guildId,
  channelId: _channelId,
  connectionId: 'phone',
  selfStream: true,
);

class _AdultSensitive extends SensitiveContent {
  @override
  SensitiveContentState build() => const SensitiveContentState(
    access: MatureAccess.allowed,
    showLocked: false,
  );
}

class _LoadedAgreements extends MatureContentAgreements {
  @override
  MatureContentAgreementsState build() =>
      const MatureContentAgreementsState(isLoaded: true);

  @override
  Future<void> ensureLoaded() async {}
}

class _Session extends VoiceSession {
  _Session({required this.joins});

  final bool joins;

  @override
  VoiceSessionState build() => const VoiceSessionState();

  @override
  Future<bool> connectToVoiceChannel({
    required String? guildId,
    required String channelId,
    bool startOutgoingCall = false,
    bool ringSilently = false,
    List<String>? outboundRingRecipients,
    bool initialSelfMute = false,
    bool initialSelfDeaf = false,
    bool initialSelfVideo = false,
    bool forceJoin = false,
    bool skipChannelGate = false,
    bool p2p = false,
  }) async {
    if (!joins) {
      state = const VoiceSessionState(
        isConnected: true,
        channelId: _channelId,
        guildId: _guildId,
      );
    }
    return joins;
  }
}

void main() {
  for (final bool joins in <bool>[true, false]) {
    testWidgets(
      joins
          ? 'joining from a share watches it once connected'
          : 'a join that does not go through watches nothing',
      (WidgetTester tester) async {
        final GoRouter router = GoRouter(
          routes: <RouteBase>[
            GoRoute(
              path: '/',
              builder: (_, _) => Consumer(
                builder: (BuildContext context, WidgetRef ref, _) => TextButton(
                  onPressed: () => openGuildChannelContent(
                    context: context,
                    ref: ref,
                    guildId: _guildId,
                    channel: _channel,
                    chatPath: '/channels/$_guildId/$_channelId',
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
            GoRoute(
              path: '/channels/:guildId/:channelId',
              builder: (_, _) => const Text('channel page'),
            ),
          ],
        );
        addTearDown(router.dispose);
        final colorTheme = buildDarkColorTheme();
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              fluxerRouterProvider.overrideWithValue(router),
              inputModalityProvider.overrideWithBuild((Ref ref, _) => true),
              fluxerBaseUrlProvider.overrideWithValue(''),
              voiceSessionProvider.overrideWith(() => _Session(joins: joins)),
              voiceJoinEligibilityProvider(_channelId).overrideWith(
                (Ref ref) => const VoiceJoinEligibility(canJoin: true),
              ),
              voiceStatesInChannelProvider(
                _guildId,
                _channelId,
              ).overrideWithValue(const <VoiceState>[_sharing]),
              voiceChannelSidebarParticipantsProvider(
                voiceChannelParticipantsFamilyKey(_guildId, _channelId),
              ).overrideWithValue(const <VoiceSidebarParticipant>[
                VoiceSidebarParticipant(
                  userId: 'Mara',
                  displayName: 'Mara',
                  avatarUrl: null,
                  primaryVoice: _sharing,
                ),
              ]),
              voiceChannelTextChatSupportedProvider(
                _channelId,
              ).overrideWith((Ref ref) => false),
              voiceChannelE2eeStatusProvider(
                guildId: _guildId,
                channelId: _channelId,
                emptyChannelStatus: ChannelE2eeStatus.encrypted,
              ).overrideWithValue(ChannelE2eeStatus.none),
              channelByIdProvider(
                _channelId,
              ).overrideWith((Ref ref) => Stream<Channel?>.value(_channel)),
              channelListViewModelProvider.overrideWithBuild(
                (Ref ref, _) => const ChannelListState(
                  guild: null,
                  selectedChannelId: null,
                  categories: [],
                ),
              ),
              sensitiveContentProvider.overrideWith(_AdultSensitive.new),
              matureContentAgreementsProvider.overrideWith(
                _LoadedAgreements.new,
              ),
              shouldShowMatureContentGateProvider(
                _channelId,
              ).overrideWith((Ref ref) => false),
            ],
            child: MaterialApp.router(
              routerConfig: router,
              locale: kTestLocale,
              localizationsDelegates: fluxerLocalizationsDelegates,
              supportedLocales: FluxerLocalizations.supportedLocales,
              theme: buildFluxerTheme(
                colorTheme: colorTheme,
                textTheme: FluxerTextTheme.fromColors(colorTheme),
                layoutTheme: FluxerLayoutTheme.scaled(),
              ),
            ),
          ),
        );
        final ProviderContainer container = ProviderScope.containerOf(
          tester.element(find.text('open')),
        );
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        await tester.tap(find.text(testL10n.voiceJoinSheetWatch));
        await tester.pumpAndSettle();

        expect(
          container.read(voiceScreenShareWatchTileProvider),
          joins ? <String>{'phone|screen'} : isEmpty,
        );
        expect(
          find.text('channel page'),
          joins ? findsOneWidget : findsNothing,
        );
        await tester.pumpWidget(const SizedBox());
        await tester.pump(const Duration(seconds: 1));
      },
    );
  }
}
