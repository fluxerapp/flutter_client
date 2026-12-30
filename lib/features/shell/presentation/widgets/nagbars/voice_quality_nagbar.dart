import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/shell/presentation/widgets/nagbars/nagbar_widget.dart';
import 'package:fluxer_app/features/ui/nagbar/fluxer_nagbar.dart';
import 'package:fluxer_app/features/ui/nagbar/fluxer_nagbar_content.dart';
import 'package:fluxer_app/features/voice/providers/call_notices_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

class VoiceQualityNagbar extends ConsumerWidget implements NagbarWidget {
  const VoiceQualityNagbar({super.key});

  static const Color _kLowered = Color(0xFFB45309);
  static const Color _kRestored = Color(0xFF15803D);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final EngineQualityNotice? notice = ref.watch(
      callNoticesProvider.select((CallNotices notices) => notices.quality),
    );
    if (notice == null) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final bool isMobile = isMobileLayout(context);
    final VoidCallback dismiss = ref
        .read(callNoticesProvider.notifier)
        .dismissQuality;
    return FluxerNagbar(
      isMobile: isMobile,
      backgroundColor: notice == EngineQualityNotice.restored
          ? _kRestored
          : _kLowered,
      textColor: Colors.white,
      dismissible: true,
      onDismiss: dismiss,
      child: FluxerNagbarContent(
        isMobile: isMobile,
        message: switch (notice) {
          EngineQualityNotice.entitlement => l10n.voiceQualityEntitlement,
          EngineQualityNotice.channel => l10n.voiceQualityChannel,
          EngineQualityNotice.community => l10n.voiceQualityCommunity,
          EngineQualityNotice.staff => l10n.voiceQualityStaff(productName),
          EngineQualityNotice.nodeBusy => l10n.voiceQualityNodeBusy(
            productName,
          ),
          EngineQualityNotice.overLimit => l10n.voiceQualityOverLimit,
          EngineQualityNotice.restored => l10n.voiceQualityRestored,
        },
        onDismiss: dismiss,
      ),
    );
  }
}
