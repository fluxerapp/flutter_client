import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/search_input.dart';
import 'package:fluxer_app/features/chat/utils/composer/expression_grid_navigation.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/picker/grid.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/picker/section_title.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/picker/sound_button.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/picker_model_provider.dart';
import 'package:fluxer_app/features/soundboard/services/playback.dart';
import 'package:fluxer_app/features/soundboard/utils/grid_layout.dart';
import 'package:fluxer_app/features/soundboard/utils/send_block_label.dart';
import 'package:fluxer_app/features/soundboard/utils/send_sound.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class SoundboardPicker extends ConsumerStatefulWidget {
  static const double _kWidth = 416;
  static const double _kMaxHeight = 448;
  static const double _kScreenMargin = 32;
  static const double _kPopoutMargin = 128;
  static const double _kEmbeddedMargin = 192;
  static const double _kRadius = 8;
  static const int _kColumns = 3;
  static const double _kRowHeight = 36;
  static const double _kGap = 6;
  static const double _kSectionGap = 12;
  static const double _kTitleSize = 12;
  static const double _kTitleInset = 4;
  static const double _kSmallSize = 13;
  static const double _kLineHeight = 1.5;

  const SoundboardPicker({this.embedded = false, super.key});

  final bool embedded;

  @override
  ConsumerState<SoundboardPicker> createState() => _SoundboardPickerState();
}

class _SoundboardPickerState extends ConsumerState<SoundboardPicker> {
  final ScrollController _scroll = ScrollController();
  final SoundGridCache _grid = SoundGridCache();
  String _query = '';
  ExpressionGridPosition? _selection;

