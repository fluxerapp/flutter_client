import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/features/ui/select/fluxer_select.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_compact_select_row.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class AccountBarIconsSetting extends ConsumerWidget {
  const AccountBarIconsSetting({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final provider = deviceFlagProvider(
      LocalSettingKeys.accountBarInstanceIcons,
    );
    return FluxerSettingsCompactSelectRow<bool>(
      label: l10n.accountBarSettingLabel,
      description: l10n.accountBarSettingDescription,
      value: ref.watch(provider),
      items: <FluxerSelectItem<bool>>[
        FluxerSelectItem<bool>(
          value: false,
          label: l10n.accountBarSettingPictures,
        ),
        FluxerSelectItem<bool>(
          value: true,
          label: l10n.accountBarSettingInstances,
        ),
      ],
      onChanged: (bool value) => ref.read(provider.notifier).set(value: value),
    );
  }
}
