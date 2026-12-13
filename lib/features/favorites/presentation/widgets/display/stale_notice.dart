import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/favorites/domain/collection.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/warning_alert/fluxer_warning_alert.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FavoritesStaleNotice extends ConsumerWidget {
  const FavoritesStaleNotice({this.padding = EdgeInsets.zero, super.key});

  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool failed = ref.watch(
      favoriteItemsProvider.select((FavoritesCollection c) => c.loadFailed),
    );
    if (!failed) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Padding(
      padding: padding,
      child: FluxerWarningAlert(
        message: l10n.favoriteItemsLoadStale,
        actions: <Widget>[
          FluxerButton.secondary(
            label: l10n.favoriteItemsTryAgain,
            size: FluxerButtonSize.compact,
            fitContent: true,
            onPressedAsync: () =>
                ref.read(favoriteItemsProvider.notifier).retryLoad(),
          ),
        ],
      ),
    );
  }
}
