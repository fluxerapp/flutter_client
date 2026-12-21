import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/age/declared_age_range_provider.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/shell/providers/user/current_user_private_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

const String ageRangeUnlockHelpUrl = 'https://fluxer.com/help/mature-content';

bool _offered(WidgetRef ref) {
  if (!ref.watch(declaredAgeReportingSupportedProvider)) {
    return false;
  }
  final String? userId = accountUserIdOrNull(ref, watch: true);
  if (userId == null) {
    return false;
  }
  final UserPrivateResponse? user = ref.watch(
    currentUserPrivateReadProvider(userId),
  );
  if (user == null ||
      !user.nsfwAllowed ||
      (user.matureContentUnlocked ?? false)) {
    return false;
  }
  return ref.watch(declaredAgeRequirementProvider).value?.available ?? false;
}

class PrivacyAgeRangeUnlock extends ConsumerWidget {
  const PrivacyAgeRangeUnlock({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!_offered(ref)) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool google = defaultTargetPlatform == TargetPlatform.android;
    final TextStyle style = context.textStyles.bodySmall.copyWith(
      color: context.colors.textSecondary,
    );
    final DeclaredAgeReport? report = ref.watch(declaredAgeReportProvider);
    if (report == DeclaredAgeReport.minor ||
        report == DeclaredAgeReport.underMinimum) {
      return Text(
        google
            ? l10n.ageRangeUnlockUnderAdultGoogle
            : l10n.ageRangeUnlockUnderAdult,
        style: style,
      );
    }
    final DeclaredAgeUnlockResult? result = ref.watch(
      declaredAgeUnlockProvider,
    );
    final String? hint = switch (result?.outcome) {
      DeclaredAgeUnlockOutcome.notInstalledFromPlay =>
        l10n.matureMediaBlurSkipInstallFromPlayHint,
      DeclaredAgeUnlockOutcome.playStoreActionRequired =>
        l10n.matureMediaBlurSkipFinishInPlayHint,
      DeclaredAgeUnlockOutcome.failed ||
      DeclaredAgeUnlockOutcome.refused => l10n.matureMediaBlurSkipFailed,
      DeclaredAgeUnlockOutcome.sourceNotVerified =>
        result?.serverMessage ?? l10n.matureMediaBlurSkipSourceNotVerified,
      DeclaredAgeUnlockOutcome.dateOfBirthRequired =>
        l10n.ageRangeUnlockDateOfBirthRequired,
      DeclaredAgeUnlockOutcome.declined => l10n.ageRangeUnlockDeclined,
      DeclaredAgeUnlockOutcome.unavailable =>
        google
            ? l10n.ageRangeUnlockUnavailableGoogle
            : l10n.matureMediaBlurSkipFailed,
      DeclaredAgeUnlockOutcome.notNeeded => l10n.ageRangeUnlockNotNeeded,
      DeclaredAgeUnlockOutcome.deviceNotTrusted =>
        l10n.ageRangeUnlockDeviceNotTrusted,
      DeclaredAgeUnlockOutcome.sent ||
      DeclaredAgeUnlockOutcome.underAdult ||
      null => null,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.matureMediaBlurSkipTitle,
          style: context.textStyles.bodyMedium.copyWith(
            color: context.colors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: context.layout.s1),
        Text(
          google
              ? l10n.matureMediaBlurSkipBodyGoogle
              : l10n.matureMediaBlurSkipBody,
          style: style,
        ),
        SizedBox(height: context.layout.s2),
        FluxerTextLink(
          text: l10n.matureMediaBlurSkipHelpLink,
          url: ageRangeUnlockHelpUrl,
          style: context.textStyles.bodySmall,
        ),
        SizedBox(height: context.layout.s3),
        FluxerButton.secondary(
          label: l10n.matureMediaBlurSkipButton,
          onPressedAsync: () =>
              ref.read(declaredAgeUnlockProvider.notifier).unlock(),
        ),
        if (hint != null) ...[
          SizedBox(height: context.layout.s2),
          Semantics(liveRegion: true, child: Text(hint, style: style)),
        ],
      ],
    );
  }
}
