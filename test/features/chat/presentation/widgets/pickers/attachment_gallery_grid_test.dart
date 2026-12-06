import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/data/attachment_gallery_source.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/attachment_gallery_grid.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

import '../../../../../helpers/test_l10n.dart';

void main() {
  testWidgets('camera tile and gallery selection respond to taps', (
    tester,
  ) async {
    final List<String> tapped = <String>[];
    int cameraTaps = 0;
    final ScrollController scrollController = ScrollController();
    addTearDown(scrollController.dispose);

    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(
          body: AttachmentGalleryGrid(
            items: const <AttachmentGalleryItem>[
              AttachmentGalleryItem(id: 'photo-1', isVideo: false),
              AttachmentGalleryItem(
                id: 'vid-1',
                isVideo: true,
                duration: Duration(seconds: 12),
              ),
            ],
            selectedAssetIds: const <String>{'photo-1'},
            thumbnailLoader: (String id) async => Uint8List(0),
            onCameraPressed: () => cameraTaps += 1,
            onAssetPressed: (AttachmentGalleryItem item) => tapped.add(item.id),
            scrollController: scrollController,
          ),
        ),
      ),
    );
    await tester.pump();

    await tester.tap(find.byIcon(PhosphorIconsFill.camera));
    await tester.tap(find.text('0:12'));
    expect(cameraTaps, 1);
    expect(tapped, <String>['vid-1']);
    expect(find.byIcon(PhosphorIconsBold.check), findsOneWidget);
  });

  testWidgets('gallery cells announce type, length, position and check', (
    tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    final ScrollController scrollController = ScrollController();
    addTearDown(scrollController.dispose);

    final colorTheme = buildDarkColorTheme();
    await tester.pumpWidget(
      MaterialApp(
        locale: kTestLocale,
        localizationsDelegates: fluxerLocalizationsDelegates,
        supportedLocales: FluxerLocalizations.supportedLocales,
        theme: buildFluxerTheme(
          colorTheme: colorTheme,
          textTheme: FluxerTextTheme.fromColors(colorTheme),
          layoutTheme: FluxerLayoutTheme.scaled(),
        ),
        home: Scaffold(
          body: AttachmentGalleryGrid(
            items: const <AttachmentGalleryItem>[
              AttachmentGalleryItem(id: 'photo-1', isVideo: false),
              AttachmentGalleryItem(
                id: 'vid-1',
                isVideo: true,
                duration: Duration(seconds: 12),
              ),
            ],
            selectedAssetIds: const <String>{'photo-1'},
            thumbnailLoader: (String id) async => Uint8List(0),
            onCameraPressed: () {},
            onAssetPressed: (_) {},
            scrollController: scrollController,
          ),
        ),
      ),
    );
    await tester.pump();

    expect(
      tester.getSemantics(find.bySemanticsLabel('Photo, 1 of 2')),
      isSemantics(
        label: 'Photo, 1 of 2',
        isButton: true,
        hasCheckedState: true,
        isChecked: true,
        isSelected: false,
        hasTapAction: true,
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Video, 0:12, 2 of 2')),
      isSemantics(
        label: 'Video, 0:12, 2 of 2',
        isButton: true,
        hasCheckedState: true,
        isChecked: false,
        isSelected: false,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });
}
