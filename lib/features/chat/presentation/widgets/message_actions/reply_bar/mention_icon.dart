import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/reply_mention_lock.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ReplyMentionIcon extends StatelessWidget {
  const ReplyMentionIcon({
    required this.size,
    required this.color,
    required this.lock,
    required this.lockBackground,
    super.key,
  });

  static const double _kBaseSize = 16;
  static const double _kLockSize = 12;
  static const double _kLockPadding = 1;
  static const double _kLockBottom = -4;
  static const double _kLockEnd = -3;

  final double size;
  final Color color;
  final ReplyMentionLock lock;
  final Color lockBackground;

  @override
  Widget build(BuildContext context) {
    final Widget icon = PhosphorIcon(
      PhosphorIconsBold.at,
      size: size,
      color: color,
    );
    if (lock == ReplyMentionLock.none) {
      return icon;
    }
    final double scale = size / _kBaseSize;
    final double lockSize = _kLockSize * scale;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          icon,
          PositionedDirectional(
            bottom: _kLockBottom * scale,
            end: _kLockEnd * scale,
            child: Container(
              key: const ValueKey<String>('reply-mention-lock'),
              width: lockSize,
              height: lockSize,
              padding: EdgeInsets.all(_kLockPadding * scale),
              decoration: BoxDecoration(
                color: lockBackground,
                shape: BoxShape.circle,
              ),
              child: PhosphorIcon(
                PhosphorIconsFill.lockSimple,
                size: lockSize - _kLockPadding * scale * 2,
                color: lock == ReplyMentionLock.active
                    ? context.colors.statusDanger
                    : context.colors.textPrimaryMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
