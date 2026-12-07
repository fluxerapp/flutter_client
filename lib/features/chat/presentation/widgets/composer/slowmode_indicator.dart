import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_override_scope.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/composer_status_row.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/wide_composer_layout.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_immunity_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_indicator_shake_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/slowmode_tracker.dart';
import 'package:fluxer_app/features/chat/utils/composer/slowmode_format.dart';
import 'package:fluxer_app/features/ui/tooltip/fluxer_tooltip.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

const Duration _kTickInterval = Duration(seconds: 1);
const Duration _kShakeDuration = Duration(milliseconds: 300);
const int _kSecondsPerMinute = 60;
const int _kSecondsPerHour = 3600;

class SlowmodeIndicator extends ConsumerStatefulWidget {
  const SlowmodeIndicator({
    this.channelId,
    this.leadingSpacing = 0,
    this.compact = false,
    super.key,
  });

  final String? channelId;
  final double leadingSpacing;
  final bool compact;

  @override
  ConsumerState<SlowmodeIndicator> createState() => _SlowmodeIndicatorState();
}

class _SlowmodeIndicatorState extends ConsumerState<SlowmodeIndicator>
    with SingleTickerProviderStateMixin {
  Timer? _ticker;
  late final AnimationController _shakeController;
  late final Animation<double> _shakeOffset;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: _kShakeDuration,
    );
    _shakeOffset =
        TweenSequence<double>(<TweenSequenceItem<double>>[
          TweenSequenceItem<double>(
            tween: Tween<double>(begin: 0, end: -5),
            weight: 1,
          ),
          TweenSequenceItem<double>(
            tween: Tween<double>(begin: -5, end: 5),
            weight: 2,
          ),
          TweenSequenceItem<double>(
            tween: Tween<double>(begin: 5, end: -4),
            weight: 2,
          ),
          TweenSequenceItem<double>(
            tween: Tween<double>(begin: -4, end: 4),
            weight: 2,
          ),
          TweenSequenceItem<double>(
            tween: Tween<double>(begin: 4, end: 0),
            weight: 1,
          ),
        ]).animate(
          CurvedAnimation(parent: _shakeController, curve: Curves.easeInOut),
        );
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _shakeController.dispose();
    super.dispose();
  }

  void _playShake() {
    _shakeController.forward(from: 0);
  }

  void _ensureTicker(bool active) {
    if (active && _ticker == null) {
      _ticker = Timer.periodic(_kTickInterval, (_) {
        if (mounted) {
          setState(() {});
        }
      });
      return;
    }
    if (!active && _ticker != null) {
      _ticker!.cancel();
      _ticker = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<int>(slowmodeIndicatorShakeProvider, (_, _) => _playShake());
    final String channelId =
        widget.channelId ??
        ref.watch(chatViewModelProvider.select((s) => s.channelId));
    if (channelId.isEmpty) {
      _ensureTicker(false);
      return const SizedBox.shrink();
    }
    ref.watch(slowmodeTrackerProvider.select((s) => s[channelId] ?? 0));
    final channel = ref.watch(channelByIdProvider(channelId)).value;
    final rateLimit = channel?.rateLimitPerUser ?? 0;
    if (rateLimit <= 0) {
      _ensureTicker(false);
      return const SizedBox.shrink();
    }
    final bool isImmune = ref
        .watch(isSlowmodeImmuneProvider(channelId))
        .maybeWhen(data: (bool immune) => immune, orElse: () => false);
    final remaining = ref
        .read(slowmodeTrackerProvider.notifier)
        .remainingFor(channelId, rateLimit);
    final showCountdown = remaining > Duration.zero && !isImmune;
    _ensureTicker(showCountdown);
    return Padding(
      padding: EdgeInsetsDirectional.only(start: widget.leadingSpacing),
      child: AnimatedBuilder(
        animation: _shakeOffset,
        builder: (BuildContext context, Widget? child) {
          return Transform.translate(
            offset: Offset(_shakeOffset.value, 0),
            child: child,
          );
        },
        child: _SlowmodePill(
          remaining: showCountdown ? remaining : null,
          rateLimitSeconds: rateLimit,
          isImmune: isImmune,
          compact: widget.compact,
        ),
      ),
    );
  }
}

class _SlowmodePill extends StatelessWidget {
  const _SlowmodePill({
    required this.remaining,
    required this.rateLimitSeconds,
    required this.isImmune,
    required this.compact,
  });

  static const double _kIconSize = 12;
  static const double _kIconGap = 3;
  static const double _kCompactIconGap = 6;
  static const double _kMaxViewportFraction = 0.35;

