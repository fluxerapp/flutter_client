import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_viewers/viewers_card.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stream_viewers/viewers_sheet.dart';
import 'package:fluxer_app/features/voice/providers/stream_viewers_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/gateway.dart';

class VoiceStreamViewersAnchor extends StatefulWidget {
  const VoiceStreamViewersAnchor({
    required this.stream,
    required this.viewers,
    required this.builder,
    this.touchAlignment = Alignment.center,
    super.key,
  });

  final VoiceState stream;
  final StreamViewers viewers;
  final FluxerTappableBuilder builder;
  final AlignmentGeometry touchAlignment;

  @override
  State<VoiceStreamViewersAnchor> createState() =>
      _VoiceStreamViewersAnchorState();
}

class _VoiceStreamViewersAnchorState extends State<VoiceStreamViewersAnchor> {
  static const Duration _kOpenDelay = Duration(milliseconds: 200);
  static const Duration _kCloseDelay = Duration(milliseconds: 500);
  static const double _kGap = 8;
  static const double _kCardHeightMin = 120;

  bool _pinned = false;
  bool _busy = false;

  void _setPinned({required bool pinned}) {
    if (_pinned != pinned && mounted) {
      setState(() => _pinned = pinned);
    }
  }

  double _cardHeight() {
    final RenderObject? box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return VoiceStreamViewersCard.kMaxHeight;
    }
    final double bottom = box.localToGlobal(Offset(0, box.size.height)).dy;
    final double below = MediaQuery.sizeOf(context).height - bottom - _kGap * 2;
    return math.min(
      VoiceStreamViewersCard.kMaxHeight,
      math.max(below, _kCardHeightMin),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String label = FluxerLocalizations.of(
      context,
    ).voiceStreamViewersCount(widget.viewers.count);
    if (!usesDesktopPointerUi(context)) {
      return FluxerTappable(
        semanticLabel: label,
        excludeChildSemantics: true,
        onTap: () =>
            unawaited(showStreamViewersSheet(context, stream: widget.stream)),
        minSize: const Size.square(kMinInteractiveDimension),
        builder: (BuildContext context, Set<WidgetState> states) => Align(
          alignment: widget.touchAlignment,
          widthFactor: 1,
          heightFactor: 1,
          child: widget.builder(context, states),
        ),
      );
    }
    return TapRegion(
      groupId: this,
      onTapOutside: _busy ? null : (_) => _setPinned(pinned: false),
      child: CallbackShortcuts(
        bindings: <ShortcutActivator, VoidCallback>{
          if (_pinned)
            const SingleActivator(LogicalKeyboardKey.escape): () =>
                _setPinned(pinned: false),
        },
        child: FluxerHoverPopout(
          forceOpen: _pinned || _busy,
          openDelay: _kOpenDelay,
          closeDelay: _kCloseDelay,
          targetAnchor: Alignment.bottomLeft,
          followerAnchor: Alignment.topLeft,
          offset: const Offset(0, _kGap),
          popoutBuilder: (_, _) => TapRegion(
            groupId: this,
            child: VoiceStreamViewersCard(
              stream: widget.stream,
              viewers: widget.viewers,
              maxHeight: _cardHeight(),
              onBusyChanged: ({required bool busy}) {
                if (mounted) {
                  setState(() => _busy = busy);
                }
              },
            ),
          ),
          child: FluxerTappable(
            semanticLabel: label,
            excludeChildSemantics: true,
            expanded: _pinned,
            onTap: () => _setPinned(pinned: !_pinned),
            builder: widget.builder,
          ),
        ),
      ),
    );
  }
}
