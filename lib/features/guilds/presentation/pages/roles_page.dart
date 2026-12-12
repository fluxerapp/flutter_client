import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/bookmarks/presentation/widgets/message_list_page_shell.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/self_assignable_roles/roles_view.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_roles_provider.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/desktop_settings_status_slate.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class GuildRolesPage extends ConsumerWidget {
  const GuildRolesPage({required this.guildId, super.key});

  final String guildId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool available = ref.watch(
      selfAssignableRolesEntryVisibleProvider(guildId),
    );
    return MessageListPageShell(
      icon: PhosphorIcon(
        PhosphorIconsFill.shield,
        size: 24,
        color: context.colors.textPrimaryMuted,
      ),
      title: l10n.selfAssignableRolesPageTitle,
      body: available
          ? SelfAssignableRolesView(
              key: ValueKey<String>(guildId),
              guildId: guildId,
            )
          : DesktopSettingsStatusSlate(
              icon: PhosphorIconsFill.shield,
              title: l10n.selfAssignableRolesNotAvailableTitle,
              description: l10n.selfAssignableRolesNotAvailableBody,
              fullHeight: true,
            ),
    );
  }
}
