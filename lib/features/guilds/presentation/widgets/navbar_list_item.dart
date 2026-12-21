part of 'guild_navbar.dart';

int _guildNavbarIconMemCache(BuildContext context, double logicalSize) =>
    (logicalSize * MediaQuery.devicePixelRatioOf(context)).round();

class GuildNavbarIconShape extends StatelessWidget {
  const GuildNavbarIconShape({
    required this.isActive,
    required this.child,
    this.hasImage = false,
    super.key,
  });

  static const double size = 48;
  static const double idleRadius = size * 0.5;
  static const double activeRadius = size * 0.3;
  static const double itemSpacing = 8;
  static const double desktopSize = 44;
  static const double desktopItemSpacing = 6;
  static const double desktopFaceIconSize = 28;
  static const double desktopFolderSize = 48;
  static const double desktopFolderRadius = desktopFolderSize * 0.3;
  static const double desktopFolderEmphasizedRadius = desktopFolderSize * 0.24;
  static const double desktopFolderExpandedRadius = desktopFolderSize * 0.32;
  static const double desktopFolderMiniIconRadius = desktopFolderRadius * 0.38;

  static bool _desktop(BuildContext context) => usesDesktopPointerUi(context);

  static double sizeOf(BuildContext context) =>
      _desktop(context) ? desktopSize : size;

  static double itemSpacingOf(BuildContext context) =>
      _desktop(context) ? desktopItemSpacing : itemSpacing;

  static double idleRadiusOf(BuildContext context) => sizeOf(context) * 0.5;

  static double activeRadiusOf(BuildContext context) => sizeOf(context) * 0.3;

  final bool isActive;
  final bool hasImage;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final double size = sizeOf(context);
    final double idleRadius = size * 0.5;
    final double activeRadius = size * 0.3;
    final double target = isActive ? 1 : 0;
    final Color idleBackground = hasImage
        ? Colors.transparent
        : colors.serverIconBackground;
    final Color activeBackground = hasImage
        ? idleBackground
        : colors.brandPrimary;
    final Color idleForeground = colors.textPrimary;
    return TweenAnimationBuilder<double>(
      duration: context.motion.hover,
      curve: Curves.easeOut,
      tween: Tween<double>(begin: target, end: target),
      builder: (BuildContext context, double t, Widget? child) => ClipRRect(
        borderRadius: BorderRadius.circular(
          idleRadius + (activeRadius - idleRadius) * t,
        ),
        child: ColoredBox(
          color: Color.lerp(idleBackground, activeBackground, t)!,
          child: SizedBox.square(
            dimension: size,
            child: IconTheme.merge(
              data: IconThemeData(
                color: Color.lerp(idleForeground, colors.textOnBrandPrimary, t),
              ),
              child: child!,
            ),
          ),
        ),
      ),
      child: child,
    );
  }
}

class GuildNavbarPill extends StatefulWidget {
  const GuildNavbarPill({required this.height, this.faded = false, super.key});

  static const double width = 4;
  static const double desktopBarWidth = 5.6;
  static const double desktopInset = -2.4;
  static const double desktopTrackWidth = 8;
  static const double selectedHeight = 40;
  static const double hoverHeight = 20;
  static const double unreadHeight = 8;
  static const double badgeInset = -4;
  static const Curve curve = Cubic(0.25, 0.1, 0.25, 1);

  final double height;
  final bool faded;

  @override
  State<GuildNavbarPill> createState() => _GuildNavbarPillState();
}

class _GuildNavbarPillState extends State<GuildNavbarPill>
    with TickerProviderStateMixin {
  late final AnimationController _heightController = AnimationController(
    vsync: this,
    value: 1,
  );
  late final AnimationController _opacityController = AnimationController(
    vsync: this,
    value: widget.height > 0 ? 1 : 0,
  );
  late double _from = widget.height;
  late double _to = widget.height;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final Duration duration = context.motion.panel;
    _heightController.duration = duration;
    _opacityController.duration = duration;
  }

  @override
  void didUpdateWidget(GuildNavbarPill oldWidget) {
    super.didUpdateWidget(oldWidget);
    final double next = widget.height;
    if (next == oldWidget.height) {
      return;
    }
    if (next <= 0) {
      _opacityController.reverse();
      return;
    }
    if (_opacityController.value == 0) {
      _from = next;
      _to = next;
      _heightController.value = 1;
    } else {
      _retarget(next);
    }
    _opacityController.value = 1;
  }

  void _retarget(double next) {
    _from = _currentHeight;
    _to = next;
    _heightController.forward(from: 0);
  }

  double get _currentHeight =>
      _from +
      (_to - _from) * GuildNavbarPill.curve.transform(_heightController.value);

  @override
  void dispose() {
    _heightController.dispose();
    _opacityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge(<Listenable>[
        _heightController,
        _opacityController,
      ]),
      builder: (BuildContext context, Widget? _) {
        final double opacity = _opacityController.value;
        if (opacity <= 0) {
          return const SizedBox.shrink();
        }
        return Opacity(
          opacity: opacity,
          child: _GuildNavbarPillBar(
            height: _currentHeight,
            faded: widget.faded,
          ),
        );
      },
    );
  }
}

class _GuildNavbarPillBar extends StatelessWidget {
  const _GuildNavbarPillBar({required this.height, required this.faded});

  final double height;
  final bool faded;

