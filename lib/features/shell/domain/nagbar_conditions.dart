class NagbarConditions {
  const NagbarConditions({
    required this.canShowCorruptedInstallation,
    required this.canShowScheduledMaintenance,
    required this.userIsUnclaimed,
    required this.userNeedsVerification,
    required this.canShowAccountLimited,
    required this.canShowPremiumExpired,
    required this.canShowPremiumGracePeriod,
    required this.canShowVoiceSessionRestore,
    required this.canShowPremiumOnboarding,
    required this.canShowGiftInventory,
    required this.canShowGuildMembershipCta,
    required this.canShowVisionaryMfa,
    required this.canShowPushNotification,
    required this.canShowLinuxInputAccess,
    required this.canShowDesktopDownload,
    required this.canShowSoftwareEncoder,
    required this.canShowStreamerMode,
    this.canShowStageSpeakerInvite = false,
  });

  final bool canShowCorruptedInstallation;
  final bool canShowScheduledMaintenance;
  final bool userIsUnclaimed;
  final bool userNeedsVerification;
  final bool canShowAccountLimited;
  final bool canShowPremiumExpired;
  final bool canShowPremiumGracePeriod;
  final bool canShowVoiceSessionRestore;
  final bool canShowPremiumOnboarding;
  final bool canShowGiftInventory;
  final bool canShowGuildMembershipCta;
  final bool canShowVisionaryMfa;
  final bool canShowPushNotification;
  final bool canShowLinuxInputAccess;
  final bool canShowDesktopDownload;
  final bool canShowSoftwareEncoder;
  final bool canShowStreamerMode;
  final bool canShowStageSpeakerInvite;
}
