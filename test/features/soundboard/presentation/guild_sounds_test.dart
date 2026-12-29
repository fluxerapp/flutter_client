import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/settings/providers/guild/expression_limits_provider.dart';
import 'package:fluxer_app/features/settings/providers/guild/settings_tab_providers.dart';
import 'package:fluxer_app/features/settings/utils/guild/expression_limits.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/presentation/sheets/edit_sheet.dart';
import 'package:fluxer_app/features/soundboard/presentation/sheets/trim_sheet.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/settings/guild_sounds.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_library_provider.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

import '../../../helpers/soundboard_harness.dart';
import '../../../helpers/test_account_user_id.dart';
import '../../../helpers/test_l10n.dart';

class _Library extends GuildSoundLibrary {
  static final List<String> log = <String>[];
  static Object? error;

  @override
  Future<List<SoundboardSound>> build(String guildId) async =>
      const <SoundboardSound>[
        SoundboardSound(
          id: '1',
          name: 'Airhorn',
          userId: kTestAccountUserId,
          userName: 'robin',
        ),
        SoundboardSound(id: '2', name: 'Boing', userId: 'other'),
        SoundboardSound(id: '3', name: 'Spare', available: false),
      ];

  Future<void> _record(String entry) async {
    log.add(entry);
    if (error case final Object error) {
      throw Exception(error);
    }
  }

  @override
  Future<void> create(SoundFields fields, Uint8List ogg) =>
      _record('create ${fields.name} ${fields.volume} ${ogg.length}');

  @override
  Future<void> edit(String soundId, SoundFields fields) => _record(
    'edit $soundId ${fields.name} ${fields.emojiId} ${fields.emojiName}',
  );

  @override
  Future<void> delete(String soundId) => _record('delete $soundId');
}

