part of 'guild_navbar.dart';

class _GuildListItemState extends State<_GuildListItem>
    with WindowHoverGate<_GuildListItem> {
  var _isHovered = false;
  var _isPressed = false;
  var _isMenuOpen = false;

  Future<void> _trackMenu(Future<void> Function() open) async {
    if (mounted) {
      setState(() => _isMenuOpen = true);
    }
    try {
      await open();
    } finally {
      if (mounted) {
        setState(() => _isMenuOpen = false);
      }
    }
  }

  void _setPressed(bool value) {
    if (_isPressed != value) {
      setState(() => _isPressed = value);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onMounted?.call();
    });
  }

  bool get _displayHasUnread => widget.guildUnreadReady && widget.hasUnread;

  int get _displayMentionCount =>
      widget.guildUnreadReady ? widget.mentionCount : 0;

  String _guildSemanticLabel(FluxerLocalizations l10n) =>
      navigationItemSemanticLabel(
        l10n: l10n,
        name: widget.label,
        details: <String?>[
          if (widget.isUnavailable) l10n.guildNavbarTemporarilyUnavailable,
          if (!widget.isUnavailable)
            guildVoiceActivitySemanticWord(l10n, widget.voiceActivity),
          if (!widget.isUnavailable && widget.invitesPaused)
            l10n.navA11yInvitesPaused,
        ],
        hasUnread: _displayHasUnread,
        mentionCount: _displayMentionCount,
        isMuted: widget.isMuted,
      );

  VoidCallback? _semanticMenuAction(
    BuildContext context,
    GuildRailItemSemantics? railSemantics,
  ) {
    final bool hasContextMenu =
        widget.guild != null || widget.onContextMenu != null;
    if (usesDesktopPointerUi(context)) {
      return hasContextMenu
          ? () => unawaited(
              _showContextMenu(context, contextMenuPositionAtCenter(context)),
            )
          : null;
    }
    final VoidCallback? railMenu = railSemantics?.openMenu;
    if (railMenu != null) {
      return railMenu;
    }
    if (widget.guild != null) {
      return () => unawaited(showActionSheet());
    }
    return hasContextMenu
        ? () => unawaited(
            _showContextMenu(context, contextMenuPositionAtCenter(context)),
          )
        : null;
  }

  Widget _buildIconFace(
    BuildContext context, {
    required String? iconUrl,
    required String? activeAnimatedIconUrl,
  }) {
    if (iconUrl != null) {
      final int cacheSize = _guildNavbarIconMemCache(
        context,
        GuildNavbarIconShape.sizeOf(context),
      );
      return ReloadOnNetworkRestored(
        builder: (BuildContext context, VoidCallback onFailed) =>
            CachedNetworkImage(
              imageUrl: iconUrl,
              fit: BoxFit.cover,
              width: GuildNavbarIconShape.sizeOf(context),
              height: GuildNavbarIconShape.sizeOf(context),
              memCacheWidth: cacheSize,
              memCacheHeight: cacheSize,
              fadeInDuration: activeAnimatedIconUrl != null
                  ? context.motion.panel
                  : const Duration(milliseconds: 500),
              errorBuilder: (context, url, error) {
                onFailed();
                return _buildBackupIcon(context);
              },
              progressIndicatorBuilder: (context, url, progress) =>
                  _buildBackupIcon(context),
            ),
      );
    }
    return Builder(builder: _buildBackupIcon);
  }

  Widget _buildBackupIcon(BuildContext context) {
    final Color iconColor =
        IconTheme.of(context).color ?? context.colors.textPrimary;
    final IconData? icon = widget.icon;
    if (icon == null) {
      return FluxerGuildAcronym(name: widget.label, color: iconColor);
    }
    return Center(
      child: PhosphorIcon(
        icon,
        color: iconColor,
        size: usesDesktopPointerUi(context)
            ? GuildNavbarIconShape.desktopFaceIconSize
            : 32,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool showHoverState = (_isHovered && hoverAllowed) || _isMenuOpen;
    final isActive = widget.isSelected || showHoverState || _isPressed;
    final activeAnimatedIconUrl = widget.isSelected || showHoverState
        ? widget.guild?.animatedIconUrl
        : null;
    final iconUrl = activeAnimatedIconUrl ?? widget.iconUrl;
    final hasImage = iconUrl != null;

    final String? guildId = widget.guild?.id;
    final GuildRailItemSemantics? railSemantics =
        GuildRailItemSemantics.maybeOf(context);
    final VoidCallback? openMenu = _semanticMenuAction(context, railSemantics);
    return NewTabClickArea.resolved(
      resolve: widget.resolveTabRoute,
      child: ChannelHoverPreload(
        enabled: !widget.isSelected && !widget.isUnavailable && guildId != null,
        resolveChannelId: (WidgetRef ref) => guildId == null
            ? null
            : ref.read(guildLastChannelMemoryProvider).peekLastChannel(guildId),
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: GuildNavbarIconShape.itemSpacingOf(context) / 2,
          ),
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              const SizedBox(width: kGuildNavbarWidth),
              PositionedDirectional(
                start: 0,
                top: 0,
                bottom: 0,
                child: Center(
                  child: GuildNavbarPill(
                    height: widget.isSelected
                        ? GuildNavbarPill.selectedHeight
                        : showHoverState
                        ? GuildNavbarPill.hoverHeight
                        : _displayHasUnread
                        ? GuildNavbarPill.unreadHeight
                        : 0,
                  ),
                ),
              ),
              _RightTooltip(
                content: widget.guild != null
                    ? _GuildTooltipContent(
                        guild: widget.guild!,
                        permissions: widget.permissions,
                        isMuted: widget.isMuted,
                        muteEndTime: widget.muteEndTime,
                      )
                    : _TooltipLabel(label: widget.label),
                child: MouseRegion(
                  onEnter: (_) {
                    attachHoverGate();
                    setState(() => _isHovered = true);
                  },
                  onExit: (_) {
                    detachHoverGate();
                    setState(() => _isHovered = false);
                  },
                  child: Semantics(
                    container: true,
                    button: true,
                    selected: widget.isSelected,
                    expanded: widget.semanticExpanded,
                    label: _guildSemanticLabel(l10n),
                    onTap: widget.onTap,
                    customSemanticsActions:
                        <CustomSemanticsAction, VoidCallback>{
                          CustomSemanticsAction(label: l10n.a11yMoreOptions):
                              ?openMenu,
                          ...?railSemantics?.actions,
                        },
                    excludeSemantics: true,
                    child: FluxerGestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: widget.onTap,
                      onTapDown: (_) => _setPressed(true),
                      onTapUp: (_) => _setPressed(false),
                      onTapCancel: () => _setPressed(false),
                      onSecondaryTapUp:
                          widget.guild != null || widget.onContextMenu != null
                          ? (details) => unawaited(
                              _showContextMenu(context, details.globalPosition),
                            )
                          : null,
                      onLongPressStart:
                          widget.guild == null &&
                              widget.onContextMenu != null &&
                              !usesDesktopPointerUi(context)
                          ? (details) => unawaited(
                              _showContextMenu(context, details.globalPosition),
                            )
                          : null,
                      onLongPress:
                          widget.guild != null && widget.enableLongPressMenu
                          ? () => unawaited(showActionSheet())
                          : null,
                      child: SizedBox(
                        width: kGuildNavbarWidth,
                        height: GuildNavbarIconShape.sizeOf(context),
                        child: Center(
                          child: FluxerRovingFocusItem(
                            child: FluxerActivatable(
                              onActivate: widget.onTap,
                              onContextMenu: openMenu,
                              focusRingRadius: BorderRadius.circular(
                                isActive
                                    ? GuildNavbarIconShape.activeRadiusOf(
                                        context,
                                      )
                                    : GuildNavbarIconShape.idleRadiusOf(
                                        context,
                                      ),
                              ),
                              child: SizedBox.square(
                                dimension: GuildNavbarIconShape.sizeOf(context),
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Center(
                                      child: GuildNavbarIconShape(
                                        isActive: isActive,
                                        hasImage: hasImage,
                                        child: _buildIconFace(
                                          context,
                                          iconUrl: iconUrl,
                                          activeAnimatedIconUrl:
                                              activeAnimatedIconUrl,
                                        ),
                                      ),
                                    ),
                                    if (!widget.isUnavailable &&
                                        _displayMentionCount > 0)
                                      PositionedDirectional(
                                        bottom: GuildNavbarPill.badgeInset,
                                        end: GuildNavbarPill.badgeInset,
                                        child: FluxerBadgeEntrance(
                                          child: FluxerBadge.count(
                                            count: _displayMentionCount,
                                            cutoutColor: context
                                                .colors
                                                .serverSidebarBackground,
                                          ),
                                        ),
                                      ),
                                    if (!widget.isUnavailable &&
                                        widget.voiceActivity !=
                                            VoiceActivityType.none)
                                      PositionedDirectional(
                                        top: _ringBadgeOffset(context),
                                        end: _ringBadgeOffset(context),
                                        child: _VoiceActivityBadge(
                                          type: widget.voiceActivity,
                                        ),
                                      ),
                                    if (!widget.isUnavailable &&
                                        widget.invitesPaused &&
                                        _displayMentionCount == 0 &&
                                        widget.voiceActivity ==
                                            VoiceActivityType.none)
                                      PositionedDirectional(
                                        bottom: _ringBadgeOffset(context),
                                        end: _ringBadgeOffset(context),
                                        child: const _PauseBadge(),
                                      ),
                                    if (widget.isUnavailable)
                                      const PositionedDirectional(
                                        top: 0,
                                        end: 0,
                                        child: _GuildUnavailableBadge(),
                                      ),
                                  ],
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
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showContextMenu(BuildContext context, Offset position) {
    final Future<void> Function(Offset position)? onContextMenu =
        widget.onContextMenu;
    if (widget.guild == null) {
      if (onContextMenu == null) {
        return Future<void>.value();
      }
      return _trackMenu(() => onContextMenu(position));
    }
    return _trackMenu(() => _showGuildContextMenu(context, position));
  }

  Future<void> _showGuildContextMenu(
    BuildContext context,
    Offset position,
  ) async {
    widget.onMenuOpened?.call();
    final int permissions = widget.resolveMenuPermissions != null
        ? await widget.resolveMenuPermissions!()
        : widget.permissions;
    final bool canInvite = widget.resolveCanInvite != null
        ? await widget.resolveCanInvite!()
        : hasPermission(permissions, PermissionBits.createInstantInvite);
    if (!context.mounted) {
      return;
    }
    final action = await showGuildContextMenu(
      context,
      position: position,
      guild: widget.guild!,
      hasUnread: widget.hasUnread,
      isMuted: widget.isMuted,
      isOwner: widget.isOwner,
      permissions: permissions,
      canInvite: canInvite,
      muteEndTime: widget.muteEndTime,
      hideMutedChannels: widget.hideMutedChannels,
      developerMode: widget.developerMode,
    );
    if (context.mounted && action != null) {
      _handleAction(context, action);
    }
  }

  Future<void> showActionSheet() async {
    if (widget.guild == null) {
      return;
    }
    widget.onMenuOpened?.call();
    if (usesDesktopPointerUi(context)) {
      return;
    }
    final int permissions = widget.resolveMenuPermissions != null
        ? await widget.resolveMenuPermissions!()
        : widget.permissions;
    final bool canInvite = widget.resolveCanInvite != null
        ? await widget.resolveCanInvite!()
        : hasPermission(permissions, PermissionBits.createInstantInvite);
    if (!mounted) {
      return;
    }
    final action = await showGuildBottomSheet(
      context,
      guild: widget.guild!,
      hasUnread: widget.hasUnread,
      isMuted: widget.isMuted,
      isOwner: widget.isOwner,
      permissions: permissions,
      canInvite: canInvite,
      muteEndTime: widget.muteEndTime,
      hideMutedChannels: widget.hideMutedChannels,
      developerMode: widget.developerMode,
    );
    if (mounted && action != null) {
      _handleAction(context, action);
    }
  }

  Future<void> handlePeekAction(
    BuildContext context,
    GuildIconPeekAction action,
  ) async {
    if (widget.guild == null) {
      return;
    }
    widget.onMenuOpened?.call();
    switch (action) {
      case GuildIconPeekAction.markAsRead:
        _handleAction(context, GuildAction.markAsRead);
      case GuildIconPeekAction.notifications:
        await _showNotificationSettingsSheet(context);
      case GuildIconPeekAction.moreOptions:
        await showActionSheet();
    }
  }

  Future<void> _showCreateChannelModal(BuildContext context) async {
    final ChannelCreateRequest? request = await CreateChannelSheet.show(
      context,
      guildId: widget.guild?.id,
    );
    if (request != null && context.mounted) {
      widget.onCreateChannel?.call(request);
    }
  }

  Future<void> _showCreateCategoryModal(BuildContext context) async {
    final String? name = await CreateCategorySheet.show(context);
    if (name != null && name.isNotEmpty && context.mounted) {
      widget.onCreateCategory?.call(name);
    }
  }

  Future<void> _showInviteMembersModal(BuildContext context) async {
    final String? guildId = widget.guild?.id;
    final Future<({String url, String channelName, bool useVanityUrl})?>
    Function({int maxAge, int maxUses, bool temporary})?
    createInvite = widget.onCreateInvite;
    final Future<List<InvitePeopleRecipient>> Function()? getRecipients =
        widget.onGetRecipients;
    final Future<void> Function(
      String? channelId,
      String? recipientId,
      String inviteUrl,
    )?
    sendInvite = widget.onSendInviteTo;
    if (guildId == null ||
        createInvite == null ||
        getRecipients == null ||
        sendInvite == null) {
      return;
    }
    await InvitePeopleFlow.show(
      context,
      communityName: widget.label,
      guildId: guildId,
      createInvite: createInvite,
      getRecipients: getRecipients,
      sendInvite: sendInvite,
    );
  }

  Future<void> _confirmLeaveGuild(BuildContext context) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final confirmed = await FluxerConfirmModal.show(
      context,
      title: l10n.guildNavbarLeaveCommunityTitle,
      description: l10n.guildNavbarLeaveCommunityDescription,
      confirmLabel: l10n.guildNavbarLeaveCommunityConfirm,
      isDanger: true,
      onConfirm: () {},
    );
    if (confirmed != true || !context.mounted) {
      return;
    }
    widget.onLeaveGuild?.call();
    if (context.mounted) {
      context.go(RoutePaths.me);
    }
  }

  Future<void> _confirmDeleteMyMessagesInGuild(BuildContext context) async {
    final String? guildId = widget.guild?.id;
    if (guildId == null || widget.onDeleteMyMessages == null) {
      return;
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final confirmed = await FluxerConfirmModal.show(
      context,
      title: l10n.guildNavbarDeleteMyMessagesTitle,
      description: l10n.guildNavbarDeleteMyMessagesDescription,
      confirmLabel: l10n.guildNavbarDeleteMyMessagesConfirm,
      isDanger: true,
      onConfirm: () {},
    );
    if (confirmed != true) {
      return;
    }
    try {
      await widget.onDeleteMyMessages!(guildId);
      widget.onShowToast?.call(
        FluxerToast(
          message: l10n.guildNavbarDeletedYourMessages,
          variant: FluxerToastVariant.success,
        ),
      );
    } on Object catch (error) {
      talker.error('[GuildNavbar] Failed to delete messages in guild: $error');
      widget.onShowToast?.call(
        FluxerToast(
          message: l10n.guildNavbarCouldNotDeleteYourMessages,
          variant: FluxerToastVariant.danger,
        ),
      );
    }
  }

  Future<void> _showNotificationSettingsSheet(BuildContext context) async {
    if (widget.onGetNotificationSettings == null) {
      return;
    }

    final settings = await widget.onGetNotificationSettings!();
    if (!context.mounted) {
      return;
    }

    final channels = await widget.onGetGuildChannels?.call() ?? [];
    if (!context.mounted) {
      return;
    }

    final channelMap = {for (final c in channels) c.id: c};

    final l10n = FluxerLocalizations.of(context);
    final muted = ValueNotifier<bool>(settings.muted);
    final notifLevel = ValueNotifier<int>(settings.messageNotifications);
    final suppressEveryone = ValueNotifier<bool>(settings.suppressEveryone);
    final suppressRoles = ValueNotifier<bool>(settings.suppressRoles);
    final mobilePush = ValueNotifier<bool>(settings.mobilePush);
    final overrides =
        ValueNotifier<Map<String, ({int messageNotifications, bool muted})>>(
          Map.of(settings.channelOverrides),
        );

    await FluxerBottomSheet.showScrollable<void>(
      context,
      title: l10n.notificationSettings,
      initialChildSize: FluxerBottomSheet.scrollableSheetHalfSize,
      builder: (sheetContext, scrollController, close) {
        final layout = sheetContext.layout;

        return SingleChildScrollView(
          controller: scrollController,
          padding: FluxerBottomSheet.scrollViewPadding(
            sheetContext,
            padding: EdgeInsets.symmetric(horizontal: layout.pageGutter),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ValueListenableBuilder<bool>(
                valueListenable: muted,
                builder: (_, isMuted, _) => FluxerToggleSwitch(
                  label: l10n.notificationMuteGuild(widget.guild!.name),
                  description: l10n.notificationMuteDescription,
                  value: isMuted,
                  onChanged: (value) {
                    muted.value = value;
                    widget.onUpdateNotificationSetting?.call(muted: value);
                  },
                ),
              ),

              SizedBox(height: layout.s6),
              FluxerSettingsGroupLabel(
                title: l10n.notificationCommunitySettings,
              ),
              SizedBox(height: layout.s3),
              ValueListenableBuilder<int>(
                valueListenable: notifLevel,
                builder: (_, level, _) => FluxerRadioGroup<int>(
                  value: level,
                  items: [
                    FluxerRadioItem(
                      value: 0,
                      label: l10n.notificationAllMessages,
                    ),
                    FluxerRadioItem(
                      value: 1,
                      label: l10n.notificationOnlyMentions,
                    ),
                    FluxerRadioItem(value: 2, label: l10n.notificationNothing),
                  ],
                  onChanged: (value) {
                    notifLevel.value = value;
                    widget.onUpdateNotificationSetting?.call(
                      messageNotifications: UserNotificationSettings.fromJson(
                        value,
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: layout.s6),
              FluxerSwitchGroup(
                children: [
                  ValueListenableBuilder<bool>(
                    valueListenable: suppressEveryone,
                    builder: (_, suppress, _) => FluxerSwitchGroupItem(
                      label: l10n.notificationSuppressEveryone,
                      value: suppress,
                      onChanged: (value) {
                        suppressEveryone.value = value;
                        widget.onUpdateNotificationSetting?.call(
                          suppressEveryone: value,
                        );
                      },
                    ),
                  ),
                  ValueListenableBuilder<bool>(
                    valueListenable: suppressRoles,
                    builder: (_, suppress, _) => FluxerSwitchGroupItem(
                      label: l10n.notificationSuppressRoles,
                      value: suppress,
                      onChanged: (value) {
                        suppressRoles.value = value;
                        widget.onUpdateNotificationSetting?.call(
                          suppressRoles: value,
                        );
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: layout.s6),
              FluxerSwitchGroup(
                children: [
                  ValueListenableBuilder<bool>(
                    valueListenable: mobilePush,
                    builder: (_, push, _) => FluxerSwitchGroupItem(
                      label: l10n.notificationMobilePush,
                      value: push,
                      onChanged: (value) {
                        mobilePush.value = value;
                        widget.onUpdateNotificationSetting?.call(
                          mobilePush: value,
                        );
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: layout.s6),
              FluxerSettingsGroupLabel(title: l10n.notificationOverrides),
              SizedBox(height: layout.s3),
              ValueListenableBuilder<
                Map<String, ({int messageNotifications, bool muted})>
              >(
                valueListenable: overrides,
                builder: (_, currentOverrides, _) {
                  final available = channels
                      .where((c) => !currentOverrides.containsKey(c.id))
                      .toList();
                  return FluxerSelect<String>(
                    hint: l10n.notificationSelectChannel,
                    items: [
                      for (final ch in available)
                        FluxerSelectItem(
                          value: ch.id,
                          label: ch.name,
                          icon: ChannelIcon.iconDataFor(
                            ChannelType.fromWire(ch.type),
                          ),
                        ),
                    ],
                    onChanged: (channelId) {
                      overrides.value = {
                        ...overrides.value,
                        channelId: (messageNotifications: 3, muted: false),
                      };
                      widget.onUpdateChannelOverride?.call(
                        channelId,
                        3,
                        muted: false,
                      );
                    },
                  );
                },
              ),
              ValueListenableBuilder<
                Map<String, ({int messageNotifications, bool muted})>
              >(
                valueListenable: overrides,
                builder: (_, currentOverrides, _) {
                  if (currentOverrides.isEmpty) {
                    return const SizedBox.shrink();
                  }

                  final sorted = currentOverrides.entries.toList()
                    ..sort((a, b) {
                      final ca = channelMap[a.key];
                      final cb = channelMap[b.key];
                      if (ca == null && cb == null) {
                        return 0;
                      }
                      if (ca == null) {
                        return 1;
                      }
                      if (cb == null) {
                        return -1;
                      }
                      final cmp = ca.position.compareTo(cb.position);
                      return cmp != 0 ? cmp : a.key.compareTo(b.key);
                    });

                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: layout.s3),
                      for (final entry in sorted)
                        _buildOverrideCard(
                          sheetContext,
                          channelId: entry.key,
                          channelOverride: entry.value,
                          channel: channelMap[entry.key],
                          channelMap: channelMap,
                          overrides: overrides,
                          guildNotifLevel: notifLevel.value,
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOverrideCard(
    BuildContext context, {
    required String channelId,
    required ({int messageNotifications, bool muted}) channelOverride,
    required ({
      String id,
      String name,
      int type,
      String? parentId,
      int position,
    })?
    channel,
    required Map<
      String,
      ({String id, String name, int type, String? parentId, int position})
    >
    channelMap,
    required ValueNotifier<
      Map<String, ({int messageNotifications, bool muted})>
    >
    overrides,
    required int guildNotifLevel,
  }) {
    if (channel == null) {
      return const SizedBox.shrink();
    }

    final l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;

    final isCategory = isGuildCategoryChannelType(channel.type);
    final category = channel.parentId != null
        ? channelMap[channel.parentId]
        : null;

    final notifLevel = channelOverride.messageNotifications;
    final isInherit = notifLevel == 3;
    final resolved = isInherit ? guildNotifLevel : notifLevel;

    return Padding(
      padding: EdgeInsets.only(bottom: layout.s3),
      child: FluxerMenuGroup(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                _GuildNotificationChannelIcon(
                  channelId: channelId,
                  fallbackType: ChannelType.fromWire(channel.type),
                  color: colors.textTertiary,
                ),
                SizedBox(width: layout.s2),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        channel.name,
                        style: textStyles.bodySmall.copyWith(
                          fontWeight: FontWeight.w500,
                          color: colors.textPrimary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (!isCategory)
                        Text(
                          category?.name ?? l10n.notificationNoCategory,
                          style: textStyles.smallText.copyWith(
                            color: colors.textTertiary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
                SizedBox(width: layout.s2),
                FluxerTappable(
                  onTap: () {
                    final updated = Map.of(overrides.value)..remove(channelId);
                    overrides.value = updated;
                    widget.onRemoveChannelOverride?.call(channelId);
                  },
                  semanticLabel: l10n.guildNavbarRemoveOverride,
                  builder: (_, _) => Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.backgroundTertiary,
                    ),
                    child: Center(
                      child: PhosphorIcon(
                        PhosphorIconsBold.x,
                        size: 14,
                        color: colors.textTertiary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          FluxerToggleSwitch(
            label: l10n.notificationAllMessages,
            value: resolved == 0,
            onChanged: (_) {
              final updated = Map.of(overrides.value);
              updated[channelId] = (
                messageNotifications: 0,
                muted: channelOverride.muted,
              );
              overrides.value = updated;
              widget.onUpdateChannelOverride?.call(
                channelId,
                0,
                muted: channelOverride.muted,
              );
            },
          ),
          FluxerToggleSwitch(
            label: l10n.notificationOnlyAtMentions,
            value: resolved == 1,
            onChanged: (_) {
              final updated = Map.of(overrides.value);
              updated[channelId] = (
                messageNotifications: 1,
                muted: channelOverride.muted,
              );
              overrides.value = updated;
              widget.onUpdateChannelOverride?.call(
                channelId,
                1,
                muted: channelOverride.muted,
              );
            },
          ),
          FluxerToggleSwitch(
            label: l10n.notificationNothing,
            value: resolved == 2,
            onChanged: (_) {
              final updated = Map.of(overrides.value);
              updated[channelId] = (
                messageNotifications: 2,
                muted: channelOverride.muted,
              );
              overrides.value = updated;
              widget.onUpdateChannelOverride?.call(
                channelId,
                2,
                muted: channelOverride.muted,
              );
            },
          ),
          FluxerToggleSwitch(
            label: l10n.notificationMuteChannel,
            value: channelOverride.muted,
            onChanged: (value) {
              final updated = Map.of(overrides.value);
              updated[channelId] = (
                messageNotifications: channelOverride.messageNotifications,
                muted: value,
              );
              overrides.value = updated;
              widget.onUpdateChannelOverride?.call(
                channelId,
                channelOverride.messageNotifications,
                muted: value,
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> _showPrivacySettingsSheet(BuildContext context) async {
    final guild = widget.guild!;
    if (widget.onGetPrivacyState == null) {
      return;
    }

    final privacyState = await widget.onGetPrivacyState!();
    if (!context.mounted) {
      return;
    }

    final l10n = FluxerLocalizations.of(context);
    final isDmsAllowed = ValueNotifier<bool>(privacyState.isDmsAllowed);
    final isBotDmsAllowed = ValueNotifier<bool>(privacyState.isBotDmsAllowed);

    await FluxerBottomSheet.show<void>(
      context,
      title: l10n.privacySettings,
      builder: (sheetContext, close) {
        final layout = sheetContext.layout;

        final memberDmsDisabled = hasGuildFeature(
          guild.features,
          GuildFeatures.memberDmsDisabled,
        );

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: layout.s4),
          child: FluxerMenuGroup(
            children: [
              ValueListenableBuilder<bool>(
                valueListenable: isDmsAllowed,
                builder: (_, allowed, _) => FluxerToggleSwitch(
                  label: l10n.privacyDirectMessages,
                  description: memberDmsDisabled
                      ? l10n.privacyMutualDmsDisabled
                      : l10n.privacyDirectMessagesDescription,
                  value: allowed && !memberDmsDisabled,
                  enabled: !memberDmsDisabled,
                  onChanged: (allowed) {
                    isDmsAllowed.value = allowed;
                    widget.onToggleDms?.call(allowed: allowed);
                  },
                ),
              ),
              ValueListenableBuilder<bool>(
                valueListenable: isBotDmsAllowed,
                builder: (_, allowed, _) => FluxerToggleSwitch(
                  label: l10n.privacyBotDirectMessages,
                  description: l10n.privacyBotDirectMessagesDescription,
                  value: allowed,
                  onChanged: (allowed) {
                    isBotDmsAllowed.value = allowed;
                    widget.onToggleBotDms?.call(allowed: allowed);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _showDebugCommunitySheet(BuildContext context) async {
    if (widget.onGetGuildDebugJson == null) {
      return;
    }

    final Map<String, Object?> guildJson;
    try {
      guildJson = await widget.onGetGuildDebugJson!();
    } on Exception catch (e) {
      talker.error('[GuildNavbar] Failed to load guild debug data: $e');
      return;
    }
    if (!context.mounted) {
      return;
    }

    final l10n = FluxerLocalizations.of(context);
    await showDebugBottomSheet(
      context,
      title: l10n.communityDebug,
      data: guildJson,
    );
  }

  void handleMenuAction(BuildContext context, GuildAction action) {
    _handleAction(context, action);
  }

  void _handleAction(BuildContext context, GuildAction action) {
    final guildId = widget.guild!.id;
    final GuildSettingsTab? settingsTab = guildSettingsTabForAction(action);
    if (settingsTab != null) {
      final bool isTouchPrimary = ProviderScope.containerOf(
        context,
      ).read(inputModalityProvider);
      if (!canOpenGuildSettings(
        permissions: widget.permissions,
        guild: widget.guild,
        isTouchPrimary: isTouchPrimary,
      )) {
        return;
      }
      unawaited(
        context.push(
          RoutePaths.guildSettingsPath(
            guildId,
            tab: guildSettingsTabQuery(settingsTab),
          ),
        ),
      );
      return;
    }
    switch (action) {
      case GuildAction.settingsOverview:
      case GuildAction.settingsRoles:
      case GuildAction.settingsEmoji:
      case GuildAction.settingsStickers:
      case GuildAction.settingsSoundboard:
      case GuildAction.settingsSafetyModeration:
      case GuildAction.settingsActivityLog:
      case GuildAction.settingsWebhooks:
      case GuildAction.settingsDiscovery:
      case GuildAction.settingsMembers:
      case GuildAction.settingsInviteLinks:
      case GuildAction.settingsBans:
      case GuildAction.settingsChannels:
        return;
      case GuildAction.copyGuildId:
        unawaited(copyToClipboard(context: context, value: guildId));
      case GuildAction.reportGuild:
        final Guild guild = widget.guild!;
        unawaited(
          openReportFlow(
            context,
            iarContext: IarGuildContext(
              guildId: guild.id,
              name: guild.name,
              iconUrl: FluxerMediaUrl.guildIcon(
                guildId: guild.id,
                hash: guild.icon,
              ),
            ),
          ),
        );
      case GuildAction.openInNewTab:
        unawaited(
          openGuildInBackgroundTab(
            ProviderScope.containerOf(context, listen: false),
            guildId,
          ),
        );
      case GuildAction.markAsRead:
        widget.onMarkAsRead?.call();
      case GuildAction.hideMutedChannels:
      case GuildAction.mute15Min:
      case GuildAction.mute30Min:
      case GuildAction.mute1Hour:
      case GuildAction.mute3Hours:
      case GuildAction.mute4Hours:
      case GuildAction.mute8Hours:
      case GuildAction.mute24Hours:
      case GuildAction.mute3Days:
      case GuildAction.muteForever:
      case GuildAction.unmute:
        widget.onGuildSettingsAction?.call(action);
      case GuildAction.leaveGuild:
        unawaited(_confirmLeaveGuild(context));
      case GuildAction.deleteMyMessages:
        unawaited(_confirmDeleteMyMessagesInGuild(context));
      case GuildAction.createCategory:
        unawaited(_showCreateCategoryModal(context));
      case GuildAction.createChannel:
        unawaited(_showCreateChannelModal(context));
      case GuildAction.inviteMembers:
        unawaited(_showInviteMembersModal(context));
      case GuildAction.notificationSettings:
        unawaited(_showNotificationSettingsSheet(context));
      case GuildAction.editCommunityProfile:
        unawaited(
          UserSettingsModal.show(
            context,
            openProfileSection: true,
            guildId: guildId,
          ),
        );
      case GuildAction.privacySettings:
        unawaited(_showPrivacySettingsSheet(context));
      case GuildAction.debugCommunity:
        unawaited(_showDebugCommunitySheet(context));
    }
  }
}
