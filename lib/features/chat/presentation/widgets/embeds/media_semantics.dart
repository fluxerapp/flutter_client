import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class EmbedMediaSemantics extends StatelessWidget {
  const EmbedMediaSemantics({
    required this.title,
    required this.canOpen,
    required this.child,
    super.key,
  });

  final String? title;
  final bool canOpen;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? name = title?.trim();
    return Semantics(
      container: true,
      image: true,
      button: canOpen,
      label: name == null || name.isEmpty
          ? l10n.mediaA11yEmbedImage
          : l10n.mediaA11yEmbedImageNamed(name),
      child: child,
    );
  }
}
