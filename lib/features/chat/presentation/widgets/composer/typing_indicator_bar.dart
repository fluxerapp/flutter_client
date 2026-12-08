import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/router/route_state_providers.dart';
import 'package:fluxer_app/core/theme/fluxer_color_override_scope.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/providers/channel_typing_provider.dart';
import 'package:fluxer_app/features/chat/domain/typing_avatar_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/typing_indicator/avatar_slot.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/typing_indicator/fitted_label.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/wide_composer_layout.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/utils/composer/typing_indicator_text.dart';
import 'package:fluxer_app/features/friends/providers/friend_providers.dart';
import 'package:fluxer_app/features/profile/providers/user_presence_provider.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_typing_dots.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';
import 'package:fluxer_app/shared/providers/member_role_color.dart';
import 'package:fluxer_app/shared/utils/guild_user_display.dart';

class TypingIndicatorBar extends ConsumerWidget {
  const TypingIndicatorBar({this.compact = false, super.key});

  static const double _kSlideFraction = 0.5;
  static const Key _kHiddenKey = ValueKey<String>('typing-indicator-hidden');

  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String channelId = ref.watch(
      chatViewModelProvider.select((s) => s.channelId),
    );
    final List<String> activeUserIds = channelId.isEmpty
        ? const <String>[]
        : ref.watch(presentableTypingUsersInChannelProvider(channelId));
    final motion = context.motion;
    return AnimatedSwitcher(
      duration: motion.panel,
      switchInCurve: motion.curve,
      switchOutCurve: motion.curve,
      layoutBuilder: _layout,
      transitionBuilder: _slideUp,
      child: activeUserIds.isEmpty
          ? const SizedBox.shrink(key: _kHiddenKey)
          : IgnorePointer(
              key: ValueKey<String>(channelId),
              child: _TypingPill(userIds: activeUserIds, compact: compact),
            ),
    );
  }

  static Widget _layout(Widget? current, List<Widget> previous) {
    return Stack(
      alignment: AlignmentDirectional.centerStart,
      children: <Widget>[...previous, ?current],
    );
  }

  static Widget _slideUp(Widget child, Animation<double> animation) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, _kSlideFraction),
          end: Offset.zero,
        ).animate(animation),
        child: child,
      ),
    );
  }
}

class _TypingPill extends ConsumerStatefulWidget {
  const _TypingPill({required this.userIds, required this.compact});

  final List<String> userIds;
  final bool compact;

  @override
  ConsumerState<_TypingPill> createState() => _TypingPillState();
}

