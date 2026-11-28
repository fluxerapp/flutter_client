import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/profile/presentation/sheets/user_profile_note_edit_sheet.dart';
import 'package:fluxer_app/features/profile/providers/user_note_view_model.dart';
import 'package:fluxer_app/features/ui/input/utf16_length_limiting_formatter.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class UserProfileNoteEditor extends ConsumerStatefulWidget {
  const UserProfileNoteEditor({
    required this.userId,
    required this.note,
    this.autoFocus = false,
    super.key,
  });

  final String userId;
  final String? note;
  final bool autoFocus;

  @override
  ConsumerState<UserProfileNoteEditor> createState() =>
      _UserProfileNoteEditorState();
}

class _UserProfileNoteEditorState extends ConsumerState<UserProfileNoteEditor> {
  static const double _kFontSize = 14;
  static const double _kLineHeight = 16;
  static const int _kMinLines = 1;
  static const int _kMaxLines = 6;

  late final TextEditingController _controller = TextEditingController(
    text: widget.note ?? '',
  );
  final FocusNode _focusNode = FocusNode();
  late String _synced = widget.note ?? '';
  bool _editing = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
    if (widget.autoFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _focusNode.requestFocus();
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant UserProfileNoteEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    final String next = widget.note ?? '';
    final bool userChanged = oldWidget.userId != widget.userId;
    if (!userChanged && next == _synced) {
      return;
    }
    _synced = next;
    if (userChanged || !_editing) {
      _controller.text = next;
    }
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_onFocusChanged)
      ..dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onFocusChanged() {
    final bool focused = _focusNode.hasFocus;
    if (focused) {
      _controller.selection = TextSelection.collapsed(
        offset: _controller.text.length,
      );
    } else if (_controller.text != _synced) {
      unawaited(_save(_controller.text));
    }
    setState(() => _editing = focused);
  }

  Future<void> _save(String value) async {
    _synced = value;
    try {
      await ref
          .read(userNoteViewModelProvider(userId: widget.userId).notifier)
          .save(value);
    } on Object {
      if (!mounted) {
        return;
      }
      ref
          .read(toastProvider.notifier)
          .show(
            FluxerToast(
              message: FluxerLocalizations.of(
                context,
              ).userProfileFailedSaveNote,
              variant: FluxerToastVariant.danger,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final layout = context.layout;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final TextStyle style = context.textStyles.bodySmall.copyWith(
      fontSize: _kFontSize,
      height: _kLineHeight / _kFontSize,
      color: colors.textPrimary,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          l10n.userProfileNoteTitle,
          style: style.copyWith(fontWeight: FontWeight.w600),
        ),
        SizedBox(height: layout.s1),
        DecoratedBox(
          decoration: BoxDecoration(
            color: _editing ? colors.backgroundSecondary : Colors.transparent,
            borderRadius: layout.radiusMd,
            border: Border.all(
              color: _editing
                  ? colors.backgroundHeaderSecondary
                  : Colors.transparent,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(layout.s1),
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              style: style,
              minLines: _kMinLines,
              maxLines: _kMaxLines,
              textCapitalization: TextCapitalization.sentences,
              inputFormatters: <TextInputFormatter>[
                Utf16LengthLimitingTextInputFormatter(kUserNoteMaxLength),
              ],
              onTapOutside: (_) => _focusNode.unfocus(),
              decoration: InputDecoration.collapsed(
                hintText: _editing ? null : l10n.userProfileNotePlaceholder,
                hintStyle: style.copyWith(color: colors.textTertiary),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
