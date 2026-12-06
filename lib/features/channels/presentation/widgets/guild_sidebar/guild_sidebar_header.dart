part of 'guild_sidebar.dart';

typedef GuildSidebarHeaderTap =
    Future<void> Function(
      BuildContext anchorContext,
      VoidCallback onMenuClosed,
    );

typedef GuildSidebarHeaderContextMenu = Future<void> Function(Offset position);

class GuildSidebarHeader extends StatelessWidget {
  const GuildSidebarHeader({
    required this.guild,
    required this.outageUnavailable,
    required this.channelSidebarWidth,
    required this.onTap,
    this.onContextMenu,
    this.scrollOffset = 0,
    super.key,
  });

  final Guild? guild;
  final bool outageUnavailable;
  final double channelSidebarWidth;
  final GuildSidebarHeaderTap? onTap;
  final GuildSidebarHeaderContextMenu? onContextMenu;
  final double scrollOffset;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final Size viewport = MediaQuery.sizeOf(context);
        final double width = guildSidebarBannerLayoutWidth(
          context,
          constraints,
          channelSidebarWidth: channelSidebarWidth,
        );
        final bool showBanner =
            guild != null && !outageUnavailable && guild!.banner != null;
        final double fullHeight = showBanner
            ? guildSidebarBannerHeight(
                width: width,
                viewportHeight: viewport.height,
              )
            : kGuildSidebarHeaderMinHeight;
        final double range = fullHeight - kGuildSidebarHeaderMinHeight;
        final double shrink = scrollOffset.clamp(0.0, range);
        final double collapse = range <= 0 ? 1 : shrink / range;

        return GuildSidebarHeaderBody(
          guild: guild,
          outageUnavailable: outageUnavailable,
          onTap: onTap,
          onContextMenu: onContextMenu,
          collapseRatio: collapse,
          height: fullHeight - shrink,
        );
      },
    );
  }
}

class GuildSidebarHeaderDelegate extends SliverPersistentHeaderDelegate {
  GuildSidebarHeaderDelegate({
    required this.guild,
    required this.outageUnavailable,
    required this.onTap,
    required this.bannerWidth,
    required this.viewportHeight,
    this.minimumShrinkOffset = 0,
    this.onContextMenu,
  });

  final Guild guild;
  final bool outageUnavailable;
  final GuildSidebarHeaderTap? onTap;
  final GuildSidebarHeaderContextMenu? onContextMenu;
  final double bannerWidth;
  final double viewportHeight;
  final double minimumShrinkOffset;

  bool get _hasBanner => !outageUnavailable && guild.banner != null;

  @override
  double get maxExtent => _hasBanner
      ? guildSidebarBannerHeight(
          width: bannerWidth,
          viewportHeight: viewportHeight,
        )
      : kGuildSidebarHeaderMinHeight;

  @override
  double get minExtent => kGuildSidebarHeaderMinHeight;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final double range = maxExtent - minExtent;
    final double shrink = math.max(
      shrinkOffset,
      minimumShrinkOffset.clamp(0.0, range),
    );
    final double collapse = range <= 0 ? 1 : (shrink / range).clamp(0.0, 1.0);

    return GuildSidebarHeaderBody(
      guild: guild,
      outageUnavailable: outageUnavailable,
      onTap: onTap,
      onContextMenu: onContextMenu,
      collapseRatio: collapse,
      height: (maxExtent - shrink).clamp(minExtent, maxExtent),
    );
  }

  @override
  bool shouldRebuild(covariant GuildSidebarHeaderDelegate oldDelegate) {
    return oldDelegate.guild.id != guild.id ||
        oldDelegate.guild.banner != guild.banner ||
        oldDelegate.outageUnavailable != outageUnavailable ||
        oldDelegate.bannerWidth != bannerWidth ||
        oldDelegate.viewportHeight != viewportHeight ||
        oldDelegate.minimumShrinkOffset != minimumShrinkOffset;
  }
}

class GuildSidebarHeaderBody extends StatefulWidget {
  const GuildSidebarHeaderBody({
    required this.guild,
    required this.outageUnavailable,
    required this.onTap,
    required this.collapseRatio,
    required this.height,
    this.onContextMenu,
    super.key,
  });

  final Guild? guild;
  final bool outageUnavailable;
  final GuildSidebarHeaderTap? onTap;
  final GuildSidebarHeaderContextMenu? onContextMenu;
  final double collapseRatio;
  final double height;

  @override
  State<GuildSidebarHeaderBody> createState() => _GuildSidebarHeaderBodyState();
}

class _GuildSidebarHeaderBodyState extends State<GuildSidebarHeaderBody> {
  final GlobalKey _anchorKey = GlobalKey();
  bool _menuOpen = false;

  void _setMenuOpen(bool open) {
    if (mounted && _menuOpen != open) {
      setState(() => _menuOpen = open);
    }
  }

  Future<void> _handleTap() async {
    final GuildSidebarHeaderTap? onTap = widget.onTap;
    if (onTap == null || _menuOpen) {
      return;
    }
    _setMenuOpen(true);
    try {
      await onTap(
        _anchorKey.currentContext ?? context,
        () => _setMenuOpen(false),
      );
    } finally {
      _setMenuOpen(false);
    }
  }

