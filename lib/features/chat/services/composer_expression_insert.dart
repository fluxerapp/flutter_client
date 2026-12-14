import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/features/chat/domain/favorite_meme.dart';
import 'package:fluxer_app/features/chat/domain/gif_selection.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/channel_textarea.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_usage_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/pending_composer_sticker_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/sticker_picker_provider.dart';
import 'package:fluxer_app/features/chat/providers/upload/cloud_upload_controller.dart';
import 'package:fluxer_app/features/chat/services/composer_context.dart';
import 'package:fluxer_app/features/chat/utils/composer/composer_scroll.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/domain/selection.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart' as sdk;
import 'package:fluxer_markdown/fluxer_markdown.dart' show hasVisibleContent;

class ComposerExpressionInsert {
  ComposerExpressionInsert(this._ctx);

  final ComposerContext _ctx;

  BuildContext get context => _ctx.context;

  WidgetRef get ref => _ctx.ref;

  ChannelTextarea get widget => _ctx.widget;

  bool get mounted => _ctx.mounted;

  void setState(VoidCallback fn) => _ctx.setState(fn);

  void handleGifSelection(FluxerSelectedGif selection) {
    if (selection.autoSend) {
      clearSlashSession();
      _ctx.controller.clear();
      ref.read(chatViewModelProvider.notifier).updateMessageText('');
      unawaited(
        ref
            .read(chatViewModelProvider.notifier)
            .sendStandaloneMessage(selection.url),
      );
      return;
    }

    _insertGifUrl(selection.url);
    _ctx.focusNode.requestFocus();
  }

  void handleStickerSelection(StickerEntry sticker) {
    final ChatViewState chatState = ref.read(chatViewModelProvider);
    final String channelId = chatState.channelId;
    final bool hasDraft =
        _ctx.slashSession.isActive ||
        chatState.editingMessage != null ||
        hasVisibleContent(_ctx.send.sendableWireText());
    final bool hasAttachments = ref
        .read(cloudUploadControllerProvider(readAccountUserId(ref), channelId))
        .items
        .isNotEmpty;
    if (hasDraft || hasAttachments) {
      ref
          .read(pendingComposerStickerProvider.notifier)
          .stage(channelId, sticker);
    } else {
      ref.read(pendingComposerStickerProvider.notifier).clear(channelId);
      unawaited(
        ref.read(chatViewModelProvider.notifier).sendStickerMessage(sticker),
      );
    }
    ref.read(expressionPanelProvider.notifier).close();
    _ctx.focusNode.requestFocus();
  }

  void handleFavoriteMemeSelection(FavoriteMemeSelection selection) {
    unawaited(_processFavoriteMemeSelection(selection));
  }

  Future<void> _processFavoriteMemeSelection(
    FavoriteMemeSelection selection,
  ) async {
    final meme = selection.meme;
    if (selection.autoSend) {
      clearSlashSession();
      _ctx.controller.clear();
      ref.read(chatViewModelProvider.notifier).updateMessageText('');
    }
    if (!selection.autoSend) {
      _insertGifUrl(meme.shareUrl);
      _ctx.focusNode.requestFocus();
      return;
    }

    final perms = await _currentPermissions();
    if (_hasProviderShareUrl(meme)) {
      await ref
          .read(chatViewModelProvider.notifier)
          .sendStandaloneMessage(meme.shareUrl);
    } else if (perms.canShowAttachControls && perms.canShowEmbedControls) {
      await ref
          .read(chatViewModelProvider.notifier)
          .sendFavoriteMemeMessage(meme);
    } else {
      _insertGifUrl(meme.url);
    }

    ref.read(expressionPanelProvider.notifier).close();
    _ctx.focusNode.requestFocus();
  }

  void handleFavoriteItemSelection(FavoriteItemSelection selection) {
    unawaited(_processFavoriteItemSelection(selection));
  }

  Future<void> _processFavoriteItemSelection(
    FavoriteItemSelection selection,
  ) async {
    final FavoriteItem item = selection.item;
    if (selection.autoSend) {
      clearSlashSession();
      _ctx.controller.clear();
      ref.read(chatViewModelProvider.notifier).updateMessageText('');
    }
    final bool asAttachment =
        item.sendAs == sdk.FavoriteItemResponseSendAsSendAs.attachment &&
        !item.optimistic &&
        selection.autoSend &&
        (await _currentPermissions()).canShowAttachControls;
    if (!mounted) {
      return;
    }
    if (asAttachment) {
      await ref
          .read(chatViewModelProvider.notifier)
          .sendFavoriteItemMessage(item);
    } else {
      final String link = favoriteItemLink(item);
      if (!item.optimistic) {
        unawaited(
          ref
              .read(expressionUsageProvider(ExpressionUsageKind.meme).notifier)
              .record(<String>[item.id]),
        );
      }
      if (selection.autoSend) {
        await ref
            .read(chatViewModelProvider.notifier)
            .sendStandaloneMessage(link);
      } else {
        _insertGifUrl(link);
        _ctx.focusNode.requestFocus();
        return;
      }
    }
    if (!mounted) {
      return;
    }
    ref.read(expressionPanelProvider.notifier).close();
    _ctx.focusNode.requestFocus();
  }

  bool _hasProviderShareUrl(FavoriteMeme meme) =>
      (meme.klipySlug?.trim().isNotEmpty ?? false) ||
      (meme.tenorSlugId?.trim().isNotEmpty ?? false);

  Future<ChannelMessagePermissions> _currentPermissions() async {
    final channelId = ref.read(
      chatViewModelProvider.select((state) => state.channelId),
    );
    return readChannelMessagePermissionsForComposer(ref, channelId);
  }

  void _insertGifUrl(String url) {
    final text = _ctx.controller.text;
    final selection = _ctx.controller.selection;
    final start = selection.isValid
        ? clampOffset(selection.start, text.length)
        : text.length;
    final end = selection.isValid
        ? clampOffset(selection.end, text.length)
        : text.length;
    final selectionStart = start < end ? start : end;
    final selectionEnd = start < end ? end : start;
    final needsLeadingSpace =
        selectionStart > 0 &&
        !isWhitespace(text.substring(selectionStart - 1, selectionStart));
    final needsTrailingSpace =
        selectionEnd >= text.length ||
        !isWhitespace(text.substring(selectionEnd, selectionEnd + 1));
    final insertText =
        '${needsLeadingSpace ? ' ' : ''}$url'
        '${needsTrailingSpace ? ' ' : ''}';
    final newText = text.replaceRange(selectionStart, selectionEnd, insertText);
    _ctx.controller.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(
        offset: selectionStart + insertText.length,
      ),
    );
  }

  bool isWhitespace(String text) => text.trim().isEmpty;

  int clampOffset(int value, int max) {
    if (value < 0) {
      return 0;
    }
    if (value > max) {
      return max;
    }
    return value;
  }

  void insertEmoji(String name, String surrogates) {
    _ctx.controller.insertEmoji(name, surrogates);
    scheduleComposerScrollToEnd(
      _ctx.composerScrollController,
      isMounted: () => mounted,
    );
  }

  void clearSlashSession() {
    if (_ctx.slashSession.isActive) {
      _ctx.slashSession.clear();
    }
  }
}
