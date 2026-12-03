import 'package:fluxer_app/features/voice/domain/stage_role.dart';
import 'package:fluxer_app/features/voice/domain/stage_session_role.dart';
import 'package:fluxer_app/features/voice/providers/stage_session_effects_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'stage_invite_dismissal_provider.g.dart';

@Riverpod(keepAlive: true)
class StageInviteDismissal extends _$StageInviteDismissal {
  @override
  String? build() => null;

  void dismiss(String channelId) {
    if (state != channelId) {
      state = channelId;
    }
  }

  void clear() {
    if (state != null) {
      state = null;
    }
  }
}

@riverpod
StageSessionRole? stageSpeakerInvite(Ref ref) {
  final StageSessionRole? stage = ref.watch(stageSessionRoleProvider);
  if (stage == null ||
      stage.role != StageRole.invited ||
      ref.watch(stageInviteDismissalProvider) == stage.channelId) {
    return null;
  }
  return stage;
}
