import 'package:fluxer_app/features/voice/presentation/widgets/stream_view/flight.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStreamSurface extends StatelessWidget {
  const VoiceStreamSurface({
    required this.flight,
    required this.stage,
    required this.video,
    required this.child,
    super.key,
  });

  final StreamFlight flight;
  final Rect stage;
  final Rect video;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Positioned.fromRect(
      rect: stage,
      child: AnimatedBuilder(
        animation: flight.animation,
        builder: (BuildContext _, Widget? child) {
          final Rect current = flight.rect;
          final double scale = video.width <= 0
              ? 1
              : current.width / video.width;
          final Offset inset = video.topLeft - stage.topLeft;
          final Offset offset = current.topLeft - stage.topLeft - inset * scale;
          return Transform(
            transform: Matrix4.identity()
              ..translateByDouble(offset.dx, offset.dy, 0, 1)
              ..scaleByDouble(scale, scale, 1, 1),
            child: child,
          );
        },
        child: RepaintBoundary(child: child),
      ),
    );
  }
}
