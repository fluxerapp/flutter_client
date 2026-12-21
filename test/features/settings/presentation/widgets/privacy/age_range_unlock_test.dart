import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fluxer_app/core/age/declared_age_range_provider.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_layout_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_text_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme.dart';
import 'package:fluxer_app/core/theme/themes/dark.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/privacy/age_range_unlock.dart';
import 'package:fluxer_app/features/shell/providers/user/current_user_private_provider.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

import '../../../../../helpers/test_l10n.dart';

const String _userId = 'user-1';

class _User extends CurrentUserPrivateRead {
  _User({required this.matureContentUnlocked, required this.nsfwAllowed});

  final bool matureContentUnlocked;
  final bool nsfwAllowed;

  @override
  UserPrivateResponse? build(String accountUserId) {
    return UserPrivateResponse.fromJson(<String, Object?>{
      'id': _userId,
      'username': 'tester',
      'discriminator': '0001',
      'flags': 0,
      'is_staff': false,
      'acls': <String>[],
      'traits': <String>[],
      'mfa_enabled': false,
      'verified': true,
      'has_verified_phone': false,
      'premium_will_cancel': false,
      'premium_badge_hidden': false,
      'premium_badge_masked': false,
      'premium_badge_timestamp_hidden': false,
      'premium_badge_sequence_hidden': false,
      'premium_purchase_disabled': false,
      'premium_enabled_override': false,
      'premium_discriminator': false,
      'premium_perks_disabled': false,
      'required_actions': <String>[],
      'nsfw_allowed': nsfwAllowed,
      'has_dismissed_premium_onboarding': false,
      'has_ever_purchased': false,
      'has_unread_gift_inventory': false,
      'unread_gift_inventory_count': 0,
      'used_mobile_client': true,
      'mature_content_unlocked': matureContentUnlocked,
    });
  }
}

class _Unlock extends DeclaredAgeUnlock {
  _Unlock(this._result);

  final DeclaredAgeUnlockResult? _result;

  @override
  DeclaredAgeUnlockResult? build() => _result;
}

Widget _app({
  bool supported = true,
  bool nsfwAllowed = true,
  bool matureContentUnlocked = false,
  DeclaredAgeReport? report,
  DeclaredAgeUnlockResult? result,
}) {
  final colorTheme = buildDarkColorTheme();
  final ProviderContainer container = ProviderContainer(
    overrides: [
      declaredAgeReportingSupportedProvider.overrideWithValue(supported),
      currentUserIdProvider.overrideWithValue(_userId),
      currentUserPrivateReadProvider(_userId).overrideWith(
        () => _User(
          matureContentUnlocked: matureContentUnlocked,
          nsfwAllowed: nsfwAllowed,
        ),
      ),
      declaredAgeUnlockProvider.overrideWith(() => _Unlock(result)),
      declaredAgeRequirementProvider.overrideWith(
        (Ref ref) => (available: true, required: false),
      ),
      declaredAgeReportProvider.overrideWithValue(report),
    ],
  );
  addTearDown(container.dispose);
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      locale: kTestLocale,
      localizationsDelegates: fluxerLocalizationsDelegates,
      supportedLocales: FluxerLocalizations.supportedLocales,
      theme: buildFluxerTheme(
        colorTheme: colorTheme,
        textTheme: FluxerTextTheme.fromColors(colorTheme),
        layoutTheme: FluxerLayoutTheme.scaled(),
      ),
      home: const Scaffold(body: PrivacyAgeRangeUnlock()),
    ),
  );
}

