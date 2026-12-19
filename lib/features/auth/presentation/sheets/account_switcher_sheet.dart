import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_row.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_sheet/list.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/instance_domain_icon.dart';
import 'package:fluxer_app/features/auth/providers/account_entries_provider.dart';
import 'package:fluxer_app/features/auth/providers/account_manager_provider.dart';
import 'package:fluxer_app/features/auth/utils/account_management_actions.dart';
import 'package:fluxer_app/features/auth/utils/account_switch_actions.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_open_surface.dart';
import 'package:fluxer_app/features/ui/selected_check/fluxer_selected_check.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class AccountSwitcherSheet {
  AccountSwitcherSheet._();

  static final FluxerOpenSurface _surface = FluxerOpenSurface();

  static bool closeIfOpen() => _surface.closeIfOpen();

  static Future<void> toggle(BuildContext context) =>
      _surface.toggle(() => show(context));

  static Future<void> show(BuildContext context) {
    return _surface.present(
      () => FluxerBottomSheet.show<void>(
        context,
        title: FluxerLocalizations.of(context).profileTabMenuSwitchAccounts,
        variant: FluxerBottomSheetVariant.menu,
        useRootNavigator: true,
        desktop: const FluxerDesktopPresentation(
          surface: FluxerDesktopSurface.modal,
        ),
        builder: (sheetContext, close) {
          _surface.activeClose = close;
          return FluxerBottomSheetContent(
            child: AccountSwitcherSheetBody(onClose: close),
          );
        },
      ),
    );
  }
}

class AccountSwitcherSheetBody extends ConsumerWidget {
  const AccountSwitcherSheetBody({required this.onClose, super.key});

  final VoidCallback onClose;

  void _handleSelectAccount(WidgetRef ref, StoredAccount account) {
    final AccountSwitchActions actions = AccountSwitchActions(ref);
    onClose();
    unawaited(actions.switchTo(account));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<StoredAccount> accounts = ref
        .watch(accountManagerProvider)
        .accounts;
    final String? currentUserId = ref.watch(currentUserIdProvider);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);

    if (FluxerDesktopSurfaceScope.isMenu(context)) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (final StoredAccount account in accounts)
            _DesktopAccountMenuItem(
              account: account,
              isCurrent: account.userId == currentUserId,
              onTap: () => _handleSelectAccount(ref, account),
            ),
          const SizedBox(height: 8),
          Container(height: 1, color: context.colors.backgroundModifierAccent),
          const SizedBox(height: 8),
          FluxerDesktopMenuRow(
            label: l10n.accountManageTitle,
            leading: const PhosphorIcon(PhosphorIconsBold.gear, size: 16),
            onTap: () {
              final BuildContext? rootContext = rootNavigatorKey.currentContext;
              onClose();
              if (rootContext != null && rootContext.mounted) {
                unawaited(AccountSwitcherSheet.show(rootContext));
              }
            },
          ),
        ],
      );
    }

    return FluxerBottomSheetGroupColumn(
      children: [
        FluxerMenuGroup(
          children: [
            if (ref.watch(accountTabsEnabledProvider) ||
                isMobileLayout(context))
              AccountSheetList(onClose: onClose)
            else
              for (final StoredAccount account in accounts)
                _AccountSwitcherRow(
                  account: account,
                  isCurrent: account.userId == currentUserId,
                  onTap: () => _handleSelectAccount(ref, account),
                  onSignOut: () => unawaited(
                    confirmAccountSignOut(
                      context,
                      ref,
                      account,
                      isCurrent: account.userId == currentUserId,
                    ),
                  ),
                ),
            _AddAccountRow(
              onTap: () {
                onClose();
                unawaited(openAddAccountScreen());
              },
            ),
          ],
        ),
      ],
    );
  }
}

class _AccountSwitcherRow extends StatelessWidget {
  const _AccountSwitcherRow({
    required this.account,
    required this.isCurrent,
    required this.onTap,
    required this.onSignOut,
  });

