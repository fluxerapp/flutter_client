import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/guilds/presentation/widgets/guild_navbar.dart';
import 'package:fluxer_app/features/guilds/providers/guild_list_view_model.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

Future<void> showMutualCommunityMenu(
  BuildContext context,
  WidgetRef ref, {
  required Offset position,
  required String guildId,
}) async {
  final Guild? guild = ref
      .read(guildListViewModelProvider)
      .guilds
      .where((Guild g) => g.id == guildId)
      .firstOrNull;
  if (guild == null) {
    return;
  }
  if (usesDesktopPointerUi(context)) {
    await presentGuildContextMenuAt(
      context,
      ref,
      guild: guild,
      position: position,
    );
    return;
  }
  await presentGuildMenuSheet(context, ref, guild: guild);
}
