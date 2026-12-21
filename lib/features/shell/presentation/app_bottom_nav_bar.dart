import 'dart:async';

import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/account_sessions/controller.dart';
import 'package:fluxer_app/core/badge/app_icon_badge.dart';
import 'package:fluxer_app/core/badge/app_icon_badge_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/domain/text_scale.dart';
import 'package:fluxer_app/features/auth/domain/account_entry.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/utils/account_entry_actions.dart';
import 'package:fluxer_app/features/profile/presentation/sheets/profile_tab_menu_sheet.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/providers/layout/sidebar_width_provider.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/badge/fluxer_badge.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_gesture_detector.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/user_profile.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';

class AppBottomNavBar extends ConsumerWidget {
  const AppBottomNavBar({
    required this.currentIndex,
    required this.onBranchSelected,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onBranchSelected;

  List<_NavItemConfig> _items(FluxerLocalizations l10n) => <_NavItemConfig>[
    _NavItemConfig(
      icon: PhosphorIconsFill.house,
      label: l10n.navHome,
      showsUnreadBadge: true,
    ),
    _NavItemConfig(icon: PhosphorIconsFill.bell, label: l10n.navNotifications),
    _NavItemConfig(label: l10n.navYou, isProfile: true),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final l10n = FluxerLocalizations.of(context);
    final items = _items(l10n);
    final UserSettingsViewState user = ref.watch(userSettingsViewModelProvider);
    ref.listen(currentUserFullProfileProvider, (_, _) {});

    final Widget itemRow = Row(
      children: [
        for (var index = 0; index < items.length; index++)
          Expanded(
            child: _AppBottomNavItem(
              config: items[index],
              isSelected: currentIndex == index,
              user: user,
              onTap: () => onBranchSelected(index),
            ),
          ),
      ],
    );

    return Material(
      color: colors.backgroundSecondary,
      child: SafeArea(
        top: false,
        child: FluxerConstrainedUiTextScale(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: context.layout.mobileBottomNavHeight,
            ),
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                if (!isCompactWideMobileLayout(context) ||
                    !constraints.hasBoundedWidth) {
                  return itemRow;
                }
                final double peekWidth = mobileDrawerPeekWidth(
                  context,
                  channelSidebarWidth: watchResolvedShellChannelSidebarWidth(
                    ref,
                    context,
                  ),
                );
                if (constraints.maxWidth <= peekWidth) {
                  return itemRow;
                }
                return Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: SizedBox(width: peekWidth, child: itemRow),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItemConfig {
  const _NavItemConfig({
    required this.label,
    this.icon,
    this.isProfile = false,
    this.showsUnreadBadge = false,
  });

  final IconData? icon;
  final String label;
  final bool isProfile;
  final bool showsUnreadBadge;
}

class _AppBottomNavItem extends ConsumerStatefulWidget {
  const _AppBottomNavItem({
    required this.config,
    required this.isSelected,
    required this.user,
    required this.onTap,
  });

  final _NavItemConfig config;
  final bool isSelected;
  final UserSettingsViewState user;
  final VoidCallback onTap;

  @override
  ConsumerState<_AppBottomNavItem> createState() => _AppBottomNavItemState();
}

class _AppBottomNavItemState extends ConsumerState<_AppBottomNavItem> {
  static const double _kNavAvatarSize = 24;

  static const double _kSwipeDistance = 32;
  static const double _kSwipeVelocity = 300;

  double _swiped = 0;

  void _startSwipe(DragStartDetails details) {
    _swiped = 0;
    ref.read(accountSessionsProvider)?.preconnect();
  }

  void _endSwipe(DragEndDetails details) {
    final double velocity = details.primaryVelocity ?? 0;
    final bool fast = velocity.abs() >= _kSwipeVelocity;
    if (!fast && _swiped.abs() < _kSwipeDistance) {
      return;
    }
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    final bool left = (fast ? velocity : _swiped) < 0;
    _switchAccount(left == rtl ? -1 : 1);
  }

  void _switchAccount(int direction) {
    final List<AccountEntry> entries = ref.read(accountEntriesProvider);
    final int current = entries.indexWhere(
      (AccountEntry entry) => entry.isCurrent,
    );
    if (entries.length < 2 || current < 0) {
      return;
    }
    FluxerHaptics.medium();
    unawaited(
      openAccountEntry(
        context,
        ref,
        entries[(current + direction + entries.length) % entries.length],
      ),
    );
  }

  void _openProfileMenu() {
    ref.read(accountSessionsProvider)?.preconnect();
    FluxerHaptics.medium();
    unawaited(ProfileTabMenuSheet.show(context, ref));
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final Color itemColor = widget.isSelected
        ? colors.textChat
        : colors.textPrimaryMuted;

    final int unreadCount = widget.config.showsUnreadBadge && !widget.isSelected
        ? ref.watch(
                appIconBadgeProvider.select(
                  (AppIconBadgeValue? badge) => badge?.count,
                ),
              ) ??
              0
        : 0;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool switchesAccounts =
        widget.config.isProfile &&
        ref.watch(accountTabsEnabledProvider) &&
        ref.watch(
          accountEntriesProvider.select(
            (List<AccountEntry> entries) => entries.length > 1,
          ),
        );
    final ({int mentions, bool unread}) others = switchesAccounts
        ? ref.watch(otherAccountsActivityProvider)
        : (mentions: 0, unread: false);
    final bool showsOthers = others.mentions > 0 || others.unread;
    final Widget item = FluxerTappable(
      onTap: widget.onTap,
      onLongPress: widget.config.isProfile ? _openProfileMenu : null,
      customSemanticsActions: switchesAccounts
          ? <CustomSemanticsAction, VoidCallback>{
              CustomSemanticsAction(label: l10n.accountSwitchNext): () =>
                  _switchAccount(1),
              CustomSemanticsAction(label: l10n.accountSwitchPrevious): () =>
                  _switchAccount(-1),
            }
          : null,
      selected: widget.isSelected,
      semanticLabel: widget.config.label,
      semanticValue: unreadCount > 0
          ? l10n.desktopBadgeUnreadMessages(unreadCount)
          : showsOthers
          ? l10n.accountOtherActivity(others.mentions)
          : null,
      excludeChildSemantics: true,
      builder: (BuildContext context, Set<WidgetState> states) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.config.isProfile)
              Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  FluxerAvatar.userPresence(
                    fallbackText: widget.user.displayName,
                    userId: widget.user.userId,
                    imageUrl: widget.user.avatarUrl,
                    avatarColor: widget.user.avatarColor,
                    size: _kNavAvatarSize,
                  ),
                  if (showsOthers)
                    PositionedDirectional(
                      top: -2,
                      end: -2,
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: others.mentions > 0
                              ? colors.statusDanger
                              : colors.textPrimary,
                          border: Border.all(
                            color: colors.backgroundSecondary,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                ],
              )
            else
              Stack(
                clipBehavior: Clip.none,
                children: [
                  PhosphorIcon(widget.config.icon!, color: itemColor, size: 24),
                  if (widget.config.showsUnreadBadge && !widget.isSelected)
                    const PositionedDirectional(
                      top: -6,
                      start: 14,
                      child: _AppBottomNavUnreadBadge(),
                    ),
                ],
              ),
            const SizedBox(height: 4),
            Text(
              widget.config.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.timestamp.copyWith(color: itemColor),
            ),
          ],
        );
      },
    );
    if (!switchesAccounts) {
      return item;
    }
    return FluxerGestureDetector(
      excludeFromSemantics: true,
      onHorizontalDragStart: _startSwipe,
      onHorizontalDragUpdate: (DragUpdateDetails details) =>
          _swiped += details.primaryDelta ?? 0,
      onHorizontalDragEnd: _endSwipe,
      child: item,
    );
  }
}

class _AppBottomNavUnreadBadge extends ConsumerWidget {
  const _AppBottomNavUnreadBadge();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final int count =
        ref.watch(
          appIconBadgeProvider.select(
            (AppIconBadgeValue? badge) => badge?.count,
          ),
        ) ??
        0;
    if (count <= 0) {
      return const SizedBox.shrink();
    }
    return FluxerBadgeEntrance(
      child: FluxerBadge.count(
        count: count,
        cutoutColor: context.colors.backgroundSecondary,
      ),
    );
  }
}
