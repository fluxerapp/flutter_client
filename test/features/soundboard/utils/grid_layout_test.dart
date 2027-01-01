import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/soundboard/domain/picker_model.dart';
import 'package:fluxer_app/features/soundboard/utils/grid_layout.dart';

import '../../../helpers/soundboard_harness.dart';

const SoundGridMetrics _metrics = (
  columns: 3,
  rowHeight: 36,
  gap: 6,
  titleHeight: 18,
  titleGap: 6,
  sectionGap: 12,
);

SoundPickerModel _model() => SoundPickerModel(
  sections: <SoundPickerSection>[
    SoundPickerSection(
      guildId: 'g1',
      entries: <SoundPickerEntry>[
        for (int at = 0; at < 4; at++) soundEntry('Horn $at'),
      ],
    ),
    SoundPickerSection(
      guildId: null,
      entries: <SoundPickerEntry>[soundEntry('Quack')],
    ),
  ],
);

void main() {
  test('places titles and rows below each other', () {
    final SoundGridLayout layout = SoundGridCache().layoutOf(
      _model(),
      '',
      _metrics,
    );
    expect(layout.items.map((SoundGridItem item) => item.top), <double>[
      0,
      24,
      66,
      102,
      138,
    ]);
    expect(layout.extent, 174);
    expect(
      layout.titles.map((SoundGridTitle title) => title.guildId),
      <String?>['g1', null],
    );
    expect(layout.rows.map((SoundGridRow row) => row.entries.length), <int>[
      3,
      1,
      1,
    ]);
  });

  test('is worked out again only when something changed', () {
    final SoundGridCache cache = SoundGridCache();
    final SoundPickerModel model = _model();
    final SoundGridLayout first = cache.layoutOf(model, '', _metrics);
    expect(cache.layoutOf(model, '', _metrics), same(first));
    final SoundGridLayout found = cache.layoutOf(model, 'quack', _metrics);
    expect(found.rows, hasLength(1));
    expect(cache.layoutOf(_model(), 'quack', _metrics), isNot(same(found)));
  });
}
