import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/providers/instance/active_instance_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:riverpod/src/framework.dart' show Override;

import '../../../../../../helpers/test_l10n.dart';
import 'premium_store_test_app.dart';

const InstanceRuntimeConfig _branded = InstanceRuntimeConfig(
  productName: 'Example',
  premiumProductName: 'Neon',
  selfHosted: false,
  stripeEnabled: true,
  emailsEnabled: true,
  voiceEnabled: true,
  presignedAttachmentUploads: true,
  gifEnabled: true,
  blueskyEnabled: true,
  gifAttributionRequired: false,
  singleCommunity: false,
  directMessagesDisabled: false,
  registrationClosed: false,
  adminRegistrationUrlsEnabled: false,
  collectDateOfBirth: true,
);

Future<void> _pump(
  WidgetTester tester,
  List<Override> overrides, {
  InstanceRuntimeConfig config = InstanceRuntimeConfig.defaults,
}) async {
  tester.view
    ..physicalSize = const Size(1280, 900)
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final ScrollController controller = ScrollController();
  addTearDown(controller.dispose);
  await tester.pumpWidget(
    premiumStoreTestApp(
      brightness: Brightness.dark,
      controller: controller,
      overrides: overrides,
      config: config,
    ),
  );
  await tester.pump();
}

void main() {
  testWidgets('the founder note shows on the official instance', (
    WidgetTester tester,
  ) async {
    await _pump(tester, [
      isActiveInstanceOfficialProvider.overrideWithValue(true),
    ]);
    expect(find.text(testL10n.premiumPageAboutCompany), findsOneWidget);
    expect(find.text(testL10n.premiumPageAboutFounderRole), findsOneWidget);
  });

  testWidgets('the founder note stays off other instances', (
    WidgetTester tester,
  ) async {
    await _pump(tester, [
      isActiveInstanceOfficialProvider.overrideWithValue(false),
    ]);
    expect(find.text(testL10n.premiumPageAboutCompany), findsNothing);
    expect(find.text(testL10n.premiumPageAboutFounderRole), findsNothing);
  });

  testWidgets('sections use the instance product names', (
    WidgetTester tester,
  ) async {
    await _pump(tester, [
      isActiveInstanceOfficialProvider.overrideWithValue(false),
    ], config: _branded);
    expect(find.text(testL10n.premiumPageAddsTitle('Neon')), findsOneWidget);
    expect(find.text(testL10n.premiumPageFreeNoBoosts('Neon')), findsOneWidget);
    expect(
      find.text(testL10n.premiumPageSummaryLead('Example')),
      findsOneWidget,
    );
  });
}