  @override
  void initState() {
    super.initState();
    ref.listenManual(soundPickerGuildsProvider, (_, SoundGuildIds guilds) {
      ref.read(guildSoundsProvider.notifier).request(guilds.ids);
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _search(String query) => setState(() {
    _query = query;
    _selection = null;
  });

  void _select(ExpressionGridPosition position) {
    if (_selection != position) {
      setState(() => _selection = position);
    }
  }

  void _send(SoundboardSound sound) =>
      unawaited(sendSound(context, ref, sound));

  KeyEventResult _handleKey(SoundGridLayout layout, KeyEvent event) {
    final ExpressionGridKeyResult? result = resolveExpressionGridKey(
      event: event,
      rowLengths: <int>[
        for (final SoundGridRow row in layout.rows) row.entries.length,
      ],
      current: _selection,
    );
    switch (result) {
      case null:
        return KeyEventResult.ignored;
      case ExpressionGridMove(:final ExpressionGridPosition position):
        _select(position);
        final SoundGridRow row = layout.rows[position.row];
        ensureExpressionGridRowVisible(
          _scroll,
          top: row.top,
          height: row.extent,
        );
      case ExpressionGridPick(:final ExpressionGridPosition position):
        final SoundPickerEntry entry =
            layout.rows[position.row].entries[position.column];
        if (entry.sendable) {
          _send(entry.sound);
        }
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FluxerColorTheme colors = context.colors;
    final TextScaler scaler = MediaQuery.textScalerOf(context);
    final SoundPickerModel model = ref.watch(soundPickerModelProvider);
    final SoundGridMetrics metrics = (
      columns: SoundboardPicker._kColumns,
      rowHeight: math.max(
        SoundboardPicker._kRowHeight,
        scaler.scale(SoundButton.kFontSize) * SoundboardPicker._kLineHeight,
      ),
      gap: SoundboardPicker._kGap,
      titleHeight:
          scaler.scale(SoundboardPicker._kTitleSize) *
          SoundboardPicker._kLineHeight,
      titleGap: SoundboardPicker._kGap,
      sectionGap: SoundboardPicker._kSectionGap,
    );
    final SoundGridLayout layout = _grid.layoutOf(model, _query, metrics);
    final bool embedded = widget.embedded;
    final TextStyle small = context.textStyles.bodySmall.copyWith(
      fontSize: SoundboardPicker._kSmallSize,
      height: SoundboardPicker._kLineHeight,
      color: colors.textTertiary,
    );
    final String? notice = soundSendBlockLabel(l10n, model.sendBlock);
    final Widget body = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (!embedded)
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: Semantics(
              header: true,
              child: Text(
                l10n.soundboardTitle,
                style: context.textStyles.heading.copyWith(
                  fontSize: 15,
                  height: SoundboardPicker._kLineHeight,
                  fontWeight: FontWeight.w600,
                  color: colors.textPrimary,
                ),
              ),
            ),
          ),
        if (notice != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
            child: Semantics(
              liveRegion: true,
              child: Text(notice, style: small),
            ),
          ),
        Padding(
          padding: embedded
              ? const EdgeInsets.only(bottom: 10)
              : const EdgeInsets.fromLTRB(10, 0, 10, 10),
          child: PickerSearchInput.inline(
            hintText: l10n.soundboardSearch,
            autofocus: true,
            onChanged: _search,
          ),
        ),
        Flexible(
          child: layout.rows.isEmpty
              ? Padding(
                  padding: EdgeInsets.fromLTRB(
                    embedded ? 4 : 14,
                    8,
                    embedded ? 4 : 14,
                    embedded ? 8 : 20,
                  ),
                  child: Text(
                    _query.trim().isEmpty
                        ? l10n.soundboardEmpty
                        : l10n.soundboardNoResults,
                    style: small,
                  ),
                )
              : SoundGrid(
                  layout: layout,
                  metrics: metrics,
                  controller: _scroll,
                  shrinkWrap: true,
                  padding: embedded
                      ? EdgeInsets.zero
                      : const EdgeInsets.fromLTRB(10, 0, 10, 12),
                  titleBuilder: (BuildContext context, String? guildId) =>
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: SoundboardPicker._kTitleInset,
                        ),
                        child: SoundSectionTitle(
                          guildId: guildId,
                          style: context.textStyles.bodySmall.copyWith(
                            fontSize: SoundboardPicker._kTitleSize,
                            height: SoundboardPicker._kLineHeight,
                            fontWeight: FontWeight.w600,
                            color: colors.textPrimaryMuted,
                          ),
                        ),
                      ),
                  cellBuilder:
                      (BuildContext context, SoundGridRow row, int column) {
                        final SoundPickerEntry entry = row.entries[column];
                        final ExpressionGridPosition position =
                            ExpressionGridPosition(row.index, column);
                        return SoundButton(
                          key: ValueKey<String>(entry.sound.id),
                          entry: entry,
                          selected: _selection == position,
                          onHover: () => _select(position),
                          onSend: () => _send(entry.sound),
                          onPreview: () => unawaited(
                            ref
                                .read(soundboardPlaybackProvider)
                                .preview(entry.sound.id, entry.sound.volume),
                          ),
                        );
                      },
                ),
        ),
      ],
    );
    final Size screen = MediaQuery.sizeOf(context);
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (FocusNode node, KeyEvent event) => _handleKey(layout, event),
      child: Semantics(
        container: true,
        explicitChildNodes: true,
        label: l10n.soundboardTitle,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: embedded
                ? double.infinity
                : math.min(
                    SoundboardPicker._kWidth,
                    screen.width - SoundboardPicker._kScreenMargin,
                  ),
            maxHeight: math.min(
              SoundboardPicker._kMaxHeight,
              math.max(
                0,
                screen.height -
                    (embedded
                        ? SoundboardPicker._kEmbeddedMargin
                        : SoundboardPicker._kPopoutMargin),
              ),
            ),
          ),
          child: embedded
              ? body
              : DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.backgroundPrimary,
                    borderRadius: BorderRadius.circular(
                      SoundboardPicker._kRadius,
                    ),
                    boxShadow: const <BoxShadow>[
                      BoxShadow(
                        color: Color(0x33000000),
                        blurRadius: 16,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        SoundboardPicker._kRadius,
                      ),
                      border: Border.all(
                        color: colors.backgroundModifierAccent,
                      ),
                    ),
                    child: Material(
                      type: MaterialType.transparency,
                      child: body,
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
