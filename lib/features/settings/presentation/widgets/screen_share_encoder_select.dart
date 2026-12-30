import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/ui/select/fluxer_select.dart';
import 'package:fluxer_app/features/voice/providers/engine_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

class ScreenShareEncoderSelect extends ConsumerWidget {
  const ScreenShareEncoderSelect({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool hardware =
        ref.watch(engineEncodesInHardwareProvider).value ?? true;
    return FluxerSelect<EngineEncoderPreference>(
      label: l10n.advancedSettingScreenShareEncoderLabel,
      description: hardware
          ? l10n.advancedSettingScreenShareEncoderDescription
          : l10n.advancedSettingScreenShareEncoderNoHardware,
      value: ref.watch(
        voiceSettingsProvider.select((state) => state.screenShareEncoder),
      ),
      items: [
        FluxerSelectItem(
          value: EngineEncoderPreference.automatic,
          label: l10n.advancedSettingScreenShareEncoderAutomatic,
        ),
        FluxerSelectItem(
          value: EngineEncoderPreference.hardware,
          label: l10n.advancedSettingScreenShareEncoderHardware,
        ),
        FluxerSelectItem(
          value: EngineEncoderPreference.software,
          label: l10n.advancedSettingScreenShareEncoderSoftware,
        ),
      ],
      onChanged: ref.read(voiceSettingsProvider.notifier).setScreenShareEncoder,
    );
  }
}
