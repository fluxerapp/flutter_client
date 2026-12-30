import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/local_settings/device_flag_provider.dart';
import 'package:fluxer_app/core/local_settings/local_setting_keys.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/providers/engine_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

class PrivacyVoiceEncryptionSection extends ConsumerWidget {
  const PrivacyVoiceEncryptionSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(engineSupportedProvider)) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final savedIdentity = deviceFlagProvider(
      LocalSettingKeys.voiceSavedIdentity,
    );
    return FluxerSettingsSection(
      sectionId: 'voice-encryption',
      title: l10n.privacyVoiceEncryptionTitle,
      children: <Widget>[
        FluxerSettingsSubsection(
          children: <Widget>[
            FluxerSettingsSwitchGroup(
              children: <Widget>[
                FluxerSettingsSwitchItem.grouped(
                  label: l10n.privacySavedIdentityLabel,
                  description: l10n.privacySavedIdentityDescription(
                    ref.watch(
                      instanceRuntimeConfigProvider.select(
                        (config) => config.productName,
                      ),
                    ),
                  ),
                  value: ref.watch(savedIdentity),
                  onChanged: (bool value) =>
                      ref.read(savedIdentity.notifier).set(value: value),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
