import 'dart:async';

import 'package:clock/clock.dart';
import 'package:fluxer_app/material_ui.dart';

class FluxerElapsedBuilder extends StatefulWidget {
  const FluxerElapsedBuilder({
    required this.since,
    required this.builder,
    super.key,
  });

  final DateTime since;
  final Widget Function(BuildContext context, Duration elapsed) builder;

  @override
  State<FluxerElapsedBuilder> createState() => _FluxerElapsedBuilderState();
}

class _FluxerElapsedBuilderState extends State<FluxerElapsedBuilder> {
  late final Timer _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() {}),
    );
  }

  @override
  void dispose() {
    _ticker.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, clock.now().difference(widget.since));
}
