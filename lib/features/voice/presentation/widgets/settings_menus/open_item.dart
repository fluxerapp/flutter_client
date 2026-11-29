import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/deep_links/user_settings_deep_link.dart';
import 'package:fluxer_app/features/settings/domain/user_settings_section.dart';
import 'package:fluxer_app/features/settings/utils/user_settings/open_user_settings_deep_link.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/settings_menu_target.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

Future<void> openVoiceVideoSettings(
  BuildContext context,
  WidgetRef ref, {
  VoiceSettingsMenuTarget target = VoiceSettingsMenuTarget.all,
}) async {
  if (!context.mounted) {
    return;
  }
  await openUserSettingsDeepLink(
    context,
    ref,
    UserSettingsDeepLinkTarget(
      section: UserSettingsSection.audioAndVideo,
      tab: target == VoiceSettingsMenuTarget.all ? null : 'voice_video',
      fieldId: switch (target) {
        VoiceSettingsMenuTarget.audio => 'audio',
        VoiceSettingsMenuTarget.video => 'video',
        VoiceSettingsMenuTarget.all => null,
      },
    ),
  );
}

Widget voiceSettingsMenuItem(
  FluxerLocalizations l10n, {
  required VoidCallback close,
  required VoidCallback onOpen,
  VoiceSettingsMenuTarget target = VoiceSettingsMenuTarget.all,
}) {
  return FluxerMenuItem(
    label: switch (target) {
      VoiceSettingsMenuTarget.audio => l10n.voicePanelSettingsSectionTitle,
      VoiceSettingsMenuTarget.video => l10n.voiceMenuVideoSettings,
      VoiceSettingsMenuTarget.all => l10n.userSettingsNavAudioAndVideo,
    },
    icon: PhosphorIconsFill.gear,
    onPressed: () {
      close();
      onOpen();
    },
  );
}
