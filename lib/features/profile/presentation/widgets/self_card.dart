import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/presentation/add_account_screen.dart';
import 'package:fluxer_app/features/auth/presentation/sheets/account_switcher_sheet.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/channels/utils/navigation/navigate_to_channel_content.dart';
import 'package:fluxer_app/features/friends/domain/friend.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/profile/domain/custom_status_utils.dart';
import 'package:fluxer_app/features/profile/domain/presence_status_labels.dart';
import 'package:fluxer_app/features/profile/presentation/sheets/status_change_sheet.dart';
import 'package:fluxer_app/features/profile/providers/user_settings_status_provider.dart';
import 'package:fluxer_app/features/quick_switcher/presentation/sheets/quick_switcher_bottom_sheet.dart';
import 'package:fluxer_app/features/quick_switcher/providers/quick_switcher_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/status_indicator/fluxer_status_indicator.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/widgets/custom_status_display.dart';
import 'package:fluxer_dart/export.dart';

const double _kRowIconSize = 32;
const double _kRowGlyphSize = 18;
const double _kStatusGlyphSize = 16;
const double _kTitleMaxWidthRatio = 0.6;
const double _kStackAvatarSize = 24;
const double _kStackAvatarRing = 2;
const double _kStackAvatarOverlap = 10;
const int _kMaxStackedAccounts = 3;
const int _kMaxStackedFriends = 5;

class UserProfileSelfCard extends ConsumerStatefulWidget {
  const UserProfileSelfCard({super.key});

  @override
  ConsumerState<UserProfileSelfCard> createState() =>
      _UserProfileSelfCardState();
}

class _UserProfileSelfCardState extends ConsumerState<UserProfileSelfCard> {
  @override
  void initState() {
    super.initState();
    unawaited(ref.read(accountManagerProvider.notifier).loadAccounts());
  }

  Future<void> _addAccount() async {
    await Navigator.of(context, rootNavigator: true).push<void>(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => const AddAccountScreen(),
      ),
    );
  }

  void _openFriends() {
    if (isMobileLayout(context)) {
      unawaited(
        QuickSwitcherBottomSheet.show(
          context,
          ref,
          initialTab: QuickSwitcherSheetTab.friends,
        ),
      );
      return;
    }
    if (ModalRoute.of(context) is PopupRoute<Object?>) {
      Navigator.of(context).pop();
    }
    navigateToDmFriendsContent(context);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? currentUserId = ref.watch(currentUserIdProvider);
    final List<StoredAccount> others = ref
        .watch(accountManagerProvider.select((state) => state.accounts))
        .where((StoredAccount account) => account.userId != currentUserId)
        .toList();
    final bool canSwitch = others.isNotEmpty;
    final List<Friend> friends = _stackedFriends(
      ref.watch(friendsListProvider).value ?? const <Friend>[],
    );
    final UserSettingsResponse? settings = ref.watch(
      userSettingsStatusProvider,
    );
    final String status = settings?.status ?? 'online';
    final String statusLabel = presenceStatusLabel(status, l10n);
    final CustomStatusResponse? normalizedCustomStatus = normalizeCustomStatus(
      settings?.customStatus,
    );
    final String? customStatus = serializeCustomStatus(normalizedCustomStatus);
    final String customStatusText = normalizedCustomStatus?.text?.trim() ?? '';
    final bool hasCustomStatus = hasVisibleCustomStatus(customStatus);
    final Color statusColor = resolveStatusColor(context, status);
    final TextStyle valueStyle = context.textStyles.bodySmall.copyWith(
      color: colors.textSecondary,
    );

    return FluxerMenuGroup(
      color: colors.backgroundSecondary,
      borderRadius: layout.radiusXl,
      children: [
        _SelfCardRow(
          semanticLabel: <String>[
            l10n.statusChangeSheetTitle,
            statusLabel,
            if (customStatusText.isNotEmpty) customStatusText,
          ].join(', '),
          onTap: () => unawaited(StatusChangeSheet.show(context)),
          icon: _RowIcon(
            background: statusColor.withValues(alpha: 0.16),
            child: FluxerStatusIndicator(
              status: status,
              size: _kStatusGlyphSize,
            ),
          ),
          title: l10n.statusChangeSheetTitle,
          value: hasCustomStatus
              ? CustomStatusDisplay(
                  stored: customStatus,
                  maxLines: 1,
                  trailing: true,
                  textStyle: valueStyle,
                )
              : Text(
                  statusLabel,
                  style: valueStyle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
        ),
        _SelfCardRow(
          semanticLabel: l10n.profileTabMenuFriends,
          onTap: _openFriends,
          icon: _RowIcon(
            background: colors.backgroundTertiary,
            child: PhosphorIcon(
              PhosphorIconsBold.usersThree,
              size: _kRowGlyphSize,
              color: colors.textPrimary,
            ),
          ),
          title: l10n.profileTabMenuFriends,
          value: friends.isEmpty
              ? null
              : ExcludeSemantics(
                  child: _StackedAvatars(
                    avatars: <_StackedAvatarData>[
                      for (final Friend friend in friends)
                        (
                          userId: friend.id,
                          imageUrl: FluxerMediaUrl.userAvatar(
                            userId: friend.id,
                            hash: friend.avatar,
                          ),
                          fallbackText: friend.displayName,
                          avatarColor: friend.avatarColor,
                        ),
                    ],
                  ),
                ),
        ),
        _SelfCardRow(
          semanticLabel: canSwitch
              ? l10n.profileTabMenuSwitchAccounts
              : l10n.accountAdd,
          onTap: canSwitch
              ? () => unawaited(AccountSwitcherSheet.show(context))
              : () => unawaited(_addAccount()),
          icon: _RowIcon(
            background: colors.backgroundTertiary,
            child: PhosphorIcon(
              canSwitch ? PhosphorIconsBold.users : PhosphorIconsBold.plus,
              size: _kRowGlyphSize,
              color: colors.textPrimary,
            ),
          ),
          title: canSwitch
              ? l10n.profileTabMenuSwitchAccounts
              : l10n.accountAdd,
          value: canSwitch
              ? ExcludeSemantics(
                  child: _StackedAvatars(
                    avatars: <_StackedAvatarData>[
                      for (final StoredAccount account in others.take(
                        _kMaxStackedAccounts,
                      ))
                        (
                          userId: account.userId,
                          imageUrl: account.avatarUrl(),
                          fallbackText: account.displayName,
                          avatarColor: null,
                        ),
                    ],
                  ),
                )
              : null,
        ),
      ],
    );
  }
}

