import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/gifts/domain/claim_status.dart';
import 'package:fluxer_app/features/gifts/presentation/widgets/gift_icon_circle.dart';
import 'package:fluxer_app/features/gifts/providers/gift_embed_provider.dart';
import 'package:fluxer_app/features/gifts/providers/viewer_provider.dart';
import 'package:fluxer_app/features/gifts/services/gift_redeem_service.dart';
import 'package:fluxer_app/features/gifts/utils/claim_rules.dart';
import 'package:fluxer_app/features/gifts/utils/gift_code_utils.dart';
import 'package:fluxer_app/features/gifts/utils/gift_duration_text.dart';
import 'package:fluxer_app/features/gifts/utils/open_inventory.dart';
import 'package:fluxer_app/features/settings/presentation/sheets/claim_account_sheet.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/overlay/fluxer_overlay_back_handler.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/export.dart';

Future<void> showGiftAcceptModal(BuildContext context, {required String code}) {
  if (usesDesktopPointerUi(context)) {
    return FluxerBottomSheet.show<void>(
      context,
      title: FluxerLocalizations.of(context).premiumGiftBadge,
      useRootNavigator: true,
      desktop: const FluxerDesktopPresentation(
        surface: FluxerDesktopSurface.modal,
        width: 440,
      ),
      builder: (BuildContext sheetContext, VoidCallback close) =>
          _GiftAcceptDesktopBody(code: extractGiftCode(code), onClose: close),
    );
  }
  return showDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.35),
    builder: (BuildContext dialogContext) {
      return _GiftAcceptModalDialog(code: extractGiftCode(code));
    },
  );
}

class _GiftAcceptModalDialog extends ConsumerWidget {
  const _GiftAcceptModalDialog({required this.code});

  final String code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return wrapFluxerOverlayBackHandler(
      canDismiss: true,
      onBack: null,
      onDismiss: () => Navigator.of(context).pop(),
      child: Center(
        child: Material(
          color: Colors.transparent,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: _GiftAcceptModalBody(code: code),
            ),
          ),
        ),
      ),
    );
  }
}

class _GiftAcceptModalBody extends ConsumerWidget {
  const _GiftAcceptModalBody({required this.code});

  final String code;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = FluxerLocalizations.of(context);
    final async = ref.watch(giftEmbedProvider(code));
    final isUnclaimed = ref.watch(
      userSettingsViewModelProvider.select((s) => s.isKnownUnclaimed),
    );

    return Container(
      decoration: BoxDecoration(
        color: context.colors.backgroundPrimary,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colors.borderColor),
      ),
      clipBehavior: Clip.hardEdge,
      child: async.when(
        loading: () => const Padding(
          padding: EdgeInsets.all(48),
          child: Center(child: FluxerLoadingSpinner()),
        ),
        error: (_, _) => _ErrorContent(
          l10n: l10n,
          onClose: () => Navigator.of(context).pop(),
        ),
        data: (state) => switch (state) {
          GiftEmbedNotFound() => _ErrorContent(
            l10n: l10n,
            onClose: () => Navigator.of(context).pop(),
          ),
          GiftEmbedLoaded(:final gift) => _GiftContent(
            gift: gift,
            code: code,
            l10n: l10n,
            isUnclaimed: isUnclaimed,
          ),
        },
      ),
    );
  }
}

enum _GiftAcceptMode { close, manage, claim }

class _GiftAcceptView {
  const _GiftAcceptView({
    required this.subtitles,
    required this.help,
    required this.mode,
    required this.muted,
  });

