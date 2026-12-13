import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/premium/should_show_premium_commerce_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/utils/commerce/open_user_billing_settings.dart';
import 'package:fluxer_app/features/settings/utils/commerce/user_settings_billing_nav.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/icons/plutonium_product_icon.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/external_links/external_link_handler.dart';

const String _kPlutoniumUrl = 'https://fluxer.app/plutonium';

class FluxerPlutoniumUpsell extends ConsumerWidget {
  const FluxerPlutoniumUpsell({
    required this.text,
    this.buttonLabel,
    this.buttonSize = FluxerButtonSize.regular,
    this.onButtonPressed,
    this.onDismiss,
    this.child,
    super.key,
  });

  final String text;
  final String? buttonLabel;
  final FluxerButtonSize buttonSize;
  final VoidCallback? onButtonPressed;
  final VoidCallback? onDismiss;
  final Widget? child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(shouldShowPremiumCommerceProvider)) {
      return const SizedBox.shrink();
    }
    final colors = context.colors;
    final layout = context.layout;
    final textStyles = context.textStyles;
    final l10n = FluxerLocalizations.of(context);
    final touchDismiss = onDismiss != null && isMobileLayout(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.brandPrimary,
        borderRadius: layout.radiusMd,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          layout.s3,
          layout.s3,
          layout.s3,
          touchDismiss ? 0 : layout.s3,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.only(top: 2, end: layout.s2),
              child: PlutoniumProductIcon(
                size: 16,
                color: colors.textOnBrandPrimary,
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    text,
                    style: textStyles.bodySmall.copyWith(
                      color: colors.textOnBrandPrimary,
                      height: 1.4,
                    ),
                  ),
                  if (child != null) ...[SizedBox(height: layout.s2), child!],
                  SizedBox(height: layout.s2),
                  FluxerButton.inverted(
                    onPressed:
                        onButtonPressed ??
                        () => openPlutoniumUpsell(context, ref),
                    label: buttonLabel ?? l10n.getPlutonium,
                    size: buttonSize,
                  ),
                  if (onDismiss != null) ...[
                    if (!touchDismiss) SizedBox(height: layout.s2),
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: _DismissLink(
                        label: l10n.emojiPlutoniumUpsellDismiss,
                        onTap: onDismiss!,
                        minHeight: touchDismiss ? layout.touchTargetMin : 0,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DismissLink extends StatelessWidget {
  const _DismissLink({
    required this.label,
    required this.onTap,
    required this.minHeight,
  });

  final String label;
  final VoidCallback onTap;
  final double minHeight;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return FluxerTappable(
      onTap: onTap,
      button: true,
      minSize: Size(0, minHeight),
      focusRingRadius: context.layout.radiusSm,
      builder: (context, states) {
        final hovered = states.contains(WidgetState.hovered);
        return Align(
          alignment: AlignmentDirectional.centerStart,
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            label,
            style: context.textStyles.timestamp.copyWith(
              color: hovered
                  ? colors.textOnBrandPrimary
                  : colors.textOnBrandPrimary.withValues(alpha: 0.7),
              decoration: hovered ? TextDecoration.underline : null,
              decorationColor: colors.textOnBrandPrimary,
            ),
          ),
        );
      },
    );
  }
}

void openPlutoniumUpsell(BuildContext context, WidgetRef ref) {
  if (defaultTargetPlatform == TargetPlatform.iOS) {
    if (ref.read(premiumBillingNavVisibleProvider)) {
      unawaited(openPlutoniumCommerce(context, ref));
    }
    return;
  }
  if (userSettingsShowBillingNav(ref)) {
    unawaited(openPlutoniumCommerce(context, ref));
    return;
  }
  unawaited(handleExternalLinkTap(context, _kPlutoniumUrl));
}
