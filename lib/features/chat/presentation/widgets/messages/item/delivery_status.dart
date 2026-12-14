import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class MessageDeliveryStatus extends StatelessWidget {
  const MessageDeliveryStatus({super.key});

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PhosphorIcon(
            PhosphorIconsBold.warningCircle,
            size: 14,
            color: context.colors.textDanger,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              usesDesktopPointerUi(context)
                  ? l10n.chatMessageFailedToSend
                  : l10n.chatMessageFailedToSendTapForOptions,
              style: context.textStyles.smallText.copyWith(
                color: context.colors.textDanger,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