void main() {
  testWidgets('offers the setting on fluxer.com wherever the viewer is', (
    WidgetTester tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    await tester.pumpWidget(_app());
    await tester.pumpAndSettle();

    expect(find.text(testL10n.matureMediaBlurSkipTitle), findsOneWidget);
    expect(find.text(testL10n.matureMediaBlurSkipBody), findsOneWidget);
    expect(find.text(testL10n.matureMediaBlurSkipHelpLink), findsOneWidget);
    expect(find.text(testL10n.matureMediaBlurSkipButton), findsOneWidget);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('shows nothing on a self-hosted instance', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(supported: false));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.matureMediaBlurSkipButton), findsNothing);
    expect(find.text(testL10n.matureMediaBlurSkipHelpLink), findsNothing);
  });

  testWidgets('shows nothing to an account under 18', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(nsfwAllowed: false));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.matureMediaBlurSkipButton), findsNothing);
  });

  testWidgets('shows the server message for an unverified source', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _app(
        result: (
          report: DeclaredAgeReport.adult,
          outcome: DeclaredAgeUnlockOutcome.sourceNotVerified,
          serverMessage: 'Verify your age with Google first.',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Verify your age with Google first.'), findsOneWidget);
    expect(find.text(testL10n.matureMediaBlurSkipFailed), findsNothing);
  });

  testWidgets('explains an unverified source without a server message', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _app(
        result: (
          report: DeclaredAgeReport.adult,
          outcome: DeclaredAgeUnlockOutcome.sourceNotVerified,
          serverMessage: null,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.text(testL10n.matureMediaBlurSkipSourceNotVerified),
      findsOneWidget,
    );
  });

  for (final (DeclaredAgeUnlockOutcome outcome, String Function() hint)
      in <(DeclaredAgeUnlockOutcome, String Function())>[
        (
          DeclaredAgeUnlockOutcome.declined,
          () => testL10n.ageRangeUnlockDeclined,
        ),
        (
          DeclaredAgeUnlockOutcome.unavailable,
          () => testL10n.ageRangeUnlockUnavailableGoogle,
        ),
        (
          DeclaredAgeUnlockOutcome.notNeeded,
          () => testL10n.ageRangeUnlockNotNeeded,
        ),
        (
          DeclaredAgeUnlockOutcome.deviceNotTrusted,
          () => testL10n.ageRangeUnlockDeviceNotTrusted,
        ),
        (
          DeclaredAgeUnlockOutcome.refused,
          () => testL10n.matureMediaBlurSkipFailed,
        ),
        (
          DeclaredAgeUnlockOutcome.failed,
          () => testL10n.matureMediaBlurSkipFailed,
        ),
      ]) {
    testWidgets(
      'announces a hint on Android when the outcome is ${outcome.name}',
      (WidgetTester tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        final SemanticsHandle semantics = tester.ensureSemantics();
        await tester.pumpWidget(
          _app(result: (report: null, outcome: outcome, serverMessage: null)),
        );
        await tester.pumpAndSettle();

        expect(find.text(hint()), findsOneWidget);
        expect(
          tester.getSemantics(find.text(hint())),
          matchesSemantics(label: hint(), isLiveRegion: true),
        );
        expect(find.text(testL10n.matureMediaBlurSkipButton), findsOneWidget);
        semantics.dispose();
        debugDefaultTargetPlatformOverride = null;
      },
    );
  }

  testWidgets(
    'shows the generic failure on iOS when the outcome is unavailable',
    (WidgetTester tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      await tester.pumpWidget(
        _app(
          result: (
            report: null,
            outcome: DeclaredAgeUnlockOutcome.unavailable,
            serverMessage: null,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text(testL10n.matureMediaBlurSkipFailed), findsOneWidget);
      expect(find.text(testL10n.ageRangeUnlockUnavailableGoogle), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    },
  );

  testWidgets('shows nothing once the server reports an adult', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(matureContentUnlocked: true));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.matureMediaBlurSkipButton), findsNothing);
  });

  testWidgets('says an age range under 18 stays on the device', (
    WidgetTester tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    await tester.pumpWidget(_app(report: DeclaredAgeReport.minor));
    await tester.pumpAndSettle();

    expect(find.text(testL10n.ageRangeUnlockUnderAdultGoogle), findsOneWidget);
    expect(find.text(testL10n.matureMediaBlurSkipButton), findsNothing);
    debugDefaultTargetPlatformOverride = null;
  });
}