class _TypingPillState extends ConsumerState<_TypingPill>
    with SingleTickerProviderStateMixin {
  static const double _kStatusFontSize = 12;

  late final AnimationController _glide = AnimationController(vsync: this);
  late final Animation<double> _glideProgress = CurvedAnimation(
    parent: _glide,
    curve: Curves.easeOut,
  );
  TypingAvatarLayout? _rendered;
  TypingAvatarLayout? _previous;
  double _textOffset = 0;

  @override
  void dispose() {
    _glide.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant _TypingPill oldWidget) {
    super.didUpdateWidget(oldWidget);
    final TypingAvatarLayout? rendered = _rendered;
    final int total = widget.userIds.length;
    if (rendered == null || rendered.sameShapeAsTotal(total)) {
      return;
    }
    final Duration duration = context.motion.normal;
    if (duration == Duration.zero) {
      _previous = null;
      _textOffset = 0;
      return;
    }
    final double direction = Directionality.of(context) == TextDirection.rtl
        ? -1
        : 1;
    final double residual = _glide.isAnimating
        ? _textOffset * (1 - _glideProgress.value)
        : 0;
    _textOffset =
        residual +
        (TypingAvatarSlot.widthOf(rendered) -
                TypingAvatarSlot.widthForTotal(total)) *
            direction;
    _previous = rendered;
    _glide
      ..duration = duration
      ..forward(from: 0);
  }

  GuildUserDisplay _resolveTypingUserDisplay({
    required String userId,
    required String? guildId,
  }) {
    final user = ref.watch(userRowProvider(userId)).value;
    final String? friendNickname = ref
        .watch(friendNicknameProvider(userId))
        .value;
    if (guildId != null) {
      final GuildUserDisplay? guildDisplay = ref
          .watch(guildUserDisplayProvider((userId, guildId)))
          .value;
      if (guildDisplay != null) {
        return guildDisplay;
      }
      if (user != null) {
        return resolveGuildUserDisplayFromRows(
          user: user,
          member: null,
          guildId: guildId,
          friendNickname: friendNickname,
        );
      }
      return fallbackTypingUserDisplay(userId);
    }
    final GuildUserDisplay? dbDisplay = ref
        .watch(guildUserDisplayFromDbProvider((userId, null)))
        .value;
    if (dbDisplay != null) {
      return dbDisplay;
    }
    if (user != null) {
      return resolveGuildUserDisplayFromRows(
        user: user,
        member: null,
        guildId: null,
        friendNickname: friendNickname,
      );
    }
    return fallbackTypingUserDisplay(userId);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final bool compact = widget.compact;
    final guildId = ref.watch(contextualGuildIdProvider);
    final List<TypingUserEntry> resolvedUsers = <TypingUserEntry>[
      for (final String id in widget.userIds)
        (
          userId: id,
          display: _resolveTypingUserDisplay(userId: id, guildId: guildId),
        ),
    ];
    final TypingAvatarLayout layout = TypingAvatarLayout.of(resolvedUsers);
    _rendered = layout;
    final int total = resolvedUsers.length;
    final l10n = FluxerLocalizations.of(context);
    final String typingLabel = _typingLabel(l10n, total, resolvedUsers);
    final Color surfaceColor = composerStatusSurfaceColor(context);
    final Widget indicator = RepaintBoundary(
      child: FluxerTypingDots(
        color: compact ? colors.textSecondary : colors.textChat,
      ),
    );
    final Widget avatarSlot = TypingAvatarSlot(
      layout: layout,
      previous: _previous,
      progress: _glideProgress,
      outlineColor: surfaceColor,
    );
    final Widget label = AnimatedBuilder(
      animation: _glideProgress,
      builder: (BuildContext context, Widget? child) {
        final double offset = _glide.isAnimating
            ? _textOffset * (1 - _glideProgress.value)
            : 0;
        return Transform.translate(offset: Offset(offset, 0), child: child);
      },
      child: _buildText(context, total, resolvedUsers, guildId),
    );
    final Widget body = SizedBox(
      height: WideComposerLayout.statusLineHeight,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          indicator,
          SizedBox(width: compact ? 8 : 6),
          avatarSlot,
          const SizedBox(width: 8),
          Flexible(child: label),
        ],
      ),
    );
    return Semantics(
      liveRegion: true,
      label: typingLabel,
      child: ExcludeSemantics(child: body),
    );
  }

  String _typingLabel(
    FluxerLocalizations l10n,
    int total,
    List<TypingUserEntry> resolved,
  ) {
    final String? bulkText = resolveTypingIndicatorBulkText(l10n, total);
    if (bulkText != null) {
      return bulkText;
    }
    final names = resolved
        .take(total)
        .map((user) => user.display.displayName)
        .toList();
    final raw = typingIndicatorNamedTemplate(l10n, total);
    final parts = raw.split(kTypingIndicatorNamePlaceholder);
    final buffer = StringBuffer();
    for (int i = 0; i < parts.length; i++) {
      buffer.write(parts[i]);
      if (i < names.length) {
        buffer.write(names[i]);
      }
    }
    return buffer.toString();
  }

  Widget _buildText(
    BuildContext context,
    int total,
    List<TypingUserEntry> resolved,
    String? guildId,
  ) {
    final bool compact = widget.compact;
    final colors = context.colors;
    final Color surfaceColor = composerStatusSurfaceColor(context);
    final bool wallpaperText = FluxerColorOverrideScope.isActiveOf(context);
    final List<Shadow>? shadows = compact || wallpaperText
        ? null
        : wideComposerStatusTextShadows(surfaceColor);
    final TextStyle baseStyle = context.textStyles.timestamp.copyWith(
      color: compact ? colors.textSecondary : colors.textPrimaryMuted,
      fontSize: _kStatusFontSize,
      fontWeight: FontWeight.w600,
      shadows: shadows,
    );
    final bool named =
        resolveTypingIndicatorBulkText(
          FluxerLocalizations.of(context),
          total,
        ) ==
        null;
    return TypingIndicatorFittedLabel(
      total: total,
      style: baseStyle,
      names: <TypingLabelName>[
        if (named)
          for (final TypingUserEntry user in resolved)
            (
              text: user.display.displayName,
              color:
                  (guildId == null
                      ? null
                      : ref.watch(
                          memberRoleColorProvider((user.userId, guildId)),
                        )) ??
                  colors.textPrimary,
            ),
      ],
    );
  }
}
