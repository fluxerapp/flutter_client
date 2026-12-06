import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

final Expando<ThemeData> _pointerInkThemeCache = Expando<ThemeData>();

ThemeData _pointerInkTheme(ThemeData base) =>
    _pointerInkThemeCache[base] ??= base.copyWith(
      splashFactory: NoSplash.splashFactory,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
    );

class FluxerPointerInkTheme extends ConsumerWidget {
  const FluxerPointerInkTheme({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(inputModalityProvider)) {
      return child;
    }
    return Theme(data: _pointerInkTheme(Theme.of(context)), child: child);
  }
}
