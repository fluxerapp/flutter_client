import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_confirm_sheet.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<bool> confirmSoundDelete(
  BuildContext context, {
  required String description,
}) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final bool? confirmed = isMobileLayout(context)
      ? await FluxerConfirmSheet.show(
          context,
          title: l10n.soundboardDeleteTitle,
          description: description,
          confirmLabel: l10n.delete,
          isDanger: true,
        )
      : await FluxerConfirmModal.show(
          context,
          title: l10n.soundboardDeleteTitle,
          description: description,
          confirmLabel: l10n.delete,
          isDanger: true,
          onConfirm: () {},
        );
  return confirmed ?? false;
}