  final StoredAccount account;
  final bool isCurrent;
  final VoidCallback onTap;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);

    return FluxerTappable(
      onTap: onTap,
      selected: isCurrent,
      semanticLabel: '${account.identifier}, ${account.instanceDomain}',
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool isPressed = states.contains(WidgetState.pressed);
        return ColoredBox(
          color: isPressed ? colors.listItemPressedBg : Colors.transparent,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 6, 10),
            child: Row(
              children: [
                FluxerAvatar.user(
                  userId: account.userId,
                  imageUrl: account.avatarUrl(),
                  fallbackText: account.displayName,
                  showStatus: false,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        account.identifier,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textStyles.username.copyWith(
                          color: colors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          InstanceDomainIcon(
                            isOfficial: account.isOfficialInstance,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              account.isValid
                                  ? account.instanceDomain
                                  : '${account.instanceDomain} · ${l10n.accountExpired}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textStyles.timestamp.copyWith(
                                color: account.isValid
                                    ? colors.textTertiary
                                    : colors.textDanger,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (isCurrent) ...[
                  const SizedBox(width: 12),
                  const FluxerSelectedCheck(),
                ],
                const SizedBox(width: 4),
                AccountOverflowButton(onSignOut: onSignOut),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _AddAccountRow extends StatelessWidget {
  const _AddAccountRow({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final String label = FluxerLocalizations.of(context).accountAdd;

    return FluxerTappable(
      onTap: onTap,
      semanticLabel: label,
      excludeChildSemantics: true,
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool isPressed = states.contains(WidgetState.pressed);
        return ColoredBox(
          color: isPressed ? colors.listItemPressedBg : Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                SizedBox.square(
                  dimension: 40,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.backgroundModifierAccent,
                    ),
                    child: Center(
                      child: PhosphorIcon(
                        PhosphorIconsBold.plus,
                        size: 18,
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: context.textStyles.username.copyWith(
                      color: colors.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DesktopAccountMenuItem extends StatelessWidget {
  const _DesktopAccountMenuItem({
    required this.account,
    required this.isCurrent,
    required this.onTap,
  });

  final StoredAccount account;
  final bool isCurrent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? meta = !account.isValid
        ? l10n.accountExpired
        : isCurrent
        ? l10n.accountActive
        : null;
    return FluxerTappable(
      onTap: onTap,
      selected: isCurrent,
      semanticLabel: meta == null
          ? account.identifier
          : '${account.identifier}. $meta',
      excludeChildSemantics: true,
      showFocusRing: false,
      builder: (BuildContext context, Set<WidgetState> states) {
        final bool highlighted =
            states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.focused);
        return Container(
          constraints: const BoxConstraints(
            minHeight: kFluxerDesktopMenuRowMinHeight,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
          decoration: BoxDecoration(
            color: highlighted
                ? colors.surfaceInteractiveHoverBg
                : Colors.transparent,
            borderRadius: context.layout.radiusMd,
          ),
          child: Row(
            children: <Widget>[
              FluxerAvatar.user(
                imageUrl: account.avatarUrl(),
                fallbackText: account.displayName,
                userId: account.userId,
                size: 24,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  spacing: 2,
                  children: <Widget>[
                    Text(
                      account.identifier,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: fluxerDesktopMenuLabelStyle(
                        context,
                      ).copyWith(color: colors.textPrimary, height: 16 / 13),
                    ),
                    if (meta != null)
                      Text(
                        meta,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textStyles.timestamp.copyWith(
                          color: account.isValid
                              ? colors.statusOnline
                              : colors.statusDanger,
                          fontSize: 11,
                          height: 14 / 11,
                        ),
                      ),
                  ],
                ),
              ),
              if (isCurrent) ...<Widget>[
                const SizedBox(width: 10),
                const FluxerSelectedCheck(size: 20),
              ],
            ],
          ),
        );
      },
    );
  }
}
