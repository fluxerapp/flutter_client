import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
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

const Duration _kTickInterval = Duration(seconds: 1);
const Duration _kShakeDuration = Duration(milliseconds: 300);

class SlowmodeIndicator extends ConsumerStatefulWidget {
  const SlowmodeIndicator({this.channelId, super.key});

  final String? channelId;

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
    return AnimatedBuilder(
      animation: _shakeOffset,
      builder: (BuildContext context, Widget? child) {
        return Transform.translate(
          offset: Offset(_shakeOffset.value, 0),
          child: child,
        );
      },
      child: _SlowmodeStatus(
        remaining: showCountdown ? remaining : null,
        rateLimitSeconds: rateLimit,
        isImmune: isImmune,
      ),
    );
  }
}

class _SlowmodeStatus extends StatelessWidget {
  const _SlowmodeStatus({
    required this.remaining,
    required this.rateLimitSeconds,
    required this.isImmune,
  });

  static const double _kIconSize = 12;
  static const double _kIconGap = 4;
  static const Offset _kIconOpticalOffset = Offset(0, 0.5);
  // Font icons snap their baseline to device pixels and drift relative to the label, a vector path does not
  static const String _kClockSvg =
      '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 256 256"><path d="M128,24A104,104,0,1,0,232,128,104.11,104.11,0,0,0,128,24Zm56,112H128a8,8,0,0,1-8-8V72a8,8,0,0,1,16,0v48h48a8,8,0,0,1,0,16Z"/></svg>';
  static const double _kFontSize = 12;
  static const double _kLineHeight = 16;
  static const double _kMaxViewportFraction = 0.35;
  static const Duration _kColorTransition = Duration(milliseconds: 150);

  final Duration? remaining;
  final int rateLimitSeconds;
  final bool isImmune;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = FluxerLocalizations.of(context);
    final Duration? countdown = remaining;
    final bool onCooldown = countdown != null;
    final String durationLabel = formatSlowmodeDurationLabel(
      l10n,
      rateLimitSeconds,
    );
    final String tooltip = isImmune
        ? l10n.slowmodeTooltipSetImmune(durationLabel)
        : onCooldown
        ? l10n.slowmodeTooltipSetWait(durationLabel)
        : l10n.slowmodeTooltipSetChannel(durationLabel);
    final String statusLabel = onCooldown
        ? l10n.slowmodeStatusActive(formatSlowmodeCountdown(countdown))
        : l10n.slowmodeStatusEnabled;
    final String compactLabel = onCooldown
        ? formatSlowmodeCountdown(countdown)
        : durationLabel;
    final TextStyle labelStyle = context.textStyles.timestamp.copyWith(
      fontSize: _kFontSize,
      fontWeight: FontWeight.w500,
      letterSpacing: 0,
      height: _kLineHeight / _kFontSize,
      leadingDistribution: TextLeadingDistribution.even,
      fontFeatures: const <FontFeature>[FontFeature.tabularFigures()],
    );
    final double maxWidth = math.min(
      WideComposerLayout.slowmodeMaxWidth,
      MediaQuery.sizeOf(context).width * _kMaxViewportFraction,
    );
    final String? visibleLabel = _visibleLabel(
      context: context,
      style: labelStyle,
      fullLabel: statusLabel,
      compactLabel: compactLabel,
      fullMaxWidth: ComposerStatusRowScope.isNarrowOf(context) ? 0 : maxWidth,
      maxWidth: maxWidth,
    );
    final Color foreground = onCooldown
        ? colors.statusDanger
        : colors.textPrimaryMuted;
    return FluxerTooltip(
      message: tooltip,
      excludeFromSemantics: true,
      showOnTouchTap: true,
      child: Semantics(
        container: true,
        label: statusLabel,
        hint: tooltip,
        excludeSemantics: true,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: SizedBox(
            height: WideComposerLayout.statusLineHeight,
            child: TweenAnimationBuilder<Color?>(
              tween: ColorTween(end: foreground),
              duration: _kColorTransition,
              curve: Curves.ease,
              builder: (BuildContext context, Color? color, Widget? _) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Transform.translate(
                      offset: _kIconOpticalOffset,
                      child: SvgPicture.string(
                        _kClockSvg,
                        width: _kIconSize,
                        height: _kIconSize,
                        colorFilter: color == null
                            ? null
                            : ColorFilter.mode(color, BlendMode.srcIn),
                      ),
                    ),
                    if (visibleLabel != null) ...<Widget>[
                      const SizedBox(width: _kIconGap),
                      Flexible(
                        child: Text(
                          visibleLabel,
                          style: labelStyle.copyWith(color: color),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textScaler: TextScaler.noScaling,
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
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
}
