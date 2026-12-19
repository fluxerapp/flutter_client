part of 'guild_sidebar.dart';

Future<void> showGuildChannelContextMenu(
  BuildContext context,
  WidgetRef ref, {
  required Channel channel,
  required Guild guild,
  required Offset position,
}) {
  final bool hasUnread =
      ref.read(channelUnreadOrLastKnownProvider(channel.id))?.hasUnread ??
      false;
  return _ChannelMenuTarget(
    channel: channel,
    guild: guild,
  )._showChannelActions(context, ref, hasUnread: hasUnread, position: position);
}

class _ChannelTile extends ConsumerWidget with _ChannelMenuActions {
  const _ChannelTile({
    required this.channel,
    required this.guildId,
    required this.guild,
    this.tileKey,
    super.key,
  });

  static const double _kDragSourceOpacity = 0.3;
  static const double _kVoiceDragDimOpacity = 0.6;
  static const double _kStageVerticalPadding = 4;

  @override
  final Channel channel;
  @override
  final String guildId;
  @override
  final Guild guild;
  final GlobalKey? tileKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isSelected = ref.watch(
      activeChannelIdProvider.select((String? id) => id == channel.id),
    );
    final bool isStage = channel.type.isStage;
    final String? liveStageTopic = isStage
        ? ref.watch(
            stageInstanceProvider(
              channel.id,
            ).select((StageInstance? instance) => instance?.topic.trim()),
          )
        : null;
    final unread = ref.watch(channelUnreadOrLastKnownProvider(channel.id));
    final bool hasUnread = unread?.hasUnread ?? false;
    final int mentionCount = unread?.mentionCount ?? 0;
    final bool hasUnreadMessages = unread?.hasUnreadMessages ?? false;
    final bool isChannelDirectlyMuted = ref.watch(
      mutedChannelIdsProvider(
        guildId,
      ).select((a) => (a.value ?? const <String>{}).contains(channel.id)),
    );
    final bool showFadedUnread = ref.watch(
      appearancePreferencesProvider.select(
        (s) => s.showFadedUnreadOnMutedChannels,
      ),
    );
    final channelUnreadState = getChannelUnreadState(
      unreadCount: hasUnreadMessages ? 1 : 0,
      mentionCount: mentionCount,
      isMuted: isChannelDirectlyMuted,
      showFadedUnreadOnMutedChannels: showFadedUnread,
      unreadBadgesLevel: unread?.unreadBadgesLevel,
    );
    final int? cachedPermissionBits = ref.watch(
      channelPermissionCacheProvider(
        watchAccountUserId(ref),
      ).select((ChannelPermissionCaches caches) => caches[channel.id]),
    );
    final int? connectPermissionBits =
        cachedPermissionBits ??
        ref.watch(channelSidebarIconConnectBitsProvider(channel.id)).value;
    final int? effectivePermissionBits = cachedPermissionBits;

    final bool isVoice = channel.type.isVoiceLike;
    final String? connectedVoiceGuildId = isVoice
        ? ref.watch(
            voiceSessionProvider.select((VoiceSessionState s) => s.guildId),
          )
        : null;
    final String? connectedVoiceChannelId = isVoice
        ? ref.watch(
            voiceSessionProvider.select((VoiceSessionState s) => s.channelId),
          )
        : null;
    final bool showE2eeVoiceIcon =
        isVoice &&
        guild.hasVoiceE2ee &&
        ref.watch(
          voiceStatesMapProvider(watchAccountUserId(ref)).select(
            (Map<String, VoiceState> map) => isVoiceChannelE2eeEncryptedForIcon(
              voiceStates: map,
              guildId: guildId,
              channelId: channel.id,
              connectedVoiceGuildId: connectedVoiceGuildId,
              connectedVoiceChannelId: connectedVoiceChannelId,
              guildHasVoiceE2ee: guild.hasVoiceE2ee,
            ),
          ),
        );

