import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_item.dart';
import 'package:fluxer_app/features/favorites/domain/favorite_target.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

String? parseFavoriteLink(String value) {
  final Uri? uri = Uri.tryParse(value.trim());
  if (uri == null || !uri.hasAuthority || uri.host.isEmpty) {
    return null;
  }
  return uri.scheme == 'http' || uri.scheme == 'https' ? uri.toString() : null;
}

FavoriteTarget favoriteLinkTarget(String url) => FavoriteTarget(
  source: const FavoriteUrlSource(),
  url: url,
  proxyUrl: url,
  width: 0,
  height: 0,
  contentType: '',
  name: filenameFromUrl(url) ?? '',
  nameGenerated: true,
  isGifv: false,
);

Future<void> showAddFavoriteLink(BuildContext context) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final ProviderContainer container = ProviderScope.containerOf(
    context,
    listen: false,
  );
  final _AddLinkForm form = _AddLinkForm(container, l10n);
  final Future<void> shown;
  if (usesDesktopPointerUi(context) || !isMobileLayout(context)) {
    shown = FluxerModal.show<void>(
      context,
      title: l10n.favoriteItemsAddFromLink,
      centered: true,
      useRootNavigator: true,
      builder: (BuildContext _, VoidCallback close) =>
          _AddLinkField(form: form, onSubmit: close),
      actionsBuilder: (void Function([void]) pop) => <Widget>[
        FluxerButton.primary(
          label: l10n.favoriteItemsLinkAdd,
          fitContent: true,
          onPressed: () => form.submit(pop),
        ),
        FluxerButton.secondary(
          label: l10n.cancel,
          fitContent: true,
          onPressed: pop,
        ),
      ],
    );
  } else {
    shown = FluxerBottomSheet.show<void>(
      context,
      title: l10n.favoriteItemsAddFromLink,
      useRootNavigator: true,
      builder: (BuildContext _, VoidCallback close) => FluxerBottomSheetContent(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: context.layout.s4,
          children: <Widget>[
            _AddLinkField(form: form, onSubmit: close),
            FluxerButton.primary(
              label: l10n.favoriteItemsLinkAdd,
              onPressed: () => form.submit(close),
            ),
          ],
        ),
      ),
    );
  }
  return shown.whenComplete(form.dispose);
}

class _AddLinkForm {
  _AddLinkForm(this._container, this._l10n);

  final ProviderContainer _container;
  final FluxerLocalizations _l10n;
  final TextEditingController controller = TextEditingController();
  final ValueNotifier<String?> error = ValueNotifier<String?>(null);

  void submit(VoidCallback close) {
    final String? url = parseFavoriteLink(controller.text);
    if (url == null) {
      error.value = _l10n.favoriteItemsLinkInvalid;
      return;
    }
    close();
    unawaited(
      _container
          .read(favoriteItemsProvider.notifier)
          .favorite(_l10n, favoriteLinkTarget(url)),
    );
  }

  void dispose() {
    controller.dispose();
    error.dispose();
  }
}

class _AddLinkField extends StatelessWidget {
  const _AddLinkField({required this.form, required this.onSubmit});

  final _AddLinkForm form;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<String?>(
    valueListenable: form.error,
    builder: (BuildContext context, String? error, Widget? _) => FluxerInput(
      controller: form.controller,
      label: FluxerLocalizations.of(context).favoriteItemsLinkLabel,
      autofocus: true,
      keyboardType: TextInputType.url,
      autocorrect: false,
      textInputAction: TextInputAction.done,
      errorText: error,
      onChanged: (_) => form.error.value = null,
      onSubmitted: (_) => form.submit(onSubmit),
    ),
  );
}
