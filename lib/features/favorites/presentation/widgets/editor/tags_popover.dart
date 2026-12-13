import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/constants.dart' show LimitKeys;

class FavoriteTagsEditor extends ConsumerStatefulWidget {
  const FavoriteTagsEditor({
    required this.item,
    required this.onClose,
    super.key,
  });

  static const double maxWidth = 272;
  static const double height = 148;

  final FavoriteItem item;
  final VoidCallback onClose;

  @override
  ConsumerState<FavoriteTagsEditor> createState() => _FavoriteTagsEditorState();
}

class _FavoriteTagsEditorState extends ConsumerState<FavoriteTagsEditor> {
  static const Radius _kRadius = Radius.circular(8);
  static const List<BoxShadow> _kDarkShadow = <BoxShadow>[
    BoxShadow(
      color: Color.fromRGBO(0, 0, 0, 0.24),
      blurRadius: 16,
      offset: Offset(0, 8),
    ),
  ];
  static const List<BoxShadow> _kLightShadow = <BoxShadow>[
    BoxShadow(
      color: Color.fromRGBO(0, 0, 0, 0.14),
      blurRadius: 16,
      offset: Offset(0, 8),
    ),
  ];

  late final TextEditingController _controller = TextEditingController(
    text: widget.item.tags.join(', '),
  );
  final FocusNode _focus = FocusNode(debugLabel: 'favorite-tags');
  bool _done = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _focus.requestFocus();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _finish({required bool save}) {
    if (_done) {
      return;
    }
    _done = true;
    if (save) {
      final List<String> tags = parseFavoriteTags(
        _controller.text,
        ref.read(instanceLimitProvider(LimitKeys.maxFavoriteTags)),
      );
      if (!sameFavoriteTags(tags, widget.item.tags)) {
        ref
            .read(favoriteItemsProvider.notifier)
            .edit(
              FluxerLocalizations.of(context),
              widget.item,
              FavoriteEdit(tags: tags),
            )
            .ignore();
      }
    }
    widget.onClose();
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      _finish(save: false);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool light = Theme.of(context).brightness == Brightness.light;
    return TapRegion(
      onTapOutside: (_) => _finish(save: true),
      child: Focus(
        onKeyEvent: _onKey,
        skipTraversal: true,
        canRequestFocus: false,
        child: Semantics(
          scopesRoute: true,
          namesRoute: true,
          explicitChildNodes: true,
          label: l10n.favoriteItemsEditTags,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: light
                  ? colors.backgroundPrimary
                  : colors.backgroundTertiary,
              borderRadius: const BorderRadius.all(_kRadius),
              border: Border.all(color: colors.backgroundModifierAccent),
              boxShadow: light ? _kLightShadow : _kDarkShadow,
            ),
            child: Padding(
              padding: EdgeInsets.all(layout.s3),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: layout.s2,
                children: <Widget>[
                  FluxerInput(
                    controller: _controller,
                    focusNode: _focus,
                    label: l10n.favoriteItemsTags,
                    hint: l10n.favoriteItemsTagsPlaceholder,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _finish(save: true),
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: FluxerButton.secondary(
                      label: l10n.favoriteItemsDone,
                      size: FluxerButtonSize.compact,
                      fitContent: true,
                      onPressed: () => _finish(save: true),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
