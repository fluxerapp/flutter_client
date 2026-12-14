import 'package:fluxer_app/features/mature_content/domain/mature_content_types.dart';

MatureAccess resolveMatureAccess({
  required bool serverAllowsMature,
  required bool deviceDeclaredMinor,
  required bool appStorePolicy,
  required bool iosOptIn,
}) {
  if (!serverAllowsMature || deviceDeclaredMinor) {
    return MatureAccess.minor;
  }
  if (appStorePolicy && !iosOptIn) {
    return MatureAccess.appLocked;
  }
  return MatureAccess.allowed;
}

bool resolveInAppShowLocked({
  required bool appStorePolicy,
  required bool serverAllowsMature,
  required bool deviceDeclaredMinor,
  required bool iosOptIn,
}) {
  return appStorePolicy &&
      !(serverAllowsMature && !deviceDeclaredMinor && iosOptIn);
}

ResolvedMatureGateContext groupDmMatureGateContext(String channelId) {
  return ResolvedMatureGateContext(
    channelId: channelId,
    categoryId: null,
    guildId: null,
    effectiveMatureContent: true,
    effectiveWarningLevel: contentWarningLevelInherit,
    effectiveWarningText: null,
    scope: MatureContentAgreementScope.channel,
    scopeId: channelId,
  );
}

MatureContentGateReason matureGateReasonForAccess(MatureAccess access) {
  return switch (access) {
    MatureAccess.allowed => MatureContentGateReason.none,
    MatureAccess.minor => MatureContentGateReason.minorBlocked,
    MatureAccess.appLocked => MatureContentGateReason.appLocked,
  };
}
