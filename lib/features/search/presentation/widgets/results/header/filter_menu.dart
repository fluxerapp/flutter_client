import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

Future<T?> showChannelSearchFilterMenu<T extends Object>({
  required BuildContext context,
  required Offset anchorPosition,
  required String title,
  required List<T> options,
  required T current,
  required String Function(T value) label,
  required String Function(T value) description,
  required IconData Function(T value) icon,
}) async {
  if (!usesDesktopPointerUi(context)) {
    return await FluxerBottomSheet.show<T>(
      context,
      title: title,
      variant: FluxerBottomSheetVariant.menu,
      builder: (BuildContext sheetContext, VoidCallback close) {
        return FluxerBottomSheetContent(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              for (final T value in options)
                ListTile(
                  leading: PhosphorIcon(icon(value)),
                  title: Text(label(value)),
                  subtitle: Text(description(value)),
                  selected: current == value,
                  onTap: () => Navigator.of(sheetContext).pop(value),
                ),
            ],
          ),
        );
      },
    );
  }
  T? selected;
  await FluxerActionMenu.show(
    context,
    position: anchorPosition,
    builder: (BuildContext menuContext, VoidCallback close) => <Widget>[
      for (final T value in options)
        FluxerMenuRadioItem(
          label: label(value),
          hint: description(value),
          isSelected: current == value,
          onPressed: () {
            selected = value;
            close();
          },
        ),
    ],
  );
  return selected;
}
