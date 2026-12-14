import 'package:fluxer_app/features/settings/domain/premium_page_palette.dart';
import 'package:fluxer_app/material_ui.dart';

class PremiumStorePageScope extends InheritedWidget {
  const PremiumStorePageScope({
    required this.size,
    required this.palette,
    required super.child,
    super.key,
  });

  static const double _kMaxWidth = 1152;
  static const double _kWideMaxWidth = 1248;

  final Size size;
  final PremiumPagePalette palette;

  static PremiumStorePageScope? _maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<PremiumStorePageScope>();
  }

  static Size sizeOf(BuildContext context) {
    return _maybeOf(context)?.size ?? MediaQuery.sizeOf(context);
  }

  static PremiumPagePalette paletteOf(BuildContext context) {
    return _maybeOf(context)?.palette ?? PremiumPagePalette.standard;
  }

  static Color iconColorOf(BuildContext context) {
    return paletteOf(context).icon(Theme.of(context).brightness);
  }

  static double gutterFor(double width) {
    if (width >= 1152) {
      return 48;
    }
    if (width >= 768) {
      return 32;
    }
    return 16;
  }

  static double contentMaxFor(double width) {
    return width >= 1472 ? _kWideMaxWidth : _kMaxWidth;
  }

  @override
  bool updateShouldNotify(PremiumStorePageScope oldWidget) {
    return oldWidget.size != size || oldWidget.palette != palette;
  }
}
