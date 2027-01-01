import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/media/disk_image_cache_limits.dart';
import 'package:fluxer_app/features/settings/providers/preferences/media_cache_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class MediaCacheKeepSelect extends ConsumerWidget {
  const MediaCacheKeepSelect({super.key});

  static const List<int> _kDays = <int>[
    1,
    7,
    DiskImageCacheLimits.kDefaultIdleDays,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerSettingsCompactSelectRow<int>(
      label: l10n.advancedSettingMediaCacheKeepLabel,
      description: l10n.advancedSettingMediaCacheKeepDescription,
      controlWidth: FluxerSettingsSelectWidth.small,
      value: ref.watch(
        mediaCacheLimitsProvider.select(
          (DiskImageCacheLimits limits) => limits.maxIdleDays,
        ),
      ),
      items: <FluxerSelectItem<int>>[
        for (final int days in _kDays)
          FluxerSelectItem<int>(
            value: days,
            label: l10n.advancedSettingMediaCacheKeepDays(days),
          ),
      ],
      onChanged: ref.read(mediaCacheLimitsProvider.notifier).setMaxIdleDays,
    );
  }
}