    final bool desktopPointer = usesDesktopPointerUi(context);
    final bool voiceJoinRequiresDoubleClick =
        isVoice &&
        desktopPointer &&
        ref.watch(
          advancedPreferencesProvider.select(
            (AdvancedPreferencesState state) =>
                state.voiceChannelJoinRequiresDoubleClick,
          ),
        );
    final bool joinsVoiceOnDoubleClick =
        voiceJoinRequiresDoubleClick &&
        !(connectedVoiceGuildId == guildId &&
            connectedVoiceChannelId == channel.id);
    final double rowOpacity = isChannelDirectlyMuted && !isSelected ? 0.5 : 1.0;
    Color faded(Color color) =>
        rowOpacity < 1 ? color.withValues(alpha: color.a * rowOpacity) : color;
    final Color baseTextColor = isSelected || channelUnreadState.isHighlight
        ? context.colors.textPrimary
        : context.colors.textTertiaryMuted;
    final Color textColor = faded(baseTextColor);
    final Color desktopIconColor = faded(
      _desktopSidebarRowTextColor(
        context,
        selected: isSelected,
        unread: channelUnreadState.isHighlight,
      ),
    );
    final bool showUnreadOnSelectedChannel = isMobileLayout(context);
    final bool showUnreadIndicator =
        channelUnreadState.shouldShowUnreadIndicator &&
        (showUnreadOnSelectedChannel || !isSelected);
    final bool showMentionBadge =
        mentionCount > 0 &&
        channelUnreadState.hasMentions &&
        (showUnreadOnSelectedChannel || !isSelected);

    final int voiceUserLimit = channel.userLimit ?? 0;
    final bool showVoiceUserCount =
        channel.type == ChannelType.guildVoice &&
        voiceUserLimit > 0 &&
        !isSelected &&
        mentionCount == 0;
    final bool semanticsOn = ref.watch(semanticsEnabledProvider);
    final int voiceOccupantCount =
        isVoice && (semanticsOn || showVoiceUserCount)
        ? ref.watch(
            voiceChannelMemberCountProvider(
              voiceChannelParticipantsFamilyKey(guildId, channel.id),
            ),
          )
        : 0;
    final int voiceCurrentCount = showVoiceUserCount ? voiceOccupantCount : 0;
    final bool isTyping =
        semanticsOn && ref.watch(channelHasRecentTypingProvider(channel.id));
    final bool inThisStage =
        isStage &&
        connectedVoiceGuildId == guildId &&
        connectedVoiceChannelId == channel.id;
    final bool isConnectedHere =
        isVoice &&
        connectedVoiceGuildId == guildId &&
        connectedVoiceChannelId == channel.id &&
        !(isStage && ref.watch(stageHidesConnectionProvider(channel.id)));

