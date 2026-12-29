import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/features/ui/toggle_switch/fluxer_switch_control.dart';
import 'package:fluxer_app/features/ui/voice/panel_setting_row.dart';
import 'package:fluxer_app/features/voice/presentation/sheets/p2p_sheets.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/direct_status_text.dart';
import 'package:fluxer_app/features/voice/providers/direct_connection_provider.dart';
import 'package:fluxer_app/features/voice/providers/direct_consent_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_provider.dart';
import 'package:fluxer_app/features/voice/providers/session_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_voice_native/fluxer_voice_native.dart';

bool watchCanConnectDirectly(WidgetRef ref) => ref.watch(
  directConnectionProvider.select(
    (EngineDirect? direct) =>
        direct != null && direct.notice != EngineDirectNotice.unsupported,
  ),
);

class DirectControls extends ConsumerWidget {
  const DirectControls({this.compact = false, super.key});

  final bool compact;

  Future<void> _setAgreed(
    BuildContext context,
    WidgetRef ref,
    String channelId, {
    required bool agreed,
  }) async {
    final DirectConsent consent = ref.read(directConsentProvider.notifier)
      ..setAgreed(channelId, agreed: agreed);
    final bool mesh =
        ref.read(directConnectionProvider)?.mode == EngineDirectMode.mesh;
    if (agreed || !mesh) {
      return;
    }
    final VoiceSession session = ref.read(voiceSessionProvider.notifier);
    final MeshConsentChoice? choice = await showMeshConsentWithdrawnSheet(
      context,
    );
    switch (choice) {
      case MeshConsentChoice.restore:
        consent.setAgreed(channelId, agreed: true);
      case MeshConsentChoice.leave:
        await session.leaveVoice();
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String? channelId = ref.watch(
      voiceSessionProvider.select((VoiceSessionState s) => s.channelId),
    );
    if (channelId == null || !watchCanConnectDirectly(ref)) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final DirectConsentState consent = ref.watch(directConsentProvider);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        DirectStatusText(
          detailed: true,
          padding: compact
              ? const EdgeInsets.only(top: 12)
              : const EdgeInsets.fromLTRB(16, 12, 16, 0),
        ),
        _DirectSwitch(
          compact: compact,
          icon: PhosphorIconsFill.shareNetwork,
          label: l10n.voiceDirectConnectionLabel,
          description: l10n.voiceDirectConnectionDescription,
          value: consent.isAgreed(channelId),
          onChanged: (bool agreed) =>
              unawaited(_setAgreed(context, ref, channelId, agreed: agreed)),
        ),
        _DirectSwitch(
          compact: compact,
          icon: PhosphorIconsFill.shieldCheck,
          label: l10n.voiceDirectRelayOnlyLabel,
          description: l10n.voiceDirectRelayOnlyDescription,
          value: consent.relayOnly,
          onChanged: (bool relayOnly) => unawaited(
            ref
                .read(directConsentProvider.notifier)
                .setRelayOnly(relayOnly: relayOnly),
          ),
        ),
      ],
    );
  }
}

class _DirectSwitch extends StatelessWidget {
  const _DirectSwitch({
    required this.compact,
    required this.icon,
    required this.label,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  final bool compact;
  final PhosphorIconData icon;
  final String label;
  final String description;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    if (!compact) {
      return VoicePanelSettingSwitchRow(
        icon: icon,
        label: label,
        description: description,
        value: value,
        onChanged: onChanged,
      );
    }
    final colors = context.colors;
    final TextStyle style = context.textStyles.timestamp.copyWith(
      height: 16 / 12,
    );
    return FluxerTappable(
      onTap: () => onChanged(!value),
      semanticLabel: '$label. $description',
      toggled: value,
      excludeChildSemantics: true,
      builder: (BuildContext context, Set<WidgetState> states) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: <InlineSpan>[
                    TextSpan(
                      text: '$label\n',
                      style: TextStyle(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(text: description),
                  ],
                ),
                style: style.copyWith(color: colors.textSecondary),
              ),
            ),
            const SizedBox(width: 12),
            FluxerSwitchControl(value: value),
          ],
        ),
      ),
    );
  }
}
