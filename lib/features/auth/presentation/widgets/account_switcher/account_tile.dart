import 'package:flutter/semantics.dart';
import 'package:fluxer_app/core/media/fluxer_media_url.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/pressable.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/switcher_style.dart';
import 'package:fluxer_app/features/auth/presentation/widgets/account_switcher/tile_badge.dart';
import 'package:fluxer_app/features/ui/avatar/fluxer_avatar.dart';
import 'package:fluxer_app/features/ui/focus_ring/fluxer_focus_ring_painter.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class AccountSwitcherTile extends StatelessWidget {
  const AccountSwitcherTile({
    required this.account,
    required this.tileSize,
    required this.isCurrent,
    required this.isFocused,
    required this.isManaging,
    required this.showInstance,
    required this.onTap,
    this.slot,
    this.semanticsActions,
    super.key,
  });

  final StoredAccount account;
  final double tileSize;
  final bool isCurrent;
  final bool isFocused;
  final bool isManaging;
  final bool showInstance;
  final int? slot;
  final ValueChanged<Rect> onTap;
  final Map<CustomSemanticsAction, VoidCallback>? semanticsActions;

  Rect _boundsOf(BuildContext context) {
    final RenderObject? box = context.findRenderObject();
    return box is RenderBox && box.hasSize
        ? box.localToGlobal(Offset.zero) & box.size
        : Rect.zero;
  }

  String? _secondLine(FluxerLocalizations l10n) {
    if (!account.isValid) {
      return l10n.quickSwitcherAccountSessionExpired;
    }
    if (account.identifier != account.displayName) {
      return account.identifier;
    }
    return showInstance ? account.instanceDomain : null;
  }

  Widget _buildAvatar(BuildContext context) {
    final BorderRadius radius = accountSwitcherTileRadius(tileSize);
    final double statusBadgeSize = accountSwitcherStatusBadgeSize(tileSize);
    final double instanceBadgeSize = accountSwitcherInstanceBadgeSize(tileSize);
    final double currentBadgeOffset =
        kAccountSwitcherBadgeInset + (instanceBadgeSize - statusBadgeSize) / 2;
    final Widget image = FluxerNetworkAvatarImage(
      size: tileSize,
      imageUrl: account.avatarUrl(size: 256),
      fallbackImageUrl: FluxerMediaUrl.defaultAvatar(userId: account.userId),
      borderRadius: BorderRadius.zero,
      placeholderColor: context.colors.backgroundTertiary,
    );
    return CustomPaint(
      foregroundPainter: FluxerFocusRingPainter(
        color: context.colors.focusPrimary,
        borderRadius: radius,
        visible: isFocused,
        outset: kAccountSwitcherFocusOutset,
      ),
      child: SizedBox.square(
        dimension: tileSize,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Positioned.fill(
              child: ClipRRect(
                borderRadius: radius,
                child: account.isValid
                    ? image
                    : Opacity(
                        opacity: kAccountSwitcherExpiredAvatarOpacity,
                        child: ColorFiltered(
                          colorFilter: const ColorFilter.matrix(
                            kAccountSwitcherExpiredAvatarMatrix,
                          ),
                          child: image,
                        ),
                      ),
              ),
            ),
            if (isManaging)
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: kAccountSwitcherManageScrim,
                    borderRadius: radius,
                  ),
                  child: Center(
                    child: PhosphorIcon(
                      PhosphorIconsBold.gear,
                      size: tileSize * 0.28,
                      color: kAccountSwitcherText,
                    ),
                  ),
                ),
              ),
            if (isCurrent)
              Positioned(
                left: currentBadgeOffset,
                top: currentBadgeOffset,
                child: AccountSwitcherTileBadge(
                  size: statusBadgeSize,
                  background: kAccountSwitcherText,
                  foreground: accountSwitcherStage(context),
                  icon: PhosphorIconsBold.check,
                ),
              ),
            if (showInstance)
              Positioned(
                right: kAccountSwitcherBadgeInset,
                top: kAccountSwitcherBadgeInset,
                child: AccountSwitcherTileBadge(
                  size: instanceBadgeSize,
                  background: accountSwitcherBadgeSurface(context),
                  foreground: kAccountSwitcherText,
                  icon: account.isOfficialInstance
                      ? PhosphorIconsFill.sealCheck
                      : PhosphorIconsFill.globe,
                  iconScale: 0.62,
                ),
              ),
            if (!account.isValid)
              Positioned(
                right: kAccountSwitcherBadgeInset,
                bottom: kAccountSwitcherBadgeInset,
                child: AccountSwitcherTileBadge(
                  size: statusBadgeSize,
                  background: context.colors.statusDanger,
                  foreground: kAccountSwitcherText,
                  icon: PhosphorIconsBold.warning,
                  iconScale: 0.7,
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? secondLine = _secondLine(l10n);
    final Widget avatar = _buildAvatar(context);
    return Semantics(
      container: true,
      button: true,
      selected: isCurrent,
      onTap: () => onTap(_boundsOf(context)),
      customSemanticsActions: semanticsActions,
      label: account.displayName,
      value: <String>[
        if (isCurrent) l10n.accountSwitcherCurrentAccount,
        ?secondLine,
        if (slot != null) l10n.accountSwitcherSlotPosition(slot!),
      ].join(', '),
      excludeSemantics: true,
      child: AccountSwitcherPressable(
        width: tileSize,
        onTap: onTap,
        builder: (BuildContext context, bool hovered) => Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            AnimatedScale(
              scale: hovered ? kAccountSwitcherHoverScale : 1,
              duration: context.motion.normal,
              curve: context.motion.curve,
              child: avatar,
            ),
            const SizedBox(height: kAccountSwitcherNameGap),
            Text(
              account.displayName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: accountSwitcherNameStyle(context),
            ),
            const SizedBox(height: kAccountSwitcherSecondLineGap),
            SizedBox(
              height: kAccountSwitcherSecondLineHeight,
              child: secondLine == null
                  ? null
                  : Text(
                      secondLine,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: accountSwitcherSecondLineStyle(
                        context,
                        danger: !account.isValid,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
