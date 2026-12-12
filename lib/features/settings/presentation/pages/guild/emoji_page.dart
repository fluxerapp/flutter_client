import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/domain/guild/expressions/emoji_settings_state.dart';
import 'package:fluxer_app/features/settings/domain/guild/settings_tab.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/expressions/emoji_settings_widget.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/page_shell.dart';
import 'package:fluxer_app/features/settings/providers/guild/emoji_settings_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class SettingsEmojiPage extends ConsumerWidget {
  const SettingsEmojiPage({required this.guildId, super.key});

  final String guildId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<GuildEmojiSettingsState> emojiAsync = ref.watch(
      guildEmojiSettingsProvider(guildId),
    );
    return GuildSettingsPageShell(
      guildId: guildId,
      tab: GuildSettingsTab.emoji,
      body: GuildSettingsAsyncBody<GuildEmojiSettingsState>(
        value: emojiAsync,
        usesSettingsSheet: true,
        data: (GuildEmojiSettingsState state) =>
            GuildEmojiSettingsWidget(guildId: guildId, state: state),
      ),
    );
  }
}
