import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/domain/text_scale.dart';
import 'package:fluxer_app/material_ui.dart';

class ComposerVoiceMorph extends StatelessWidget {
  const ComposerVoiceMorph({
    super.key,
    required this.recording,
    required this.recordingChild,
    required this.idleChild,
  });

  final bool recording;
  final Widget recordingChild;
  final Widget idleChild;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: context.motion.panel,
      switchInCurve: context.motion.emphasizedCurve,
      switchOutCurve: context.motion.curve,
      layoutBuilder: (Widget? currentChild, List<Widget> previousChildren) {
        return Stack(
          alignment: Alignment.bottomCenter,
          clipBehavior: Clip.none,
          children: <Widget>[...previousChildren, ?currentChild],
        );
      },
      child: KeyedSubtree(
        key: ValueKey<bool>(recording),
        child: recording
            ? FluxerConstrainedUiTextScale(child: recordingChild)
            : idleChild,
      ),
    );
  }
}
