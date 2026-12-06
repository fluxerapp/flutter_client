import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/attachments/pending_upload/upload_toolbar.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../../helpers/test_l10n.dart';

Widget _wrap(Widget child) {
  final FluxerColorTheme colorTheme = buildDarkColorTheme();
  return MaterialApp(
    locale: kTestLocale,
    localizationsDelegates: fluxerLocalizationsDelegates,
    supportedLocales: FluxerLocalizations.supportedLocales,
    theme: buildFluxerTheme(
      colorTheme: colorTheme,
      textTheme: FluxerTextTheme.fromColors(colorTheme),
      layoutTheme: FluxerLayoutTheme.scaled(),
    ),
    home: Scaffold(body: Center(child: child)),
  );
}

void main() {
  testWidgets('spoiler is a toggle and remove names the file', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(
      _wrap(
        PendingUploadToolbar(
          isSpoiler: true,
          filename: 'report.pdf',
          onToggleSpoiler: () {},
          onEdit: () {},
          onRemove: () {},
        ),
      ),
    );
    await tester.pump();

    expect(
      tester.getSemantics(find.bySemanticsLabel('Mark as spoiler')),
      isSemantics(
        label: 'Mark as spoiler',
        isButton: true,
        hasToggledState: true,
        isToggled: true,
      ),
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Remove attachment')),
      isSemantics(
        label: 'Remove attachment',
        value: 'report.pdf',
        isButton: true,
      ),
    );
    handle.dispose();
  });
}