  final Duration? remaining;
  final int rateLimitSeconds;
  final bool isImmune;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = FluxerLocalizations.of(context);
    final isActive = remaining != null;
    final foreground = isActive ? colors.textDanger : colors.textSecondary;
    final Color surfaceColor = composerStatusSurfaceColor(context);
    final bool wallpaperText = FluxerColorOverrideScope.isActiveOf(context);
    final List<Shadow>? shadows = compact || wallpaperText
        ? null
        : wideComposerStatusTextShadows(surfaceColor);
    final textStyle = context.textStyles.timestamp.copyWith(
      color: compact ? foreground : colors.textPrimaryMuted,
      fontWeight: FontWeight.w600,
      fontSize: 12,
      fontFeatures: const [FontFeature.tabularFigures()],
      shadows: shadows,
    );
    final String durationLabel = formatSlowmodeDurationLabel(rateLimitSeconds);
    final String label = compact
        ? (isActive
              ? formatSlowmodeCountdown(remaining!)
              : l10n.slowmodeLabel(_formatRateLimit(rateLimitSeconds)))
        : (isActive
              ? l10n.slowmodeStatusActive(formatSlowmodeCountdown(remaining!))
              : l10n.slowmodeStatusEnabled);
    final String tooltip = compact
        ? (isImmune && !isActive
              ? l10n.slowmodeTooltipImmune
              : l10n.slowmodeTooltipActive)
        : (isImmune
              ? l10n.slowmodeTooltipSetImmune(durationLabel)
              : isActive
              ? l10n.slowmodeTooltipSetWait(durationLabel)
              : l10n.slowmodeTooltipSetChannel(durationLabel));
    final Color iconColor = compact
        ? foreground
        : (isActive ? colors.textDanger : colors.textPrimaryMuted);
    final TextStyle labelStyle = textStyle.copyWith(color: iconColor);
    final double maxWidth = math.min(
      WideComposerLayout.slowmodeMaxWidth,
      MediaQuery.sizeOf(context).width * _kMaxViewportFraction,
    );
    final String compactLabel = isActive
        ? formatSlowmodeCountdown(remaining!)
        : durationLabel;
    final String? visibleLabel = compact
        ? label
        : _visibleLabel(
            context: context,
            style: labelStyle,
            fullLabel: label,
            compactLabel: compactLabel,
            fullMaxWidth: ComposerStatusRowScope.isNarrowOf(context)
                ? 0
                : maxWidth,
            maxWidth: maxWidth,
          );
    final Widget content = AnimatedDefaultTextStyle(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeInOut,
      style: labelStyle,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (visibleLabel != null) ...[
            Flexible(
              child: Text(
                visibleLabel,
                style: labelStyle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textScaler: TextScaler.noScaling,
              ),
            ),
            SizedBox(width: compact ? _kCompactIconGap : _kIconGap),
          ],
          Icon(PhosphorIconsFill.clock, size: _kIconSize, color: iconColor),
        ],
      ),
    );
    return FluxerTooltip(
      message: tooltip,
      excludeFromSemantics: true,
      child: Semantics(
        container: true,
        label: label,
        hint: tooltip,
        excludeSemantics: true,
        child: compact
            ? content
            : ConstrainedBox(
                constraints: BoxConstraints(maxWidth: maxWidth),
                child: SizedBox(
                  height: WideComposerLayout.statusLineHeight,
                  child: content,
                ),
              ),
      ),
    );
  }

  String? _visibleLabel({
    required BuildContext context,
    required TextStyle style,
    required String fullLabel,
    required String compactLabel,
    required double fullMaxWidth,
    required double maxWidth,
  }) {
    final TextDirection textDirection = Directionality.of(context);
    double measure(String text) {
      final TextPainter painter = TextPainter(
        text: TextSpan(
          text: text,
          style: DefaultTextStyle.of(context).style.merge(style),
        ),
        textDirection: textDirection,
        textScaler: TextScaler.noScaling,
        maxLines: 1,
      )..layout();
      final double width = painter.width;
      painter.dispose();
      return width;
    }

    const double iconWidth = _kIconSize + _kIconGap;
    if (iconWidth + measure(fullLabel) <= fullMaxWidth) {
      return fullLabel;
    }
    if (iconWidth + measure(compactLabel) <= maxWidth) {
      return compactLabel;
    }
    return null;
  }

  String _formatRateLimit(int totalSeconds) {
    if (totalSeconds >= _kSecondsPerHour) {
      final hours = totalSeconds / _kSecondsPerHour;
      return '${_trim(hours)}h';
    }
    if (totalSeconds >= _kSecondsPerMinute) {
      final minutes = totalSeconds / _kSecondsPerMinute;
      return '${_trim(minutes)}m';
    }
    return '${totalSeconds}s';
  }

  String _trim(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    return value.toStringAsFixed(1);
  }
}
