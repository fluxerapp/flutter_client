import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/message_mention.dart';
import 'package:fluxer_app/features/guilds/providers/self_assignable_roles_provider.dart';
import 'package:fluxer_app/material_ui.dart';

import '../../../../../helpers/test_l10n.dart';

Widget _app({required bool visible}) {
  final colorTheme = buildDarkColorTheme();
  return ProviderScope(
    overrides: [
      selfAssignableRolesEntryVisibleProvider.overrideWith(
        (ref, guildId) => visible,
      ),
    ],
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: const Scaffold(
        body: Center(child: GuildNavigationMention(guildId: '100')),
      ),
    ),
  );
}

void main() {
  testWidgets('announces an interactive roles mention as a button', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(_app(visible: true));
    await tester.pumpAndSettle();

    expect(
      tester.getSemantics(
        find.bySemanticsLabel(testL10n.selfAssignableRolesPageTitle),
      ),
      isSemantics(
        label: testL10n.selfAssignableRolesPageTitle,
        hint: testL10n.selfAssignableRolesPageLinkHint,
        isButton: true,
        hasTapAction: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('announces a plain label when the page is unavailable', (
    WidgetTester tester,
  ) async {
    final SemanticsHandle handle = tester.ensureSemantics();
    await tester.pumpWidget(_app(visible: false));
    await tester.pumpAndSettle();

    expect(
      tester.getSemantics(
        find.bySemanticsLabel(testL10n.selfAssignableRolesPageTitle),
      ),
      isSemantics(
        label: testL10n.selfAssignableRolesPageTitle,
        isButton: false,
        hasTapAction: false,
      ),
    );
    handle.dispose();
  });
}
