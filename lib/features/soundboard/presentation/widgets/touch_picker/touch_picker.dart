import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/search_input.dart';
import 'package:fluxer_app/features/soundboard/domain/cooldown.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/picker/grid.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/picker/section_title.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/touch_picker/blocked_banner.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/touch_picker/guild_icon.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/touch_picker/guild_rail.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/touch_picker/sound_tile.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/touch_picker/status.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/picker_model_provider.dart';
import 'package:fluxer_app/features/soundboard/services/playback.dart';
import 'package:fluxer_app/features/soundboard/utils/grid_layout.dart';
import 'package:fluxer_app/features/soundboard/utils/send_sound.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/utils/fluxer_haptics.dart';

class SoundboardTouchPicker extends ConsumerStatefulWidget {
  static const double _kInset = 16;
  static const double _kGap = 8;
  static const double _kSectionGap = 20;
  static const double _kTitleIcon = 20;
  static const double _kTitleSize = 14;
  static const double _kLineHeight = 1.4;
  static const double _kMinTileWidth = 100;
  static const int _kMinColumns = 2;
  static const int _kRailSections = 3;
  static const double _kStatusInset = 40;

  const SoundboardTouchPicker({required this.scrollController, super.key});

  final ScrollController scrollController;

  @override
  ConsumerState<SoundboardTouchPicker> createState() =>
      _SoundboardTouchPickerState();
}

class _SoundboardTouchPickerState extends ConsumerState<SoundboardTouchPicker> {
  static const EdgeInsets _kSides = EdgeInsets.symmetric(
    horizontal: SoundboardTouchPicker._kInset,
  );

  final SoundGridCache _grid = SoundGridCache();
  String _query = '';
  String? _sent;
  int _sends = 0;
  String? _previewing;
  SoundPlayback? _preview;
  int _holds = 0;

