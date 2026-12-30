import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/profile/presentation/user_profile_sheet.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/participant_menu_surface.dart';
import 'package:fluxer_app/features/voice/domain/participant_tile_source.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/participant_menu/participant_menu.dart';
import 'package:fluxer_app/features/voice/providers/channel_participants_provider.dart';
import 'package:fluxer_app/features/voice/utils/grid_layout/participant_tile_id.dart';
import 'package:fluxer_app/features/voice/utils/participant/menu_target.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';

typedef ViewerRowBusyChanged = void Function({required bool busy});

class VoiceStreamViewerRow extends ConsumerWidget {
  const VoiceStreamViewerRow({
    required this.person,
    required this.guildId,
    required this.channelId,
    this.onBusyChanged,
    super.key,
  });

  static const double _kAvatarSize = 24;
  static const double _kTouchAvatarSize = 32;
  static const double _kDeviceSize = 14;
  static const double _kGap = 8;
  static const double _kRadius = 4;

  final VoiceChannelParticipantData person;
  final String? guildId;
  final String channelId;
  final ViewerRowBusyChanged? onBusyChanged;

  Future<void> _busyWhile(Future<void> Function() work) async {
    onBusyChanged?.call(busy: true);
    try {
      await work();
    } finally {
      onBusyChanged?.call(busy: false);
    }
  }

  Future<void> _openProfile(BuildContext context) => _busyWhile(
    () => FluxerUserProfileSheet.show(
      context,
      userId: person.userId,
      guildId: guildId,
    ),
  );

  Future<void> _openMenu(
    BuildContext context,
    WidgetRef ref,
    Offset position,
  ) => _busyWhile(
    () => showVoiceParticipantMenu(
      context,
      ref,
      target: VoiceParticipantMenuTarget(
        participant: person,
        tileId: voiceParticipantTileId(
          voice: person.voice,
          userId: person.userId,
          source: VoiceParticipantTileSource.camera,
        ),
        tileSource: VoiceParticipantTileSource.camera,
        guildId: guildId,
        channelId: channelId,
        surface: VoiceParticipantMenuSurface.participantList,
      ),
      position: position,
    ),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    final bool touch = !usesDesktopPointerUi(context);
    final GuildUserDisplay? display = watchGuildScopedUserDisplay(
      ref: ref,
      userId: person.userId,
      guildId: guildId,
      currentUserId: ref.watch(currentUserIdProvider),
    );
    final String name =
        display?.displayName ??
        person.user?.globalName ??
        person.user?.username ??
        person.userId;
    final bool mobile = person.voice.isMobile;
    return FluxerTappable(
      semanticLabel: l10n.voiceStreamSpectatorOpenProfile(name),
      semanticHint: mobile ? l10n.voiceStreamSpectatorOnPhone : null,
      excludeChildSemantics: true,
      onTap: () => unawaited(_openProfile(context)),
      onLongPress: touch
          ? () => unawaited(_openMenu(context, ref, Offset.zero))
          : null,
      onSecondaryTapUp: (TapUpDetails details) =>
          unawaited(_openMenu(context, ref, details.globalPosition)),
      builder: (BuildContext context, Set<WidgetState> states) => Container(
        constraints: BoxConstraints(
          minHeight: touch ? kMinInteractiveDimension : 0,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: touch ? context.layout.s4 : _kGap,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color:
              states.contains(WidgetState.hovered) ||
                  states.contains(WidgetState.pressed)
              ? colors.backgroundModifierHover
              : null,
          borderRadius: BorderRadius.circular(_kRadius),
        ),
        child: Row(
          spacing: _kGap,
          children: <Widget>[
            FluxerAvatar.userPresence(
              userId: person.userId,
              imageUrl: display?.avatarUrl,
              fallbackText: name,
              avatarColor: display?.avatarColor,
              size: touch ? _kTouchAvatarSize : _kAvatarSize,
            ),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.textStyles.bodyMedium.copyWith(
                  fontSize: touch ? null : 14,
                  fontWeight: FontWeight.w500,
                  color: colors.textPrimary,
                ),
              ),
            ),
            PhosphorIcon(
              mobile
                  ? PhosphorIconsBold.deviceMobile
                  : PhosphorIconsBold.desktop,
              size: _kDeviceSize,
              color: colors.textPrimaryMuted,
            ),
          ],
        ),
      ),
    );
  }
}
