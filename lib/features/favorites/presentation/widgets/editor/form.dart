import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/collection.dart';
import 'package:fluxer_app/features/favorites/domain/editor_focus.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/upload/pick.dart';
import 'package:fluxer_app/features/favorites/providers/copies_provider.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/source_access_provider.dart';
import 'package:fluxer_app/features/favorites/utils/autofill.dart';
import 'package:fluxer_app/features/favorites/utils/labels.dart';
import 'package:fluxer_app/features/favorites/utils/navigation.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/constants.dart' show LimitKeys;

class FavoriteItemEditor extends ConsumerStatefulWidget {
  const FavoriteItemEditor({
    required this.item,
    this.focus,
    this.compact = false,
    this.onJump,
    this.onRemoved,
    super.key,
  });

  final FavoriteItem item;
  final FavoriteEditorFocus? focus;
  final bool compact;
  final VoidCallback? onJump;
  final VoidCallback? onRemoved;

  @override
  ConsumerState<FavoriteItemEditor> createState() => _FavoriteItemEditorState();
}

class _FavoriteItemEditorState extends ConsumerState<FavoriteItemEditor> {
  static const Duration _kSaveDelay = Duration(milliseconds: 600);
  static const double _kWideBreakpoint = 420;

  late final TextEditingController _name = TextEditingController(
    text: widget.item.name,
  );
  late final TextEditingController _tags = TextEditingController(
    text: widget.item.tags.join(', '),
  );
  late final TextEditingController _alt = TextEditingController(
    text: widget.item.altText ?? '',
  );
  final FocusNode _nameFocus = FocusNode(debugLabel: 'favorite-editor-name');
  final FocusNode _tagsFocus = FocusNode(debugLabel: 'favorite-editor-tags');
  Timer? _timer;
  late ProviderContainer _container;
  late FluxerLocalizations _l10n;
  late int _tagLimit;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _applyFocus());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _l10n = FluxerLocalizations.of(context);
    _container = ProviderScope.containerOf(context, listen: false);
  }

  FavoriteItemsNotifier get _notifier =>
      _container.read(favoriteItemsProvider.notifier);

  void _applyFocus() {
    if (!mounted) {
      return;
    }
    switch (widget.focus) {
      case FavoriteEditorFocus.name:
        _nameFocus.requestFocus();
        _name.selection = TextSelection(
          baseOffset: 0,
          extentOffset: _name.text.length,
        );
      case FavoriteEditorFocus.tags:
        _tagsFocus.requestFocus();
      case null:
        break;
    }
  }

  @override
  void dispose() {
    if (_timer != null) {
      _timer!.cancel();
      _timer = null;
      _commit();
    }
    _name.dispose();
    _tags.dispose();
    _alt.dispose();
    _nameFocus.dispose();
    _tagsFocus.dispose();
    super.dispose();
  }

  void _schedule() {
    _timer?.cancel();
    _timer = Timer(_kSaveDelay, () {
      _timer = null;
      _commit();
    });
  }

  void _commit() {
    final FavoriteItem? current = _container
        .read(favoriteItemsProvider)
        .get(widget.item.id);
    if (current == null) {
      return;
    }
    final String name = _name.text.trim();
    final List<String> tags = parseFavoriteTags(_tags.text, _tagLimit);
    final String alt = _alt.text.trim();
    final bool nameChanged = name.isNotEmpty && name != current.name;
    final bool tagsChanged = !sameFavoriteTags(tags, current.tags);
    final String? nextAlt = alt.isEmpty ? null : alt;
    final bool altChanged = nextAlt != current.altText;
    if (!nameChanged && !tagsChanged && !altChanged) {
      return;
    }
    unawaited(
      _notifier.edit(
        _l10n,
        current,
        FavoriteEdit(
          name: nameChanged ? name : null,
          tags: tagsChanged ? tags : null,
          altText: altChanged ? () => nextAlt : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final colors = context.colors;
    _tagLimit = ref.watch(instanceLimitProvider(LimitKeys.maxFavoriteTags));
    final FavoriteItem item =
        ref.watch(
          favoriteItemsProvider.select(
            (FavoritesCollection collection) => collection.get(widget.item.id),
          ),
        ) ??
        widget.item;
    final Widget name = FluxerInput(
      controller: _name,
      focusNode: _nameFocus,
      label: l10n.favoriteItemsName,
      maxLength: kFavoriteNameMaxLength,
      textInputAction: TextInputAction.next,
      onChanged: (_) => _schedule(),
    );
    final Widget tags = FluxerInput(
      controller: _tags,
      focusNode: _tagsFocus,
      label: l10n.favoriteItemsTags,
      hint: l10n.favoriteItemsTagsPlaceholder,
      textInputAction: TextInputAction.next,
      onChanged: (_) => _schedule(),
    );
    final Widget alt = FluxerInput(
      controller: _alt,
      label: l10n.favoriteItemsAltText,
      hint: l10n.favoriteItemsAltTextPlaceholder,
      maxLength: kFavoriteAltTextMaxLength,
      textInputAction: TextInputAction.done,
      onChanged: (_) => _schedule(),
    );
    final TextStyle metaStyle = context.textStyles.timestamp.copyWith(
      color: colors.textPrimaryMuted,
      fontSize: 12,
      height: 16 / 12,
    );
    final Widget meta = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: 2,
      children: <Widget>[
        if (widget.compact)
          Text(favoriteMetaLine(l10n, item), style: metaStyle),
        Text(
          l10n.favoriteItemsAddedOn(favoriteAddedDate(l10n, item)),
          style: metaStyle,
        ),
      ],
    );
    final ({String channelId, String messageId})? origin =
        item.sourceMessageLink;
    final bool canJump =
        origin != null &&
        ref.watch(favoriteSourceOpenableProvider(origin.channelId));
    final VoidCallback? jump = !canJump
        ? null
        : () {
            widget.onJump?.call();
            unawaited(
              openFavoriteSourceMessage(
                ProviderScope.containerOf(context, listen: false),
                item,
              ),
            );
          };
    final bool canUploadAgain = ref.watch(
      favoritesCopiesProvider.select(
        (FavoritesCopiesState copies) => copies.canUploadAgain(item),
      ),
    );
    final VoidCallback? uploadAgain = !canUploadAgain
        ? null
        : () => unawaited(pickFavoriteRestore(context, item));
    void remove() {
      _timer?.cancel();
      _timer = null;
      widget.onRemoved?.call();
      unawaited(_notifier.unfavorite(l10n, item));
    }

    if (widget.compact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        spacing: layout.s3,
        children: <Widget>[
          name,
          tags,
          alt,
          meta,
          Padding(
            padding: EdgeInsets.only(top: layout.s1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              spacing: layout.s2,
              children: <Widget>[
                if (jump != null)
                  FluxerButton.secondary(
                    label: l10n.favoriteItemsJumpToMessage,
                    onPressed: jump,
                  ),
                if (uploadAgain != null)
                  FluxerButton.secondary(
                    label: l10n.favoriteItemsUploadAgain,
                    onPressed: uploadAgain,
                  ),
                FluxerButton.dangerPrimary(
                  label: l10n.favoriteItemsRemoveFromFavorites,
                  onPressed: remove,
                ),
              ],
            ),
          ),
        ],
      );
    }
    final Widget actions = Wrap(
      spacing: layout.s2,
      runSpacing: layout.s2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        if (jump != null)
          FluxerButton.secondary(
            label: l10n.favoriteItemsJumpToMessage,
            size: FluxerButtonSize.compact,
            fitContent: true,
            onPressed: jump,
          ),
        if (uploadAgain != null)
          FluxerButton.secondary(
            label: l10n.favoriteItemsUploadAgain,
            size: FluxerButtonSize.compact,
            fitContent: true,
            onPressed: uploadAgain,
          ),
        FluxerButton.dangerPrimary(
          label: l10n.favoriteItemsRemoveFromFavorites,
          size: FluxerButtonSize.compact,
          fitContent: true,
          onPressed: remove,
        ),
      ],
    );
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool twoColumns = constraints.maxWidth >= _kWideBreakpoint;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          spacing: layout.s3,
          children: <Widget>[
            if (twoColumns)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: layout.s3,
                children: <Widget>[
                  Expanded(child: name),
                  Expanded(child: tags),
                ],
              )
            else ...<Widget>[name, tags],
            alt,
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: layout.s3,
              runSpacing: layout.s3,
              children: <Widget>[meta, actions],
            ),
          ],
        );
      },
    );
  }
}