  @override
  Widget build(BuildContext context) {
    if (height <= 0) {
      return const SizedBox.shrink();
    }
    final Color color = context.colors.textPrimary;
    final Color fill = faded ? color.withValues(alpha: color.a * 0.5) : color;
    if (usesDesktopPointerUi(context)) {
      const double hidden =
          -(GuildNavbarPill.desktopInset +
              (GuildNavbarPill.desktopTrackWidth -
                      GuildNavbarPill.desktopBarWidth) /
                  2);
      return ClipRect(
        child: SizedBox(
          width: GuildNavbarPill.desktopBarWidth - hidden,
          height: height,
          child: OverflowBox(
            alignment: AlignmentDirectional.centerEnd,
            minWidth: GuildNavbarPill.desktopBarWidth,
            maxWidth: GuildNavbarPill.desktopBarWidth,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: fill,
                borderRadius: const BorderRadiusDirectional.horizontal(
                  end: Radius.circular(GuildNavbarPill.desktopBarWidth),
                ),
              ),
            ),
          ),
        ),
      );
    }
    return SizedBox(
      width: GuildNavbarPill.width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: fill,
          borderRadius: const BorderRadiusDirectional.horizontal(
            end: Radius.circular(GuildNavbarPill.width),
          ),
        ),
      ),
    );
  }
}

class _GuildListItem extends StatefulWidget {
  final String label;
  final Guild? guild;
  final bool isSelected;
  final int permissions;
  final bool isOwner;
  final bool isUnavailable;
  final bool isMuted;
  final DateTime? muteEndTime;
  final bool hideMutedChannels;
  final VoiceActivityType voiceActivity;
  final IconData? icon;
  final VoidCallback onTap;
  final Future<String> Function()? resolveTabRoute;
  final VoidCallback? onMenuOpened;
  final String? iconUrl;
  final bool hasUnread;
  final int mentionCount;
  final bool guildUnreadReady;
  final bool invitesPaused;
  final bool developerMode;
  final VoidCallback? onMarkAsRead;
  final VoidCallback? onLeaveGuild;
  final Future<void> Function(String guildId)? onDeleteMyMessages;
  final void Function(GuildAction)? onGuildSettingsAction;
  final void Function(String name)? onCreateCategory;
  final void Function(ChannelCreateRequest request)? onCreateChannel;
  final Future<({String url, String channelName, bool useVanityUrl})?>
  Function({int maxAge, int maxUses, bool temporary})?
  onCreateInvite;
  final Future<List<InvitePeopleRecipient>> Function()? onGetRecipients;
  final Future<void> Function(
    String? channelId,
    String? recipientId,
    String inviteUrl,
  )?
  onSendInviteTo;
  final Future<({bool isDmsAllowed, bool isBotDmsAllowed})> Function()?
  onGetPrivacyState;
  final void Function({required bool allowed})? onToggleDms;
  final void Function({required bool allowed})? onToggleBotDms;
  final Future<Map<String, Object?>> Function()? onGetGuildDebugJson;
  final void Function(FluxerToast toast)? onShowToast;
  final Future<
    ({
      bool muted,
      int messageNotifications,
      bool suppressEveryone,
      bool suppressRoles,
      bool mobilePush,
      Map<String, ({int messageNotifications, bool muted})> channelOverrides,
    })
  >
  Function()?
  onGetNotificationSettings;
  final void Function({
    bool? muted,
    UserNotificationSettings? messageNotifications,
    bool? suppressEveryone,
    bool? suppressRoles,
    bool? mobilePush,
  })?
  onUpdateNotificationSetting;
  final Future<
    List<({String id, String name, int type, String? parentId, int position})>
  >
  Function()?
  onGetGuildChannels;
  final void Function(
    String channelId,
    int messageNotifications, {
    required bool muted,
  })?
  onUpdateChannelOverride;
  final void Function(String channelId)? onRemoveChannelOverride;
  final VoidCallback? onMounted;
  final bool enableLongPressMenu;
  final bool? semanticExpanded;
  final Future<void> Function(Offset position)? onContextMenu;
  final Future<int> Function()? resolveMenuPermissions;
  final Future<bool> Function()? resolveCanInvite;

  const _GuildListItem({
    required this.label,
    required this.onTap,
    super.key,
    this.guild,
    this.isSelected = false,
    this.permissions = 0,
    this.isOwner = false,
    this.isUnavailable = false,
    this.isMuted = false,
    this.muteEndTime,
    this.hideMutedChannels = false,
    this.voiceActivity = VoiceActivityType.none,
    this.icon,
    this.iconUrl,
    this.resolveTabRoute,
    this.onMenuOpened,
    this.hasUnread = false,
    this.mentionCount = 0,
    this.guildUnreadReady = true,
    this.invitesPaused = false,
    this.developerMode = false,
    this.onMarkAsRead,
    this.onLeaveGuild,
    this.onDeleteMyMessages,
    this.onGuildSettingsAction,
    this.onCreateCategory,
    this.onCreateChannel,
    this.onCreateInvite,
    this.onGetRecipients,
    this.onSendInviteTo,
    this.onGetPrivacyState,
    this.onToggleDms,
    this.onToggleBotDms,
    this.onGetGuildDebugJson,
    this.onShowToast,
    this.onGetNotificationSettings,
    this.onUpdateNotificationSetting,
    this.onGetGuildChannels,
    this.onUpdateChannelOverride,
    this.onRemoveChannelOverride,
    this.onMounted,
    this.enableLongPressMenu = true,
    this.semanticExpanded,
    this.onContextMenu,
    this.resolveMenuPermissions,
    this.resolveCanInvite,
  });

  @override
  State<_GuildListItem> createState() => _GuildListItemState();
}

@visibleForTesting
Widget guildListItemForTest({
  required String label,
  bool isSelected = false,
  int mentionCount = 0,
}) => _GuildListItem(
  label: label,
  onTap: () {},
  isSelected: isSelected,
  mentionCount: mentionCount,
);