    final Object? activeDrag = desktopPointer
        ? SidebarDragScope.activeItemOf(context)
        : null;
    bool hasChannelPermission(int permission) =>
        effectivePermissionBits != null &&
        hasPermission(effectivePermissionBits, permission);
    final bool canManageChannels = hasChannelPermission(
      PermissionBits.manageChannels,
    );
    final bool isDragSource =
        activeDrag is ChannelReorderDragItem && activeDrag.id == channel.id;
    final ChannelInviteCapability inviteCapability = desktopPointer
        ? resolveChannelInviteCapability(
            permissionBits: effectivePermissionBits,
            channel: channel,
            guildId: guildId,
            vanityUrlCode: guild.vanityUrlCode,
          )
        : const ChannelInviteCapability(canInvite: false);
    final bool showOpenChatAction =
        desktopPointer && isVoice && !voiceJoinRequiresDoubleClick;
    final bool showEditAction =
        desktopPointer &&
        (canManageChannels ||
            (isVoice && hasChannelPermission(PermissionBits.updateRtcRegion)));
    final bool hasRowActions =
        activeDrag == null &&
        (showOpenChatAction || inviteCapability.canInvite || showEditAction);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool isStageLive =
        isStage && ref.watch(stageLiveProvider(channel.id));
    final bool stageEnded =
        isStage && ref.watch(stageHasEndedProvider(channel.id));
    final String? stageLine =
        liveStageTopic != null && liveStageTopic.isNotEmpty
        ? liveStageTopic
        : inThisStage
        ? l10n.stageWaitingTitle
        : stageEnded
        ? l10n.stageEnded
        : null;
    final String semanticLabel = navigationItemSemanticLabel(
      l10n: l10n,
      name: channel.name,
      details: <String?>[
        channelKindSemanticWord(l10n, channel.type),
        if (isStageLive) l10n.channelA11yStageLive,
        stageLine,
        ...channelAccessSemanticWords(
          l10n,
          overlay: resolveChannelIconAccessOverlay(
            channel: channel,
            effectivePermissionBits: connectPermissionBits,
            canConnectPermissionBits: connectPermissionBits,
          ),
          e2eeEncrypted: showE2eeVoiceIcon,
        ),
        if (channel.type.isStage && voiceOccupantCount > 0)
          l10n.navA11yStageCount(voiceOccupantCount)
        else if (isVoice && !channel.type.isStage)
          voiceOccupancySemanticWord(
            l10n,
            count: voiceOccupantCount,
            limit: voiceUserLimit > 0 ? voiceUserLimit : null,
          ),
        if (isConnectedHere) l10n.channelA11yConnected,
        if (isTyping) l10n.channelA11yTyping,
      ],
      hasUnread: showUnreadIndicator,
      mentionCount: showMentionBadge ? mentionCount : 0,
      isMuted: isChannelDirectlyMuted,
    );
    Future<void> openInvite() => showChannelInviteModal(
      context,
      ref,
      channelId: channel.id,
      channelName: channel.name,
      guildId: guildId,
      useVanityUrl: inviteCapability.useVanityUrl,
      vanityUrlCode: inviteCapability.vanityUrlCode,
    );
    Future<void> openSettings() =>
        ChannelSettingsFlow.show(context, channelId: channel.id);
    Future<void> joinVoice() => joinGuildVoiceChannelFromList(
      context: context,
      ref: ref,
      guildId: guildId,
      channel: channel,
    );
    final Map<CustomSemanticsAction, VoidCallback> rowSemanticsActions =
        <CustomSemanticsAction, VoidCallback>{
          if (joinsVoiceOnDoubleClick)
            CustomSemanticsAction(label: l10n.userProfileVoiceJoin): () =>
                unawaited(joinVoice()),
          if (showOpenChatAction)
            CustomSemanticsAction(label: l10n.channelMenuOpenChat): () =>
                unawaited(_openVoiceChannelChat(context, ref)),
          if (inviteCapability.canInvite)
            CustomSemanticsAction(label: l10n.guildMenuInviteMembers): () =>
                unawaited(openInvite()),
          if (showEditAction)
            CustomSemanticsAction(
              label: l10n.channelDetailsChannelSettingsTitle,
            ): () =>
                unawaited(openSettings()),
        };
    final bool dimForVoiceDrag =
        activeDrag is ChannelReorderDragItem &&
        isGuildVoiceLikeChannelType(activeDrag.channelType) &&
        !isVoice &&
        channel.parentId != null &&
        !isSelected;

    final bool opensInTab = !isVoice && ref.watch(locationTabsEnabledProvider);