  Future<void> _handleContextMenu(Offset position) async {
    final GuildSidebarHeaderContextMenu? onContextMenu = widget.onContextMenu;
    if (onContextMenu == null || _menuOpen) {
      return;
    }
    _setMenuOpen(true);
    try {
      await onContextMenu(position);
    } finally {
      _setMenuOpen(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Guild? guild = widget.guild;
    final bool outageUnavailable = widget.outageUnavailable;
    final double collapseRatio = widget.collapseRatio;
    final double height = widget.height;
    final bool desktop = usesDesktopPointerUi(context);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String headerTitle = outageUnavailable
        ? (guild?.name ?? l10n.communityTemporarilyUnavailable)
        : guild?.name ?? '';
    final bool showBannerImage = !outageUnavailable && guild?.banner != null;
    final double bannerForeground = (1 - collapseRatio).clamp(0.0, 1.0);
    final Color sidebarBackground = context.colors.channelSidebarBackground;
    final Color titleColor = Color.lerp(
      Colors.white,
      context.colors.textPrimary,
      collapseRatio,
    )!;
    final Color caretColor = Color.lerp(
      Colors.white,
      desktop ? context.colors.textPrimary : context.colors.textChat,
      collapseRatio,
    )!;
    final List<Shadow> bannerShadows = bannerForeground > 0 && desktop
        ? <Shadow>[
            Shadow(
              color: Colors.black.withValues(alpha: 0.9 * bannerForeground),
              offset: const Offset(0, 1),
              blurRadius: 3,
            ),
          ]
        : bannerForeground > 0
        ? <Shadow>[
            Shadow(
              color: const Color(
                0xCC000000,
              ).withValues(alpha: 0.7 * bannerForeground),
              offset: const Offset(0, 1),
              blurRadius: 18,
            ),
          ]
        : const <Shadow>[];

    final Widget headerRow = Row(
      children: [
        if (guild != null &&
            !outageUnavailable &&
            (guild.isPartnered ||
                guild.isVerified ||
                guild.isDiscoverable ||
                guild.badgeIds.isNotEmpty))
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 4),
            child: FluxerGuildBadge(
              features: guild.features,
              badgeIds: guild.badgeIds,
              shadows: bannerShadows,
              forceBrightness: bannerForeground > 0.5 ? Brightness.dark : null,
            ),
          ),
        Expanded(
          child: Text(
            headerTitle,
            style: context.textStyles.channelName.copyWith(
              color: titleColor,
              shadows: bannerShadows,
              height: 1.25,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textHeightBehavior: const TextHeightBehavior(
              applyHeightToFirstAscent: false,
              applyHeightToLastDescent: false,
            ),
          ),
        ),
        if (!outageUnavailable)
          AnimatedRotation(
            turns: desktop && _menuOpen ? 0.5 : 0,
            duration: context.motion.fast,
            child: PhosphorIcon(
              PhosphorIconsBold.caretDown,
              color: caretColor,
              size: 16,
              shadows: bannerShadows,
            ),
          ),
      ],
    );

    final bool overlayTitleOnBanner = showBannerImage;

    final Widget content = ClipRect(
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (showBannerImage)
            Positioned.fill(
              child: Opacity(
                opacity: bannerForeground,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: CachedNetworkImageProvider(guild!.bannerUrl!),
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    ),
                  ),
                ),
              ),
            ),
          if (showBannerImage && bannerForeground > 0)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 40,
              child: IgnorePointer(
                child: Opacity(
                  opacity: bannerForeground,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: <Color>[
                          context.colors.guildBannerGradient,
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          if (overlayTitleOnBanner && !desktop)
            Positioned(
              top: kGuildSidebarHeaderTopInset,
              left: 16,
              right: 16,
              child: headerRow,
            )
          else
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: kGuildSidebarHeaderMinHeight,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Center(key: _anchorKey, child: headerRow),
              ),
            ),
        ],
      ),
    );
    final VoidCallback? onTap = widget.onTap == null
        ? null
        : () => unawaited(_handleTap());
    final String? semanticHint = outageUnavailable || onTap == null
        ? null
        : l10n.navA11yCommunityOptionsHint;
    if (desktop) {
      if (onTap == null) {
        return Semantics(
          container: true,
          header: true,
          label: headerTitle,
          excludeSemantics: true,
          child: DesktopSidebarHeaderSurface(height: height, child: content),
        );
      }
      return FluxerTappable(
        onTap: onTap,
        onSecondaryTapUp: widget.onContextMenu == null
            ? null
            : (TapUpDetails details) =>
                  unawaited(_handleContextMenu(details.globalPosition)),
        header: true,
        expanded: _menuOpen,
        semanticLabel: headerTitle,
        semanticHint: semanticHint,
        excludeChildSemantics: true,
        builder: (BuildContext context, Set<WidgetState> states) =>
            DesktopSidebarHeaderSurface(
              height: height,
              active:
                  (_menuOpen || states.contains(WidgetState.hovered)) &&
                  !showBannerImage,
              child: content,
            ),
      );
    }
    return Semantics(
      container: true,
      header: true,
      button: onTap != null,
      expanded: onTap == null ? null : _menuOpen,
      label: headerTitle,
      hint: semanticHint,
      onTap: onTap,
      excludeSemantics: true,
      child: FluxerGestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTap: onTap,
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: sidebarBackground,
              border: Border(
                bottom: BorderSide(color: context.colors.borderColor),
              ),
            ),
            child: content,
          ),
        ),
      ),
    );
  }
}
