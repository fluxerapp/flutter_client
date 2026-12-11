import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/database/fluxer_database.dart' as db;
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/providers/typing_provider.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/members/domain/member_list_group_names.dart';
import 'package:fluxer_app/features/members/presentation/menus/guild_member_context_menu.dart';
import 'package:fluxer_app/features/members/presentation/widgets/member_list_shared_widgets.dart';
import 'package:fluxer_app/features/profile/domain/custom_status_utils.dart';
import 'package:fluxer_app/features/profile/domain/presence_status_labels.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/profile/providers/user_presence_provider.dart';
import 'package:fluxer_app/features/ui/action_menu/context_menu_widgets.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_truncated_tooltip_text.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/display_name.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_app/shared/widgets/custom_status_display.dart';
import 'package:fluxer_app/shared/widgets/window_hover_controls.dart';
import 'package:fluxer_dart/export.dart';
import 'package:fluxer_dart/gateway.dart';

String _memberDisplayName(
  WidgetRef ref,
  GuildMemberResponse member,
  String userId,
) => resolveDisplayName(
  guildNickname: member.nick,
  friendNickname: ref.watch(friendNicknameProvider(userId)).value,
  globalName: member.user.globalName,
  username: member.user.username,
);

@visibleForTesting
UserPresence memberListRowPresence(
  MemberListMember listMember, {
  required bool isSelf,
  required UserPresence? Function() readStored,
}) {
  final String? listStatus = listMember.status;
  final bool hasListStatus = listStatus != null && listStatus.isNotEmpty;
  if (!isSelf && hasListStatus) {
    return UserPresence(
      status: listStatus,
      customStatus: listMember.customStatus,
      mobile: listMember.mobile,
    );
  }
  return readStored() ??
      UserPresence(
        status: hasListStatus ? listStatus : 'offline',
        customStatus: listMember.customStatus,
        mobile: listMember.mobile,
      );
}

class MemberListSidebarMemberRow extends ConsumerStatefulWidget {
  const MemberListSidebarMemberRow({
    required this.guildId,
    required this.channelId,
    required this.listMember,
    required this.userId,
    required this.rolesById,
    this.dimmed = false,
    this.isOwner = false,
    super.key,
  });

  final String guildId;
  final String channelId;
  final MemberListMember listMember;
  final String userId;
  final Map<String, db.Role> rolesById;
  final bool dimmed;
  final bool isOwner;

  @override
  ConsumerState<MemberListSidebarMemberRow> createState() =>
      _MemberListSidebarMemberRowState();
}

