import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/profile/utils/user_menu_state.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';
import 'package:fluxer_dart/export.dart';

class UserMenuSheetAvatar extends StatelessWidget {
  const UserMenuSheetAvatar({required this.state, super.key});

  final UserMenuState state;

  static const double _kSize = 48;

  @override
  Widget build(BuildContext context) {
    final GuildMemberResponse? member = state.target.member;
    final String? guildId = state.target.guildId;
    final String? avatarUrl = member != null && guildId != null
        ? resolveGuildMemberResponseAvatarUrl(guildId: guildId, member: member)
        : state.avatarUrl;
    return FluxerAvatar.userPresence(
      userId: state.userId,
      imageUrl: avatarUrl,
      fallbackText: state.displayName,
      avatarColor: state.user.avatarColor,
      showStatus: !state.isRestricted,
      size: _kSize,
    );
  }
}

class UserMenuSheetSubtitle extends StatelessWidget {
  const UserMenuSheetSubtitle({required this.state, super.key});

  final UserMenuState state;

  @override
  Widget build(BuildContext context) {
    return Text(
      state.tag,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: context.textStyles.timestamp.copyWith(
        color: context.colors.textTertiary,
      ),
    );
  }
}
