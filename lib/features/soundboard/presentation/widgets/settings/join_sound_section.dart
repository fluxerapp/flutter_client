import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/premium/should_show_premium_commerce_provider.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/settings/join_sound_picker.dart';
import 'package:fluxer_app/features/soundboard/providers/listener_prefs_provider.dart';
import 'package:fluxer_app/features/ui/plutonium_upsell/fluxer_plutonium_upsell.dart';
import 'package:fluxer_app/features/ui/plutonium_upsell/fluxer_premium_card.dart';
import 'package:fluxer_app/features/ui/switch_group/fluxer_switch_group.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/constants.dart';

class JoinSoundSection extends ConsumerWidget {
  static const double _kGap = 16;

  const JoinSoundSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _kGap,
      children: <Widget>[
        FluxerSettingsSwitchItem(
          label: l10n.joinSoundPlayOthers,
          description: l10n.joinSoundPlayOthersDescription,
          value: ref.watch(
            soundboardListenerPrefsProvider.select(
              (SoundboardListenerPrefs prefs) => prefs.playOthersEntranceSounds,
            ),
          ),
          onChanged: (bool play) => unawaited(
            ref
                .read(soundboardListenerPrefsProvider.notifier)
                .setPlayOthersEntranceSounds(play: play),
          ),
        ),
        _buildContent(context, ref, l10n),
      ],
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    FluxerLocalizations l10n,
  ) {
    if (ref.watch(
      instanceFeatureEnabledProvider(LimitKeys.featureVoiceEntranceSounds),
    )) {
      return const JoinSoundPicker();
    }
    if (ref.watch(shouldShowPremiumCommerceProvider)) {
      final String product = ref.watch(
        instanceRuntimeConfigProvider.select(
          (InstanceRuntimeConfig config) => config.premiumProductName,
        ),
      );
      return FluxerPremiumCard(
        title: l10n.joinSoundPremiumTitle(product),
        description: l10n.joinSoundPremiumDescription,
        buttonLabel: l10n.audioAndVideoGetPremium(product),
        onPressed: () => openPlutoniumUpsell(context, ref),
      );
    }
    return Text(
      l10n.joinSoundDisabled,
      style: context.textStyles.bodySmall.copyWith(
        fontSize: 13,
        height: 20 / 13,
        color: context.colors.textPrimaryMuted,
      ),
    );
  }
}
