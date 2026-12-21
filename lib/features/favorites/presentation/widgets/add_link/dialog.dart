import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/add_link/failures.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/links_provider.dart';
import 'package:fluxer_app/features/favorites/utils/links.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

Future<void> showAddFavoriteLinks(
  BuildContext context, {
  List<String> links = const <String>[],
  List<FavoriteLinkFailure> failures = const <FavoriteLinkFailure>[],
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final ProviderContainer container = ProviderScope.containerOf(
    context,
    listen: false,
  );
  final _AddLinksForm form = _AddLinksForm(
    container,
    l10n,
    text: links.join('\n'),
    failures: failures,
  );
  final Future<void> shown;
  if (usesDesktopPointerUi(context) || !isMobileLayout(context)) {
    shown = FluxerModal.show<void>(
      context,
      title: l10n.favoriteItemsAddFromLinks,
      centered: true,
      useRootNavigator: true,
      builder: (BuildContext _, VoidCallback close) =>
          _AddLinksBody(form: form),
      actionsBuilder: (void Function([void]) pop) => <Widget>[
        _AddButton(form: form, onSubmit: pop),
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
      title: l10n.favoriteItemsAddFromLinks,
      useRootNavigator: true,
      builder: (BuildContext _, VoidCallback close) => FluxerBottomSheetContent(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: context.layout.s4,
          children: <Widget>[
            _AddLinksBody(form: form),
            _AddButton(form: form, onSubmit: close, expand: true),
          ],
        ),
      ),
    );
  }
  return shown.whenComplete(form.dispose);
}

void addFavoriteLinks(
  ProviderContainer container,
  FluxerLocalizations l10n,
  List<String> links,
) {
  if (links.isEmpty) {
    return;
  }
  if (links.length == 1) {
    unawaited(
      container
          .read(favoriteItemsProvider.notifier)
          .favorite(l10n, favoriteLinkTarget(links.single)),
    );
    return;
  }
  container
      .read(favoriteLinksProvider.notifier)
      .add(
        l10n,
        links,
        onFailed: (List<FavoriteLinkFailure> failures) {
          final BuildContext? context = rootNavigatorKey.currentContext;
          if (context == null || !context.mounted) {
            return;
          }
          unawaited(
            showAddFavoriteLinks(
              context,
              links: <String>[
                for (final FavoriteLinkFailure failure in failures) failure.url,
              ],
              failures: failures,
            ),
          );
        },
      );
}

class _AddLinksForm {
  _AddLinksForm(
    this._container,
    this._l10n, {
    required String text,
    required this.failures,
  }) : controller = TextEditingController(text: text);

  final ProviderContainer _container;
  final FluxerLocalizations _l10n;
  final TextEditingController controller;
  final List<FavoriteLinkFailure> failures;
  final ValueNotifier<String?> error = ValueNotifier<String?>(null);

  List<String> get links => parseFavoriteLinks(controller.text);

  bool get tooMany => links.length > kMaxFavoriteLinksPerAdd;

  void submit(VoidCallback close) {
    final List<String> parsed = links;
    if (parsed.isEmpty) {
      error.value = _l10n.favoriteItemsLinkInvalid;
      return;
    }
    if (parsed.length > kMaxFavoriteLinksPerAdd) {
      return;
    }
    close();
    addFavoriteLinks(_container, _l10n, parsed);
  }

  void dispose() {
    controller.dispose();
    error.dispose();
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({
    required this.form,
    required this.onSubmit,
    this.expand = false,
  });

  final _AddLinksForm form;
  final VoidCallback onSubmit;
  final bool expand;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: form.controller,
    builder: (BuildContext context, Widget? _) => FluxerButton.primary(
      label: FluxerLocalizations.of(context).favoriteItemsLinkAdd,
      fitContent: !expand,
      onPressed: form.tooMany ? null : () => form.submit(onSubmit),
    ),
  );
}

class _AddLinksBody extends StatelessWidget {
  const _AddLinksBody({required this.form});

  final _AddLinksForm form;

  static const int _kMinLines = 4;
  static const int _kMaxLines = 10;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return ListenableBuilder(
      listenable: Listenable.merge(<Listenable>[form.controller, form.error]),
      builder: (BuildContext context, Widget? _) {
        final List<String> links = form.links;
        final Set<String> present = links.toSet();
        final List<FavoriteLinkFailure> pending = <FavoriteLinkFailure>[
          for (final FavoriteLinkFailure failure in form.failures)
            if (present.contains(failure.url)) failure,
        ];
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: context.layout.s3,
          children: <Widget>[
            FluxerInput.multiline(
              controller: form.controller,
              label: l10n.favoriteItemsLinksLabel,
              hint: l10n.favoriteItemsLinksPlaceholder,
              autofocus: true,
              keyboardType: TextInputType.url,
              autocorrect: false,
              enableSuggestions: false,
              minLines: _kMinLines,
              maxLines: _kMaxLines,
              errorText: links.length > kMaxFavoriteLinksPerAdd
                  ? l10n.favoriteItemsTooManyLinks(kMaxFavoriteLinksPerAdd)
                  : form.error.value,
              helperText: form.controller.text.trim().isEmpty
                  ? null
                  : l10n.favoriteItemsLinkCount(links.length),
              onChanged: (_) => form.error.value = null,
            ),
            if (pending.isNotEmpty) FavoriteLinkFailureList(failures: pending),
          ],
        );
      },
    );
  }
}
