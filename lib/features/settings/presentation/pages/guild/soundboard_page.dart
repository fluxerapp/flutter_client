import 'package:fluxer_app/features/settings/domain/guild/settings_tab.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/page_shell.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/settings/guild_sounds.dart';
import 'package:fluxer_app/material_ui.dart';

class SettingsSoundboardPage extends StatelessWidget {
  const SettingsSoundboardPage({required this.guildId, super.key});

  final String guildId;

  @override
  Widget build(BuildContext context) => GuildSettingsPageShell(
    guildId: guildId,
    tab: GuildSettingsTab.soundboard,
    body: SoundboardGuildSettings(guildId: guildId),
  );
}