  factory _GiftAcceptView.resolve({
    required FluxerLocalizations l10n,
    required GiftCodeResponse gift,
    required GiftViewer viewer,
    required bool isUnclaimed,
  }) {
    final UserPartialResponse? creator = gift.createdBy;
    final List<String> subtitles = <String>[
      if (creator != null) l10n.embedGiftFrom(giftCreatorDisplayName(creator)),
      if (!gift.redeemed)
        ...giftRuleLines(
          l10n,
          gift.rules,
          includeAnyone: false,
          guildNames: viewer.guildNames,
        ),
    ];
    if (gift.redeemed) {
      return _GiftAcceptView(
        subtitles: subtitles,
        help: l10n.giftAcceptAlreadyClaimed,
        mode: _GiftAcceptMode.close,
        muted: true,
      );
    }
    final GiftClaimStatus status = giftClaimStatus(l10n, gift, viewer);
    return switch (status) {
      GiftClaimBlocked(:final String reason) => _GiftAcceptView(
        subtitles: subtitles,
        help: reason,
        mode: _GiftAcceptMode.close,
        muted: true,
      ),
      GiftSentByViewer() => _GiftAcceptView(
        subtitles: subtitles,
        help: l10n.giftAcceptClaimSubscription(kPremiumProductName),
        mode: _GiftAcceptMode.manage,
        muted: false,
      ),
      GiftClaimable() when giftClaimBlockedInApp(gift) => _GiftAcceptView(
        subtitles: subtitles,
        help: l10n.giftAcceptLifetimeNotInApp,
        mode: _GiftAcceptMode.close,
        muted: false,
      ),
      GiftClaimable() => _GiftAcceptView(
        subtitles: subtitles,
        help: isUnclaimed
            ? l10n.embedGiftClaimAccountHelp
            : l10n.giftAcceptClaimSubscription(kPremiumProductName),
        mode: _GiftAcceptMode.claim,
        muted: false,
      ),
    };
  }

  final List<String> subtitles;
  final String help;
  final _GiftAcceptMode mode;
  final bool muted;
}

void _manageGift(BuildContext context, WidgetRef ref, String code) {
  final NavigatorState navigator = Navigator.of(context);
  final BuildContext rootContext = Navigator.of(
    context,
    rootNavigator: true,
  ).context;
  navigator.pop();
  unawaited(openGiftInventoryAt(rootContext, ref, code));
}

void _claimGift(
  BuildContext context,
  WidgetRef ref,
  String code, {
  required bool isUnclaimed,
  required VoidCallback onClaimed,
}) {
  if (isUnclaimed) {
    unawaited(ClaimAccountSheet.show(context, ref));
    return;
  }
  unawaited(
    redeemGiftCode(
      context: context,
      ref: ref,
      code: code,
      onSuccess: onClaimed,
    ),
  );
}

class _GiftContent extends ConsumerWidget {
  const _GiftContent({
    required this.gift,
    required this.code,
    required this.l10n,
    required this.isUnclaimed,
  });

