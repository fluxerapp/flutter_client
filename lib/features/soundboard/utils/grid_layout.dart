import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';

typedef SoundGridMetrics = ({
  int columns,
  double rowHeight,
  double gap,
  double titleHeight,
  double titleGap,
  double sectionGap,
});

sealed class SoundGridItem {
  const SoundGridItem({required this.top, required this.extent});

  final double top;
  final double extent;
}

final class SoundGridTitle extends SoundGridItem {
  const SoundGridTitle({
    required this.guildId,
    required super.top,
    required super.extent,
  });

  final String? guildId;
}

final class SoundGridRow extends SoundGridItem {
  const SoundGridRow({
    required this.index,
    required this.entries,
    required super.top,
    required super.extent,
  });

  final int index;
  final List<SoundPickerEntry> entries;
}

class SoundGridLayout {
  factory SoundGridLayout({
    required List<SoundPickerSection> sections,
    required SoundGridMetrics metrics,
  }) {
    final List<SoundGridItem> items = <SoundGridItem>[];
    final List<SoundGridRow> rows = <SoundGridRow>[];
    double top = 0;
    for (final SoundPickerSection section in sections) {
      final double titleExtent =
          (items.isEmpty ? 0 : metrics.sectionGap) +
          metrics.titleHeight +
          metrics.titleGap;
      items.add(
        SoundGridTitle(guildId: section.guildId, top: top, extent: titleExtent),
      );
      top += titleExtent;
      for (int at = 0; at < section.entries.length; at += metrics.columns) {
        final int end = at + metrics.columns;
        final bool last = end >= section.entries.length;
        final SoundGridRow row = SoundGridRow(
          index: rows.length,
          entries: section.entries.sublist(
            at,
            last ? section.entries.length : end,
          ),
          top: top,
          extent: metrics.rowHeight + (last ? 0 : metrics.gap),
        );
        rows.add(row);
        items.add(row);
        top += row.extent;
      }
    }
    return SoundGridLayout._(items: items, rows: rows, extent: top);
  }

  SoundGridLayout._({
    required this.items,
    required this.rows,
    required this.extent,
  });

  final List<SoundGridItem> items;
  final List<SoundGridRow> rows;
  final double extent;

  late final List<SoundGridTitle> titles = items
      .whereType<SoundGridTitle>()
      .toList();
}

class SoundGridCache {
  SoundPickerModel? _model;
  String? _query;
  SoundGridMetrics? _metrics;
  late SoundGridLayout _layout;

  SoundGridLayout layoutOf(
    SoundPickerModel model,
    String query,
    SoundGridMetrics metrics,
  ) {
    if (!identical(model, _model) || query != _query || metrics != _metrics) {
      _model = model;
      _query = query;
      _metrics = metrics;
      _layout = SoundGridLayout(
        sections: model.search(query).sections,
        metrics: metrics,
      );
    }
    return _layout;
  }
}
