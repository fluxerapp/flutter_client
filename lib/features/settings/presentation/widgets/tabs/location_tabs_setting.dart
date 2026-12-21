import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/tabs_setting_text.dart';
import 'package:fluxer_app/features/ui/switch_group/fluxer_switch_group.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class LocationTabsSetting extends ConsumerWidget {
  const LocationTabsSetting({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final provider = deviceFlagProvider(LocalSettingKeys.locationTabsEnabled);
    return FluxerSettingsSwitchItem(
      label: l10n.tabsSettingLabel,
      description: tabsSettingDescription(l10n),
      value: ref.watch(provider),
      onChanged: (bool value) => ref.read(provider.notifier).set(value: value),
    );
  }
}
