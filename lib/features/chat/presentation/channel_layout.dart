import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/category_channel_route_handler.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/link_channel_route_handler.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/unrecognized_channel_view.dart';
import 'package:fluxer_app/features/channels/providers/channel_list_view_model.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/channel_header.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/chat_content.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/details_drawer_overlay.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/channel/header/member_list_availability.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/wallpaper/wallpaper_text_theme.dart';
import 'package:fluxer_app/features/chat/providers/panes/open_chats_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/bottom_input_slot_provider.dart';
import 'package:fluxer_app/features/chat/utils/composer/bottom_input_slot_layout.dart';
import 'package:fluxer_app/features/chat/utils/composer/inline_expression_panel_layout.dart';
import 'package:fluxer_app/features/chat/utils/shell_layout.dart';
import 'package:fluxer_app/features/forum/presentation/channel_view.dart';
import 'package:fluxer_app/features/forum/providers/header_search_provider.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/mfa_requirement_nagbar.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/staff_only_guild_nagbar.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/unavailable_screen.dart';
import 'package:fluxer_app/features/guilds/providers/availability_provider.dart';
import 'package:fluxer_app/features/guilds/providers/route_guild_provider.dart';
import 'package:fluxer_app/features/guilds/utils/outage_availability.dart';
import 'package:fluxer_app/features/mature_content/presentation/widgets/channel_gate.dart';
import 'package:fluxer_app/features/mature_content/providers/agreements_provider.dart';
import 'package:fluxer_app/features/mature_content/providers/sensitive_content_provider.dart';
import 'package:fluxer_app/features/mature_content/utils/channel_gate_navigator.dart';
import 'package:fluxer_app/features/members/presentation/widgets/channel_members.dart';
import 'package:fluxer_app/features/search/domain/header_state.dart';
import 'package:fluxer_app/features/search/presentation/widgets/results/panel.dart';
import 'package:fluxer_app/features/search/providers/header_provider.dart';
import 'package:fluxer_app/features/search/providers/results_provider.dart';
import 'package:fluxer_app/features/shell/hosted_ui/background_bleed.dart';
import 'package:fluxer_app/features/shell/hosted_ui/chat_scaffold.dart';
import 'package:fluxer_app/features/shell/navigation/chat_back.dart';
import 'package:fluxer_app/features/shell/presentation/mobile_chat_back_scope.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/threads/presentation/members_sheet.dart';
import 'package:fluxer_app/features/ui/voice/call_header_fade.dart';
import 'package:fluxer_app/features/voice/domain/stream_view_mode.dart';
import 'package:fluxer_app/features/voice/presentation/channel_page_view.dart';
import 'package:fluxer_app/features/voice/providers/desktop_fullscreen_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/features/voice/utils/stream_view/mode.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/chat_context_utils.dart';

class ChannelLayout extends ConsumerStatefulWidget {
  final String guildId;
  final String channelId;
  final String? messageId;

  const ChannelLayout({
    required this.guildId,
    required this.channelId,
    this.messageId,
    super.key,
  });

  static const _minWidthForMemberList = 600.0;

  @override
  ConsumerState<ChannelLayout> createState() => _ChannelLayoutState();
}

