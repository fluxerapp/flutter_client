import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';
import 'package:fluxer_app/features/mature_content/utils/mature_access_utils.dart';

MatureMediaPolicy resolveMatureMediaPolicy({
  required bool isMatureMedia,
  required ClientSensitiveMediaFilterLevel filterLevel,
  required MatureContentGateReason mediaGateReason,
  required bool showLocked,
  bool regionBlur = false,
}) {
  if (!isMatureMedia) {
    return MatureMediaPolicy.none;
  }
  final bool isFilterBlur = filterLevel == ClientSensitiveMediaFilterLevel.blur;
  final bool isFilterBlock =
      filterLevel == ClientSensitiveMediaFilterLevel.block;
  final bool isGateBlur = mediaGateReason != MatureContentGateReason.none;
  final bool isRevealableBlur = isFilterBlur || regionBlur;
  final bool canReveal = isRevealableBlur && !isGateBlur && !showLocked;
  final bool shouldBlur = isGateBlur || isRevealableBlur;
  return MatureMediaPolicy(
    shouldBlur: shouldBlur,
    shouldBlock: isFilterBlock,
    canReveal: canReveal,
    appLocked: showLocked && shouldBlur,
  );
}

MatureContentGateReason resolveMediaGateReason({
  required MatureAccess access,
  required bool effectiveMatureContent,
}) {
  if (!effectiveMatureContent) {
    return MatureContentGateReason.none;
  }
  return matureGateReasonForAccess(access);
}

bool isMatureGuildClosed({
  required ResolvedMatureGateContext context,
  required MatureAccess access,
}) {
  return context.guildMatureContent && access == MatureAccess.minor;
}

bool hasMatureContentAgreement({
  required MatureContentAgreementsState agreements,
  required ResolvedMatureGateContext context,
}) {
  switch (context.scope) {
    case MatureContentAgreementScope.guild:
      final String? guildId = context.scopeId ?? context.guildId;
      return guildId != null && agreements.agreedGuildIds.contains(guildId);
    case MatureContentAgreementScope.category:
      final String? categoryId = context.scopeId ?? context.categoryId;
      return categoryId != null &&
          agreements.agreedCategoryIds.contains(categoryId);
    case MatureContentAgreementScope.channel:
      final String? channelId = context.scopeId ?? context.channelId;
      return channelId != null &&
          agreements.agreedChannelIds.contains(channelId);
  }
}

MatureContentGateReason resolveChannelGateReason({
  required ResolvedMatureGateContext context,
  required MatureAccess access,
  required MatureContentAgreementsState agreements,
  bool allowInAppConsent = true,
}) {
  if (isMatureGuildClosed(context: context, access: access)) {
    return MatureContentGateReason.minorBlocked;
  }
  final bool hasWarning =
      context.effectiveWarningLevel == contentWarningLevelContentWarning;
  if (!context.effectiveMatureContent && !hasWarning) {
    return MatureContentGateReason.none;
  }
  if (context.effectiveMatureContent && access != MatureAccess.allowed) {
    return matureGateReasonForAccess(access);
  }
  if (!agreements.isLoaded) {
    return _pendingConsentReason(allowInAppConsent: allowInAppConsent);
  }
  if (hasMatureContentAgreement(agreements: agreements, context: context)) {
    return MatureContentGateReason.none;
  }
  return _pendingConsentReason(allowInAppConsent: allowInAppConsent);
}

MatureContentGateReason _pendingConsentReason({
  required bool allowInAppConsent,
}) {
  return allowInAppConsent
      ? MatureContentGateReason.consentRequired
      : MatureContentGateReason.webOptInRequired;
}