void main() {
  late SoundboardHarness harness;

  setUp(() {
    harness = SoundboardHarness();
    _Library.log.clear();
    _Library.error = null;
  });

  Future<void> pump(
    WidgetTester tester,
    Widget child, {
    int permissions = PermissionBits.manageExpressions,
    bool touch = false,
    SoundClip? clip,
  }) => harness.pump(
    tester,
    child,
    touch: touch,
    overrides: [
      guildSoundLibraryProvider('g1').overrideWith(_Library.new),
      guildSettingsPermissionsProvider('g1').overrideWithValue(permissions),
      guildExpressionLimitsProvider('g1').overrideWith(
        (ref) => const GuildExpressionLimits(
          maxEmojis: 1,
          maxStickers: 1,
          maxSounds: 3,
          emojiMaxSizeBytes: 1,
          stickerMaxSizeBytes: 1,
        ),
      ),
      soundSourceProvider.overrideWithValue((Uint8List bytes) async {
        if (bytes.isNotEmpty) {
          throw StateError('broken');
        }
        return clip == null
            ? null
            : SoundSource(clip: clip, waveform: clip.waveform(10));
      }),
    ],
  );

  FluxerButton button(WidgetTester tester, String label) =>
      tester.widget<FluxerButton>(find.widgetWithText(FluxerButton, label));

  group('list', () {
    const SoundboardGuildSettings page = SoundboardGuildSettings(guildId: 'g1');

    testWidgets('shows who added a sound and deletes after asking', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await pump(tester, page);
      expect(find.text(testL10n.soundboardAddedBy('robin')), findsOneWidget);
      expect(find.text(testL10n.soundboardOverSlots), findsOneWidget);
      await tester.tap(
        find.bySemanticsLabel(testL10n.soundboardDeleteSoundLabel('Boing')),
      );
      await tester.pumpAndSettle();
      expect(
        find.text(testL10n.soundboardDeleteDescription('Boing')),
        findsOneWidget,
      );
      expect(_Library.log, isEmpty);
      await tester.tap(find.widgetWithText(FluxerButton, testL10n.delete));
      await tester.pumpAndSettle();
      expect(_Library.log, <String>['delete 2']);
      semantics.dispose();
    });

    testWidgets('creators change only their own sounds', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await pump(
        tester,
        page,
        permissions: PermissionBits.createExpressions,
        touch: true,
      );
      Finder edit(String name) =>
          find.bySemanticsLabel(testL10n.soundboardEditSoundLabel(name));
      expect(edit('Airhorn'), findsOneWidget);
      expect(edit('Boing'), findsNothing);
      expect(edit('Spare'), findsNothing);
      semantics.dispose();
    });

    testWidgets('on phones a tap on the row plays the sound', (
      WidgetTester tester,
    ) async {
      await pump(tester, page, touch: true);
      await tester.tap(find.text('Boing'));
      await tester.pump();
      expect(harness.previewed, <String>['2']);
    });

    testWidgets('a full soundboard explains itself', (
      WidgetTester tester,
    ) async {
      await pump(
        tester,
        page,
        permissions:
            PermissionBits.manageExpressions | PermissionBits.createExpressions,
      );
      await tester.tap(find.text(testL10n.soundboardUpload));
      await tester.pumpAndSettle();
      expect(find.text(testL10n.soundboardNoSlotsTitle), findsOneWidget);
    });
  });

  group('edit form', () {
    SoundClip clip() => SoundClip(samples: Int16List(4800), channels: 1);

    testWidgets('uploads a trimmed sound', (WidgetTester tester) async {
      await pump(
        tester,
        SoundEditForm(
          guildId: 'g1',
          target: NewSound(
            sound: (clip: clip(), ogg: Uint8List(7)),
            suggestedName: 'x',
          ),
        ),
      );
      expect(button(tester, testL10n.soundboardUploadAction).onPressed, isNull);
      await tester.enterText(find.byType(TextField), ' Horn ');
      await tester.pump();
      await tester.tap(find.text(testL10n.soundboardPreview));
      await tester.pump();
      expect(harness.played, hasLength(1));
      await tester.tap(find.text(testL10n.soundboardUploadAction));
      await tester.pumpAndSettle();
      expect(_Library.log, <String>['create Horn 1.0 7']);
    });

    testWidgets('fits above the keyboard on a small phone', (
      WidgetTester tester,
    ) async {
      await pump(
        tester,
        const Align(
          alignment: Alignment.topCenter,
          child: SizedBox(
            height: 300,
            child: SoundEditForm(
              guildId: 'g1',
              target: ExistingSound(SoundboardSound(id: '1', name: 'Airhorn')),
            ),
          ),
        ),
        touch: true,
      );
      expect(tester.takeException(), isNull);
      expect(tester.getBottomLeft(find.text(testL10n.save)).dy, lessThan(300));
    });

    testWidgets('sends only the id of a custom emoji', (
      WidgetTester tester,
    ) async {
      await pump(
        tester,
        const SoundEditForm(
          guildId: 'g1',
          target: ExistingSound(
            SoundboardSound(
              id: '1',
              name: 'Airhorn',
              emojiId: '55',
              emojiName: 'horn',
            ),
          ),
        ),
      );
      await tester.tap(find.text(testL10n.save));
      await tester.pumpAndSettle();
      expect(_Library.log, <String>['edit 1 Airhorn 55 null']);
    });

    testWidgets('stays open when saving fails', (WidgetTester tester) async {
      _Library.error = 'no';
      await pump(
        tester,
        const SoundEditForm(
          guildId: 'g1',
          target: ExistingSound(
            SoundboardSound(id: '1', name: 'Airhorn', emojiName: '🎺'),
          ),
        ),
      );
      await tester.tap(find.text(testL10n.soundboardRemoveEmoji));
      await tester.pump();
      await tester.tap(find.text(testL10n.save));
      await tester.pump();
      expect(_Library.log, <String>['edit 1 Airhorn null null']);
      expect(button(tester, testL10n.save).onPressed, isNotNull);
      await tester.pumpAndSettle(const Duration(seconds: 5));
    });
  });

  group('trim form', () {
    final SoundClip long = SoundClip(
      channels: 1,
      samples: Int16List.fromList(<int>[
        for (int at = 0; at < 48000 * 9; at++)
          (math.sin(at / 40) * 20000).round(),
      ]),
    );
    final Widget form = SoundTrimForm(fileName: 'a.wav', bytes: Uint8List(0));

    testWidgets('drags, steps and plays the selection', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle semantics = tester.ensureSemantics();
      await pump(tester, form, clip: long);
      String seconds(String value) => testL10n.soundboardTrimSeconds(value);
      Finder range(String start, String end) =>
          find.text(testL10n.soundboardTrimRange(seconds(start), seconds(end)));
      expect(range('0.00', '5.20'), findsOneWidget);

      final Finder end = find.bySemanticsLabel(testL10n.soundboardTrimEnd);
      tester.semantics.decrease(
        find.semantics.byLabel(testL10n.soundboardTrimEnd),
      );
      await tester.pump();
      expect(range('0.00', '5.15'), findsOneWidget);
      await tester.drag(end, const Offset(-200, 0));
      await tester.pump();
      expect(range('0.00', '5.15'), findsNothing);

      await tester.tap(find.text(testL10n.soundboardTrimPlay));
      await tester.pump();
      expect(harness.played.single.$1.duration, lessThan(long.duration));
      expect(find.text(testL10n.uiPause), findsOneWidget);
      await tester.pumpAndSettle();
      expect(find.text(testL10n.soundboardTrimPlay), findsOneWidget);
      expect(harness.playbacks.single.stopped, isTrue);
      semantics.dispose();
    });

    testWidgets('a file that is not audio cannot be used', (
      WidgetTester tester,
    ) async {
      await pump(tester, form);
      expect(find.text(testL10n.soundboardTrimDecodeFailed), findsOneWidget);
      await pump(
        tester,
        SoundTrimForm(
          key: UniqueKey(),
          fileName: 'broken.wav',
          bytes: Uint8List(1),
        ),
      );
      expect(find.text(testL10n.soundboardTrimDecodeFailed), findsOneWidget);
      expect(button(tester, testL10n.soundboardTrimUse).onPressed, isNull);
    });
  });
}
