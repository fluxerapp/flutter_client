import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/favorites/providers/links_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class FavoriteLinkFailureList extends ConsumerWidget {
  const FavoriteLinkFailureList({required this.failures, super.key});

  final List<FavoriteLinkFailure> failures;

  static String reasonLabel(
    FluxerLocalizations l10n,
    FavoriteLinkOutcome reason,
    String productName,
  ) => switch (reason) {
    FavoriteLinkOutcome.invalid => l10n.favoriteItemsLinkReasonInvalid,
    FavoriteLinkOutcome.unsupported => l10n.favoriteItemsLinkReasonUnsupported(
      productName,
    ),
    FavoriteLinkOutcome.blocked => l10n.favoriteItemsLinkReasonBlocked,
    FavoriteLinkOutcome.added ||
    FavoriteLinkOutcome.existing ||
    FavoriteLinkOutcome.cancelled ||
    FavoriteLinkOutcome.failed => l10n.favoriteItemsLinkReasonFailed,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final layout = context.layout;
    final TextStyle body = context.textStyles.bodyMedium;
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select(
        (InstanceRuntimeConfig config) => config.productName,
      ),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: layout.s2,
      children: <Widget>[
        Text(
          l10n.favoriteItemsLinksFailedIntro(failures.length),
          style: body.copyWith(color: colors.textPrimaryMuted),
        ),
        Semantics(
          container: true,
          label: l10n.favoriteItemsLinksFailedList,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: layout.s2,
            children: <Widget>[
              for (final FavoriteLinkFailure failure in failures)
                MergeSemantics(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        failure.url,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: body.copyWith(color: colors.textPrimary),
                      ),
                      Text(
                        reasonLabel(l10n, failure.reason, productName),
                        style: context.textStyles.bodySmall.copyWith(
                          color: colors.textDanger,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
