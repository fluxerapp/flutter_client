import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/features/settings/providers/preferences/time_format_providers.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/location_tabs/shell_strip.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_active_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

typedef GuildMenuEnvironment = ({
  bool use12Hour,
  bool isTouchPrimary,
  bool canEditCommunityProfile,
  bool isStockCommunity,
  bool directMessagesDisabled,
  bool tabsShown,
  bool hasSoundboard,
});

GuildMenuEnvironment readGuildMenuEnvironment(
  BuildContext context,
  String guildId,
) {
  final ProviderContainer container = ProviderScope.containerOf(
    context,
    listen: false,
  );
  final InstanceRuntimeConfig config = container.read(
    instanceRuntimeConfigProvider,
  );
  return (
    use12Hour: container.read(use12HourTimeFormatProvider),
    isTouchPrimary: container.read(inputModalityProvider),
    canEditCommunityProfile: !container
        .read(userSettingsViewModelProvider)
        .isKnownUnclaimed,
    isStockCommunity: config.isStockCommunityGuild(guildId),
    directMessagesDisabled: config.directMessagesDisabled,
    tabsShown: ShellTabStrip.showsTabs(context),
    hasSoundboard: container.read(guildHasSoundboardProvider(guildId)),
  );
}