  final GiftCodeResponse gift;
  final String code;
  final FluxerLocalizations l10n;
  final bool isUnclaimed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final _GiftAcceptView view = _GiftAcceptView.resolve(
      l10n: l10n,
      gift: gift,
      viewer: ref.watch(giftViewerProvider),
      isUnclaimed: isUnclaimed,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GiftIconCircle(size: 48, redeemed: view.muted),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      giftDurationText(l10n, gift),
                      style: context.textStyles.heading.copyWith(
                        color: view.muted
                            ? context.colors.textTertiary
                            : context.colors.textPrimary,
                      ),
                    ),
                    for (final String line in view.subtitles) ...[
                      const SizedBox(height: 4),
                      Text(
                        line,
                        style: context.textStyles.embedFooter.copyWith(
                          color: context.colors.textSecondary,
                          height: 1.25,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Text(
                      view.help,
                      style: context.textStyles.bodySmall.copyWith(
                        color: context.colors.textTertiary,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Divider(height: 1, thickness: 1, color: context.colors.borderColor),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              if (view.mode != _GiftAcceptMode.manage)
                Expanded(
                  child: FluxerButton.secondary(
                    onPressed: () => Navigator.of(context).pop(),
                    label: view.mode == _GiftAcceptMode.claim && !isUnclaimed
                        ? l10n.giftAcceptMaybeLater
                        : l10n.uiClose,
                  ),
                ),
              if (view.mode == _GiftAcceptMode.manage)
                Expanded(
                  child: FluxerButton.primary(
                    onPressed: () => _manageGift(context, ref, code),
                    label: l10n.giftManage,
                  ),
                ),
              if (view.mode == _GiftAcceptMode.claim) ...[
                const SizedBox(width: 12),
                Expanded(
                  child: FluxerButton.primary(
                    onPressed: () => _claimGift(
                      context,
                      ref,
                      code,
                      isUnclaimed: isUnclaimed,
                      onClaimed: () {
                        if (context.mounted) {
                          Navigator.of(context).pop();
                        }
                      },
                    ),
                    label: isUnclaimed
                        ? l10n.embedGiftClaimAccount
                        : l10n.embedGiftClaim,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ErrorContent extends StatelessWidget {
  const _ErrorContent({required this.l10n, required this.onClose});

  final FluxerLocalizations l10n;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GiftIconCircle(size: 48, error: true),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.embedGiftUnknownTitle,
                      style: context.textStyles.heading.copyWith(
                        color: context.colors.statusDanger,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.embedGiftUnknownSubtitle,
                      style: context.textStyles.bodySmall.copyWith(
                        color: context.colors.textTertiary,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Divider(height: 1, thickness: 1, color: context.colors.borderColor),
        Padding(
          padding: const EdgeInsets.all(16),
          child: FluxerButton.secondary(
            onPressed: onClose,
            label: l10n.uiClose,
          ),
        ),
      ],
    );
  }
}

class _GiftAcceptDesktopBody extends ConsumerWidget {
  const _GiftAcceptDesktopBody({required this.code, required this.onClose});

  final String code;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final async = ref.watch(giftEmbedProvider(code));
    final isUnclaimed = ref.watch(
      userSettingsViewModelProvider.select((s) => s.isKnownUnclaimed),
    );
    return async.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: FluxerLoadingSpinner()),
      ),
      error: (_, _) => _errorCard(context, l10n),
      data: (state) => switch (state) {
        GiftEmbedNotFound() => _errorCard(context, l10n),
        GiftEmbedLoaded(:final gift) => _giftContent(
          context,
          ref,
          l10n,
          colors,
          gift,
          isUnclaimed,
        ),
      },
    );
  }

  Widget _errorCard(BuildContext context, FluxerLocalizations l10n) {
    return _GiftDesktopCard(
      icon: const GiftIconCircle(size: 48, error: true),
      title: l10n.embedGiftUnknownTitle,
      titleColor: context.colors.statusDanger,
      help: l10n.embedGiftUnknownSubtitle,
    );
  }

  Widget _giftContent(
    BuildContext context,
    WidgetRef ref,
    FluxerLocalizations l10n,
    FluxerColorTheme colors,
    GiftCodeResponse gift,
    bool isUnclaimed,
  ) {
    final _GiftAcceptView view = _GiftAcceptView.resolve(
      l10n: l10n,
      gift: gift,
      viewer: ref.watch(giftViewerProvider),
      isUnclaimed: isUnclaimed,
    );
    final Widget card = _GiftDesktopCard(
      icon: GiftIconCircle(size: 48, redeemed: view.muted),
      title: giftDurationText(l10n, gift),
      titleColor: view.muted ? colors.textTertiary : colors.textPrimary,
      subtitles: view.subtitles,
      help: view.help,
    );
    if (gift.redeemed) {
      return card;
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        card,
        DecoratedBox(
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: colors.borderColor)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              spacing: 8,
              children: <Widget>[
                if (view.mode != _GiftAcceptMode.manage)
                  FluxerButton.secondary(
                    onPressed: onClose,
                    fitContent: true,
                    label: view.mode == _GiftAcceptMode.claim && !isUnclaimed
                        ? l10n.giftAcceptMaybeLater
                        : l10n.uiClose,
                  ),
                if (view.mode == _GiftAcceptMode.manage)
                  FluxerButton.primary(
                    fitContent: true,
                    onPressed: () => _manageGift(context, ref, code),
                    label: l10n.giftManage,
                  ),
                if (view.mode == _GiftAcceptMode.claim)
                  FluxerButton.primary(
                    fitContent: true,
                    onPressed: () => _claimGift(
                      context,
                      ref,
                      code,
                      isUnclaimed: isUnclaimed,
                      onClaimed: onClose,
                    ),
                    label: isUnclaimed
                        ? l10n.embedGiftClaimAccount
                        : l10n.embedGiftClaim,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _GiftDesktopCard extends StatelessWidget {
  const _GiftDesktopCard({
    required this.icon,
    required this.title,
    required this.titleColor,
    required this.help,
    this.subtitles = const <String>[],
  });

  final Widget icon;
  final String title;
  final Color titleColor;
  final String help;
  final List<String> subtitles;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Row(
        spacing: 12,
        children: <Widget>[
          icon,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textStyles.channelName.copyWith(color: titleColor),
                ),
                for (final String subtitle in subtitles)
                  Text(
                    subtitle,
                    style: textStyles.bodySmall.copyWith(
                      fontSize: 12.8,
                      height: 1.25,
                      color: colors.textSecondary,
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    help,
                    style: textStyles.bodySmall.copyWith(
                      fontSize: 12.8,
                      color: colors.textTertiary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
