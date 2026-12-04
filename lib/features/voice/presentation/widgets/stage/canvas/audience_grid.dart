import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/voice/domain/stage_audience.dart';
import 'package:fluxer_app/features/voice/domain/stage_layout_metrics.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/audience_cell.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/enter_fade.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/canvas/skeleton_cell.dart';
import 'package:fluxer_app/features/voice/providers/stage_audience_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/audience_ranges.dart';
import 'package:fluxer_app/features/voice/utils/stage/layout.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class VoiceStageAudienceGrid extends ConsumerStatefulWidget {
  const VoiceStageAudienceGrid({
    required this.guildId,
    required this.channelId,
    required this.scroll,
    required this.metrics,
    required this.top,
    required this.slots,
    required this.viewportHeight,
    required this.speakerIds,
    required this.selfId,
    super.key,
  });

  final String guildId;
  final String channelId;
  final ScrollController scroll;
  final StageLayoutMetrics metrics;
  final double top;
  final int slots;
  final double viewportHeight;
  final Set<String> speakerIds;
  final String? selfId;

  @override
  ConsumerState<VoiceStageAudienceGrid> createState() =>
      _VoiceStageAudienceGridState();
}

class _VoiceStageAudienceGridState extends ConsumerState<VoiceStageAudienceGrid>
    with SingleTickerProviderStateMixin {
  static const Duration _kRangeDelay = Duration(milliseconds: 150);
  static const Duration _kPulse = Duration(milliseconds: 1200);
  static const double _kPulseMinOpacity = 0.55;

  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: _kPulse,
  );
  late final Animation<double> _skeletonOpacity = Tween<double>(
    begin: 1,
    end: _kPulseMinOpacity,
  ).animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut));
  (int, int) _range = (0, -1);
  (int, int)? _sentRange;
  Timer? _rangeTimer;
  bool _scrolled = false;

  @override
  void initState() {
    super.initState();
    widget.scroll.addListener(_onScroll);
    _updateRange();
  }

  @override
  void didUpdateWidget(VoiceStageAudienceGrid oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scroll != widget.scroll) {
      oldWidget.scroll.removeListener(_onScroll);
      widget.scroll.addListener(_onScroll);
    }
    if (oldWidget.channelId != widget.channelId) {
      _sentRange = null;
    }
    _updateRange();
  }

  @override
  void dispose() {
    widget.scroll.removeListener(_onScroll);
    _rangeTimer?.cancel();
    _pulse.dispose();
    super.dispose();
  }

  (int, int) _visibleRange() => visibleStageAudienceRange(
    metrics: widget.metrics,
    firstRowTop: widget.top,
    scrollTop: widget.scroll.hasClients ? widget.scroll.offset : 0,
    viewportHeight: widget.viewportHeight,
    slots: widget.slots,
  );

  bool _updateRange() {
    final (int, int) next = _visibleRange();
    if (next == _range) {
      return false;
    }
    _range = next;
    _scheduleSync(next);
    return true;
  }

  void _onScroll() {
    if (_updateRange()) {
      setState(() => _scrolled = true);
    }
  }

  void _scheduleSync((int, int) range) {
    _rangeTimer?.cancel();
    _rangeTimer = Timer(_sentRange == null ? Duration.zero : _kRangeDelay, () {
      if (!mounted || _sentRange == range) {
        return;
      }
      _sentRange = range;
      ref
          .read(stageAudienceProvider(readAccountUserId(ref)).notifier)
          .setAudienceRanges(
            widget.channelId,
            buildStageAudienceRanges(
              math.max(0, range.$1),
              math.max(0, range.$2),
            ),
          );
    });
  }

  void _syncPulse({required bool needed}) {
    if (needed && !MediaQuery.disableAnimationsOf(context)) {
      if (!_pulse.isAnimating) {
        _pulse.repeat(reverse: true);
      }
    } else if (_pulse.isAnimating) {
      _pulse.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final StageAudienceList? list = ref.watch(
      stageAudienceListProvider(widget.channelId),
    );
    final bool animateEnter = !_scrolled;
    _scrolled = false;
    final Duration move = context.motion.normal;
    final Curve curve = context.motion.emphasizedCurve;
    final Set<String> placed = <String>{};
    bool skeletons = false;
    Rect? loadingRect;
    final List<Widget> children = <Widget>[];
    for (int index = _range.$1; index <= _range.$2; index++) {
      final StageAudienceRow? row = list?.rowAt(index);
      if (row != null && widget.speakerIds.contains(row.userId)) {
        continue;
      }
      final StageAudienceRow? shown =
          row != null && placed.add(row.connectionId) ? row : null;
      skeletons |= shown == null;
      final Rect rect = placeStageAudience(
        metrics: widget.metrics,
        firstRowTop: 0,
        index: index,
      );
      if (shown == null) {
        loadingRect ??= rect;
      }
      children.add(
        AnimatedPositioned.fromRect(
          key: ValueKey<String>(
            shown == null
                ? 'skeleton-$index'
                : 'audience-${shown.connectionId}',
          ),
          duration: move,
          curve: curve,
          rect: rect,
          child: shown == null
              ? VoiceStageSkeletonCell(opacity: _skeletonOpacity)
              : VoiceStageEnterFade(
                  animate: animateEnter,
                  child: VoiceStageAudienceCell(
                    guildId: widget.guildId,
                    channelId: widget.channelId,
                    row: shown,
                    isSelf: shown.userId == widget.selfId,
                  ),
                ),
        ),
      );
    }
    _syncPulse(needed: skeletons);
    final Rect? loading = loadingRect;
    if (loading != null) {
      children.add(
        Positioned.fromRect(
          key: const ValueKey<String>('loading'),
          rect: loading,
          child: Semantics(
            container: true,
            label: FluxerLocalizations.of(context).stageA11yLoadingListeners,
            child: const SizedBox.expand(),
          ),
        ),
      );
    }
    return Stack(clipBehavior: Clip.none, children: children);
  }
}
