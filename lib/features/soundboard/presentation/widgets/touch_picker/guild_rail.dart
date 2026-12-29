import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/touch_picker/guild_icon.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/utils/grid_layout.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';

class SoundGuildRail extends ConsumerStatefulWidget {
  static const double kHeight = 48;
  static const double _kJumpInset = 20;
  static const double _kInset = 8;
  static const double _kRadius = 14;

  const SoundGuildRail({
    required this.titles,
    required this.controller,
    super.key,
  });

  final List<SoundGridTitle> titles;
  final ScrollController controller;

  @override
  ConsumerState<SoundGuildRail> createState() => _SoundGuildRailState();
}

class _SoundGuildRailState extends ConsumerState<SoundGuildRail> {
  final Map<String?, GlobalKey> _keys = <String?, GlobalKey>{};
  int _current = 0;
  bool _jumping = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_follow);
  }

  @override
  void didUpdateWidget(SoundGuildRail oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_follow);
      widget.controller.addListener(_follow);
    }
    _current = math.min(_current, widget.titles.length - 1);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_follow);
    super.dispose();
  }

  void _follow() {
    if (_jumping || !widget.controller.hasClients) {
      return;
    }
    final ScrollPosition position = widget.controller.position;
    final int last = widget.titles.length - 1;
    final int reached = position.pixels >= position.maxScrollExtent
        ? last
        : widget.titles.lastIndexWhere(
            (SoundGridTitle title) =>
                title.top <= position.pixels + SoundGuildRail._kJumpInset,
          );
    _select(position.maxScrollExtent <= 0 ? 0 : reached.clamp(0, last));
  }

  void _select(int index) {
    if (index == _current) {
      return;
    }
    setState(() => _current = index);
    final BuildContext? button =
        _keys[widget.titles[index].guildId]?.currentContext;
    if (button != null) {
      Scrollable.ensureVisible(
        button,
        alignment: 0.5,
        duration: context.motion.normal,
        curve: context.motion.curve,
      );
    }
  }

  Future<void> _jump(int index) async {
    FluxerHaptics.selection();
    final ScrollController controller = widget.controller;
    final double top = index == 0
        ? 0
        : widget.titles[index].top + SoundGuildRail._kJumpInset;
    final Duration duration = context.motion.slow;
    final double target = top.clamp(0, controller.position.maxScrollExtent);
    _jumping = true;
    _select(index);
    if (duration <= Duration.zero) {
      controller.jumpTo(target);
    } else {
      await controller.animateTo(
        target,
        duration: duration,
        curve: context.motion.emphasizedCurve,
      );
    }
    _jumping = false;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final Map<String, String> names = <String, String>{
      for (final Guild guild in ref.watch(soundboardGuildsProvider))
        guild.id: guild.name,
    };
    return SizedBox(
      height: SoundGuildRail.kHeight,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: SoundGuildRail._kInset),
        child: Row(
          children: <Widget>[
            for (final (int index, SoundGridTitle title)
                in widget.titles.indexed)
              FluxerTappable(
                key: _keys.putIfAbsent(title.guildId, GlobalKey.new),
                onTap: () => unawaited(_jump(index)),
                selected: index == _current,
                semanticLabel:
                    names[title.guildId] ?? l10n.soundboardDefaultSounds,
                minSize: const Size.square(SoundGuildRail.kHeight),
                focusRingRadius: BorderRadius.circular(SoundGuildRail._kRadius),
                builder: (BuildContext context, Set<WidgetState> states) =>
                    _RailIcon(
                      guildId: title.guildId,
                      selected: index == _current,
                    ),
              ),
          ],
        ),
      ),
    );
  }
}

class _RailIcon extends StatelessWidget {
  static const double _kIconSize = 32;
  static const double _kGap = 5;
  static const Size _kMark = Size(16, 3);
  static const double _kRestingOpacity = 0.55;

  const _RailIcon({required this.guildId, required this.selected});

  final String? guildId;
  final bool selected;

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    opacity: selected ? 1 : _kRestingOpacity,
    duration: context.motion.normal,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: _kGap,
      children: <Widget>[
        SoundGuildIcon(guildId: guildId, size: _kIconSize),
        AnimatedContainer(
          duration: context.motion.normal,
          curve: context.motion.curve,
          width: selected ? _kMark.width : 0,
          height: _kMark.height,
          decoration: BoxDecoration(
            color: context.colors.textPrimary,
            borderRadius: BorderRadius.circular(_kMark.height),
          ),
        ),
      ],
    ),
  );
}
