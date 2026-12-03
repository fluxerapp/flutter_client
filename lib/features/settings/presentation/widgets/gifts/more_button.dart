import 'dart:async';

import 'package:fluxer_app/features/settings/presentation/widgets/gifts/list_row.dart';
import 'package:fluxer_app/features/ui/action_menu/fluxer_action_menu.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class GiftMoreButton extends StatelessWidget {
  const GiftMoreButton({
    required this.title,
    required this.builder,
    this.busy = false,
    super.key,
  });

  final String title;
  final FluxerActionMenuBuilder builder;
  final bool busy;

  void _open(BuildContext context) {
    final RenderBox? box = context.findRenderObject() as RenderBox?;
    final Rect? rect = box == null || !box.hasSize
        ? null
        : box.localToGlobal(Offset.zero) & box.size;
    unawaited(
      FluxerActionMenu.show(
        context,
        position: rect?.bottomLeft ?? Offset.zero,
        anchorRect: rect,
        placement: FluxerDesktopPlacement.belowEnd,
        sheetTitle: title,
        builder: builder,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FluxerButton.secondary(
      size: giftRowButtonSize(context),
      isSquare: true,
      isLoading: busy,
      icon: PhosphorIconsBold.dotsThree,
      semanticLabel: FluxerLocalizations.of(context).giftInventoryMoreActions,
      onPressed: busy ? null : () => _open(context),
    );
  }
}
