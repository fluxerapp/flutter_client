import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/favorite_meme.dart';
import 'package:fluxer_app/features/chat/domain/gif_selection.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/autocomplete_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/large_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/mobile_layout.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/chat/services/composer_context.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/selection.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/material_ui.dart';

class ChannelTextareaInput extends ConsumerWidget {
  const ChannelTextareaInput({
    super.key,
    required this.composer,
    required this.perms,
    required this.channelId,
    required this.isPanelOpen,
    required this.mobileHeader,
    this.mobileMaxHeight = double.infinity,
  });

  final ComposerContext composer;
  final ChannelMessagePermissions perms;
  final String channelId;
  final bool isPanelOpen;
  final Widget? mobileHeader;
  final double mobileMaxHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ComposerContext c = composer;
    final Widget composerField = ComposerAutocompleteField(
      key: c.composerFieldKey,
      controller: c.controller,
      focusNode: c.focusNode,
      channelId: channelId,
      enabled: perms.isComposerEnabled,
      renderMode: c.widget.autocompletePanelHost != null
          ? AutocompleteRenderMode.inStack
          : AutocompleteRenderMode.overlay,
      panelHost: c.widget.autocompletePanelHost,
      panelScrollController: c.widget.autocompletePanelScrollController,
      slashSession: c.slashSession,
      onSelectGif: (GifPickerGif gif) {
        c.insert.handleGifSelection(
          FluxerSelectedGif(url: gif.url, autoSend: true),
        );
      },
      onSelectSticker: c.insert.handleStickerSelection,
      onSelectMeme: (FavoriteMeme meme) {
        c.insert.handleFavoriteMemeSelection(
          FavoriteMemeSelection(meme: meme, autoSend: true),
        );
      },
      onSelectFavoriteItem: (FavoriteItem item) {
        c.insert.handleFavoriteItemSelection(
          FavoriteItemSelection(item: item, autoSend: true),
        );
      },
      child: isMobileLayout(context)
          ? ComposerMobileLayout(
              composer: c,
              perms: perms,
              header: mobileHeader,
              maxHeight: mobileMaxHeight,
            )
          : ComposerLargeLayout(composer: c, perms: perms),
    );
    final bool panelClosing = ref.watch(composerPanelClosingProvider);
    if (!isMobileLayout(context) || !isPanelOpen || panelClosing) {
      return composerField;
    }
    return ExcludeFocus(child: composerField);
  }
}
