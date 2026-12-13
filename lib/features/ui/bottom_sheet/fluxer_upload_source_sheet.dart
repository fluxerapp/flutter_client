import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

enum FluxerUploadSource { gallery, files }

Future<FluxerUploadSource?> showFluxerUploadSourceSheet(BuildContext context) {
  return FluxerBottomSheet.show<FluxerUploadSource>(
    context,
    variant: FluxerBottomSheetVariant.menu,
    builder: (BuildContext sheetContext, _) {
      final FluxerLocalizations l10n = FluxerLocalizations.of(sheetContext);
      return FluxerBottomSheetContent(
        scrollable: false,
        child: FluxerBottomSheetGroupColumn(
          children: <Widget>[
            FluxerMenuGroup(
              children: <Widget>[
                FluxerBottomSheetMenuItem(
                  icon: PhosphorIconsFill.image,
                  label: l10n.chatAttachmentSourceGallery,
                  onTap: () => Navigator.of(
                    sheetContext,
                  ).pop(FluxerUploadSource.gallery),
                ),
                FluxerBottomSheetMenuItem(
                  icon: PhosphorIconsFill.folder,
                  label: l10n.chatAttachmentSourceBrowse,
                  onTap: () =>
                      Navigator.of(sheetContext).pop(FluxerUploadSource.files),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
