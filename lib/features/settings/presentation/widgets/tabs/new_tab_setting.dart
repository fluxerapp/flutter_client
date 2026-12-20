import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/shell/domain/location_tab.dart';
import 'package:fluxer_app/features/shell/providers/tabs/location_tabs_provider.dart';
import 'package:fluxer_app/features/ui/select/fluxer_select.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_compact_select_row.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class NewTabSetting extends ConsumerWidget {
  const NewTabSetting({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return FluxerSettingsCompactSelectRow<NewTabTarget>(
      label: l10n.newTabSettingLabel,
      description: l10n.newTabSettingDescription,
      value: ref.watch(
        locationTabsProvider.select(
          (LocationTabsState state) => state.newTabTarget,
        ),
      ),
      items: <FluxerSelectItem<NewTabTarget>>[
        FluxerSelectItem<NewTabTarget>(
          value: NewTabTarget.quickSwitcher,
          label: l10n.quickSwitcherTitle,
        ),
        FluxerSelectItem<NewTabTarget>(
          value: NewTabTarget.home,
          label: l10n.profileTabMenuFriends,
        ),
        FluxerSelectItem<NewTabTarget>(
          value: NewTabTarget.duplicate,
          label: l10n.newTabSettingDuplicate,
        ),
      ],
      onChanged: ref.read(locationTabsProvider.notifier).setNewTabTarget,
    );
  }
}
