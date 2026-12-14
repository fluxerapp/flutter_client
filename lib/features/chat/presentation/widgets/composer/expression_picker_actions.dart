import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/action_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/wide_composer_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/services/composer_context.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/input/domain/keybind_action.dart';
import 'package:fluxer_app/features/ui/emoji_picker/expression_picker_geometry.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class ComposerExpressionPickerActions extends ConsumerWidget {
  const ComposerExpressionPickerActions({
    super.key,
    required this.composer,
    required this.channelId,
    required this.perms,
    required this.composerButtonTabs,
    required this.popoutTabs,
  });

  static const List<(ExpressionPickerTab, IconData, KeybindAction)>
  _kPickerButtons = <(ExpressionPickerTab, IconData, KeybindAction)>[
    (
      ExpressionPickerTab.gifs,
      PhosphorIconsFill.gif,
      KeybindAction.chatToggleGif,
    ),
    (
      ExpressionPickerTab.memes,
      PhosphorIconsFill.imageSquare,
      KeybindAction.chatToggleSavedMedia,
    ),
    (
      ExpressionPickerTab.stickers,
      PhosphorIconsFill.sticker,
      KeybindAction.chatToggleSticker,
    ),
    (
      ExpressionPickerTab.emojis,
      PhosphorIconsFill.smiley,
      KeybindAction.chatToggleEmoji,
    ),
  ];

  static const List<ExpressionPickerTab> _kTouchGapOrder =
      <ExpressionPickerTab>[
        ExpressionPickerTab.gifs,
        ExpressionPickerTab.memes,
        ExpressionPickerTab.stickers,
        ExpressionPickerTab.emojis,
      ];

  final ComposerContext composer;
  final String channelId;
  final ChannelMessagePermissions perms;
  final List<ExpressionPickerTab> composerButtonTabs;
  final List<ExpressionPickerTab> popoutTabs;

  bool _touchGapBefore(ExpressionPickerTab tab, {required bool touch}) {
    if (!touch) {
      return false;
    }
    final int index = _kTouchGapOrder.indexOf(tab);
    for (int i = 0; i < index; i++) {
      if (composerButtonTabs.contains(_kTouchGapOrder[i])) {
        return true;
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool touchActions = isTouchPrimaryInput(ref);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool favorites = ref.watch(favoritesEnabledProvider);
    composer.lastComposerEnabled = perms.isComposerEnabled;
    return FluxerEmojiPickerPopout(
      key: composer.expressionPickerKey,
      visibleTabs: popoutTabs,
      channelId: channelId,
      crossAxisOffset: kExpressionPickerComposerCrossOffset,
      onEmojiSelected: (emoji) =>
          composer.insert.insertEmoji(emoji.name, emoji.surrogates),
      onGifSelected: composer.insert.handleGifSelection,
      onStickerSelected: composer.insert.handleStickerSelection,
      onFavoriteMemeSelected: (selection) {
        composer.insert.handleFavoriteMemeSelection(selection);
        if (selection.autoSend) {
          composer.expressionPickerKey.currentState?.close();
        }
      },
      onFavoriteItemSelected: composer.insert.handleFavoriteItemSelection,
      onTabChanged: (_) => composer.syncOpenPickerTab(),
      onOpenChanged: (_) => composer.syncOpenPickerTab(),
      returnFocusNode: composer.focusNode,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: touchActions ? 0 : WideComposerLayout.mouseActionGap,
        children: [
          for (final (
                ExpressionPickerTab tab,
                IconData icon,
                KeybindAction keybindAction,
              )
              in _kPickerButtons)
            if (composerButtonTabs.contains(tab))
              ComposerActionButton(
                icon: favorites && tab == ExpressionPickerTab.memes
                    ? PhosphorIconsFill.star
                    : icon,
                tooltip: expressionTabLabel(tab, l10n, favorites: favorites),
                keybindAction: keybindAction,
                active: !touchActions && composer.openPickerTab == tab,
                expanded: touchActions ? null : composer.openPickerTab == tab,
                leadingTouchGap: _touchGapBefore(tab, touch: touchActions),
                onPressed: perms.isComposerEnabled
                    ? () => composer.toggleExpressionPickerTab(tab)
                    : null,
              ),
        ],
      ),
    );
  }
}
