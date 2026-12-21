part of 'guild_navbar.dart';

class _FolderPalette {
  const _FolderPalette({
    required this.surface,
    required this.expandedSurface,
    required this.miniSurface,
    required this.iconColor,
  });

  factory _FolderPalette.touch(
    BuildContext context, {
    required Color accent,
    required bool isDark,
  }) {
    final colors = context.colors;
    final Color surface = Color.lerp(
      colors.serverSidebarBackground,
      accent,
      isDark ? 0.2 : 0.15,
    )!;
    return _FolderPalette(
      surface: surface,
      expandedSurface: surface,
      miniSurface: colors.serverIconBackground,
      iconColor: colors.textPrimary,
    );
  }

  factory _FolderPalette.desktop(
    BuildContext context, {
    required Color accent,
    required bool isDark,
    required bool hovered,
    required bool selected,
  }) {
    final colors = context.colors;
    final double fill = selected
        ? (isDark ? 0.18 : 0.16)
        : hovered
        ? (isDark ? 0.14 : 0.12)
        : (isDark ? 0.10 : 0.08);
    return _FolderPalette(
      surface: fluxerCssColorMix(
        accent,
        selected
            ? colors.surfaceInteractiveSelectedBg
            : colors.surfaceInteractiveHoverBg,
        fill,
      ),
      expandedSurface: fluxerCssColorMix(
        accent,
        colors.backgroundSecondary,
        isDark ? 0.08 : 0.07,
      ),
      miniSurface: isDark
          ? fluxerCssColorMix(accent, colors.backgroundSecondary, 0.14)
          : fluxerCssColorMix(accent, colors.backgroundPrimary, 0.12),
      iconColor: fluxerCssColorMix(
        accent,
        colors.textPrimary,
        selected ? 0.28 : 0.14,
      ),
    );
  }

  final Color surface;
  final Color expandedSurface;
  final Color miniSurface;
  final Color iconColor;
}

class _GuildFolderWidget extends ConsumerStatefulWidget {
  final GuildNavbarFolder folder;
  final GlobalKey<_GuildListItemState> Function(String guildId)
  resolveGuildItemKey;

  const _GuildFolderWidget({
    required this.folder,
    required this.resolveGuildItemKey,
    super.key,
  });

  @override
  ConsumerState<_GuildFolderWidget> createState() => _GuildFolderWidgetState();
}

class _GuildFolderWidgetState extends ConsumerState<_GuildFolderWidget> {
  final ValueNotifier<bool> _hovered = ValueNotifier<bool>(false);
  var _suppressNextFolderTap = false;