class _RowIcon extends StatelessWidget {
  const _RowIcon({required this.background, required this.child});

  final Color background;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: _kRowIconSize,
      child: DecoratedBox(
        decoration: BoxDecoration(color: background, shape: BoxShape.circle),
        child: Center(child: child),
      ),
    );
  }
}

class _SelfCardRow extends StatelessWidget {
  const _SelfCardRow({
    required this.semanticLabel,
    required this.onTap,
    required this.icon,
    required this.title,
    this.value,
  });

  final String semanticLabel;
  final VoidCallback onTap;
  final Widget icon;
  final String title;
  final Widget? value;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final layout = context.layout;
    final Widget? trailingValue = value;
    return FluxerTappable(
      onTap: onTap,
      semanticLabel: semanticLabel,
      excludeChildSemantics: true,
      builder: (BuildContext context, Set<WidgetState> states) =>
          AnimatedContainer(
            duration: context.motion.fast,
            curve: context.motion.curve,
            color: states.contains(WidgetState.pressed)
                ? colors.backgroundModifierHover.withValues(alpha: 0.45)
                : Colors.transparent,
            padding: EdgeInsets.symmetric(
              horizontal: layout.s4,
              vertical: layout.s3,
            ),
            child: Row(
              children: [
                icon,
                SizedBox(width: layout.s3),
                Expanded(
                  child: LayoutBuilder(
                    builder:
                        (BuildContext context, BoxConstraints constraints) =>
                            Row(
                              children: [
                                ConstrainedBox(
                                  constraints: BoxConstraints(
                                    maxWidth:
                                        constraints.maxWidth *
                                        _kTitleMaxWidthRatio,
                                  ),
                                  child: Text(
                                    title,
                                    style: textStyles.label.copyWith(
                                      color: colors.textPrimary,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(width: layout.s3),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional.centerEnd,
                                    child: trailingValue,
                                  ),
                                ),
                              ],
                            ),
                  ),
                ),
                SizedBox(width: layout.s2),
                PhosphorIcon(
                  PhosphorIconsBold.caretRight,
                  size: 18,
                  color: colors.textPrimaryMuted,
                ),
              ],
            ),
          ),
    );
  }
}

typedef _StackedAvatarData = ({
  String userId,
  String? imageUrl,
  String fallbackText,
  int? avatarColor,
});

List<Friend> _stackedFriends(List<Friend> all) {
  final List<Friend> accepted = all
      .where((Friend friend) => friend.friendStatus == FriendStatus.accepted)
      .toList();
  return <Friend>[
    ...accepted.where((Friend friend) => friend.status != 'offline'),
    ...accepted.where((Friend friend) => friend.status == 'offline'),
  ].take(_kMaxStackedFriends).toList();
}

class _StackedAvatars extends StatelessWidget {
  const _StackedAvatars({required this.avatars});

  final List<_StackedAvatarData> avatars;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    const double step = _kStackAvatarSize - _kStackAvatarOverlap;

    return SizedBox(
      width: _kStackAvatarSize + step * (avatars.length - 1),
      height: _kStackAvatarSize,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          for (int i = avatars.length - 1; i >= 0; i--)
            PositionedDirectional(
              start: step * i,
              top: 0,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.backgroundSecondary,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(_kStackAvatarRing),
                  child: FluxerAvatar.user(
                    userId: avatars[i].userId,
                    imageUrl: avatars[i].imageUrl,
                    fallbackText: avatars[i].fallbackText,
                    avatarColor: avatars[i].avatarColor,
                    showStatus: false,
                    size: _kStackAvatarSize - 2 * _kStackAvatarRing,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
