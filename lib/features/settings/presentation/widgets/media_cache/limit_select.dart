import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/media/disk_image_cache_limits.dart';
import 'package:fluxer_app/features/settings/providers/preferences/media_cache_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/file_size.dart';

class MediaCacheLimitSelect extends ConsumerWidget {
  const MediaCacheLimitSelect({super.key});

  static const List<int> _kSizes = <int>[
    100 << 20,
    250 << 20,
    500 << 20,
    1 << 30,
    2 << 30,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerSettingsCompactSelectRow<int>(
      label: l10n.advancedSettingMediaCacheLimitLabel,
      description: l10n.advancedSettingMediaCacheLimitDescription,
      controlWidth: FluxerSettingsSelectWidth.small,
      value: ref.watch(
        mediaCacheLimitsProvider.select(
          (DiskImageCacheLimits limits) => limits.maxBytes,
        ),
      ),
      items: <FluxerSelectItem<int>>[
        FluxerSelectItem<int>(
          value: DiskImageCacheLimits.kAutomaticBytes,
          label: l10n.advancedSettingMediaCacheLimitAutomatic,
        ),
        for (final int size in _kSizes)
          FluxerSelectItem<int>(
            value: size,
            label: fileSizeLabel(l10n, size, alwaysShowFraction: false),
          ),
      ],
      onChanged: ref.read(mediaCacheLimitsProvider.notifier).setMaxBytes,
    );
  }
}
