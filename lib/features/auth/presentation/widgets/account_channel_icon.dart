import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/auth/domain/stored_account.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/presentation/widgets/channel_icon.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class AccountChannelIcon extends StatelessWidget {
  const AccountChannelIcon({
    required this.account,
    required this.channelType,
    required this.color,
    required this.size,
    super.key,
  });

  static const double _kBadge = 0.5625;
  static const double _kOffset = -0.09375;
  static const double _kGlyph = 0.375;
  static const double _kCutout = 0.0625;

  final StoredAccount account;
  final ChannelType? channelType;
  final Color color;
  final double size;

  Widget _glyph() {
    final double glyph = size * _kGlyph;
    return switch (channelType) {
      null => PhosphorIcon(
        PhosphorIconsBold.usersThree,
        size: glyph,
        color: color,
      ),
      ChannelType.dm => PhosphorIcon(
        PhosphorIconsBold.at,
        size: glyph,
        color: color,
      ),
      ChannelType.groupDm => PhosphorIcon(
        PhosphorIconsBold.users,
        size: glyph,
        color: color,
      ),
      final ChannelType type => ChannelIcon(
        type: type,
        size: glyph,
        color: color,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final double badge = size * _kBadge;
    return SizedBox.square(
      dimension: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          ClipPath(
            clipper: _BadgeCutout(
              center: size - badge / 2 - size * _kOffset,
              radius: badge / 2 + size * _kCutout,
            ),
            child: FluxerAvatar.user(
              userId: account.userId,
              imageUrl: account.avatarUrl(),
              fallbackText: account.displayName,
              size: size,
              showStatus: false,
            ),
          ),
          Positioned(
            right: size * _kOffset,
            bottom: size * _kOffset,
            child: Container(
              width: badge,
              height: badge,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: context.colors.backgroundTertiary,
              ),
              child: _glyph(),
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeCutout extends CustomClipper<Path> {
  const _BadgeCutout({required this.center, required this.radius});

  final double center;
  final double radius;

  @override
  Path getClip(Size size) => Path.combine(
    PathOperation.difference,
    Path()..addRect(Offset.zero & size),
    Path()..addOval(
      Rect.fromCircle(center: Offset(center, center), radius: radius),
    ),
  );

  @override
  bool shouldReclip(_BadgeCutout oldClipper) =>
      oldClipper.center != center || oldClipper.radius != radius;
}
