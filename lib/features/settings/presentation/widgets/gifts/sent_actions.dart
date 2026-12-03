import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/gifts/services/link_sharing.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/gifts/list_row.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_dart/export.dart';

class GiftSentActions extends ConsumerWidget {
  const GiftSentActions({required this.gifts, super.key});

  final List<GiftCodeMetadataResponse> gifts;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool compact = isMobileLayout(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: context.layout.s2,
      children: <Widget>[
        FluxerButton.secondary(
          size: giftRowButtonSize(context),
          fitContent: !compact,
          isSquare: compact,
          icon: compact ? PhosphorIconsBold.copy : null,
          label: compact ? null : l10n.giftInventoryCopyLinks,
          semanticLabel: compact ? l10n.giftInventoryCopyLinks : null,
          onPressed: () => unawaited(copyGiftLinks(context, ref, gifts)),
        ),
        FluxerButton.secondary(
          size: giftRowButtonSize(context),
          isSquare: true,
          icon: PhosphorIconsBold.downloadSimple,
          semanticLabel: l10n.giftInventoryDownloadLinks,
          onPressed: () => unawaited(saveGiftLinks(context, ref, gifts)),
        ),
      ],
    );
  }
}
