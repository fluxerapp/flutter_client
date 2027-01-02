import 'package:fluxer_app/features/ui/voice/overlay_fade.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceControlsScrim extends StatelessWidget {
  const VoiceControlsScrim({
    required this.topHeight,
    required this.bottomHeight,
    super.key,
  });

  final double topHeight;
  final double bottomHeight;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: VoiceOverlayFade(
        child: Column(
          children: <Widget>[
            _Gradient(height: topHeight, from: Alignment.topCenter),
            const Spacer(),
            _Gradient(height: bottomHeight, from: Alignment.bottomCenter),
          ],
        ),
      ),
    );
  }
}

class _Gradient extends StatelessWidget {
  const _Gradient({required this.height, required this.from});

  final double height;
  final Alignment from;

  static const List<Color> _kColors = <Color>[
    Color(0x99000000),
    Color(0x00000000),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(begin: from, end: -from, colors: _kColors),
        ),
      ),
    );
  }
}
