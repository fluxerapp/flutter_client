import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/shell_navigator_keys.dart';
import 'package:fluxer_app/features/voice/domain/stage_invite_prompt.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/invite.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/welcome.dart';
import 'package:fluxer_app/features/voice/providers/stage_session_effects_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_welcome_provider.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageDialogListener extends ConsumerStatefulWidget {
  const VoiceStageDialogListener({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<VoiceStageDialogListener> createState() =>
      _VoiceStageDialogListenerState();
}

class _VoiceStageDialogListenerState
    extends ConsumerState<VoiceStageDialogListener> {
  static const int _kMaxAttempts = 60;

  String? _shownInviteKey;

  @override
  void initState() {
    super.initState();
    ref
      ..listenManual<StageInvitePrompt?>(stageInvitePromptProvider, (
        StageInvitePrompt? previous,
        StageInvitePrompt? next,
      ) {
        if (next == null) {
          if (ref.read(stageSessionRoleProvider) != null) {
            _shownInviteKey = null;
          }
          return;
        }
        if (_shownInviteKey == next.key) {
          return;
        }
        _shownInviteKey = next.key;
        _whenRootReady((BuildContext root) {
          if (ref.read(stageInvitePromptProvider) == null) {
            return;
          }
          unawaited(showVoiceStageInviteDialog(root));
        });
      }, fireImmediately: true)
      ..listenManual<bool>(stageWelcomePromptProvider, (
        bool? previous,
        bool next,
      ) {
        if (!next) {
          return;
        }
        _whenRootReady((BuildContext root) {
          if (!ref.read(stageWelcomePromptProvider)) {
            return;
          }
          unawaited(showVoiceStageWelcomeDialog(root, ref));
        });
      }, fireImmediately: true);
  }

  void _whenRootReady(
    void Function(BuildContext root) show, [
    int attempt = 0,
  ]) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      final BuildContext? root = rootNavigatorKey.currentContext;
      if (root == null || !root.mounted) {
        if (attempt < _kMaxAttempts) {
          _whenRootReady(show, attempt + 1);
        }
        return;
      }
      show(root);
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
