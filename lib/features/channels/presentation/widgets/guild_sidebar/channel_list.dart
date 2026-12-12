part of 'guild_sidebar.dart';

const int _maxCachedGuildChannelLists = 5;

class _GuildSidebarChannelListHost extends StatefulWidget {
  const _GuildSidebarChannelListHost({
    required this.activeGuildId,
    required this.guild,
    required this.onHeaderTap,
    this.onHeaderContextMenu,
  });

  final String activeGuildId;
  final Guild guild;
  final GuildSidebarHeaderTap? onHeaderTap;
  final GuildSidebarHeaderContextMenu? onHeaderContextMenu;

  @override
  State<_GuildSidebarChannelListHost> createState() =>
      _GuildSidebarChannelListHostState();
}

class _GuildSidebarChannelListHostState
    extends State<_GuildSidebarChannelListHost> {
  final LinkedHashMap<String, Guild> _guildsById =
      LinkedHashMap<String, Guild>();

  void _rememberActiveGuild() {
    final String guildId = widget.activeGuildId;
    _guildsById
      ..remove(guildId)
      ..[guildId] = widget.guild;
    while (_guildsById.length > _maxCachedGuildChannelLists) {
      _guildsById.remove(_guildsById.keys.first);
    }
  }

  Widget _offstageGuildSidebarScope({
    required String guildId,
    required Guild guild,
    required bool isActive,
  }) {
    return ExcludeSemantics(
      excluding: !isActive,
      child: FluxerEntranceSettleScope(
        child: _GuildSidebarChannelList(
          guildId: guildId,
          guild: guild,
          isActive: isActive,
          onHeaderTap: widget.onHeaderTap,
          onHeaderContextMenu: widget.onHeaderContextMenu,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    _rememberActiveGuild();
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        for (final MapEntry<String, Guild> entry in _guildsById.entries)
          Offstage(
            key: ValueKey<String>(entry.key),
            offstage: entry.key != widget.activeGuildId,
            child: _offstageGuildSidebarScope(
              guildId: entry.key,
              guild: entry.value,
              isActive: entry.key == widget.activeGuildId,
            ),
          ),
      ],
    );
  }
}

class _GuildSidebarChannelList extends ConsumerStatefulWidget {
  const _GuildSidebarChannelList({
    required this.guildId,
    required this.guild,
    required this.isActive,
    required this.onHeaderTap,
    this.onHeaderContextMenu,
  });

  final String guildId;
  final Guild guild;
  final bool isActive;
  final GuildSidebarHeaderTap? onHeaderTap;
  final GuildSidebarHeaderContextMenu? onHeaderContextMenu;

  @override
  ConsumerState<_GuildSidebarChannelList> createState() =>
      _GuildSidebarChannelListState();
}

class _GuildSidebarChannelListState
    extends ConsumerState<_GuildSidebarChannelList> {
  static const double _selectedRevealStep = 480;
  static const int _maxSelectedRevealSteps = 20;
  static const double _kLiveCardScrollIndicatorGap = 8;

  final ValueNotifier<bool> _liveCardShown = ValueNotifier<bool>(false);
  final GlobalKey _holdScopeKey = GlobalKey();

  late final ScrollController _scrollController;
  late final GuildScrollIndicatorController _scrollIndicator;
  final SidebarDragController _dragController = SidebarDragController();
  final Map<String, GlobalKey> _channelKeys = <String, GlobalKey>{};
  List<String> _indicatorOrder = const <String>[];
  bool _restoring = false;
  bool _needsScrollClamp = false;
  bool _needsSelectedReveal = false;
  bool _selectedRevealScheduled = false;
  int _selectedRevealSteps = 0;
  GuildSidebarScrollStore? _scrollStore;
  final _PendingGuildScrollOffset _pendingScroll = _PendingGuildScrollOffset();
  Widget? _inactiveList;

  double _savedScrollOffset() => _scrollStore?.offsetFor(widget.guildId) ?? 0;

  void _syncScrollRestoreState() {
    _needsScrollClamp = _savedScrollOffset() > 0;
    _needsSelectedReveal = _scrollStore?.offsetFor(widget.guildId) == null;
    _selectedRevealSteps = 0;
    _armPendingScroll();
  }

  void _armPendingScroll() {
    final double? next = _needsScrollClamp ? _savedScrollOffset() : null;
    if (_pendingScroll.value == next) {
      return;
    }
    _pendingScroll.value = next;
    _pendingScroll.corrected = false;
  }

  void _refreshGuildPermissions() {
    unawaited(
      ref
          .read(guildPermissionsProvider(readAccountUserId(ref)).notifier)
          .refreshPermissions(widget.guildId),
    );
  }

  @override
  void initState() {
    super.initState();
    _scrollStore = ref.read(guildSidebarScrollStoreProvider);
    _syncScrollRestoreState();
    _scrollController = ScrollController(
      initialScrollOffset: _savedScrollOffset(),
    )..addListener(_persistScroll);
    _scrollIndicator = GuildScrollIndicatorController(
      scrollController: _scrollController,
      itemKeys: _channelKeys,
      resolveSeverity: _resolveChannelScrollSeverity,
      isMounted: () => mounted,
      orderedIds: () => _indicatorOrder,
    )..attach();
    if (widget.isActive) {
      _refreshGuildPermissions();
      _scheduleScrollRestore();
    }
  }

  @override
  void didUpdateWidget(_GuildSidebarChannelList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.isActive && widget.isActive) {
      _scrollIndicator.resetAnimation();
      _refreshGuildPermissions();
      _syncScrollRestoreState();
      _scheduleScrollRestore();
    }
  }

  void _scheduleScrollRestore() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !widget.isActive) {
        return;
      }
      _clampScrollOffset();
      if (_needsSelectedReveal) {
        _revealSelectedChannel();
      } else if (_scrollStore?.shownChannelFor(widget.guildId) !=
          ref.read(activeChannelIdProvider)) {
        _revealSelectedChannelIfHidden();
      }
      _scrollIndicator.scheduleUpdate();
    });
  }

  void _scheduleRevealIfHidden() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _revealSelectedChannelIfHidden();
    });
  }

  RenderBox? _selectedTile(String channelId) {
    final RenderObject? tile = _channelKeys[channelId]?.currentContext
        ?.findRenderObject();
    if (tile is RenderBox && tile.attached && tile.hasSize) {
      return tile;
    }
    return null;
  }

  bool _isTileFullyVisible(RenderBox tile) {
    final RenderObject viewport = RenderAbstractViewport.of(tile);
    if (viewport is! RenderBox) {
      return false;
    }
    final double top = tile.localToGlobal(Offset.zero, ancestor: viewport).dy;
    return top >= kGuildSidebarHeaderMinHeight &&
        top + tile.size.height <= viewport.size.height;
  }

  void _revealSelectedChannelIfHidden() {
    if (_needsSelectedReveal ||
        !mounted ||
        !widget.isActive ||
        !_scrollController.hasClients) {
      return;
    }
    final String? channelId = ref.read(activeChannelIdProvider);
    if (channelId == null || !_indicatorOrder.contains(channelId)) {
      return;
    }
    final RenderBox? tile = _selectedTile(channelId);
    if (tile != null && _isTileFullyVisible(tile)) {
      _scrollStore?.setShownChannel(widget.guildId, channelId);
      return;
    }
    setState(() {
      _needsSelectedReveal = true;
      _selectedRevealSteps = 0;
    });
    _scheduleSelectedReveal();
  }

  void _scheduleSelectedReveal() {
    if (_selectedRevealScheduled) {
      return;
    }
    _selectedRevealScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _selectedRevealScheduled = false;
      _revealSelectedChannel();
    });
  }

  void _revealSelectedChannel() {
    if (!_needsSelectedReveal ||
        !mounted ||
        !widget.isActive ||
        !_scrollController.hasClients ||
        _indicatorOrder.isEmpty) {
      return;
    }
    final String? channelId = ref.read(activeChannelIdProvider);
    if (channelId == null || !_indicatorOrder.contains(channelId)) {
      _finishSelectedReveal();
      return;
    }
    final ScrollPosition position = _scrollController.position;
    final RenderBox? tile = _selectedTile(channelId);
    if (tile != null) {
      _scrollStore?.setShownChannel(widget.guildId, channelId);
      if (!_isTileFullyVisible(tile)) {
        final double centered = RenderAbstractViewport.of(
          tile,
        ).getOffsetToReveal(tile, 0.5).offset;
        _jumpWithoutPersisting(
          centered.clamp(position.minScrollExtent, position.maxScrollExtent),
        );
      }
      _finishSelectedReveal();
      return;
    }
    if (_selectedRevealSteps == 0 &&
        position.pixels > position.minScrollExtent) {
      _selectedRevealSteps++;
      _jumpWithoutPersisting(position.minScrollExtent);
      _scheduleSelectedReveal();
      return;
    }
    if (position.pixels >= position.maxScrollExtent ||
        _selectedRevealSteps >= _maxSelectedRevealSteps) {
      _jumpWithoutPersisting(position.minScrollExtent);
      _finishSelectedReveal();
      return;
    }
    _selectedRevealSteps++;
    _jumpWithoutPersisting(
      (position.pixels + _selectedRevealStep).clamp(
        position.minScrollExtent,
        position.maxScrollExtent,
      ),
    );
    _scheduleSelectedReveal();
  }

  void _jumpWithoutPersisting(double offset) {
    _restoring = true;
    _scrollController.jumpTo(offset);
    _restoring = false;
  }

  void _finishSelectedReveal() {
    setState(() {
      _needsSelectedReveal = false;
    });
    _persistScroll();
    _scrollIndicator.scheduleUpdate();
  }

  @override
  void deactivate() {
    _persistScroll();
    super.deactivate();
  }

  @override
  void dispose() {
    _persistScroll();
    _scrollController
      ..removeListener(_persistScroll)
      ..dispose();
    _scrollIndicator.detach();
    _dragController.dispose();
    _liveCardShown.dispose();
    super.dispose();
  }

  GuildScrollIndicatorSeverity? _resolveChannelScrollSeverity(
    String channelId,
  ) {
    return channelScrollIndicatorSeverity(
      ref: ref,
      guildId: widget.guildId,
      channelId: channelId,
      unread:
          ref.read(
            guildListedChannelUnreadSnapshotProvider(widget.guildId),
          )[channelId] ??
          ref.read(channelUnreadOrLastKnownProvider(channelId)),
    );
  }

  void _persistScroll() {
    if (_restoring || _needsScrollClamp) {
      return;
    }
    if (_scrollStore != null && _scrollController.hasClients) {
      _scrollStore!.setOffset(widget.guildId, _scrollController.offset);
    }
  }

  void _clampScrollOffset() {
    if (!_needsScrollClamp || !_scrollController.hasClients) {
      return;
    }
    final double maxExtent = _scrollController.position.maxScrollExtent;
    if (maxExtent <= 0) {
      return;
    }
    _needsScrollClamp = false;
    _pendingScroll.value = null;
    final double target = _savedScrollOffset().clamp(0.0, maxExtent);
    if ((_scrollController.offset - target).abs() > 0.5) {
      _jumpWithoutPersisting(target);
    }
    _scrollIndicator.scheduleUpdate();
  }

  void _scheduleScrollClamp() {
    if (!_needsScrollClamp) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _clampScrollOffset();
    });
  }

  void _handleNullSpaceDrop(
    ChannelReorderDragItem item,
    ChannelReorderDropResult result,
  ) {
    unawaited(
      moveChannelFromSidebarDrop(
        ref,
        guildId: widget.guildId,
        item: item,
        result: result,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isActive) {
      return _inactiveList ?? const SizedBox.shrink();
    }
    _scrollStore = ref.read(guildSidebarScrollStoreProvider);
    _armPendingScroll();
    final List<GuildSidebarEntry> sidebarEntries = ref.watch(
      guildSidebarEntriesProvider,
    );
    final bool channelListReady = ref.watch(
      channelListViewModelProvider.select(
        (ChannelListState state) =>
            state.guild?.id == widget.guildId && state.categories.isNotEmpty,
      ),
    );
    ref
      ..listen(guildReadStateProvider.select((s) => s[widget.guildId]), (_, _) {
        _scrollIndicator.scheduleUpdate();
      })
      ..listen(guildListedChannelUnreadSnapshotProvider(widget.guildId), (
        _,
        _,
      ) {
        _scrollIndicator.scheduleUpdate();
      })
      ..listen<List<GuildSidebarEntry>>(guildSidebarEntriesProvider, (
        List<GuildSidebarEntry>? previous,
        List<GuildSidebarEntry> next,
      ) {
        _scrollIndicator.scheduleUpdate();
        if (_needsScrollClamp && next.isNotEmpty) {
          _scheduleScrollClamp();
        }
      })
      ..listen<String?>(activeChannelIdProvider, (_, String? next) {
        if (next != null) {
          _scheduleRevealIfHidden();
        }
      });
    if (sidebarEntries.isEmpty &&
        channelListReady &&
        _inactiveList != null &&
        _savedScrollOffset() > 0) {
      return _inactiveList!;
    }
    final List<String> indicatorOrder = <String>[
      for (final GuildSidebarEntry entry in sidebarEntries)
        if (entry.kind == GuildSidebarEntryKind.channel ||
            entry.kind == GuildSidebarEntryKind.thread)
          entry.channel!.id,
    ];
    if (!listEquals(indicatorOrder, _indicatorOrder)) {
      _indicatorOrder = indicatorOrder;
      if (_needsSelectedReveal && indicatorOrder.isNotEmpty) {
        _scheduleSelectedReveal();
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !widget.isActive) {
          return;
        }
        ref
            .read(recentGuildUnreadRetentionProvider.notifier)
            .retain(widget.guildId, _indicatorOrder);
      });
    }
    final bool showMembersEntry =
        !isMobileLayout(context) &&
        hasMembersPagePermission(
          ref.watch(
            guildPermissionsProvider(watchAccountUserId(ref)).select(
              (Map<String, int> permissions) =>
                  permissions[widget.guildId] ?? 0,
            ),
          ),
        );
    final bool isMembersSelected = ref.watch(
      routeStateProvider.select(
        (RouteState routeState) =>
            routeState.kind == RouteKind.guildMembers &&
            routeState.guildId == widget.guildId,
      ),
    );
    final bool showRolesEntry = ref.watch(
      selfAssignableRolesEntryVisibleProvider(widget.guildId),
    );
    final bool isRolesSelected =
        !isMobileLayout(context) &&
        ref.watch(
          routeStateProvider.select(
            (RouteState routeState) =>
                routeState.kind == RouteKind.guildRoles &&
                routeState.guildId == widget.guildId,
          ),
        );
    final List<Widget> pageRows = <Widget>[
      if (showMembersEntry)
        _GuildPageSidebarTile(
          icon: PhosphorIconsFill.users,
          label: FluxerLocalizations.of(context).guildMembersChannelListLabel,
          isSelected: isMembersSelected,
          onTap: () => context.go(RoutePaths.guildMembers(widget.guildId)),
        ),
      if (showRolesEntry)
        _GuildPageSidebarTile(
          icon: PhosphorIconsFill.shield,
          label: FluxerLocalizations.of(context).selfAssignableRolesPageTitle,
          isSelected: isRolesSelected,
          onTap: () => openSelfAssignableRolesPage(context, widget.guildId),
        ),
    ];
    final int membersOffset = pageRows.isEmpty ? 0 : pageRows.length + 1;
    final bool desktopPointer = usesDesktopPointerUi(context);
    final Size viewport = MediaQuery.sizeOf(context);
    final Widget channelListView = LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final Widget scrollView = CustomScrollView(
          controller: _scrollController,
          physics: _GuildSidebarScrollPhysics(
            pending: _pendingScroll,
            parent: const AlwaysScrollableScrollPhysics(),
          ),
          scrollCacheExtent: const ScrollCacheExtent.pixels(600),
          slivers: <Widget>[
            SliverPersistentHeader(
              pinned: true,
              delegate: GuildSidebarHeaderDelegate(
                guild: widget.guild,
                outageUnavailable: false,
                onTap: widget.onHeaderTap,
                onContextMenu: widget.onHeaderContextMenu,
                bannerWidth: constraints.maxWidth,
                viewportHeight: viewport.height,
                minimumShrinkOffset: _pendingScroll.value ?? 0,
              ),
            ),
            VoiceStageLiveSlot(
              guildId: widget.guildId,
              onShownChanged: (bool shown) => _liveCardShown.value = shown,
            ),
            if (desktopPointer)
              SliverToBoxAdapter(
                child: SidebarNullSpaceDropTarget(
                  trailing: false,
                  onChannelDrop: _handleNullSpaceDrop,
                ),
              ),
            SliverPadding(
              padding: EdgeInsets.only(top: desktopPointer ? 0 : 12),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((
                  BuildContext context,
                  int index,
                ) {
                  if (index < membersOffset) {
                    if (index < pageRows.length) {
                      return FluxerRovingFocusItem(child: pageRows[index]);
                    }
                    if (desktopPointer) {
                      return Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          12,
                          6,
                          20,
                          6,
                        ),
                        child: Container(
                          height: 1,
                          color: context.colors.backgroundModifierHover,
                        ),
                      );
                    }
                    return Divider(
                      height: 1,
                      indent: 12,
                      endIndent: 12,
                      color: context.colors.borderColor,
                    );
                  }
                  final GuildSidebarEntry entry =
                      sidebarEntries[index - membersOffset];
                  switch (entry.kind) {
                    case GuildSidebarEntryKind.categoryHeader:
                      return FluxerRovingFocusItem(
                        key: ValueKey<String>('cat:${entry.category!.id}'),
                        child: _CategoryHeader(
                          category: entry.category!,
                          isCollapsed: entry.isCategoryCollapsed,
                          guildId: widget.guildId,
                        ),
                      );
                    case GuildSidebarEntryKind.channel:
                      final Channel channel = entry.channel!;
                      return FluxerRovingFocusItem(
                        child: RepaintBoundary(
                          child: ChannelHoverPreload(
                            channelId: channel.id,
                            enabled: isAnnouncementConvertibleChannel(
                              channel.type,
                            ),
                            child: _ChannelTile(
                              key: ValueKey<String>(channel.id),
                              tileKey: _channelKeys.putIfAbsent(
                                channel.id,
                                GlobalKey.new,
                              ),
                              channel: channel,
                              guildId: widget.guildId,
                              guild: widget.guild,
                            ),
                          ),
                        ),
                      );
                    case GuildSidebarEntryKind.thread:
                      final String threadId = entry.channel!.id;
                      return FluxerRovingFocusItem(
                        child: RepaintBoundary(
                          child: ChannelHoverPreload(
                            channelId: threadId,
                            child: ThreadSidebarTile(
                              key: ValueKey<String>('thread:$threadId'),
                              tileKey: _channelKeys.putIfAbsent(
                                threadId,
                                GlobalKey.new,
                              ),
                              thread: entry.channel!,
                              guildId: widget.guildId,
                              isLast: entry.isLastThread,
                            ),
                          ),
                        ),
                      );
                    case GuildSidebarEntryKind.voiceParticipants:
                      if (entry.channel!.type.isStage) {
                        return VoiceStageSidebarGroup(
                          key: ValueKey<String>('stage:${entry.channel!.id}'),
                          guildId: entry.guildId!,
                          channelId: entry.channel!.id,
                        );
                      }
                      return VoiceChannelParticipantsList(
                        key: ValueKey<String>('vp:${entry.channel!.id}'),
                        guildId: entry.guildId!,
                        channelId: entry.channel!.id,
                      );
                    case GuildSidebarEntryKind.collapsedVoiceParticipants:
                      return CollapsedVoiceParticipants(
                        key: ValueKey<String>(
                          'cvp:${entry.category?.id ?? entry.channel?.id}',
                        ),
                        guildId: entry.guildId!,
                        channelIds: entry.voiceChannelIds,
                        isChannelStack: entry.channel != null,
                      );
                  }
                }, childCount: membersOffset + sidebarEntries.length),
              ),
            ),
            if (desktopPointer && sidebarEntries.isNotEmpty)
              SliverToBoxAdapter(
                child: SidebarNullSpaceDropTarget(
                  trailing: true,
                  onChannelDrop: _handleNullSpaceDrop,
                ),
              ),
          ],
        );
        if (!desktopPointer) {
          return scrollView;
        }
        return FluxerGestureDetector(
          onSecondaryTapUp: (TapUpDetails details) => unawaited(
            showChannelListContextMenu(
              context,
              ref,
              guild: widget.guild,
              position: details.globalPosition,
            ),
          ),
          child: scrollView,
        );
      },
    );
    final Widget scrollArea = ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
      child: FluxerSmoothScrollbar(
        controller: _scrollController,
        topInset: kGuildSidebarScrollIndicatorTopInset,
        bottomInset: kGuildScrollIndicatorEdgeInset,
        child: ValueListenableBuilder<bool>(
          valueListenable: _liveCardShown,
          builder: (BuildContext context, bool cardShown, Widget? child) =>
              GuildScrollIndicatorLayer(
                controller: _scrollIndicator,
                label: FluxerLocalizations.of(
                  context,
                ).scrollIndicatorNewMessages,
                animated: false,
                topInset: cardShown
                    ? kGuildSidebarHeaderMinHeight +
                          VoiceStageLiveSlot.extentOf(
                            MediaQuery.textScalerOf(context),
                          ) +
                          _kLiveCardScrollIndicatorGap
                    : kGuildSidebarScrollIndicatorTopInset,
                child: child!,
              ),
          child: Opacity(
            opacity: _needsSelectedReveal && _indicatorOrder.isNotEmpty ? 0 : 1,
            child: SidebarDragScope(
              controller: _dragController,
              child: SidebarDragAutoScroll(
                controller: _dragController,
                scrollController: _scrollController,
                topInset: kGuildSidebarHeaderMinHeight,
                child: FluxerRovingFocusList(
                  enabled: ref.watch(keyboardModeProvider),
                  child: channelListView,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    final Widget child = FluxerInputHoldScope(
      scopeKey: _holdScopeKey,
      child: KeyedSubtree(key: _holdScopeKey, child: scrollArea),
    );
    _inactiveList = child;
    return child;
  }
}

class _PendingGuildScrollOffset {
  double? value;
  bool corrected = false;
}

class _GuildSidebarScrollPhysics extends ScrollPhysics {
  const _GuildSidebarScrollPhysics({required this.pending, super.parent});

  final _PendingGuildScrollOffset pending;

  @override
  _GuildSidebarScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return _GuildSidebarScrollPhysics(
      pending: pending,
      parent: buildParent(ancestor),
    );
  }

  @override
  double adjustPositionForNewDimensions({
    required ScrollMetrics oldPosition,
    required ScrollMetrics newPosition,
    required bool isScrolling,
    required double velocity,
  }) {
    final double? target = pending.value;
    if (target == null ||
        pending.corrected ||
        isScrolling ||
        newPosition.maxScrollExtent < target) {
      return super.adjustPositionForNewDimensions(
        oldPosition: oldPosition,
        newPosition: newPosition,
        isScrolling: isScrolling,
        velocity: velocity,
      );
    }
    pending.corrected = true;
    return target.clamp(
      newPosition.minScrollExtent,
      newPosition.maxScrollExtent,
    );
  }
}
