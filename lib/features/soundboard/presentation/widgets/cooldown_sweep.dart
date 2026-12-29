import 'package:clock/clock.dart';
import 'package:fluxer_app/features/soundboard/domain/cooldown.dart';
import 'package:fluxer_app/material_ui.dart';

class SoundCooldownSweep extends StatefulWidget {
  SoundCooldownSweep({required this.cooldown, required this.color})
    : super(key: ObjectKey(cooldown));

  final SoundCooldown cooldown;
  final Color color;

  @override
  State<SoundCooldownSweep> createState() => _SoundCooldownSweepState();
}

class _SoundCooldownSweepState extends State<SoundCooldownSweep>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    value: widget.cooldown.remainingFraction(clock.now()),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.animateTo(
        0,
        duration: widget.cooldown.remaining(clock.now()),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) => FractionallySizedBox(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: _controller.value,
        heightFactor: 1,
        child: child,
      ),
      child: ColoredBox(color: widget.color),
    ),
  );
}
