import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/voice/utils/stage/speaker_line.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations_en.dart';

void main() {
  final FluxerLocalizationsEn l10n = FluxerLocalizationsEn();

  test('not live speaking line', () {
    expect(stageNotLiveSpeakingLine(l10n, <String>[]), '');
    expect(stageNotLiveSpeakingLine(l10n, <String>['Ann']), 'Ann is speaking');
    expect(
      stageNotLiveSpeakingLine(l10n, <String>['Ann', 'Bo']),
      'Ann and Bo are speaking',
    );
    expect(
      stageNotLiveSpeakingLine(l10n, <String>['Ann', 'Bo', 'Cy', 'Di']),
      'Ann, Bo and 2 others are speaking',
    );
  });

  test('speaker line and names', () {
    expect(stageSpeakerLine(l10n, <String>[]), 'Nobody is on stage');
    expect(stageSpeakerLine(l10n, <String>['Ann']), 'Ann');
    expect(stageSpeakerLine(l10n, <String>['Ann', 'Bo']), 'Ann and Bo');
    expect(
      stageSpeakerLine(l10n, <String>['Ann', 'Bo', 'Cy']),
      'Ann and 2 others',
    );
    expect(stageSpeakerNames(l10n, <String>[]), '');
    expect(stageSpeakerNames(l10n, <String>['Ann', 'Bo']), 'Ann and Bo');
  });

  test('prejoin lines', () {
    expect(stagePrejoinSummary(l10n, <String>['Ann']), 'Ann is on stage.');
    expect(
      stagePrejoinSummary(l10n, <String>['Ann', 'Bo']),
      '2 people are on stage.',
    );
  });
}
