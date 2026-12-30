import 'package:fluxer_app/material_ui.dart';

class SteadySwap extends StatelessWidget {
  const SteadySwap({
    required this.first,
    required this.second,
    required this.showsSecond,
    super.key,
  });

  final Widget first;
  final Widget second;
  final bool showsSecond;

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.center,
    fit: StackFit.passthrough,
    children: <Widget>[
      _layer(first, visible: !showsSecond),
      _layer(second, visible: showsSecond),
    ],
  );

  Widget _layer(Widget child, {required bool visible}) => Visibility(
    visible: visible,
    maintainSize: true,
    maintainAnimation: true,
    maintainState: true,
    child: child,
  );
}