  @override
  void dispose() {
    _hovered.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final folder = widget.folder;
    final isExpanded = ref.watch(
      folderExpandedStateProvider.select((s) => s.contains(folder.id)),
    );
    final bool useTouchDrag = isTouchPrimaryInput(ref);
    final String folderId = folder.id.toString();
    final bool collapseWhileDragging = ref.watch(
      guildDragProvider.select(
        (DragState state) => state.shouldCollapseDragSource(
          itemId: folderId,
          useTouchDrag: useTouchDrag,
        ),
      ),
    );
    final bool visuallyExpanded = isExpanded && !collapseWhileDragging;
    final bool showLeadingInsertionGap = ref.watch(
      guildDragProvider.select(
        (DragState state) => showFolderExternalTouchInsertionGap(
          state: state,
          folderId: folderId,
          useTouchDrag: useTouchDrag,
          edge: DropPosition.before,
        ),
      ),
    );
    final bool showTrailingInsertionGap = ref.watch(
      guildDragProvider.select(
        (DragState state) => showFolderExternalTouchInsertionGap(
          state: state,
          folderId: folderId,
          useTouchDrag: useTouchDrag,
          edge: DropPosition.after,
        ),
      ),
    );

    var anyUnread = false;
    var totalMentions = 0;
    var folderVoiceActivity = VoiceActivityType.none;
    final guildUnreadReady = ref.watch(guildReadStateReadyProvider);
    for (final guild in folder.guilds) {
      final unread = ref.watch(
        guildReadStateProvider.select((s) => s[guild.id]),
      );
      if (guildUnreadReady &&
          !guild.unavailable &&
          (unread?.hasUnread ?? false)) {
        anyUnread = true;
      }
      if (guildUnreadReady && !guild.unavailable) {
        totalMentions += unread?.mentionCount ?? 0;
      }
      final voiceActivity = ref.watch(guildVoiceActivityProvider(guild.id));
      if (voiceActivity.index > folderVoiceActivity.index) {
        folderVoiceActivity = voiceActivity;
      }
    }

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final folderAccent = folder.color != null && folder.color != 0
        ? Color(folder.color! | 0xFF000000)
        : isDark
        ? context.colors.brandPrimaryLight
        : context.colors.brandPrimary;

    final bool desktop = usesDesktopPointerUi(context);
    final double itemSpacing = GuildNavbarIconShape.itemSpacingOf(context);
    final bool folderSelected = ref.watch(
      activeGuildIdProvider.select(
        (String? id) => folder.guilds.any((Guild guild) => guild.id == id),
      ),
    );
    _FolderPalette paletteFor({required bool hovered}) => desktop
        ? _FolderPalette.desktop(
            context,
            accent: folderAccent,
            isDark: isDark,
            hovered: hovered,
            selected: folderSelected,
          )
        : _FolderPalette.touch(context, accent: folderAccent, isDark: isDark);

    return Padding(
      padding: EdgeInsets.only(bottom: itemSpacing / 2),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GuildTouchInsertionGap(isOpen: showLeadingInsertionGap),
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              if (visuallyExpanded)
                Positioned.fill(
                  bottom: desktop ? itemSpacing / 2 : 0,
                  child: Center(
                    child: Container(
                      width: desktop
                          ? GuildNavbarIconShape.desktopFolderSize + 4
                          : GuildNavbarIconShape.sizeOf(context),
                      decoration: BoxDecoration(
                        color: paletteFor(hovered: false).expandedSurface,
                        borderRadius: BorderRadius.circular(
                          desktop
                              ? GuildNavbarIconShape.desktopFolderExpandedRadius
                              : GuildNavbarIconShape.activeRadiusOf(context),
                        ),
                      ),
                    ),
                  ),
                ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GuildDragWrapper(
                    itemId: folderId,
                    isFolder: true,
                    suppressInsertionGapAfter: visuallyExpanded,
                    dragFeedback: GuildFolderDragFeedback(
                      guilds: folder.guilds,
                      folderIcon: folder.icon,
                      showIconWhenCollapsed: folder.showIconWhenCollapsed,
                    ),
                    folderPeekMenu: isMobileLayout(context)
                        ? GuildFolderPeekMenuConfig(
                            folderName: folder.name ?? _derivedFolderName,
                            guilds: folder.guilds,
                            hasUnread: anyUnread,
                            onAction: (FolderMenuAction action) async {
                              setState(() => _suppressNextFolderTap = true);
                              await _handleFolderMenuAction(action);
                            },
                          )
                        : null,
                    onPeekOpened: () {
                      setState(() => _suppressNextFolderTap = true);
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: itemSpacing / 2),
                      child: ValueListenableBuilder<bool>(
                        valueListenable: _hovered,
                        builder: (BuildContext context, bool hovered, _) =>
                            _buildFolderButton(
                              context,
                              palette: paletteFor(hovered: hovered),
                              desktop: desktop,
                              hovered: hovered,
                              emphasized: hovered || folderSelected,
                              containsCurrent: folderSelected,
                              anyUnread: anyUnread,
                              totalMentions: totalMentions,
                              folderVoiceActivity: folderVoiceActivity,
                              isExpanded: visuallyExpanded,
                            ),
                      ),
                    ),
                  ),
                  AnimatedSize(
                    duration: context.motion.panel,
                    curve: const Cubic(0.25, 0.1, 0.25, 1),
                    alignment: Alignment.topCenter,
                    child: visuallyExpanded
                        ? Padding(
                            padding: EdgeInsets.only(bottom: itemSpacing / 2),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                for (final guild in folder.guilds)
                                  _buildGuildItemInFolder(context, guild),
                              ],
                            ),
                          )
                        : const SizedBox(width: kGuildNavbarWidth),
                  ),
                ],
              ),
            ],
          ),
          GuildTouchInsertionGap(
            isOpen: visuallyExpanded && showTrailingInsertionGap,
          ),
        ],
      ),
    );
  }

  Widget _buildFolderButton(
    BuildContext context, {
    required _FolderPalette palette,
    required bool desktop,
    required bool hovered,
    required bool emphasized,
    required bool containsCurrent,
    required bool anyUnread,
    required int totalMentions,
    required VoiceActivityType folderVoiceActivity,
    required bool isExpanded,
  }) {
    final folder = widget.folder;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String folderName = folder.name ?? _derivedFolderName;
    final double iconSize = GuildNavbarIconShape.sizeOf(context);
    final GuildRailItemSemantics? railSemantics =
        GuildRailItemSemantics.maybeOf(context);
    void toggleExpanded() =>
        ref.read(folderExpandedStateProvider.notifier).toggle(folder.id);
    final VoidCallback openMenu =
        railSemantics?.openMenu ??
        () => unawaited(
          _showFolderContextMenu(context, contextMenuPositionAtCenter(context)),
        );
    final String semanticLabel = navigationItemSemanticLabel(
      l10n: l10n,
      name: folderName,
      details: <String?>[
        l10n.navA11yFolder,
        if (containsCurrent) l10n.navA11yFolderContainsCurrent,
        guildVoiceActivitySemanticWord(l10n, folderVoiceActivity),
      ],
      hasUnread: anyUnread,
      mentionCount: totalMentions,
    );
    return SizedBox(
      width: kGuildNavbarWidth,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          if (!isExpanded)
            PositionedDirectional(
              start: 0,
              top: 0,
              bottom: 0,
              child: Center(
                child: GuildNavbarPill(
                  height: hovered
                      ? GuildNavbarPill.hoverHeight
                      : anyUnread
                      ? GuildNavbarPill.unreadHeight
                      : 0,
                ),
              ),
            ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              _RightTooltip(
                content: _TooltipLabel(
                  label: isExpanded
                      ? l10n.guildNavbarCollapseFolder(folderName)
                      : folderName,
                ),
                child: MouseRegion(
                  onEnter: (_) => _hovered.value = true,
                  onExit: (_) => _hovered.value = false,
                  child: Semantics(
                    container: true,
                    button: true,
                    expanded: isExpanded,
                    label: semanticLabel,
                    onTap: toggleExpanded,
                    customSemanticsActions:
                        <CustomSemanticsAction, VoidCallback>{
                          CustomSemanticsAction(label: l10n.a11yMoreOptions):
                              openMenu,
                          ...?railSemantics?.actions,
                        },
                    excludeSemantics: true,
                    child: FluxerRovingFocusItem(
                      child: FluxerActivatable(
                        onActivate: toggleExpanded,
                        onContextMenu: openMenu,
                        focusRingRadius: BorderRadius.circular(
                          desktop
                              ? emphasized
                                    ? GuildNavbarIconShape
                                          .desktopFolderEmphasizedRadius
                                    : GuildNavbarIconShape.desktopFolderRadius
                              : GuildNavbarIconShape.activeRadiusOf(context),
                        ),
                        child: FluxerGestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            if (_suppressNextFolderTap) {
                              _suppressNextFolderTap = false;
                              return;
                            }
                            ref
                                .read(folderExpandedStateProvider.notifier)
                                .toggle(folder.id);
                          },
                          onSecondaryTapUp: (TapUpDetails details) {
                            unawaited(
                              _showFolderContextMenu(
                                context,
                                details.globalPosition,
                              ),
                            );
                          },
                          child: desktop
                              ? _buildDesktopFolderTile(
                                  context,
                                  palette: palette,
                                  isExpanded: isExpanded,
                                  emphasized: emphasized,
                                )
                              : SizedBox.square(
                                  dimension: iconSize,
                                  child: isExpanded
                                      ? Center(
                                          child: PhosphorIcon(
                                            guildFolderIconForName(folder.icon),
                                            color: context.colors.textPrimary,
                                            size: 24,
                                          ),
                                        )
                                      : Center(
                                          child: Container(
                                            width: iconSize,
                                            height: iconSize,
                                            decoration: BoxDecoration(
                                              color: palette.surface,
                                              borderRadius: BorderRadius.circular(
                                                GuildNavbarIconShape.activeRadiusOf(
                                                  context,
                                                ),
                                              ),
                                            ),
                                            child: _buildFolderContent(
                                              context,
                                              palette: palette,
                                            ),
                                          ),
                                        ),
                                ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (!isExpanded && totalMentions > 0)
                PositionedDirectional(
                  bottom: GuildNavbarPill.badgeInset,
                  end: GuildNavbarPill.badgeInset,
                  child: FluxerBadgeEntrance(
                    child: FluxerBadge.count(
                      count: totalMentions,
                      cutoutColor: context.colors.serverSidebarBackground,
                    ),
                  ),
                ),
              if (!isExpanded && folderVoiceActivity != VoiceActivityType.none)
                PositionedDirectional(
                  top: _ringBadgeOffset(context),
                  end: _ringBadgeOffset(context),
                  child: _VoiceActivityBadge(type: folderVoiceActivity),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopFolderTile(
    BuildContext context, {
    required _FolderPalette palette,
    required bool isExpanded,
    required bool emphasized,
  }) {
    final Duration duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 120);
    final double radius = emphasized
        ? GuildNavbarIconShape.desktopFolderEmphasizedRadius
        : GuildNavbarIconShape.desktopFolderRadius;
    final bool scaled = emphasized && !isExpanded;
    return SizedBox.square(
      dimension: GuildNavbarIconShape.desktopFolderSize,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          AnimatedScale(
            scale: scaled ? 1.03 : 1,
            duration: duration,
            curve: Curves.ease,
            child: AnimatedContainer(
              duration: duration,
              curve: Curves.ease,
              decoration: BoxDecoration(
                color: palette.surface,
                borderRadius: BorderRadius.circular(radius),
              ),
            ),
          ),
          if (isExpanded)
            Center(
              child: PhosphorIcon(
                guildFolderIconForName(widget.folder.icon),
                color: palette.iconColor,
                size: 24,
              ),
            )
          else
            _buildFolderContent(context, palette: palette, desktop: true),
        ],
      ),
    );
  }

  Widget _buildFolderContent(
    BuildContext context, {
    required _FolderPalette palette,
    bool desktop = false,
  }) {
    final folder = widget.folder;
    if (folder.showIconWhenCollapsed) {
      return Center(
        child: PhosphorIcon(
          guildFolderIconForName(folder.icon ?? 'folder'),
          color: palette.iconColor,
          size: 24,
        ),
      );
    }

    final gridGuilds = folder.guilds.take(4).toList();
    return LayoutBuilder(
      builder: (context, constraints) {
        const double gridPadding = 4;
        const double gridGap = 2;
        final double cellSize =
            (constraints.maxWidth - gridPadding * 2 - gridGap) / 2;
        return Padding(
          padding: const EdgeInsets.all(gridPadding),
          child: Wrap(
            spacing: gridGap,
            runSpacing: gridGap,
            children: [
              for (final guild in gridGuilds)
                SizedBox.square(
                  dimension: cellSize,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      desktop
                          ? GuildNavbarIconShape.desktopFolderMiniIconRadius
                          : cellSize * 0.3,
                    ),
                    child: guild.iconUrl != null
                        ? CachedNetworkImage(
                            imageUrl: guild.iconUrl!,
                            fit: BoxFit.cover,
                            memCacheWidth: _guildNavbarIconMemCache(
                              context,
                              cellSize,
                            ),
                            memCacheHeight: _guildNavbarIconMemCache(
                              context,
                              cellSize,
                            ),
                          )
                        : ColoredBox(
                            color: palette.miniSurface,
                            child: FluxerGuildAcronym(name: guild.name),
                          ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGuildItemInFolder(BuildContext context, Guild guild) {
    return Consumer(
      builder: (context, ref, child) {
        final FluxerLocalizations l10n = FluxerLocalizations.of(context);
        final unread = ref.watch(
          guildReadStateProvider.select((s) => s[guild.id]),
        );
        final guildUnreadReady = ref.watch(guildReadStateReadyProvider);
        final muteState = ref.watch(guildMuteProvider(guild.id)).value;
        final voiceActivity = ref.watch(guildVoiceActivityProvider(guild.id));
        final permissions = ref.watch(
          guildPermissionsProvider(
            watchAccountUserId(ref),
          ).select((s) => s[guild.id] ?? 0),
        );
        final invitesPaused =
            guild.features.contains('INVITES_DISABLED') &&
            hasPermission(permissions, PermissionBits.manageGuild);
        final currentUserId = ref.watch(currentUserIdProvider);
        final developerMode = ref.watch(
          userSettingsViewModelProvider.select((s) => s.developerMode),
        );
        final GlobalKey<_GuildListItemState> itemKey = widget
            .resolveGuildItemKey(guild.id);
        final bool isSelected = ref.watch(
          activeGuildIdProvider.select((String? id) => id == guild.id),
        );
        return GuildDragWrapper(
          itemId: guild.id,
          isFolder: false,
          allowCombine: false,
          allowsGuildMergeAsSource: false,
          parentFolderId: widget.folder.id.toString(),
          dragFeedback: GuildDragFeedback(
            label: guild.name,
            iconUrl: guild.iconUrl,
            isUnavailable: guild.unavailable,
          ),
          peekMenu: buildGuildPeekMenuConfig(
            context,
            guild: guild,
            hasUnread: !guild.unavailable && (unread?.hasUnread ?? false),
            onAction:
                (BuildContext actionContext, GuildIconPeekAction action) async {
                  await itemKey.currentState?.handlePeekAction(
                    actionContext,
                    action,
                  );
                },
          ),
          child: _GuildListItem(
            key: itemKey,
            label: guild.name,
            guild: guild,
            isSelected: isSelected,
            permissions: permissions,
            isOwner: guild.ownerId == currentUserId,
            iconUrl: guild.iconUrl,
            isUnavailable: guild.unavailable,
            isMuted: muteState?.isMuted ?? false,
            muteEndTime: muteState?.muteEndTime,
            hideMutedChannels: muteState?.hideMutedChannels ?? false,
            voiceActivity: voiceActivity,
            hasUnread: !guild.unavailable && (unread?.hasUnread ?? false),
            mentionCount: guild.unavailable ? 0 : unread?.mentionCount ?? 0,
            guildUnreadReady: guildUnreadReady,
            invitesPaused: invitesPaused,
            developerMode: developerMode,
            enableLongPressMenu: !isMobileLayout(context),
            resolveTabRoute: () => guildTabRoute(ref.container, guild.id),
            onTap: () {
              unawaited(
                DrawerNavigationCoordinator.selectGuild(
                  ref.container,
                  guild.id,
                ),
              );
            },
            onMenuOpened: () {
              ref
                  .read(guildSyncProvider(readAccountUserId(ref)).notifier)
                  .syncIfNeeded(guild.id);
            },
            resolveMenuPermissions: () =>
                _resolveGuildMenuPermissions(ref, guild.id),
            resolveCanInvite: () => _resolveGuildCanInvite(ref, guild.id),
            onMarkAsRead: () {
              unawaited(
                markGuildAsRead(
                  guild.id,
                  ref.read(fluxerDatabaseProvider),
                  ref.read(fluxerClientProvider),
                ),
              );
            },
            onLeaveGuild: () {
              unawaited(leaveGuildAndCleanup(ref, guild.id));
            },
            onDeleteMyMessages: (guildId) async {
              await ref
                  .read(fluxerClientProvider)
                  .guilds
                  .bulkDeleteMyMessagesInGuild(
                    guildId: guildId,
                    body: const SudoVerificationSchema(),
                  );
            },
            onGuildSettingsAction: (action) {
              unawaited(
                updateGuildUserSettings(
                  action,
                  guild.id,
                  ref.read(fluxerDatabaseProvider),
                  ref.read(fluxerClientProvider),
                ),
              );
            },
            onCreateCategory: (name) {
              unawaited(
                ref
                    .read(fluxerClientProvider)
                    .guilds
                    .createGuildChannel(
                      guildId: guild.id,
                      body: ChannelCreateRequest4(
                        name: name,
                        type: GuildCategoryChannelCreateRequestTypeType
                            .guildCategory,
                        permissionOverwrites: [],
                        contentWarningLevel: ContentWarningLevelInput.inherit,
                      ),
                    ),
              );
            },
            onCreateChannel: (request) {
              unawaited(
                ref
                    .read(fluxerClientProvider)
                    .guilds
                    .createGuildChannel(guildId: guild.id, body: request),
              );
            },
            onCreateInvite:
                ({
                  int maxAge = 604800,
                  int maxUses = 0,
                  bool temporary = false,
                }) {
                  return createGuildInviteLink(
                    ref: ref,
                    guildId: guild.id,
                    maxAge: maxAge,
                    maxUses: maxUses,
                    temporary: temporary,
                  );
                },
            onGetRecipients: () =>
                loadInvitePeopleRecipients(ref: ref, l10n: l10n),
            onSendInviteTo: (channelId, recipientId, url) {
              return sendInviteLinkMessage(
                ref: ref,
                channelId: channelId,
                recipientId: recipientId,
                url: url,
              );
            },
            onGetPrivacyState: () => getGuildPrivacyState(
              db: ref.read(fluxerDatabaseProvider),
              userId: ref.read(currentUserIdProvider)!,
              guildId: guild.id,
            ),
            onToggleDms: ({required bool allowed}) {
              unawaited(
                updateGuildPrivacySetting(
                  client: ref.read(fluxerClientProvider),
                  db: ref.read(fluxerDatabaseProvider),
                  userId: ref.read(currentUserIdProvider)!,
                  guildId: guild.id,
                  dmsAllowed: allowed,
                ),
              );
            },
            onToggleBotDms: ({required bool allowed}) {
              unawaited(
                updateGuildPrivacySetting(
                  client: ref.read(fluxerClientProvider),
                  db: ref.read(fluxerDatabaseProvider),
                  userId: ref.read(currentUserIdProvider)!,
                  guildId: guild.id,
                  botDmsAllowed: allowed,
                ),
              );
            },
            onGetGuildDebugJson: () => buildGuildDebugJson(
              client: ref.read(fluxerClientProvider),
              db: ref.read(fluxerDatabaseProvider),
              userId: ref.read(currentUserIdProvider)!,
              guildId: guild.id,
            ),
            onShowToast: (toast) {
              ref.read(toastProvider.notifier).show(toast);
            },
            onGetNotificationSettings: () => getGuildNotificationSettings(
              db: ref.read(fluxerDatabaseProvider),
              guildId: guild.id,
            ),
            onUpdateNotificationSetting:
                ({
                  bool? muted,
                  UserNotificationSettings? messageNotifications,
                  bool? suppressEveryone,
                  bool? suppressRoles,
                  bool? mobilePush,
                }) {
                  unawaited(
                    updateGuildNotificationSetting(
                      db: ref.read(fluxerDatabaseProvider),
                      client: ref.read(fluxerClientProvider),
                      guildId: guild.id,
                      muted: muted,
                      messageNotifications: messageNotifications,
                      suppressEveryone: suppressEveryone,
                      suppressRoles: suppressRoles,
                      mobilePush: mobilePush,
                    ),
                  );
                },
            onGetGuildChannels: () => getGuildChannelsForSettings(
              db: ref.read(fluxerDatabaseProvider),
              guildId: guild.id,
            ),
            onUpdateChannelOverride:
                (channelId, messageNotifications, {required muted}) {
                  unawaited(
                    ref
                        .read(guildUserSettingsRepositoryProvider)
                        .updateChannelOverride(
                          guildId: guild.id,
                          channelId: channelId,
                          messageNotifications:
                              UserNotificationSettings.fromJson(
                                messageNotifications,
                              ),
                          muted: muted,
                        ),
                  );
                },
            onRemoveChannelOverride: (channelId) {
              unawaited(
                ref
                    .read(guildUserSettingsRepositoryProvider)
                    .removeChannelOverride(
                      guildId: guild.id,
                      channelId: channelId,
                    ),
              );
            },
          ),
        );
      },
    );
  }

  String get _derivedFolderName {
    final names = widget.folder.guilds.take(3).map((g) => g.name);
    return names.join(', ');
  }

  bool _folderHasUnread() {
    final bool guildUnreadReady = ref.read(guildReadStateReadyProvider);
    if (!guildUnreadReady) {
      return false;
    }
    for (final Guild guild in widget.folder.guilds) {
      if (guild.unavailable) {
        continue;
      }
      final unread = ref.read(guildReadStateProvider)[guild.id];
      if (unread?.hasUnread ?? false) {
        return true;
      }
    }
    return false;
  }

  Future<void> _handleFolderMenuAction(FolderMenuAction action) async {
    if (action == FolderMenuAction.folderSettings) {
      await GuildFolderSettingsModal.show(context, folderId: widget.folder.id);
      return;
    }
    final String? userId = ref.read(currentUserIdProvider);
    if (userId == null) {
      return;
    }
    await handleFolderMenuAction(
      action: action,
      guilds: widget.folder.guilds,
      db: ref.read(fluxerDatabaseProvider),
      client: ref.read(fluxerClientProvider),
      userId: userId,
    );
  }

  Future<void> _showFolderContextMenu(
    BuildContext context,
    Offset position,
  ) async {
    final FolderMenuAction? action = await showFolderContextMenu(
      context,
      position: position,
      guilds: widget.folder.guilds,
      hasUnread: _folderHasUnread(),
    );
    if (action != null && context.mounted) {
      await _handleFolderMenuAction(action);
    }
  }
}

Future<int> _resolveGuildMenuPermissions(WidgetRef ref, String guildId) async {
  await ref
      .read(guildPermissionsProvider(readAccountUserId(ref)).notifier)
      .refreshPermissions(guildId);
  return ref.read(guildPermissionsProvider(readAccountUserId(ref)))[guildId] ??
      0;
}

Future<bool> _resolveGuildCanInvite(WidgetRef ref, String guildId) async {
  return (await resolveGuildInvitableChannel(ref: ref, guildId: guildId)) !=
      null;
}

typedef _GuildMenuTarget = ({
  Guild guild,
  bool hasUnread,
  bool isMuted,
  DateTime? muteEndTime,
  bool hideMutedChannels,
  bool isOwner,
  bool developerMode,
  int permissions,
  bool canInvite,
});

Future<_GuildMenuTarget> _resolveGuildMenuTarget(
  WidgetRef ref,
  Guild guild,
) async {
  final Guild current =
      ref
          .read(guildListViewModelProvider)
          .guilds
          .where((Guild g) => g.id == guild.id)
          .firstOrNull ??
      guild;
  final unread = ref.read(guildReadStateProvider)[guild.id];
  final muteState = ref.read(guildMuteProvider(guild.id)).value;
  final int permissions = await _resolveGuildMenuPermissions(ref, guild.id);
  final bool canInvite = await _resolveGuildCanInvite(ref, guild.id);
  return (
    guild: current,
    hasUnread: !current.unavailable && (unread?.hasUnread ?? false),
    isMuted: muteState?.isMuted ?? false,
    muteEndTime: muteState?.muteEndTime,
    hideMutedChannels: muteState?.hideMutedChannels ?? false,
    isOwner: current.ownerId == ref.read(currentUserIdProvider),
    developerMode: ref.read(userSettingsViewModelProvider).developerMode,
    permissions: permissions,
    canInvite: canInvite,
  );
}

Future<void> presentGuildMenuSheet(
  BuildContext context,
  WidgetRef ref, {
  required Guild guild,
  BuildContext? anchorContext,
  VoidCallback? onMenuClosed,
  bool compactHeaderList = false,
}) async {
  final _GuildMenuTarget target = await _resolveGuildMenuTarget(ref, guild);
  if (!context.mounted) {
    return;
  }
  final GuildAction? action = await showGuildBottomSheet(
    context,
    guild: target.guild,
    hasUnread: target.hasUnread,
    isMuted: target.isMuted,
    isOwner: target.isOwner,
    permissions: target.permissions,
    canInvite: target.canInvite,
    muteEndTime: target.muteEndTime,
    hideMutedChannels: target.hideMutedChannels,
    developerMode: target.developerMode,
    anchorContext: anchorContext,
    compactHeaderList: compactHeaderList,
  );
  onMenuClosed?.call();
  if (action == null || !context.mounted) {
    return;
  }
  await runGuildMenuAction(context, ref, guild: guild, action: action);
}

Future<void> presentGuildContextMenuAt(
  BuildContext context,
  WidgetRef ref, {
  required Guild guild,
  required Offset position,
}) async {
  ref
      .read(guildSyncProvider(readAccountUserId(ref)).notifier)
      .syncIfNeeded(guild.id);
  final _GuildMenuTarget target = await _resolveGuildMenuTarget(ref, guild);
  if (!context.mounted) {
    return;
  }
  final GuildAction? action = await showGuildContextMenu(
    context,
    position: position,
    guild: target.guild,
    hasUnread: target.hasUnread,
    isMuted: target.isMuted,
    isOwner: target.isOwner,
    permissions: target.permissions,
    canInvite: target.canInvite,
    muteEndTime: target.muteEndTime,
    hideMutedChannels: target.hideMutedChannels,
    developerMode: target.developerMode,
  );
  if (action == null || !context.mounted) {
    return;
  }
  await runGuildMenuAction(context, ref, guild: guild, action: action);
}

Future<void> runGuildMenuAction(
  BuildContext context,
  WidgetRef ref, {
  required Guild guild,
  required GuildAction action,
}) async {
  final GlobalKey<_GuildListItemState> menuKey =
      GlobalKey<_GuildListItemState>();
  final OverlayState overlay = Overlay.of(context);
  late final OverlayEntry entry;
  final Completer<void> mounted = Completer<void>();
  entry = OverlayEntry(
    builder: (BuildContext overlayContext) {
      return Offstage(
        child: _buildGuildMenuActionItem(
          context: overlayContext,
          ref: ref,
          guild: guild,
          key: menuKey,
          onMounted: () {
            if (!mounted.isCompleted) {
              mounted.complete();
            }
          },
        ),
      );
    },
  );
  overlay.insert(entry);
  await mounted.future;
  if (context.mounted) {
    menuKey.currentState?.handleMenuAction(context, action);
  }
  entry
    ..remove()
    ..dispose();
}

Widget _buildGuildMenuActionItem({
  required BuildContext context,
  required WidgetRef ref,
  required Guild guild,
  required GlobalKey<_GuildListItemState> key,
  required VoidCallback onMounted,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final unread = ref.read(guildReadStateProvider)[guild.id];
  final muteState = ref.read(guildMuteProvider(guild.id)).value;
  final permissions =
      ref.read(guildPermissionsProvider(readAccountUserId(ref)))[guild.id] ?? 0;
  final String? currentUserId = ref.read(currentUserIdProvider);
  final bool developerMode = ref.read(
    userSettingsViewModelProvider.select((s) => s.developerMode),
  );
  return _GuildListItem(
    key: key,
    label: guild.name,
    guild: guild,
    permissions: permissions,
    isOwner: guild.ownerId == currentUserId,
    isMuted: muteState?.isMuted ?? false,
    muteEndTime: muteState?.muteEndTime,
    hideMutedChannels: muteState?.hideMutedChannels ?? false,
    hasUnread: !guild.unavailable && (unread?.hasUnread ?? false),
    developerMode: developerMode,
    onTap: () {},
    onMenuOpened: () {
      ref
          .read(guildSyncProvider(readAccountUserId(ref)).notifier)
          .syncIfNeeded(guild.id);
    },
    onMarkAsRead: () {
      unawaited(
        markGuildAsRead(
          guild.id,
          ref.read(fluxerDatabaseProvider),
          ref.read(fluxerClientProvider),
        ),
      );
    },
    onLeaveGuild: () {
      unawaited(leaveGuildAndCleanup(ref, guild.id));
    },
    onDeleteMyMessages: (String guildId) async {
      await ref
          .read(fluxerClientProvider)
          .guilds
          .bulkDeleteMyMessagesInGuild(
            guildId: guildId,
            body: const SudoVerificationSchema(),
          );
    },
    onGuildSettingsAction: (GuildAction action) {
      unawaited(
        updateGuildUserSettings(
          action,
          guild.id,
          ref.read(fluxerDatabaseProvider),
          ref.read(fluxerClientProvider),
        ),
      );
    },
    onCreateCategory: (String name) {
      unawaited(
        ref
            .read(fluxerClientProvider)
            .guilds
            .createGuildChannel(
              guildId: guild.id,
              body: ChannelCreateRequest4(
                name: name,
                type: GuildCategoryChannelCreateRequestTypeType.guildCategory,
                permissionOverwrites: const [],
                contentWarningLevel: ContentWarningLevelInput.inherit,
              ),
            ),
      );
    },
    onCreateChannel: (ChannelCreateRequest request) {
      unawaited(
        ref
            .read(fluxerClientProvider)
            .guilds
            .createGuildChannel(guildId: guild.id, body: request),
      );
    },
    onCreateInvite:
        ({int maxAge = 604800, int maxUses = 0, bool temporary = false}) {
          return createGuildInviteLink(
            ref: ref,
            guildId: guild.id,
            maxAge: maxAge,
            maxUses: maxUses,
            temporary: temporary,
          );
        },
    onGetRecipients: () => loadInvitePeopleRecipients(ref: ref, l10n: l10n),
    onSendInviteTo: (String? channelId, String? recipientId, String url) {
      return sendInviteLinkMessage(
        ref: ref,
        channelId: channelId,
        recipientId: recipientId,
        url: url,
      );
    },
    onGetPrivacyState: () => getGuildPrivacyState(
      db: ref.read(fluxerDatabaseProvider),
      userId: ref.read(currentUserIdProvider)!,
      guildId: guild.id,
    ),
    onToggleDms: ({required bool allowed}) {
      unawaited(
        updateGuildPrivacySetting(
          client: ref.read(fluxerClientProvider),
          db: ref.read(fluxerDatabaseProvider),
          userId: ref.read(currentUserIdProvider)!,
          guildId: guild.id,
          dmsAllowed: allowed,
        ),
      );
    },
    onToggleBotDms: ({required bool allowed}) {
      unawaited(
        updateGuildPrivacySetting(
          client: ref.read(fluxerClientProvider),
          db: ref.read(fluxerDatabaseProvider),
          userId: ref.read(currentUserIdProvider)!,
          guildId: guild.id,
          botDmsAllowed: allowed,
        ),
      );
    },
    onGetGuildDebugJson: () => buildGuildDebugJson(
      client: ref.read(fluxerClientProvider),
      db: ref.read(fluxerDatabaseProvider),
      userId: ref.read(currentUserIdProvider)!,
      guildId: guild.id,
    ),
    onShowToast: (FluxerToast toast) {
      ref.read(toastProvider.notifier).show(toast);
    },
    onGetNotificationSettings: () => getGuildNotificationSettings(
      db: ref.read(fluxerDatabaseProvider),
      guildId: guild.id,
    ),
    onUpdateNotificationSetting:
        ({
          bool? muted,
          UserNotificationSettings? messageNotifications,
          bool? suppressEveryone,
          bool? suppressRoles,
          bool? mobilePush,
        }) {
          unawaited(
            updateGuildNotificationSetting(
              db: ref.read(fluxerDatabaseProvider),
              client: ref.read(fluxerClientProvider),
              guildId: guild.id,
              muted: muted,
              messageNotifications: messageNotifications,
              suppressEveryone: suppressEveryone,
              suppressRoles: suppressRoles,
              mobilePush: mobilePush,
            ),
          );
        },
    onGetGuildChannels: () => getGuildChannelsForSettings(
      db: ref.read(fluxerDatabaseProvider),
      guildId: guild.id,
    ),
    onUpdateChannelOverride:
        (String channelId, int messageNotifications, {required bool muted}) {
          unawaited(
            ref
                .read(guildUserSettingsRepositoryProvider)
                .updateChannelOverride(
                  guildId: guild.id,
                  channelId: channelId,
                  messageNotifications: UserNotificationSettings.fromJson(
                    messageNotifications,
                  ),
                  muted: muted,
                ),
          );
        },
    onRemoveChannelOverride: (String channelId) {
      unawaited(
        ref
            .read(guildUserSettingsRepositoryProvider)
            .removeChannelOverride(guildId: guild.id, channelId: channelId),
      );
    },
    onMounted: onMounted,
  );
}

Future<Map<String, Object?>> buildGuildDebugJson({
  required FluxerClient client,
  required FluxerDatabase db,
  required String userId,
  required String guildId,
}) async {
  final response = await client.guilds.getGuild(guildId: guildId);
  final json = response.toJson()..remove('permissions');

  final member = await db.memberDao.getMemberByUserId(userId, guildId);
  if (member?.joinedAt != null) {
    json['joined_at'] = member!.joinedAt!.toUtc().toIso8601String();
  }

  final server = await db.guildDao.getServerById(guildId);
  json['unavailable'] = server?.unavailable ?? false;
  json['member_count'] = server?.memberCount ?? 0;

  final roles = await db.roleDao.getRoles(guildId);
  final rolesMap = <String, Object>{};
  for (final role in roles) {
    rolesMap[role.id] = {
      'id': role.id,
      'name': role.name,
      'color': role.color,
      'position': role.position,
      'hoist_position': role.hoist ? role.position : null,
      'permissions': role.permissions,
      'hoist': role.hoist,
    };
  }
  json['roles'] = rolesMap;

  return json;
}