  @override
  void initState() {
    super.initState();
    ref.listenManual(soundPickerGuildsProvider, (_, SoundGuildIds guilds) {
      ref.read(guildSoundsProvider.notifier).request(guilds.ids);
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    _preview?.stop();
    super.dispose();
  }

  void _search(String query) {
    setState(() => _query = query);
    if (widget.scrollController.hasClients) {
      widget.scrollController.jumpTo(0);
    }
  }

  void _tap(SoundPickerEntry entry, SoundSendBlock? block) {
    FluxerHaptics.light();
    if (entry.sendable) {
      setState(() {
        _sent = entry.sound.id;
        _sends++;
      });
      unawaited(sendSound(context, ref, entry.sound));
    } else if (!entry.playable && block == null) {
      ref
          .read(toastProvider.notifier)
          .show(
            FluxerToast(
              message: FluxerLocalizations.of(context).soundboardUnavailable,
            ),
          );
    }
  }

  Future<void> _hold(SoundboardSound sound) async {
    FluxerHaptics.medium();
    final int hold = ++_holds;
    _preview?.stop();
    _preview = null;
    setState(() => _previewing = sound.id);
    final SoundPlayback? playback = await ref
        .read(soundboardPlaybackProvider)
        .preview(sound.id, sound.volume);
    if (!mounted || hold != _holds) {
      playback?.stop();
      return;
    }
    _preview = playback;
    await playback?.ended;
    if (mounted && hold == _holds) {
      setState(() => _previewing = null);
    }
  }

  SoundGridMetrics _metricsFor(BuildContext context, double width) {
    final TextScaler scaler = MediaQuery.textScalerOf(context);
    const double gap = SoundboardTouchPicker._kGap;
    final double tileWidth = scaler.scale(SoundboardTouchPicker._kMinTileWidth);
    return (
      columns: math.max(
        SoundboardTouchPicker._kMinColumns,
        (width + gap) ~/ (tileWidth + gap),
      ),
      rowHeight: SoundTile.heightOf(context),
      gap: gap,
      titleHeight: math.max(
        SoundboardTouchPicker._kTitleIcon,
        scaler.scale(SoundboardTouchPicker._kTitleSize) *
            SoundboardTouchPicker._kLineHeight,
      ),
      titleGap: gap,
      sectionGap: SoundboardTouchPicker._kSectionGap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final SoundPickerModel model = ref.watch(soundPickerModelProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: _kSides,
          child: PickerSearchInput.inline(
            hintText: l10n.soundboardSearch,
            onChanged: _search,
          ),
        ),
        if (model.sendBlock case final SoundSendBlock block)
          Padding(
            padding: _kSides + const EdgeInsets.only(top: 12),
            child: SoundBlockedBanner(block: block),
          ),
        Expanded(
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) =>
                _buildSounds(
                  context,
                  model,
                  _metricsFor(
                    context,
                    constraints.maxWidth - _kSides.horizontal,
                  ),
                ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatus(FluxerLocalizations l10n) {
    final bool searching = _query.trim().isNotEmpty;
    return SingleChildScrollView(
      controller: widget.scrollController,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding:
          _kSides +
          const EdgeInsets.symmetric(
            vertical: SoundboardTouchPicker._kStatusInset,
          ),
      child: searching
          ? SoundPickerStatus(
              icon: PhosphorIconsBold.magnifyingGlass,
              text: l10n.soundboardNoResults,
            )
          : ref.watch(soundPickerLoadingProvider)
          ? const Center(child: FluxerLoadingSpinner())
          : SoundPickerStatus(
              icon: PhosphorIconsBold.waveform,
              text: l10n.soundboardEmpty,
            ),
    );
  }

  Widget _buildSounds(
    BuildContext context,
    SoundPickerModel model,
    SoundGridMetrics metrics,
  ) {
    final SoundGridLayout layout = _grid.layoutOf(model, _query, metrics);
    if (layout.rows.isEmpty) {
      return _buildStatus(FluxerLocalizations.of(context));
    }
    final bool rail =
        _query.trim().isEmpty &&
        layout.titles.length >= SoundboardTouchPicker._kRailSections;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (rail)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: SoundGuildRail(
              titles: layout.titles,
              controller: widget.scrollController,
            ),
          ),
        Expanded(
          child: _buildGrid(
            context,
            model: model,
            layout: layout,
            metrics: metrics,
            topPadding: rail ? 8 : 14,
          ),
        ),
      ],
    );
  }

  Widget _buildGrid(
    BuildContext context, {
    required SoundPickerModel model,
    required SoundGridLayout layout,
    required SoundGridMetrics metrics,
    required double topPadding,
  }) {
    final SoundCooldown? cooldown = ref.watch(activeSoundCooldownProvider);
    final TextStyle titleStyle = context.textStyles.bodySmall.copyWith(
      fontSize: SoundboardTouchPicker._kTitleSize,
      height: SoundboardTouchPicker._kLineHeight,
      fontWeight: FontWeight.w600,
      color: context.colors.textPrimary,
    );
    return SoundGrid(
      layout: layout,
      metrics: metrics,
      controller: widget.scrollController,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding:
          _kSides +
          EdgeInsets.only(
            top: topPadding,
            bottom:
                FluxerBottomSheet.scrollBottomPaddingOf(context) +
                SoundboardTouchPicker._kInset,
          ),
      titleBuilder: (BuildContext context, String? guildId) => Row(
        spacing: SoundboardTouchPicker._kGap,
        children: <Widget>[
          SoundGuildIcon(
            guildId: guildId,
            size: SoundboardTouchPicker._kTitleIcon,
          ),
          Expanded(
            child: SoundSectionTitle(guildId: guildId, style: titleStyle),
          ),
        ],
      ),
      cellBuilder: (BuildContext context, SoundGridRow row, int column) {
        final SoundPickerEntry entry = row.entries[column];
        return SoundTile(
          key: ValueKey<String>(entry.sound.id),
          entry: entry,
          previewing: _previewing == entry.sound.id,
          locked: !entry.playable && model.sendBlock == null,
          cooldown: _sent == entry.sound.id ? cooldown : null,
          sends: _sent == entry.sound.id ? _sends : 0,
          onTap: () => _tap(entry, model.sendBlock),
          onPreview: () => unawaited(_hold(entry.sound)),
        );
      },
    );
  }
}
