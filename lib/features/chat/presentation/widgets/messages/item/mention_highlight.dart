import 'package:fluxer_app/material_ui.dart';

class MessageMentionHighlight extends StatelessWidget {
  const MessageMentionHighlight({required this.child, super.key});

  static const Color kColor = Color.from(
    alpha: 1,
    red: 234 / 255,
    green: 197 / 255,
    blue: 50 / 255,
  );
  static const double kBackgroundAlpha = 0.1;
  static const double kHoverBackgroundAlpha = 0.14;
  static const double kHoverOverlayAlpha =
      (kHoverBackgroundAlpha - kBackgroundAlpha) / (1 - kBackgroundAlpha);
  static const double kBarWidth = 2;
  static const BorderDirectional kBorder = BorderDirectional(
    start: BorderSide(color: kColor, width: kBarWidth),
  );

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: kColor.withValues(alpha: kBackgroundAlpha),
        border: kBorder,
      ),
      child: child,
    );
  }
}
