import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/media_cache_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart'
    show isMobileLayout;
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/file_size.dart';

class MediaCacheClearRow extends ConsumerStatefulWidget {
  const MediaCacheClearRow({super.key});

  @override
  ConsumerState<MediaCacheClearRow> createState() => _MediaCacheClearRowState();
}

class _MediaCacheClearRowState extends ConsumerState<MediaCacheClearRow> {
  bool _clearing = false;

  Future<void> _clear() async {
    if (_clearing) {
      return;
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool? confirmed = await showFluxerSettingsConfirmSheet(
      context,
      title: l10n.advancedSettingMediaCacheClearConfirmTitle,
      description: l10n.advancedSettingMediaCacheClearConfirmDescription,
      confirmLabel: l10n.advancedSettingMediaCacheClearAction,
      isDanger: true,
    );
    if (confirmed != true || !mounted) {
      return;
    }
    final Toast toast = ref.read(toastProvider.notifier);
    setState(() => _clearing = true);
    final bool cleared = await ref
        .read(mediaCacheUsageProvider.notifier)
        .clear();
    toast.show(
      cleared
          ? FluxerToast(
              message: l10n.advancedSettingMediaCacheClearedToast,
              variant: FluxerToastVariant.success,
            )
          : FluxerToast(
              message: l10n.advancedSettingMediaCacheClearFailedToast,
              variant: FluxerToastVariant.danger,
            ),
    );
    if (mounted) {
      setState(() => _clearing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final int? bytes = ref.watch(mediaCacheUsageProvider).value;
    return FluxerSettingsConfigureRow(
      title: l10n.advancedSettingMediaCacheClearLabel,
      description: <String>[
        l10n.advancedSettingMediaCacheClearDescription,
        if (bytes != null)
          l10n.advancedSettingMediaCacheUsage(fileSizeLabel(l10n, bytes)),
      ].join('\n'),
      onConfigure: () => unawaited(_clear()),
      trailing: isMobileLayout(context)
          ? (_clearing
                ? const FluxerLoadingSpinner(
                    size: FluxerLoadingSpinnerSize.small,
                  )
                : null)
          : FluxerButton.secondary(
              size: FluxerButtonSize.compact,
              fitContent: true,
              isLoading: _clearing,
              onPressed: () => unawaited(_clear()),
              label: l10n.advancedSettingMediaCacheClearAction,
              icon: PhosphorIconsBold.trash,
            ),
      configureLabel: l10n.advancedSettingMediaCacheClearAction,
    );
  }
}
