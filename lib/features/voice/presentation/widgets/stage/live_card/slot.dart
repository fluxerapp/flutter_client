import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/input_hold/fluxer_held_until_input.dart';
import 'package:fluxer_app/features/voice/domain/stage_instance.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_candidate.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_dismissal_state.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_kind.dart';
import 'package:fluxer_app/features/voice/domain/stage_live_card_view.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_card/live_card.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_dismissals_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_live_card_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/features/voice/utils/stage/live_card_pick.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageLiveSlot extends ConsumerStatefulWidget {
  const VoiceStageLiveSlot({
    required this.guildId,
    this.onShownChanged,
    super.key,
  });

  final String guildId;
  final ValueChanged<bool>? onShownChanged;

  static const double inset = 6;

  static double extentOf(TextScaler scaler) =>
      VoiceStageLiveCard.heightOf(scaler) + inset * 2;

  @override
  ConsumerState<VoiceStageLiveSlot> createState() => _VoiceStageLiveSlotState();
}

class _VoiceStageLiveSlotState extends ConsumerState<VoiceStageLiveSlot>
    with SingleTickerProviderStateMixin {
  static const Curve _kCurve = Cubic(0.2, 0, 0, 1);

  late final AnimationController _appear = AnimationController(
    vsync: this,
    value: 1,
  );
  StageInstance? _remembered;
  StageLiveCardView? _rendered;
  bool? _shown;
  bool _reportedShown = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _appear.duration = context.motion.panel;
  }

  @override
  void didUpdateWidget(VoiceStageLiveSlot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.guildId != widget.guildId) {
      _remembered = null;
      _rendered = null;
    }
  }

  @override
  void dispose() {
    _appear.dispose();
    super.dispose();
  }

  bool _atTop(BuildContext context) {
    final ScrollPosition? position = Scrollable.maybeOf(context)?.position;
    return position == null ||
        !position.hasPixels ||
        position.pixels <= position.minScrollExtent;
  }

  void _syncShown(BuildContext context, bool shown) {
    final bool? previous = _shown;
    if (shown != previous) {
      _shown = shown;
      if (previous != null &&
          !MediaQuery.disableAnimationsOf(context) &&
          _atTop(context)) {
        _appear.forward(from: 0);
      } else {
        _appear.value = 1;
      }
    }
    if (shown == _reportedShown) {
      return;
    }
    _reportedShown = shown;
    final ValueChanged<bool>? onShownChanged = widget.onShownChanged;
    if (onShownChanged != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _reportedShown == shown) {
          onShownChanged(shown);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final String guildId = widget.guildId;
    final bool enabled = ref.watch(stageGuildEnabledProvider(guildId));
    final String? connected = enabled
        ? ref.watch(stageLiveCardConnectedProvider(guildId))
        : null;
    final StageLiveCardCandidate? live = enabled
        ? ref.watch(stageLiveCardProvider(guildId))
        : null;
    final String? connectionId = ref.watch(
      voiceSessionProvider.select(
        (VoiceSessionState s) => s.activeConnectionId,
      ),
    );
    final (List<String>, List<String>) dismissed = ref.watch(
      stageLiveCardDismissalsProvider.select(
        (StageLiveCardDismissalState s) => (s.remembered, s.session),
      ),
    );
    bool isDismissed(String key) =>
        dismissed.$1.contains(key) || dismissed.$2.contains(key);
    final StageInstance? remembered = enabled ? _remembered : null;
    final ({StageLiveCardView? desired, bool forgetRemembered}) resolved =
        resolveStageLiveCard(
          live: live,
          remembered: remembered,
          connectedChannelId: connected,
          connectionId: connectionId,
          isDismissed: isDismissed,
          canView: (String channelId) =>
              ref.watch(stageLiveCardCanViewProvider(channelId)),
          hasEnded: (String channelId) =>
              ref.watch(stageHasEndedProvider(channelId)),
          isLive: (String channelId) => ref.watch(stageLiveProvider(channelId)),
        );
    if (resolved.forgetRemembered) {
      _remembered = null;
    }
    final StageLiveCardView? desired = resolved.desired;
    final StageLiveCardView? rendered = _rendered;
    final bool renderedVisible =
        rendered != null &&
        ref.watch(stageLiveCardCanViewProvider(rendered.channelId));
    final bool hiddenHeld =
        desired == null && rendered != null && isDismissed(rendered.dismissKey);
    return FluxerHeldUntilInput(
      value: desired?.key,
      immediate: !hiddenHeld,
      builder: (BuildContext context, Object? shownKey) {
        StageLiveCardView? card;
        bool current = false;
        if (shownKey != null && desired != null && desired.key == shownKey) {
          card = desired;
          current = true;
          _rendered = desired;
          if (live != null && desired.kind == StageLiveCardKind.live) {
            _remembered = live.instance;
          }
        } else if (shownKey != null && renderedVisible) {
          card = rendered;
        }
        _syncShown(context, card != null);
        final StageLiveCardView? shownCard = card;
        return AnimatedBuilder(
          animation: _appear,
          builder: (BuildContext context, Widget? child) {
            final double t = _kCurve.transform(_appear.value);
            final double full = VoiceStageLiveSlot.extentOf(
              MediaQuery.textScalerOf(context),
            );
            return SliverPersistentHeader(
              pinned: true,
              delegate: _LiveSlotDelegate(
                extent: full * ((_shown ?? false) ? t : 1 - t),
                fullExtent: full,
                background: context.colors.backgroundSecondary,
                blocking: _appear.isAnimating,
                child: child,
              ),
            );
          },
          child: shownCard == null
              ? null
              : VoiceStageLiveCard(
                  key: ValueKey<String>(shownCard.channelId),
                  guildId: guildId,
                  view: shownCard,
                  hidden: !current && isDismissed(shownCard.dismissKey),
                ),
        );
      },
    );
  }
}