    Widget buildRow({required bool isOver, required Widget? line}) => Stack(
      key: isStage ? null : tileKey,
      clipBehavior: Clip.none,
      children: [
        if (showUnreadIndicator)
          ChannelUnreadIndicator.positioned(
            faded: channelUnreadState.isUnreadIndicatorMuted,
          ),
        FluxerSelectableRow(
          isSelected: isSelected,
          isActive: isOver,
          selectedColor: context.colors.backgroundModifierSelected,
          borderRadius: context.layout.radiusLg,
          margin: EdgeInsets.symmetric(
            horizontal: context.layout.s2,
            vertical: 1,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: 8,
            vertical: isStage ? _kStageVerticalPadding : 9,
          ),
          desktopSidebar: desktopPointer,
          desktopMargin: const EdgeInsetsDirectional.only(
            start: 8,
            end: 8,
            top: 1,
          ),
          semanticLabel: semanticLabel,
          customSemanticsActions: rowSemanticsActions,
          onContextMenuRequested: (details) => _showChannelActions(
            context,
            ref,
            hasUnread: hasUnread,
            position: details.globalPosition,
          ),
          onLongPress: isTouchPrimaryInput(ref)
              ? () => unawaited(
                  _showChannelActions(
                    context,
                    ref,
                    hasUnread: hasUnread,
                    position: contextMenuPositionAtCenter(context),
                  ),
                )
              : null,
          onDoubleTap: joinsVoiceOnDoubleClick
              ? () => unawaited(joinVoice())
              : null,
          onTap: () async {
            if (opensInTab && FluxerKeyModifiers.current().controlOrMeta) {
              openRouteInBackgroundTab(
                ref,
                RoutePaths.guildChannel(guildId, channel.id),
              );
              return;
            }
            await navigateToGuildChannelContent(
              context: context,
              ref: ref,
              guildId: guildId,
              channel: channel,
              effectivePermissionBits: effectivePermissionBits,
            );
          },
          childBuilder: (BuildContext context, Set<WidgetState> states) {
            final bool hoverActive =
                desktopPointer &&
                (isSelected ||
                    states.contains(WidgetState.hovered) ||
                    states.contains(WidgetState.focused));
            final bool showRowActions = hasRowActions && hoverActive;
            final bool hideMentionBadge =
                desktopPointer && (hoverActive || activeDrag != null);
            return Row(
              children: [
                ChannelIcon(
                  type: channel.type,
                  channel: channel,
                  effectivePermissionBits: connectPermissionBits,
                  canConnectPermissionBits: connectPermissionBits,
                  color: isStageLive
                      ? context.colors.statusOnline
                      : desktopPointer
                      ? desktopIconColor
                      : textColor,
                  e2eeEncrypted: showE2eeVoiceIcon,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: _StageNameColumn(
                    stage: isStage,
                    desktop: desktopPointer,
                    subtitle: line,
                    subtitleColor:
                        isSelected || states.contains(WidgetState.hovered)
                        ? context.colors.textSecondary
                        : context.colors.textTertiaryMuted,
                    child: FluxerTruncatedTooltipText(
                      channel.name,
                      style: context.textStyles.channelName.copyWith(
                        color: !desktopPointer
                            ? textColor
                            : faded(
                                _desktopSidebarRowTextColor(
                                  context,
                                  hovered: states.contains(WidgetState.hovered),
                                  selected: isSelected,
                                  unread: channelUnreadState.isHighlight,
                                ),
                              ),
                        fontWeight:
                            channelUnreadState.isHighlight &&
                                !isSelected &&
                                !desktopPointer
                            ? FontWeight.w600
                            : FontWeight.w500,
                        height: 20 / 16,
                      ),
                    ),
                  ),
                ),
                ChannelListTypingIndicator(
                  channelId: channel.id,
                  guildId: guildId,
                  isSelected: isSelected,
                ),
                if (showMentionBadge && !hideMentionBadge) ...[
                  const SizedBox(width: 4),
                  FluxerBadgeEntrance(
                    child: FluxerBadge.count(count: mentionCount),
                  ),
                ],
                if (showVoiceUserCount &&
                    activeDrag == null &&
                    !showRowActions) ...[
                  const SizedBox(width: 4),
                  VoiceChannelUserCount(
                    currentUserCount: voiceCurrentCount,
                    userLimit: voiceUserLimit,
                  ),
                ],
                if (showRowActions) ...[
                  if (showOpenChatAction) ...[
                    const SizedBox(width: 4),
                    _SidebarRowAction(
                      icon: PhosphorIconsFill.chatTeardrop,
                      label: l10n.channelMenuOpenChat,
                      selected: isSelected,
                      onPressed: () =>
                          unawaited(_openVoiceChannelChat(context, ref)),
                    ),
                  ],
                  if (inviteCapability.canInvite) ...[
                    const SizedBox(width: 4),
                    _SidebarRowAction(
                      icon: PhosphorIconsFill.userPlus,
                      label: l10n.guildMenuInviteMembers,
                      selected: isSelected,
                      onPressed: () => unawaited(openInvite()),
                    ),
                  ],
                  if (showEditAction) ...[
                    const SizedBox(width: 4),
                    _SidebarRowAction(
                      icon: PhosphorIconsFill.gear,
                      label: l10n.channelDetailsChannelSettingsTitle,
                      selected: isSelected,
                      onPressed: () => unawaited(openSettings()),
                    ),
                  ],
                ],
              ],
            );
          },
        ),
      ],
    );

