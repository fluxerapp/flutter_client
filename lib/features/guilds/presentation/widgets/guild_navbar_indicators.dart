part of 'guild_navbar.dart';

class _AvatarStack extends StatelessWidget {
  final List<String> avatarUrls;

  const _AvatarStack({required this.avatarUrls});

  @override
  Widget build(BuildContext context) {
    if (avatarUrls.isEmpty) {
      return const SizedBox.shrink();
    }
    return SizedBox(
      width: avatarUrls.length * 20.0 + 8,
      height: 28,
      child: Stack(
        children: [
          for (var i = 0; i < avatarUrls.length; i++)
            PositionedDirectional(
              start: i * 20.0,
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: context.colors.backgroundPrimary,
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: avatarUrls[i],
                    width: 24,
                    height: 24,
                    memCacheWidth: _guildNavbarIconMemCache(context, 24),
                    memCacheHeight: _guildNavbarIconMemCache(context, 24),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

String? guildVoiceActivitySemanticWord(
  FluxerLocalizations l10n,
  VoiceActivityType type,
) => switch (type) {
  VoiceActivityType.voice => l10n.navA11yGuildVoiceActive,
  VoiceActivityType.screenshare => l10n.navA11yGuildStreaming,
  VoiceActivityType.video => l10n.navA11yGuildVideoActive,
  VoiceActivityType.stage => l10n.navA11yGuildStageLive,
  VoiceActivityType.none => null,
};

double _ringBadgeOffset(BuildContext context) =>
    usesDesktopPointerUi(context) ? -7 : -4;

class _VoiceActivityBadge extends StatelessWidget {
  final VoiceActivityType type;

  const _VoiceActivityBadge({required this.type});

  static const double _kOutset = 2;

  @override
  Widget build(BuildContext context) {
    final Color glyphColor = context.colors.textOnBrandPrimary;
    final Widget glyph;
    switch (type) {
      case VoiceActivityType.video:
        glyph = PhosphorIcon(
          PhosphorIconsFill.videoCamera,
          color: glyphColor,
          size: 12,
        );
      case VoiceActivityType.screenshare:
        glyph = PhosphorIcon(
          PhosphorIconsBold.monitor,
          color: glyphColor,
          size: 12,
        );
      case VoiceActivityType.voice:
        glyph = ChannelIcon(
          type: ChannelType.guildVoice,
          size: 12,
          color: glyphColor,
        );
      case VoiceActivityType.stage:
        glyph = ChannelIcon(
          type: ChannelType.guildStageVoice,
          size: 12,
          color: glyphColor,
        );
      case VoiceActivityType.none:
        return const SizedBox.shrink();
    }
    final double size = usesDesktopPointerUi(context) ? 26 : 24;
    final bool rtl = Directionality.of(context) == TextDirection.rtl;
    return Transform.translate(
      offset: Offset(rtl ? -_kOutset : _kOutset, -_kOutset),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: context.colors.statusOnline,
          shape: BoxShape.circle,
          border: Border.all(
            color: context.colors.serverSidebarBackground,
            width: 3,
          ),
        ),
        child: Center(child: glyph),
      ),
    );
  }
}

class _PauseBadge extends StatelessWidget {
  const _PauseBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: context.colors.interactiveMuted,
        shape: BoxShape.circle,
        border: Border.all(
          color: context.colors.serverSidebarBackground,
          width: 3,
        ),
      ),
      child: Center(
        child: PhosphorIcon(
          PhosphorIconsFill.pause,
          size: 12,
          color: context.colors.textOnBrandPrimary,
        ),
      ),
    );
  }
}

class _GuildUnavailableBadge extends StatelessWidget {
  const _GuildUnavailableBadge();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: 16,
        height: 16,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: context.colors.serverSidebarBackground,
              spreadRadius: 3,
            ),
          ],
        ),
        child: Center(
          child: PhosphorIcon(
            PhosphorIconsRegular.exclamationMark,
            size: 16,
            color: context.colors.statusDanger,
          ),
        ),
      ),
    );
  }
}

const double _kArrowWidth = 5;
const double _kArrowHeight = 10;
const double _kBorderRadius = 8;

class _GuildNotificationChannelIcon extends ConsumerWidget {
  const _GuildNotificationChannelIcon({
    required this.channelId,
    required this.fallbackType,
    required this.color,
  });

  final String channelId;
  final ChannelType fallbackType;
  final Color color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Channel? full = ref.watch(channelByIdProvider(channelId)).value;
    final int? effectivePermissionBits = ref
        .watch(effectiveGuildChannelPermissionBitsProvider(channelId))
        .value;
    if (full == null) {
      return ChannelIcon(type: fallbackType, color: color);
    }
    return ChannelIcon(
      type: full.type,
      channel: full,
      effectivePermissionBits: effectivePermissionBits,
      color: color,
    );
  }
}

class _TooltipShapePainter extends CustomPainter {
  final Color fillColor;
  final Color borderColor;
  final TextDirection textDirection;

  _TooltipShapePainter({
    required this.fillColor,
    required this.borderColor,
    required this.textDirection,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (textDirection == TextDirection.rtl) {
      canvas
        ..translate(size.width, 0)
        ..scale(-1, 1);
    }
    const r = _kBorderRadius;
    const left = _kArrowWidth;
    final centerY = size.height / 2;
    final arrowTop = centerY - _kArrowHeight / 2;
    final arrowBottom = centerY + _kArrowHeight / 2;

    final path = Path()
      ..moveTo(left + r, 0)
      ..lineTo(size.width - r, 0)
      ..arcToPoint(Offset(size.width, r), radius: const Radius.circular(r))
      ..lineTo(size.width, size.height - r)
      ..arcToPoint(
        Offset(size.width - r, size.height),
        radius: const Radius.circular(r),
      )
      ..lineTo(left + r, size.height)
      ..arcToPoint(
        Offset(left, size.height - r),
        radius: const Radius.circular(r),
      )
      ..lineTo(left, arrowBottom)
      ..lineTo(0, centerY)
      ..lineTo(left, arrowTop)
      ..lineTo(left, r)
      ..arcToPoint(const Offset(left + r, 0), radius: const Radius.circular(r))
      ..close();

    canvas
      ..drawPath(path, Paint()..color = fillColor)
      ..drawPath(
        path,
        Paint()
          ..color = borderColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
  }

  @override
  bool shouldRepaint(_TooltipShapePainter old) =>
      old.fillColor != fillColor ||
      old.borderColor != borderColor ||
      old.textDirection != textDirection;
}
