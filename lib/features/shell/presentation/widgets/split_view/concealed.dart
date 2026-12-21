import 'package:fluxer_app/material_ui.dart';

class SplitConcealed extends StatelessWidget {
  const SplitConcealed({required this.hidden, required this.child, super.key});

  final bool hidden;
  final Widget child;

  @override
  Widget build(BuildContext context) => ExcludeFocus(
    excluding: hidden,
    child: ExcludeSemantics(
      excluding: hidden,
      child: TickerMode(enabled: !hidden, child: child),
    ),
  );
}
