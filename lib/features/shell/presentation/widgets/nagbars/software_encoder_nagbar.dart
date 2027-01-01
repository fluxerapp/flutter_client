import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/platform/fluxer_platform.dart';
import 'package:fluxer_app/features/settings/providers/preferences/voice_settings_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/nagbars/nagbar_widget.dart';
import 'package:fluxer_app/features/ui/nagbar/fluxer_nagbar.dart';
import 'package:fluxer_app/features/ui/nagbar/fluxer_nagbar_button.dart';
import 'package:fluxer_app/features/ui/nagbar/fluxer_nagbar_content.dart';
import 'package:fluxer_app/features/voice/providers/call_notices_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

class SoftwareEncoderNagbar extends ConsumerWidget implements NagbarWidget {
  const SoftwareEncoderNagbar({super.key});

  static const Color _kBackground = Color(0xFFB45309);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final EngineVideoCodec? codec = ref.watch(
      callNoticesProvider.select(
        (CallNotices notices) => notices.softwareEncoder,
      ),
    );
    if (codec == null) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool isMobile = isMobileLayout(context);
    final VoidCallback dismiss = ref
        .read(callNoticesProvider.notifier)
        .dismissSoftwareEncoder;
    return FluxerNagbar(
      isMobile: isMobile,
      backgroundColor: _kBackground,
      textColor: Colors.white,
      dismissible: true,
      onDismiss: dismiss,
      child: FluxerNagbarContent(
        isMobile: isMobile,
        message: isFluxerNativeMobileOs
            ? l10n.voiceSoftwareEncoderPhone(codec.label)
            : l10n.voiceSoftwareEncoder(codec.label),
        onDismiss: dismiss,
        actions: FluxerNagbarButton(
          isMobile: isMobile,
          label: l10n.publishNudgeHideForever,
          onPressed: () {
            unawaited(
              ref
                  .read(voiceSettingsProvider.notifier)
                  .setWarnAboutSoftwareEncoder(value: false),
            );
            dismiss();
          },
        ),
      ),
    );
  }
}
