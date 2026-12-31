import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/voice/domain/stage_waiting_music.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/connection_panel/action_button.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/music/note_painter.dart';
import 'package:fluxer_app/features/voice/providers/stage_waiting_music_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/music_label.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class ConnectionMusicButton extends ConsumerWidget {
  const ConnectionMusicButton({required this.music, super.key});

  final StageWaitingMusic music;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isBlocked = music.blocked != null;
    return ConnectionPanelActionButton(
      icon: Builder(
        builder: (BuildContext context) {
          final IconThemeData icon = IconTheme.of(context);
          return CustomPaint(
            size: Size.square(icon.size!),
            painter: VoiceStageMusicNotePainter(
              color: icon.color!,
              muted: isBlocked || !music.on,
            ),
          );
        },
      ),
      label: stageMusicLabel(FluxerLocalizations.of(context), music),
      toggled: music.on && !isBlocked,
      isDisabled: isBlocked,
      onPressed: isBlocked
          ? null
          : (_) => ref.read(stageWaitingMusicStateProvider.notifier).toggle(),
    );
  }
}
