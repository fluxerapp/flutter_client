import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_theme.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/settings/sound_row.dart';
import 'package:fluxer_app/features/soundboard/providers/shared_sounds_provider.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

class EarlierJoinSounds extends ConsumerWidget {
  static const double _kGap = 10;

  const EarlierJoinSounds({
    required this.current,
    required this.enabled,
    required this.onPreview,
    required this.onUse,
    required this.onDelete,
    super.key,
  });

  final JoinSound? current;
  final bool enabled;
  final ValueChanged<SoundboardSound> onPreview;
  final ValueChanged<SoundboardSound> onUse;
  final ValueChanged<SoundboardSound> onDelete;

  bool _isCurrent(SoundboardSound sound) =>
      current?.soundId == sound.id && current?.guildId == kDefaultSoundsGuildId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<SoundboardSound> sounds =
        ref.watch(legacySoundsProvider).value ?? const <SoundboardSound>[];
    if (sounds.isEmpty) {
      return const SizedBox.shrink();
    }
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final FluxerColorTheme colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _kGap,
      children: <Widget>[
        Semantics(
          header: true,
          child: Text(
            l10n.joinSoundEarlierTitle,
            style: context.textStyles.bodyMedium.copyWith(
              fontSize: 14,
              height: 20 / 14,
              fontWeight: FontWeight.w600,
              color: colors.textPrimary,
            ),
          ),
        ),
        Text(
          l10n.joinSoundEarlierHint,
          style: context.textStyles.bodySmall.copyWith(
            fontSize: 13,
            height: 20 / 13,
            color: colors.textPrimaryMuted,
          ),
        ),
        DecoratedBox(
          decoration: SoundSettingsRow.listDecorationOf(context),
          child: Padding(
            padding: const EdgeInsets.all(1),
            child: Column(
              children: <Widget>[
                for (final (int index, SoundboardSound sound)
                    in sounds.indexed) ...<Widget>[
                  if (index > 0) SoundSettingsRow.dividerOf(context),
                  SoundSettingsRow(
                    sound: sound,
                    onPreview: () => onPreview(sound),
                    onDelete: () => onDelete(sound),
                    trailing: FluxerButton.secondary(
                      label: l10n.joinSoundUse,
                      semanticLabel: l10n.joinSoundUseLabel(sound.name),
                      size: FluxerButtonSize.small,
                      fitContent: true,
                      onPressed: enabled && !_isCurrent(sound)
                          ? () => onUse(sound)
                          : null,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