class _LiveSlotDelegate extends SliverPersistentHeaderDelegate {
  const _LiveSlotDelegate({
    required this.extent,
    required this.fullExtent,
    required this.background,
    required this.blocking,
    required this.child,
  });

  final double extent;
  final double fullExtent;
  final Color background;
  final bool blocking;
  final Widget? child;

  static const double _kShadowRamp = 16;
  static const Color _kShadowNear = Color(0x1A000000);
  static const Color _kShadowFar = Color(0x26000000);

  @override
  double get minExtent => extent;

  @override
  double get maxExtent => extent;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final Widget? child = this.child;
    if (child == null || extent <= 0) {
      return const SizedBox.shrink();
    }
    final double t = (shrinkOffset / _kShadowRamp).clamp(0, 1);
    return IgnorePointer(
      ignoring: blocking,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background,
          boxShadow: t == 0
              ? null
              : <BoxShadow>[
                  BoxShadow(
                    color: _kShadowFar.withValues(alpha: _kShadowFar.a * t),
                    offset: Offset(0, 2 * t),
                    blurRadius: 4 * t,
                  ),
                  BoxShadow(
                    color: _kShadowNear.withValues(alpha: _kShadowNear.a * t),
                    offset: Offset(0, t),
                    blurRadius: 2 * t,
                  ),
                ],
        ),
        child: ClipRect(
          child: OverflowBox(
            alignment: Alignment.bottomCenter,
            minHeight: fullExtent,
            maxHeight: fullExtent,
            child: Padding(
              padding: const EdgeInsets.all(VoiceStageLiveSlot.inset),
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(_LiveSlotDelegate oldDelegate) =>
      oldDelegate.extent != extent ||
      oldDelegate.fullExtent != fullExtent ||
      oldDelegate.background != background ||
      oldDelegate.blocking != blocking ||
      oldDelegate.child != child;
}
