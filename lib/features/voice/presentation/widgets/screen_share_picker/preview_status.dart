import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/instance/instance_runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/channels/providers/channel_providers.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/features/voice/domain/screen_share_preview_audience.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_provider.dart';
import 'package:fluxer_app/features/voice/providers/voice_session_state.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

ScreenSharePreviewAudience _watchAudience(WidgetRef ref) {
  final (String? guildId, String? channelId) = ref.watch(
    voiceSessionProvider.select(
      (VoiceSessionState s) => (s.guildId, s.channelId),
    ),
  );
  if (guildId != null && guildId.isNotEmpty) {
    return ScreenSharePreviewAudience.guild;
  }
  if (channelId == null) {
    return ScreenSharePreviewAudience.dm;
  }
  final ChannelType? type = ref.watch(
    channelByIdProvider(channelId).select((value) => value.value?.type),
  );
  return type == ChannelType.groupDm
      ? ScreenSharePreviewAudience.groupDm
      : ScreenSharePreviewAudience.dm;
}

class VoiceScreenSharePickerPreviewStatus extends ConsumerWidget {
  const VoiceScreenSharePickerPreviewStatus({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool disabled = ref.watch(
      advancedPreferencesProvider.select(
        (preferences) => preferences.disableStreamPreviews,
      ),
    );
    final colors = context.colors;
    final TextStyle style = context.textStyles.bodySmall.copyWith(
      color: colors.textSecondary,
      fontSize: 12,
    );
    return Row(
      spacing: 6,
      children: <Widget>[
        Flexible(
          child: Text(
            disabled
                ? l10n.voiceScreenSharePreviewsDisabled
                : l10n.voiceScreenSharePreviewsEnabled,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
        FluxerTappable(
          onTap: () => unawaited(
            ref
                .read(advancedPreferencesProvider.notifier)
                .setDisableStreamPreviews(value: !disabled),
          ),
          builder: (BuildContext context, Set<WidgetState> states) => Text(
            disabled
                ? l10n.voiceScreenSharePreviewsEnable
                : l10n.voiceScreenSharePreviewsDisable,
            style: style.copyWith(
              color: colors.textLink,
              fontWeight: FontWeight.w600,
              decoration: states.contains(WidgetState.hovered)
                  ? TextDecoration.underline
                  : null,
            ),
          ),
        ),
        FluxerTooltip(
          message: l10n.voiceScreenSharePreviewsLearnMore,
          excludeFromSemantics: true,
          child: FluxerTappable(
            semanticLabel: l10n.voiceScreenSharePreviewsLearnMore,
            excludeChildSemantics: true,
            onTap: () => unawaited(showScreenSharePreviewInfoModal(context)),
            builder: (BuildContext context, Set<WidgetState> states) =>
                PhosphorIcon(
                  PhosphorIconsRegular.info,
                  size: 14,
                  color: states.contains(WidgetState.hovered)
                      ? colors.textPrimary
                      : colors.textTertiary,
                ),
          ),
        ),
      ],
    );
  }
}

Future<void> showScreenSharePreviewInfoModal(BuildContext context) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return FluxerModal.show<void>(
    context,
    title: l10n.voiceScreenSharePreviewsTitle,
    builder: (BuildContext _, VoidCallback _) =>
        const _ScreenSharePreviewInfoBody(),
  );
}

class _ScreenSharePreviewInfoBody extends ConsumerWidget {
  const _ScreenSharePreviewInfoBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String productName = ref.watch(
      instanceRuntimeConfigProvider.select((config) => config.productName),
    );
    final ScreenSharePreviewAudience audience = _watchAudience(ref);
    final bool disabled = ref.watch(
      advancedPreferencesProvider.select(
        (preferences) => preferences.disableStreamPreviews,
      ),
    );
    final TextStyle body = context.textStyles.bodyMedium.copyWith(
      color: context.colors.textSecondary,
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: context.layout.s3,
      children: <Widget>[
        Text(switch (audience) {
          ScreenSharePreviewAudience.guild =>
            l10n.voiceScreenSharePreviewsInfoGuild(productName),
          ScreenSharePreviewAudience.groupDm =>
            l10n.voiceScreenSharePreviewsInfoGroupDm(productName),
          ScreenSharePreviewAudience.dm => l10n.voiceScreenSharePreviewsInfoDm(
            productName,
          ),
        }, style: body),
        Text(switch (audience) {
          ScreenSharePreviewAudience.guild =>
            l10n.voiceScreenSharePreviewsPrivacyGuild(productName),
          ScreenSharePreviewAudience.groupDm =>
            l10n.voiceScreenSharePreviewsPrivacyGroupDm(productName),
          ScreenSharePreviewAudience.dm =>
            l10n.voiceScreenSharePreviewsPrivacyDm(productName),
        }, style: body),
        Text(l10n.voiceScreenSharePreviewsDisableBody, style: body),
        FluxerToggleSwitch(
          value: !disabled,
          label: l10n.voiceScreenSharePreviewsTitle,
          description: l10n.voiceScreenSharePreviewsToggleDescription,
          onChanged: (bool enabled) => unawaited(
            ref
                .read(advancedPreferencesProvider.notifier)
                .setDisableStreamPreviews(value: !enabled),
          ),
        ),
      ],
    );
  }
}
