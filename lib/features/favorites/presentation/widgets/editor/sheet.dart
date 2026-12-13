import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/favorites/domain/editor_focus.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/editor/form.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/material_ui.dart';

Future<void> showFavoriteEditor(
  BuildContext context,
  FavoriteItem item, {
  FavoriteEditorFocus? focus,
}) => FluxerBottomSheet.show<void>(
  context,
  title: item.name,
  builder: (BuildContext sheetContext, VoidCallback close) =>
      FluxerBottomSheetContent(
        child: _EditorSheetBody(item: item, focus: focus, close: close),
      ),
);

class _EditorSheetBody extends ConsumerStatefulWidget {
  const _EditorSheetBody({
    required this.item,
    required this.focus,
    required this.close,
  });

  final FavoriteItem item;
  final FavoriteEditorFocus? focus;
  final VoidCallback close;

  @override
  ConsumerState<_EditorSheetBody> createState() => _EditorSheetBodyState();
}

class _EditorSheetBodyState extends ConsumerState<_EditorSheetBody> {
  bool _closed = false;

  void _close() {
    if (_closed) {
      return;
    }
    _closed = true;
    widget.close();
  }

  @override
  Widget build(BuildContext context) {
    final bool exists = ref.watch(
      favoriteItemsProvider.select(
        (collection) => collection.get(widget.item.id) != null,
      ),
    );
    if (!exists) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _close());
    }
    return FavoriteItemEditor(
      key: ValueKey<String>(widget.item.renderKey),
      item: widget.item,
      focus: widget.focus,
      compact: true,
      onJump: _close,
      onRemoved: _close,
    );
  }
}