    Widget buildStack({required bool isOver, required Widget? line}) =>
        BackgroundTabListener(
          route: opensInTab
              ? RoutePaths.guildChannel(guildId, channel.id)
              : null,
          child: buildRow(isOver: isOver, line: line),
        );

    Widget buildTile({required bool isOver}) {
      if (!isStage) {
        return buildStack(isOver: isOver, line: null);
      }
      return GuildSidebarLineReveal(
        key: tileKey,
        shown: stageLine != null,
        line: _StageSubtitle(text: stageLine ?? ''),
        builder: (BuildContext context, Widget? line) =>
            buildStack(isOver: isOver, line: line),
      );
    }

    if (!desktopPointer) {
      return buildTile(isOver: false);
    }
    return SidebarChannelDropTarget(
      target: ChannelReorderTarget(
        id: channel.id,
        channelType: channel.typeWire,
        parentId: channel.parentId,
      ),
      onChannelDrop:
          (ChannelReorderDragItem item, ChannelReorderDropResult result) =>
              unawaited(
                moveChannelFromSidebarDrop(
                  ref,
                  guildId: guildId,
                  item: item,
                  result: result,
                ),
              ),
      onParticipantDrop: isVoice
          ? (VoiceParticipantDragItem item) => unawaited(
              moveVoiceParticipantFromSidebarDrop(
                context,
                ref,
                item: item,
                channel: channel,
              ),
            )
          : null,
      builder: (BuildContext context, bool isOver) =>
          SidebarDraggable<ChannelReorderDragItem>(
            data: ChannelReorderDragItem.fromChannel(channel),
            enabled: canManageChannels,
            child: Opacity(
              opacity: isDragSource
                  ? _kDragSourceOpacity
                  : dimForVoiceDrag
                  ? _kVoiceDragDimOpacity
                  : 1,
              child: buildTile(isOver: isOver),
            ),
          ),
    );
  }
}

class _StageNameColumn extends StatelessWidget {
  const _StageNameColumn({
    required this.stage,
    required this.desktop,
    required this.subtitle,
    required this.subtitleColor,
    required this.child,
  });

  final bool stage;
  final bool desktop;
  final Widget? subtitle;
  final Color subtitleColor;
  final Widget child;

  static const double _kNameHeight = 20;
  static const double _kDesktopStackedHeight = 32;
  static const double _kTouchHeight = 30;
  static const double _kTouchStackedHeight = 36;

  @override
  Widget build(BuildContext context) {
    if (!stage) {
      return child;
    }
    final Widget? subtitle = this.subtitle;
    final double height = desktop
        ? (subtitle == null ? _kNameHeight : _kDesktopStackedHeight)
        : (subtitle == null ? _kTouchHeight : _kTouchStackedHeight);
    final Widget column = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        child,
        if (subtitle != null)
          DefaultTextStyle.merge(
            style: TextStyle(color: subtitleColor),
            child: subtitle,
          ),
      ],
    );
    final TextScaler scaler = MediaQuery.textScalerOf(context);
    if (scaler.scale(_kNameHeight) > _kNameHeight) {
      return ConstrainedBox(
        constraints: BoxConstraints(minHeight: height),
        child: Align(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: 1,
          heightFactor: 1,
          child: column,
        ),
      );
    }
    return SizedBox(
      height: height,
      child: OverflowBox(
        alignment: AlignmentDirectional.centerStart,
        minHeight: 0,
        maxHeight: double.infinity,
        child: column,
      ),
    );
  }
}

class _StageSubtitle extends StatelessWidget {
  const _StageSubtitle({required this.text});

  final String text;

  static const double _kSize = 13;
  static const double _kLineHeight = 16;

  @override
  Widget build(BuildContext context) {
    final TextStyle base = context.textStyles.bodySmall;
    return Text(
      text,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: base.fontFamily,
        fontFamilyFallback: base.fontFamilyFallback,
        fontSize: _kSize,
        fontWeight: FontWeight.w500,
        height: _kLineHeight / _kSize,
      ),
    );
  }
}
