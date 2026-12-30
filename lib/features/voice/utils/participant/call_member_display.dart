import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';

GuildUserDisplay? watchCallMemberDisplay(WidgetRef ref, String userId) =>
    watchGuildScopedUserDisplay(
      ref: ref,
      userId: userId,
      guildId: ref.watch(
        voiceSessionProvider.select((VoiceSessionState s) => s.guildId),
      ),
      currentUserId: ref.watch(currentUserIdProvider),
    );
