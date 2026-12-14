import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/bookmarks/domain/bookmark_item.dart';
import 'package:fluxer_app/features/bookmarks/domain/snapshot_message.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/card/footer.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/card/hover_actions.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/card/label_editor.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/card/missing.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/card/poll.dart';
import 'package:fluxer_app/features/bookmarks/utils/item_actions.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_item.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_row_layout.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';
import 'package:fluxer_dart/export.dart' as sdk;

enum BookmarkCardVariant { popout, page, mobile }

typedef BookmarkActionCallback =
    void Function(BookmarkItem item, BookmarkAction action);

class BookmarkCard extends ConsumerStatefulWidget {
  const BookmarkCard({
    required this.item,
    required this.variant,
    required this.editingLabel,
    required this.onAction,
    required this.onOpenMenu,
    required this.onLabelDone,
    super.key,
  });

  final BookmarkItem item;
  final BookmarkCardVariant variant;
  final bool editingLabel;
  final BookmarkActionCallback onAction;
  final Future<void> Function(
    BookmarkItem item, {
    Offset? position,
    Rect? anchorRect,
  })
  onOpenMenu;
  final void Function(BookmarkItem item, String? label) onLabelDone;

  static const double kContentInset =
      kMessagePreviewRowPadding + kMessageAvatarColumnWidth;

  @override
  ConsumerState<BookmarkCard> createState() => _BookmarkCardState();
}

class _BookmarkCardState extends ConsumerState<BookmarkCard> {
  static const double _kDesktopRadius = 8;
  static const double _kBorderWidth = 1;
  static const double _kMobileRadius = 14;
  static const double _kDesktopGap = 8;
  static const double _kMobileGap = 12;
  static const double _kCardPadding = 8;
  static const double _kFooterGap = 4;
  static const double _kActionsInset = 12;
  static const double _kHiddenFontSize = 14;
  static const double _kHiddenLineHeight = 20;
  static const double _kHiddenPaddingVertical = 4;
  static const double _kEndPadding = 12;
  static const double _kPopoutMediaWidth = 256;
  static const double _kPageMediaWidth = 320;

  bool _hovered = false;
  bool _menuOpen = false;
  bool _focusWithin = false;
  bool _secondaryDown = false;
  Message? _message;
  BookmarkItem? _messageSource;

  bool get _mobile => widget.variant == BookmarkCardVariant.mobile;

  Message? get _snapshot {
    if (!identical(_messageSource, widget.item)) {
      _messageSource = widget.item;
      _message = bookmarkSnapshotMessage(widget.item);
    }
    return _message;
  }

  double? get _labelMaxWidth => switch (widget.variant) {
    BookmarkCardVariant.popout => _kPopoutMediaWidth - _kEndPadding,
    BookmarkCardVariant.page => _kPageMediaWidth - _kEndPadding,
    BookmarkCardVariant.mobile => null,
  };

  void _run(BookmarkAction action) => widget.onAction(widget.item, action);

  void _handlePointerDown(PointerDownEvent event) {
    _secondaryDown =
        event.kind == PointerDeviceKind.mouse &&
        (event.buttons & kSecondaryMouseButton) != 0;
    if (_secondaryDown && fluxerContextMenuOnPointerDown) {
      _openMenu(position: event.position);
    }
  }

  void _openMenu({Offset? position, Rect? anchorRect}) {
    setState(() => _menuOpen = true);
    unawaited(
      widget
          .onOpenMenu(widget.item, position: position, anchorRect: anchorRect)
          .whenComplete(() {
            if (mounted) {
              setState(() => _menuOpen = false);
            }
          }),
    );
  }

  void _handlePointerUp(PointerUpEvent event) {
    final bool open = _secondaryDown && !fluxerContextMenuOnPointerDown;
    _secondaryDown = false;
    if (open) {
      _openMenu(position: event.position);
    }
  }

