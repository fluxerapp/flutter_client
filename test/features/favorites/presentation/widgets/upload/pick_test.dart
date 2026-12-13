import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/features/favorites/presentation/widgets/upload/pick.dart';
import 'package:fluxer_app/features/favorites/providers/rollout_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_upload_source_sheet.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/pump_fluxer_app.dart';
import '../../../../../helpers/test_l10n.dart';

Future<void> _pumpButton(
  WidgetTester tester,
  VoidCallback Function(BuildContext) onPressed,
) => tester.pumpWidget(
  pumpFluxerApp(
    overrides: [favoritesEnabledProvider.overrideWithValue(true)],
    child: Builder(
      builder: (BuildContext context) => Center(
        child: TextButton(
          onPressed: onPressed(context),
          child: const Text('upload'),
        ),
      ),
    ),
  ),
);

void main() {
  for (final TargetPlatform platform in <TargetPlatform>[
    TargetPlatform.iOS,
    TargetPlatform.android,
  ]) {
    testWidgets('on ${platform.name} upload asks for the gallery or files', (
      WidgetTester tester,
    ) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await _pumpButton(
        tester,
        (BuildContext context) =>
            () => unawaited(pickFavoriteUploads(context)),
      );
      await tester.tap(find.text('upload'));
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.text(testL10n.chatAttachmentSourceGallery), findsOneWidget);
      expect(find.text(testL10n.chatAttachmentSourceBrowse), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });
  }

  testWidgets('the source sheet returns the chosen source', (
    WidgetTester tester,
  ) async {
    final Completer<FluxerUploadSource?> chosen =
        Completer<FluxerUploadSource?>();
    await _pumpButton(
      tester,
      (BuildContext context) =>
          () => unawaited(
            showFluxerUploadSourceSheet(context).then(chosen.complete),
          ),
    );
    await tester.tap(find.text('upload'));
    await tester.pump(const Duration(milliseconds: 600));
    await tester.tap(find.text(testL10n.chatAttachmentSourceGallery));
    await tester.pump(const Duration(milliseconds: 600));
    expect(await chosen.future, FluxerUploadSource.gallery);
  });
}