class _MemberListSidebarMemberRowState
    extends ConsumerState<MemberListSidebarMemberRow>
    with WindowHoverGate<MemberListSidebarMemberRow> {
  var _isHovered = false;
  var _contextMenuOpen = false;
  var _profileOpen = false;

  void _showProfile() => unawaited(_openProfile());

  Future<void> _openProfile() async {
    setState(() => _profileOpen = true);
    try {
      await FluxerUserProfileSheet.show(
        context,
        userId: widget.userId,
        guildId: widget.guildId,
      );
    } finally {
      if (mounted) {
        setState(() => _profileOpen = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final MemberListMember listMember = widget.listMember;
    final GuildMemberResponse member = listMember.member;
    final String displayName = _memberDisplayName(ref, member, widget.userId);
    final String? avatarUrl = resolveGuildMemberResponseAvatarUrl(
      guildId: widget.guildId,
      member: member,
    );
    final UserPresence presence = memberListRowPresence(
      listMember,
      isSelf: ref.watch(currentUserIdProvider) == widget.userId,
      readStored: () => ref.watch(userPresenceProvider(widget.userId)),
    );
    final String status = presence.status;
    final String? customStatus = presence.customStatus;
    final int? roleColor = resolveMemberHighestRoleColor(
      roleIds: member.roles,
      rolesById: widget.rolesById,
      guildId: widget.guildId,
    );
    final bool showUserTag =
        (member.user.bot ?? false) || (member.user.system ?? false);
    final bool isTyping = ref.watch(
      memberListUserIsTypingProvider(widget.channelId, widget.userId),
    );
    final FluxerLayoutTheme layout = context.layout;
    final String semanticLabel = memberRowSemanticLabel(
      FluxerLocalizations.of(context),
      displayName: displayName,
      status: status,
      isOwner: widget.isOwner,
      isBot: member.user.bot ?? false,
      isSystem: member.user.system ?? false,
      isTyping: isTyping,
      customStatus: customStatus,
    );
    void openMenuAtCenter() => unawaited(
      _openContextMenu(member, contextMenuPositionAtCenter(context)),
    );
    if (usesDesktopPointerUi(context)) {
      return _memberRowSemantics(
        context,
        label: semanticLabel,
        onTap: _showProfile,
        onOpenMenu: openMenuAtCenter,
        child: _buildDesktop(
          context,
          member: member,
          displayName: displayName,
          avatarUrl: avatarUrl,
          status: status,
          isMobileStatus: presence.mobile,
          customStatus: customStatus,
          roleColor: roleColor,
          showUserTag: showUserTag,
          isTyping: isTyping,
          onOpenMenu: openMenuAtCenter,
        ),
      );
    }
    final Widget row = _memberRowSemantics(
      context,
      label: semanticLabel,
      onTap: _showProfile,
      onOpenMenu: openMenuAtCenter,
      child: SizedBox(
        height: memberListRowHeightOf(context),
        child: MouseRegion(
          onEnter: (_) {
            attachHoverGate();
            setState(() => _isHovered = true);
          },
          onExit: (_) {
            detachHoverGate();
            setState(() => _isHovered = false);
          },
          cursor: SystemMouseCursors.click,
          child: FluxerActivatable(
            onActivate: _showProfile,
            onContextMenu: openMenuAtCenter,
            focusRingRadius: context.layout.radiusMd,
            child: FluxerGestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _showProfile,
              onSecondaryTapUp: (TapUpDetails details) =>
                  unawaited(_openContextMenu(member, details.globalPosition)),
              onLongPress: isTouchPrimaryInput(ref) ? openMenuAtCenter : null,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 1),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: layout.s2),
                  decoration: BoxDecoration(
                    color: (_isHovered && hoverAllowed)
                        ? context.colors.backgroundModifierHover
                        : Colors.transparent,
                    borderRadius: layout.radiusMd,
                  ),
                  child: Row(
                    children: <Widget>[
                      FluxerAvatar.user(
                        fallbackText: displayName,
                        userId: widget.userId,
                        imageUrl: avatarUrl,
                        avatarColor: member.user.avatarColor,
                        status: status,
                        isMobileStatus: presence.mobile,
                        isTyping: isTyping,
                        size: 32,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Flexible(
                                  child: Text(
                                    displayName,
                                    style: context.textStyles.label.copyWith(
                                      color: roleColor != null
                                          ? Color(roleColor)
                                          : context.colors.textChat,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (widget.isOwner) ...<Widget>[
                                  SizedBox(width: layout.s1),
                                  const PhosphorIcon(
                                    PhosphorIconsFill.crown,
                                    size: 12,
                                    color: Color(0xFFFAA61A),
                                  ),
                                ],
                                if (showUserTag) ...<Widget>[
                                  SizedBox(width: layout.s1),
                                  FluxerUserTag(
                                    isSystem: member.user.system ?? false,
                                  ),
                                ],
                              ],
                            ),
                            if (hasVisibleCustomStatus(customStatus))
                              CustomStatusDisplay(
                                stored: customStatus,
                                maxLines: 1,
                                emojiSize: 14,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    if (!widget.dimmed) {
      return row;
    }
    return Opacity(opacity: 0.45, child: row);
  }

  Future<void> _openContextMenu(
    GuildMemberResponse member,
    Offset position,
  ) async {
    setState(() => _contextMenuOpen = true);
    try {
      await GuildMemberContextMenu.show(
        context,
        ref,
        position: position,
        guildId: widget.guildId,
        member: member,
        channelId: widget.channelId,
      );
    } finally {
      if (mounted) {
        setState(() => _contextMenuOpen = false);
      }
    }
  }

  Widget _buildDesktop(
    BuildContext context, {
    required GuildMemberResponse member,
    required String displayName,
    required String? avatarUrl,
    required String status,
    required bool isMobileStatus,
    required String? customStatus,
    required int? roleColor,
    required bool showUserTag,
    required bool isTyping,
    required VoidCallback onOpenMenu,
  }) {
    final colors = context.colors;
    final bool active = _contextMenuOpen || _profileOpen;
    final double rowHeight = memberListRowHeightOf(context);
    final bool highlighted = (_isHovered && hoverAllowed) || active;
    final bool faded = widget.dimmed && !highlighted;
    final Color nameColor = roleColor != null
        ? Color(roleColor)
        : highlighted
        ? colors.textPrimary
        : colors.textChat;
    return SizedBox(
      height: rowHeight,
      child: Center(
        child: MouseRegion(
          onEnter: (_) {
            attachHoverGate();
            setState(() => _isHovered = true);
          },
          onExit: (_) {
            detachHoverGate();
            setState(() => _isHovered = false);
          },
          cursor: SystemMouseCursors.click,
          child: FluxerActivatable(
            onActivate: _showProfile,
            onContextMenu: onOpenMenu,
            focusRingRadius: context.layout.radiusMd,
            child: FluxerGestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _showProfile,
              onSecondaryTapUp: (TapUpDetails details) =>
                  unawaited(_openContextMenu(member, details.globalPosition)),
              child: Opacity(
                opacity: faded ? 0.3 : 1,
                child: Container(
                  height:
                      rowHeight -
                      (kMemberListDesktopRowHeight -
                          kMemberListDesktopRowContentHeight),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: active
                        ? colors.backgroundModifierSelected
                        : (_isHovered && hoverAllowed)
                        ? colors.backgroundModifierHover
                        : Colors.transparent,
                    borderRadius: context.layout.radiusMd,
                  ),
                  child: Row(
                    children: <Widget>[
                      FluxerAvatar.user(
                        fallbackText: displayName,
                        userId: widget.userId,
                        imageUrl: avatarUrl,
                        avatarColor: member.user.avatarColor,
                        status: status,
                        isMobileStatus: isMobileStatus,
                        isTyping: isTyping,
                        size: 32,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Flexible(
                                  child: FluxerTruncatedTooltipText(
                                    displayName,
                                    style: fluxerDesktopRowTitleStyle(
                                      context,
                                    ).copyWith(color: nameColor),
                                  ),
                                ),
                                if (widget.isOwner)
                                  Padding(
                                    padding: const EdgeInsetsDirectional.only(
                                      start: 4,
                                      top: 1.6,
                                    ),
                                    child: FluxerTooltip(
                                      message: FluxerLocalizations.of(
                                        context,
                                      ).guildMembersCommunityOwner,
                                      child: const PhosphorIcon(
                                        PhosphorIconsRegular.crown,
                                        size: 14,
                                        color: Color(0xFFD8B36F),
                                      ),
                                    ),
                                  ),
                                if (showUserTag)
                                  Padding(
                                    padding: const EdgeInsetsDirectional.only(
                                      start: 4,
                                    ),
                                    child: FluxerUserTag(
                                      isSystem: member.user.system ?? false,
                                    ),
                                  ),
                              ],
                            ),
                            if (hasVisibleCustomStatus(customStatus))
                              CustomStatusDisplay(
                                stored: customStatus,
                                maxLines: 1,
                                emojiSize: 14,
                                textStyle: fluxerDesktopRowSubtextStyle(
                                  context,
                                ).copyWith(height: 14 / 11),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MemberListDetailsMemberRow extends ConsumerWidget {
  const MemberListDetailsMemberRow({
    required this.guildId,
    required this.listMember,
    required this.userId,
    required this.rolesById,
    required this.dimmed,
    this.isOwner = false,
    super.key,
  });

  final String guildId;
  final MemberListMember listMember;
  final String userId;
  final Map<String, db.Role> rolesById;
  final bool dimmed;
  final bool isOwner;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final GuildMemberResponse member = listMember.member;
    final String displayName = _memberDisplayName(ref, member, userId);
    final String? avatarUrl = resolveGuildMemberResponseAvatarUrl(
      guildId: guildId,
      member: member,
    );
    final UserPresence presence = memberListRowPresence(
      listMember,
      isSelf: ref.watch(currentUserIdProvider) == userId,
      readStored: () => ref.watch(userPresenceProvider(userId)),
    );
    final String? customStatus = presence.customStatus;
    final int? roleColor = resolveMemberHighestRoleColor(
      roleIds: member.roles,
      rolesById: rolesById,
      guildId: guildId,
    );
    final bool showUserTag =
        (member.user.bot ?? false) || (member.user.system ?? false);
    void openProfile() => unawaited(
      FluxerUserProfileSheet.show(context, userId: userId, guildId: guildId),
    );
    void openMenuAtCenter() => unawaited(
      GuildMemberContextMenu.show(
        context,
        ref,
        position: contextMenuPositionAtCenter(context),
        guildId: guildId,
        member: member,
      ),
    );
    final Widget row = _memberRowSemantics(
      context,
      label: memberRowSemanticLabel(
        FluxerLocalizations.of(context),
        displayName: displayName,
        status: presence.status,
        isOwner: isOwner,
        isBot: member.user.bot ?? false,
        isSystem: member.user.system ?? false,
        isTyping: false,
        customStatus: customStatus,
      ),
      onTap: openProfile,
      onOpenMenu: openMenuAtCenter,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: openProfile,
          onLongPress: isTouchPrimaryInput(ref) ? openMenuAtCenter : null,
          onSecondaryTap: () => unawaited(
            GuildMemberContextMenu.show(
              context,
              ref,
              position: contextMenuPositionAtPointer(context),
              guildId: guildId,
              member: member,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: <Widget>[
                FluxerAvatar.user(
                  fallbackText: displayName,
                  userId: userId,
                  imageUrl: avatarUrl,
                  avatarColor: member.user.avatarColor,
                  status: presence.status,
                  isMobileStatus: presence.mobile,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Flexible(
                            child: Text(
                              displayName,
                              style: context.textStyles.username.copyWith(
                                color: roleColor != null
                                    ? Color(roleColor)
                                    : context.colors.textPrimary,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (isOwner) ...<Widget>[
                            const SizedBox(width: 6),
                            const PhosphorIcon(
                              PhosphorIconsFill.crown,
                              size: 14,
                              color: Color(0xFFFAA61A),
                            ),
                          ],
                          if (showUserTag) ...<Widget>[
                            const SizedBox(width: 6),
                            FluxerUserTag(
                              isSystem: member.user.system ?? false,
                            ),
                          ],
                        ],
                      ),
                      if (hasVisibleCustomStatus(customStatus)) ...<Widget>[
                        const SizedBox(height: 2),
                        CustomStatusDisplay(stored: customStatus, maxLines: 1),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (!dimmed) {
      return row;
    }
    return Opacity(opacity: 0.45, child: row);
  }
}

String memberRowSemanticLabel(
  FluxerLocalizations l10n, {
  required String displayName,
  required String? status,
  required bool isOwner,
  required bool isBot,
  required bool isSystem,
  required bool isTyping,
  required String? customStatus,
}) => <String?>[
  displayName,
  if (isSystem) l10n.userTagSystem else if (isBot) l10n.navA11yBotTag,
  if (isOwner) l10n.guildMembersCommunityOwner,
  if (status != null) presenceStatusLabel(status, l10n),
  if (isTyping) l10n.navA11yTyping,
  customStatusSemanticText(customStatus),
].whereType<String>().where((String part) => part.isNotEmpty).join(', ');

Widget _memberRowSemantics(
  BuildContext context, {
  required String label,
  required VoidCallback onTap,
  required VoidCallback onOpenMenu,
  required Widget child,
}) => Semantics(
  container: true,
  button: true,
  label: label,
  onTap: onTap,
  customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
    CustomSemanticsAction(
      label: FluxerLocalizations.of(context).a11yMoreOptions,
    ): onOpenMenu,
  },
  excludeSemantics: true,
  child: child,
);
