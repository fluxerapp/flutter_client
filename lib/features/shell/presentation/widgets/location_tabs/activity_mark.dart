import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/badge/fluxer_badge.dart';
import 'package:fluxer_app/material_ui.dart';

class LocationTabMentionCount extends StatelessWidget {
  const LocationTabMentionCount({
    required this.mentions,
    this.corner = false,
    super.key,
  });

  static const int _kMax = 99;
  static const int _kMaxCorner = 9;

  final int mentions;
  final bool corner;

  @override
  Widget build(BuildContext context) {
    final double size = corner ? 14 : 16;
    final Color text = context.colors.textPrimary;
    return Container(
      constraints: BoxConstraints(minWidth: size),
      height: size,
      padding: EdgeInsets.symmetric(horizontal: corner ? 3 : 4),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: corner
            ? Color.lerp(context.colors.backgroundSecondary, text, 0.14)
            : text.withValues(alpha: text.a * 0.14),
        borderRadius: BorderRadius.circular(size / 2),
      ),
      child: Text(
        formatBadgeCount(mentions, max: corner ? _kMaxCorner : _kMax),
        textDirection: TextDirection.ltr,
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          color: text,
          fontSize: corner ? 10 : 11,
          height: 1,
          fontWeight: FontWeight.w600,
          fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}

class LocationTabUnreadDot extends StatelessWidget {
  const LocationTabUnreadDot({super.key});

  static const double kSize = 6;

  @override
  Widget build(BuildContext context) => Container(
    width: kSize,
    height: kSize,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: context.colors.textPrimaryMuted,
    ),
  );
}
