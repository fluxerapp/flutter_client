import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/favorites/domain/collection.dart';
import 'package:fluxer_app/features/favorites/domain/help_anchor.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/settings/progress_bar.dart';
import 'package:fluxer_app/features/favorites/providers/items_provider.dart';
import 'package:fluxer_app/features/favorites/providers/transfer_provider.dart';
import 'package:fluxer_app/features/favorites/services/transfer.dart';
import 'package:fluxer_app/features/favorites/utils/navigation.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_section.dart';
import 'package:fluxer_app/features/ui/text_link/fluxer_text_link.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class FavoritesTransferSection extends ConsumerWidget {
  const FavoritesTransferSection({super.key});

  static const double _kBodyGap = 16;
  static const double _kRowGap = 12;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final FavoritesTransferState transfer = ref.watch(
      favoritesTransferProvider,
    );
    ref.listen<FavoritesTransferState>(favoritesTransferProvider, (
      FavoritesTransferState? previous,
      FavoritesTransferState next,
    ) {
      final FavoritesTransferKind? kind = next.kind;
      if (kind != null && previous?.kind != kind) {
        announceForScreenReader(
          context,
          favoritesTransferRunningText(l10n, kind),
        );
      }
    });
    final int total = ref.watch(
      favoriteItemsProvider.select(
        (FavoritesCollection collection) => collection.total,
      ),
    );
    final bool showHelp = !ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.selfHosted),
    );
    final VoidCallback? onExport = transfer.busy || total == 0
        ? null
        : () => unawaited(exportFavorites(context, progressToast: false));
    final VoidCallback? onImport = transfer.busy
        ? null
        : () =>
              unawaited(pickAndImportFavorites(context, progressToast: false));
    if (isMobileLayout(context)) {
      return FluxerSettingsSection(
        sectionId: 'favorites-transfer',
        title: l10n.favoriteItemsTransferTitle,
        description: l10n.favoriteItemsTransferText,
        children: <Widget>[
          _MobileBody(
            transfer: transfer,
            onExport: onExport,
            onImport: onImport,
            showHelp: showHelp,
          ),
        ],
      );
    }
    final bool desktop = usesDesktopPointerUi(context);
    final FluxerButtonSize size = desktop
        ? FluxerButtonSize.small
        : FluxerButtonSize.regular;
    final Widget exportButton = FluxerButton.secondary(
      label: l10n.favoriteItemsExport,
      size: size,
      fitContent: desktop,
      onPressed: onExport,
    );
    final Widget importButton = FluxerButton.secondary(
      label: l10n.favoriteItemsImport,
      size: size,
      fitContent: desktop,
      onPressed: onImport,
    );
    final TextStyle noteStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textSecondary,
      fontSize: 13,
      height: 20 / 13,
    );
    return FluxerSettingsSection(
      sectionId: 'favorites-transfer',
      title: l10n.favoriteItemsTransferTitle,
      description: l10n.favoriteItemsTransferText,
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: desktop ? _kBodyGap : layout.s3,
          children: <Widget>[
            if (desktop)
              Wrap(
                spacing: layout.s2,
                runSpacing: layout.s2,
                children: <Widget>[exportButton, importButton],
              )
            else
              Row(
                spacing: layout.s2,
                children: <Widget>[
                  Expanded(child: exportButton),
                  Expanded(child: importButton),
                ],
              ),
            if (showHelp)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: FluxerTextLink(
                  text: l10n.favoriteItemsLearnMore,
                  url: favoritesHelpUrl(FavoritesHelpAnchor.export),
                  style: noteStyle.copyWith(fontWeight: FontWeight.w500),
                ),
              ),
            if (transfer.busy)
              _ProgressRow(transfer: transfer, size: size, rowGap: _kRowGap),
          ],
        ),
      ],
    );
  }
}

class _ProgressRow extends ConsumerWidget {
  const _ProgressRow({
    required this.transfer,
    required this.size,
    required this.rowGap,
  });

  final FavoritesTransferState transfer;
  final FluxerButtonSize size;
  final double rowGap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String text = favoritesTransferProgressText(l10n, transfer);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.layout.s2,
      children: <Widget>[
        Row(
          spacing: rowGap,
          children: <Widget>[
            Expanded(
              child: ExcludeSemantics(
                child: Text(
                  text,
                  style: context.textStyles.bodySmall.copyWith(
                    color: context.colors.textSecondary,
                    fontSize: 13,
                    height: 20 / 13,
                  ),
                ),
              ),
            ),
            FluxerButton.secondary(
              label: l10n.cancel,
              size: size,
              fitContent: true,
              onPressed: ref.read(favoritesTransferProvider.notifier).cancel,
            ),
          ],
        ),
        FavoritesProgressBar(
          label: text,
          done: transfer.done,
          total: transfer.total,
        ),
      ],
    );
  }
}

class _MobileBody extends ConsumerWidget {
  const _MobileBody({
    required this.transfer,
    required this.onExport,
    required this.onImport,
    required this.showHelp,
  });

  static const double _kNoteFontSize = 13;
  static const double _kNoteLineHeight = 18;
  static const double _kProgressPadding = 12;

  final FavoritesTransferState transfer;
  final VoidCallback? onExport;
  final VoidCallback? onImport;
  final bool showHelp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final layout = context.layout;
    final FavoritesTransferKind? running = transfer.kind;
    final String? progress = running == null
        ? null
        : favoritesTransferProgressText(l10n, transfer);
    final TextStyle noteStyle = context.textStyles.bodySmall.copyWith(
      color: context.colors.textSecondary,
      fontSize: _kNoteFontSize,
      height: _kNoteLineHeight / _kNoteFontSize,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: layout.s3,
      children: <Widget>[
        FluxerMenuGroup(
          children: <Widget>[
            FluxerBottomSheetMenuItem(
              icon: PhosphorIconsFill.trayArrowUp,
              label: l10n.favoriteItemsExport,
              enabled: onExport != null,
              onTap: onExport ?? () {},
            ),
            FluxerBottomSheetMenuItem(
              icon: PhosphorIconsFill.trayArrowDown,
              label: l10n.favoriteItemsImport,
              enabled: onImport != null,
              onTap: onImport ?? () {},
            ),
            if (progress != null) ...<Widget>[
              SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: layout.groupRowInset,
                    vertical: _kProgressPadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: layout.s2,
                    children: <Widget>[
                      ExcludeSemantics(
                        child: Text(
                          progress,
                          style: context.textStyles.bodySmall.copyWith(
                            color: context.colors.textPrimary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      FavoritesProgressBar(
                        label: progress,
                        done: transfer.done,
                        total: transfer.total,
                      ),
                    ],
                  ),
                ),
              ),
              FluxerBottomSheetMenuItem(
                icon: PhosphorIconsBold.x,
                label: l10n.cancel,
                isDanger: true,
                onTap: ref.read(favoritesTransferProvider.notifier).cancel,
              ),
            ],
          ],
        ),
        if (showHelp)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: layout.groupRowInset),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: FluxerTextLink(
                text: l10n.favoriteItemsLearnMore,
                url: favoritesHelpUrl(FavoritesHelpAnchor.export),
                style: noteStyle.copyWith(fontWeight: FontWeight.w500),
              ),
            ),
          ),
      ],
    );
  }
}