class _ChannelLayoutState extends ConsumerState<ChannelLayout> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _syncSearchContext());
  }

  @override
  void didUpdateWidget(ChannelLayout oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.guildId != widget.guildId ||
        oldWidget.channelId != widget.channelId) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _syncSearchContext());
    }
  }

  void _syncSearchContext() {
    if (!mounted) {
      return;
    }
    ref
        .read(channelHeaderSearchProvider.notifier)
        .bindChannel(channelId: widget.channelId, guildId: widget.guildId);
    ref.read(forumHeaderSearchProvider(widget.channelId).notifier).collapse();
  }

  @override
  Widget build(BuildContext context) {
    final bool isWide = isWideLayout(context);
    final Set<String> trackedUnavailableGuildIds = ref.watch(
      guildAvailabilityProvider,
    );
    final AsyncValue<Guild?> guildAsync = ref.watch(
      routeGuildProvider(widget.guildId),
    );
    final Guild? guild = guildAsync.value;
    final bool guildOutageUnavailable = isGuildOutageUnavailable(
      guildId: widget.guildId,
      trackedUnavailableGuildIds: trackedUnavailableGuildIds,
      guild: guild,
    );
    final bool guildNotFound = isGuildConfirmedMissingForRoute(
      guildAsync: guildAsync,
      guildId: widget.guildId,
      trackedUnavailableGuildIds: trackedUnavailableGuildIds,
    );
    if (guildAsync.isLoading) {
      return HostedUiChatScaffold(
        channelId: widget.channelId,
        child: MobileChatBackScope(
          child: GuildRouteLoadingShell(
            channelIdForBackUnread: widget.channelId,
          ),
        ),
      );
    }
    if (guildOutageUnavailable || guildNotFound) {
      return HostedUiChatScaffold(
        channelId: widget.channelId,
        child: MobileChatBackScope(
          child: guildOutageUnavailable
              ? GuildOutageUnavailableScreen(
                  channelIdForBackUnread: widget.channelId,
                )
              : const GuildNotFoundScreen(),
        ),
      );
    }
    final ChannelListState channelList = ref.watch(
      channelListViewModelProvider,
    );
    final Channel? channel =
        ref.watch(channelByIdProvider(widget.channelId)).value ??
        findChannelById(channelList, widget.channelId);
    final bool splitOpen = ref.watch(
      chatPanesProvider.select((ChatPanesState state) => state.sideShown),
    );
    final bool isMemberListVisible = channelList.isMemberListVisibleForChannel(
      channelId: widget.channelId,
      channelType: channel?.type,
    );
    final bool isLinkChannel = channel?.type == ChannelType.guildLink;
    final bool isCategoryChannel = channel?.type == ChannelType.guildCategory;
    final bool isVoiceChannel = channel?.type.isVoiceLike ?? false;
    final bool isStageChannel = channel?.type.isStage ?? false;
    final bool isUnrecognizedChannel = channel?.type == ChannelType.unknown;
    final bool isMobile = isMobileLayout(context);
    final AsyncValue<bool> showGateAsync = ref.watch(
      shouldShowMatureContentGateProvider(widget.channelId),
    );
    final bool showMatureContentGate = showGateAsync.maybeWhen(
      data: (bool show) => show,
      orElse: () {
        if (channel == null) {
          return true;
        }
        return isResolvedChannelGateBlocking(
          channel: channel,
          channelList: channelList,
          access: ref.read(sensitiveContentProvider).access,
          allowInAppConsent: ref
              .read(sensitiveContentProvider)
              .inAppConsentAllowed,
          agreements: ref.read(matureContentAgreementsProvider),
        );
      },
    );
    final ChannelHeaderSearchState searchState = ref.watch(
      channelHeaderSearchProvider,
    );
    final bool isSearchActive =
        !isUnrecognizedChannel &&
        searchState.isActive &&
        searchState.channelId == widget.channelId;
    if (!isUnrecognizedChannel) {
      ref.watch(searchResultsProvider(widget.channelId, widget.guildId));
    }
    final bool forceVoiceCallStyle =
        isVoiceChannel &&
        ref.watch(
          voiceSessionProvider.select(
            (VoiceSessionState voice) =>
                voice.isInVoice &&
                voice.channelId == widget.channelId &&
                voice.guildId == widget.guildId,
          ),
        );

    void scheduleSearchContextSync(String? previous, String? next) {
      if (previous == next) {
        return;
      }
      WidgetsBinding.instance.addPostFrameCallback((_) => _syncSearchContext());
    }

    ref
      ..listen<String?>(activeGuildIdProvider, scheduleSearchContextSync)
      ..listen<String?>(activeChannelIdProvider, scheduleSearchContextSync);

    final Widget primaryContent = isUnrecognizedChannel
        ? const UnrecognizedChannelView()
        : showMatureContentGate
        ? MatureContentChannelGate(
            channelId: widget.channelId,
            channelType: channel?.type,
          )
        : isLinkChannel && channel != null
        ? LinkChannelRouteHandler(
            guildId: widget.guildId,
            channel: channel,
            child: const SizedBox.shrink(),
          )
        : isCategoryChannel && channel != null
        ? CategoryChannelRouteHandler(
            guildId: widget.guildId,
            channel: channel,
            child: const SizedBox.shrink(),
          )
        : channel != null && channel.isThreadOnly
        ? ForumChannelView(channelId: widget.channelId)
        : isVoiceChannel
        ? VoiceChannelPageView(
            guildId: widget.guildId,
            channelId: widget.channelId,
            messageId: widget.messageId,
          )
        : ChannelChatContent(
            channelId: widget.channelId,
            targetMessageId: widget.messageId,
            showTopBar: false,
          );
    final Widget header = isVoiceChannel
        ? ChatSurfaceTheme(
            builder: (BuildContext context) => _VoiceChannelHeader(
              channelId: widget.channelId,
              forceVoiceCallStyle: forceVoiceCallStyle,
            ),
          )
        : _VoiceChannelHeader(
            channelId: widget.channelId,
            forceVoiceCallStyle: forceVoiceCallStyle,
          );
    final bool hideableVoiceHeader =
        forceVoiceCallStyle &&
        !isStageChannel &&
        isHandheldVoiceOverlay(context);
    final bool fullScreenStream =
        isVoiceChannel && ref.watch(voiceDesktopFullscreenProvider);
    final bool callFillsScreen =
        hideableVoiceHeader &&
        isMobile &&
        !isSearchActive &&
        !isGuildStaffOnlyAccessible(guild) &&
        guild?.mfaLevel != guildMfaLevelElevated;
    final bool reserveBottomSafeArea = chatLayoutReservesBottomSafeArea(
      isMobile: isMobile,
      keyboardSlotOccupied:
          !isMobile &&
          wideLayoutKeyboardSlotOccupied(
            bottomInputSlotHeight: ref.watch(
              bottomInputSlotProvider.select(
                (BottomInputSlotState state) => state.slotHeight,
              ),
            ),
            keyboardInsetBottom: resolvedKeyboardInsetBottom(context),
          ),
    );

    return HostedUiChatScaffold(
      channelId: widget.channelId,
      child: MobileChatBackScope(
        child: _ShellBackground(
          hostsCall: hideableVoiceHeader,
          child: SafeArea(
            left: !callFillsScreen,
            top: !callFillsScreen,
            right: !callFillsScreen,
            bottom: reserveBottomSafeArea,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    final bool showMemberList =
                        isWide &&
                        !isStageChannel &&
                        !fullScreenStream &&
                        isMemberListVisible &&
                        !isSearchActive &&
                        !splitOpen &&
                        constraints.maxWidth >=
                            ChannelLayout._minWidthForMemberList;
                    return Column(
                      children: [
                        if (!fullScreenStream &&
                            isGuildStaffOnlyAccessible(guild))
                          StaffOnlyGuildNagbar(guildId: widget.guildId),
                        if (!fullScreenStream &&
                            guild != null &&
                            guild.mfaLevel == guildMfaLevelElevated)
                          GuildMfaRequirementNagbar(guild: guild),
                        if (!forceVoiceCallStyle && !isStageChannel)
                          ChannelMemberListAvailability(
                            available:
                                !splitOpen &&
                                constraints.maxWidth >=
                                    ChannelLayout._minWidthForMemberList,
                            child: header,
                          ),
                        Expanded(
                          child: Stack(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: _BelowHeader(
                                      active: hideableVoiceHeader,
                                      child: primaryContent,
                                    ),
                                  ),
                                  if (isSearchActive)
                                    ChannelSearchResultsPanel(
                                      channelId: widget.channelId,
                                      guildId: widget.guildId,
                                      onClose: () => ref
                                          .read(
                                            channelHeaderSearchProvider
                                                .notifier,
                                          )
                                          .closeSearch(),
                                    ),
                                  if (showMemberList &&
                                      channel != null &&
                                      channel.isThread)
                                    ThreadMembersPanel(
                                      key: ValueKey<String>(widget.channelId),
                                      thread: channel,
                                    )
                                  else if (showMemberList)
                                    ChannelMembers(
                                      key: ValueKey<String>(widget.channelId),
                                      guildId: widget.guildId,
                                      channelId: widget.channelId,
                                    ),
                                ],
                              ),
                              if (hideableVoiceHeader)
                                Positioned(
                                  top: 0,
                                  left: 0,
                                  right: 0,
                                  child: VoiceCallHeaderFade(
                                    child: ColoredBox(
                                      color: shellChannelHeaderBackgroundColor(
                                        context,
                                      ),
                                      child: SafeArea(
                                        bottom: false,
                                        child: header,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
                Positioned.fill(
                  child: SafeArea(
                    left: callFillsScreen,
                    top: callFillsScreen,
                    right: callFillsScreen,
                    bottom: false,
                    child: ChannelDetailsDrawerOverlay(
                      channelId: widget.channelId,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ShellBackground extends ConsumerWidget {
  const _ShellBackground({required this.hostsCall, required this.child});

  final bool hostsCall;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final StreamViewMode mode = hostsCall
        ? watchStreamViewMode(context, ref)
        : StreamViewMode.call;
    return HostedUiBackgroundBleed(
      color: mode == StreamViewMode.full
          ? Colors.black
          : channelChatHostedUiBleedColor(context),
      child: ColoredBox(
        color: switch (mode) {
          StreamViewMode.full => Colors.black,
          StreamViewMode.beside => context.colors.chatBackground,
          StreamViewMode.call => channelChatShellBackgroundColor(context),
        },
        child: child,
      ),
    );
  }
}

class _BelowHeader extends StatelessWidget {
  const _BelowHeader({required this.active, required this.child});

  final bool active;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final MediaQueryData media = MediaQuery.of(context);
    final EdgeInsets padding = media.padding;
    return MediaQuery(
      data: !active
          ? media
          : media.copyWith(
              padding: padding.copyWith(
                top:
                    padding.top +
                    (isMobileLayout(context)
                        ? kMobileChannelHeaderHeight
                        : context.layout.headerHeight),
              ),
            ),
      child: child,
    );
  }
}

class _VoiceChannelHeader extends StatelessWidget {
  const _VoiceChannelHeader({
    required this.channelId,
    required this.forceVoiceCallStyle,
  });

  final String channelId;
  final bool forceVoiceCallStyle;

  @override
  Widget build(BuildContext context) {
    return ChannelHeader(
      channelId: channelId,
      forceVoiceCallStyle: forceVoiceCallStyle,
    );
  }
}
