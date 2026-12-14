import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/permissions/channel_effective_permissions.dart';
import 'package:fluxer_app/core/permissions/permission.dart';
import 'package:fluxer_app/features/settings/providers/view_models/user_settings_view_model.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart' show RenderSpoilers;
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'spoiler_reveal_provider.g.dart';

@riverpod
Future<bool> spoilerAutoReveal(Ref ref, String channelId) async {
  if (channelId.isEmpty) {
    return false;
  }

  final bits = await computeEffectiveGuildChannelPermissionBits(
    ref: ref,
    channelId: channelId,
  );
  return hasPermission(bits, PermissionBits.manageMessages);
}

bool watchRevealSpoilers(WidgetRef ref, String channelId) {
  final RenderSpoilers renderSpoilers = ref.watch(
    userSettingsViewModelProvider.select((s) => s.renderSpoilers),
  );
  return switch (renderSpoilers) {
    RenderSpoilers.always => true,
    RenderSpoilers.ifModerator =>
      channelId.isNotEmpty &&
          (ref.watch(spoilerAutoRevealProvider(channelId)).value ?? false),
    RenderSpoilers.onClick || RenderSpoilers.$unknown => false,
  };
}
