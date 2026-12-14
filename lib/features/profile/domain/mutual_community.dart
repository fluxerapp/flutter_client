import 'package:fluxer_app/features/guilds/domain/guild.dart';

class UserProfileMutualCommunity {
  const UserProfileMutualCommunity({required this.guild, this.nick});

  final Guild guild;
  final String? nick;
}