  Map<CustomSemanticsAction, VoidCallback> _semanticsActions(
    FluxerLocalizations l10n,
  ) => <CustomSemanticsAction, VoidCallback>{
    for (final BookmarkAction action in bookmarkActions(widget.item))
      CustomSemanticsAction(label: bookmarkActionLabel(l10n, action)): () =>
          _run(action),
  };

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Widget body = _body(context, l10n);
    return _mobile
        ? _mobileCard(context, l10n, body)
        : _desktopCard(context, l10n, body);
  }

  Widget _body(BuildContext context, FluxerLocalizations l10n) {
    final BookmarkItem item = widget.item;
    if (item.snapshot == sdk.SavedMessageItemResponseSnapshotSnapshot.none) {
      return BookmarkMissingContent(
        showRemove: !_mobile,
        onRemove: () => _run(BookmarkAction.remove),
      );
    }
    final colors = context.colors;
    final Message? message = _snapshot;
    final String? pollQuestion = item.message?.pollQuestion;
    final String? currentUserId = ref.watch(currentUserIdProvider);
    final bool hasFooter =
        widget.editingLabel || BookmarkFooter.hasContent(l10n, item);
    final double footerTop = message == null ? _kFooterGap : 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (message != null)
          MessageItem(
            message: message,
            currentUserId: currentUserId,
            inboxPreviewMode: true,
            hideMentionHighlight: true,
            previewRoleGuildId: item.source.guildId,
            hoverTint: false,
            pollSlot: pollQuestion == null || pollQuestion.isEmpty
                ? null
                : BookmarkPoll(question: pollQuestion),
          )
        else
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: BookmarkCard.kContentInset,
              end: _kEndPadding,
              top: _kCardPadding + _kHiddenPaddingVertical,
              bottom: _kHiddenPaddingVertical,
            ),
            child: Text(
              l10n.bookmarksFromAdultChannel,
              style: context.textStyles.bodyMedium.copyWith(
                fontSize: _kHiddenFontSize,
                height: _kHiddenLineHeight / _kHiddenFontSize,
                color: colors.textPrimaryMuted,
              ),
            ),
          ),
        if (widget.editingLabel)
          BookmarkLabelEditor(
            initialValue: item.name ?? '',
            inset: BookmarkCard.kContentInset,
            top: footerTop,
            maxWidth: _labelMaxWidth,
            onSave: (String value) => widget.onLabelDone(item, value),
            onCancel: () => widget.onLabelDone(item, null),
          )
        else if (hasFooter)
          BookmarkFooter(
            item: item,
            inset: BookmarkCard.kContentInset,
            top: footerTop,
          ),
        if (hasFooter || message == null) const SizedBox(height: _kCardPadding),
      ],
    );
  }

  Widget _desktopCard(
    BuildContext context,
    FluxerLocalizations l10n,
    Widget body,
  ) {
    final colors = context.colors;
    final BookmarkItem item = widget.item;
    final bool missing =
        item.snapshot == sdk.SavedMessageItemResponseSnapshotSnapshot.none;
    final bool showActions =
        !widget.editingLabel &&
        !missing &&
        (_hovered || _focusWithin || _menuOpen);
    return Padding(
      padding: const EdgeInsets.only(bottom: _kDesktopGap),
      child: Semantics(
        container: true,
        customSemanticsActions: missing ? null : _semanticsActions(l10n),
        child: MouseRegion(
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: Focus(
            canRequestFocus: false,
            skipTraversal: true,
            onFocusChange: (bool value) => setState(() => _focusWithin = value),
            child: Listener(
              behavior: HitTestBehavior.translucent,
              onPointerDown: missing ? null : _handlePointerDown,
              onPointerUp: missing ? null : _handlePointerUp,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(_kDesktopRadius),
                  border: Border.all(color: colors.backgroundHeaderSecondary),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(_kBorderWidth),
                  child: Stack(
                    children: <Widget>[
                      body,
                      if (!missing && !widget.editingLabel)
                        PositionedDirectional(
                          top: _kActionsInset,
                          end: _kActionsInset,
                          child: Opacity(
                            opacity: showActions ? 1 : 0,
                            child: BookmarkHoverActions(
                              onJump: item.available
                                  ? () => _run(BookmarkAction.jump)
                                  : null,
                              onRemove: () => _run(BookmarkAction.remove),
                              onMore: (Rect anchor) =>
                                  _openMenu(anchorRect: anchor),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _mobileCard(
    BuildContext context,
    FluxerLocalizations l10n,
    Widget body,
  ) {
    final BookmarkItem item = widget.item;
    final BorderRadius radius = BorderRadius.circular(_kMobileRadius);
    void openMenu() {
      FluxerHaptics.medium();
      unawaited(widget.onOpenMenu(item));
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: _kMobileGap),
      child: Semantics(
        container: true,
        customSemanticsActions: _semanticsActions(l10n),
        child: Material(
          color: FluxerBottomSheet.cardColorOf(context),
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            borderRadius: radius,
            onTap: widget.editingLabel
                ? null
                : item.available
                ? () => _run(BookmarkAction.jump)
                : openMenu,
            onLongPress: widget.editingLabel ? null : openMenu,
            child: body,
          ),
        ),
      ),
    );
  }
}
