import 'package:fluxer_app/material_ui.dart';

bool fluxerPlatformNamesRoutes(BuildContext context) =>
    switch (Theme.of(context).platform) {
      TargetPlatform.iOS || TargetPlatform.macOS => false,
      _ => true,
    };

class FluxerRouteSemantics extends StatelessWidget {
  const FluxerRouteSemantics({
    required this.label,
    required this.child,
    this.onDismiss,
    super.key,
  });

  final String? label;
  final VoidCallback? onDismiss;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final String? name = fluxerPlatformNamesRoutes(context) ? label : null;
    return Semantics(
      scopesRoute: true,
      namesRoute: name == null ? null : true,
      explicitChildNodes: true,
      label: name,
      onDismiss: onDismiss,
      child: child,
    );
  }
}
