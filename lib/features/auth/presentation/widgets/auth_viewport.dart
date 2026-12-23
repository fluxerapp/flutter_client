import 'package:fluxer_app/features/ui/background/starfield_readable_content.dart';
import 'package:fluxer_app/material_ui.dart';

class AuthViewport extends StatelessWidget {
  const AuthViewport({
    required this.child,
    required this.padding,
    this.maxWidth = double.infinity,
    this.overStarfield = false,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double maxWidth;
  final bool overStarfield;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      excludeFromSemantics: true,
      onTap: () => FocusScope.of(context).unfocus(),
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: ScrollConfiguration(
              behavior: ScrollConfiguration.of(
                context,
              ).copyWith(overscroll: !overStarfield),
              child: SingleChildScrollView(
                padding: padding,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: overStarfield
                    ? StarfieldReadableContent(child: child)
                    : child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
