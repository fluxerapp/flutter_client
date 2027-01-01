import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/guilds/domain/guild.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/settings/earlier_sounds.dart';
import 'package:fluxer_app/features/soundboard/providers/activation_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/join_sound_options_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/join_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/providers/shared_sounds_provider.dart';
import 'package:fluxer_app/features/soundboard/services/playback.dart';
import 'package:fluxer_app/features/soundboard/utils/confirm_delete.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/select/fluxer_select.dart';
import 'package:fluxer_app/features/ui/settings/fluxer_settings_compact_select_row.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

class JoinSoundPicker extends ConsumerStatefulWidget {
  const JoinSoundPicker({super.key});

  @override
  ConsumerState<JoinSoundPicker> createState() => _JoinSoundPickerState();
}

class _JoinSoundPickerState extends ConsumerState<JoinSoundPicker> {
  static const String _kAll = '';
  static const String _kNone = '';
  static const double _kGap = 10;
  static const double _kMenuMinWidth = 220;

  String? _guildId;
  bool _saving = false;
  ProviderSubscription<List<String>>? _guilds;

  @override
  void initState() {
    super.initState();
    _requestSounds();
  }

  void _requestSounds() {
    _guilds?.close();
    _guilds = ref.listenManual(joinSoundGuildIdsProvider(_guildId), (
      _,
      List<String> guildIds,
    ) {
      ref.read(guildSoundsProvider.notifier).request(guildIds);
    }, fireImmediately: true);
  }

  void _chooseScope(String value) {
    setState(() => _guildId = value == _kAll ? null : value);
    _requestSounds();
  }

  void _toast(String message, FluxerToastVariant variant) => ref
      .read(toastProvider.notifier)
      .show(FluxerToast(message: message, variant: variant));

  Future<void> _choose(JoinSound? sound) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    setState(() => _saving = true);
    try {
      await ref.read(joinSoundsProvider.notifier).choose(_guildId, sound);
      if (mounted) {
        _toast(l10n.joinSoundSaved, FluxerToastVariant.success);
      }
    } on Object catch (error) {
      talker.warning('[Soundboard] Entrance sound was not saved: $error');
      if (mounted) {
        _toast(l10n.joinSoundSaveFailed, FluxerToastVariant.danger);
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _deleteEarlier(SoundboardSound sound) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    if (!await confirmSoundDelete(
          context,
          description: l10n.joinSoundDeleteDescription(sound.name),
        ) ||
        !mounted) {
      return;
    }
    try {
      await ref.read(legacySoundsProvider.notifier).delete(sound.id);
      if (mounted) {
        ref.read(joinSoundsProvider.notifier).forgetLegacySound(sound.id);
        _toast(l10n.joinSoundDeleted, FluxerToastVariant.success);
      }
    } on Object catch (error) {
      talker.warning('[Soundboard] Earlier sound was not deleted: $error');
      if (mounted) {
        _toast(l10n.joinSoundDeleteFailed, FluxerToastVariant.danger);
      }
    }
  }

  void _preview(SoundboardSound sound) => unawaited(
    ref.read(soundboardPlaybackProvider).preview(sound.id, sound.volume),
  );

  String _value(JoinSound? sound) =>
      sound == null ? _kNone : '${sound.guildId}:${sound.soundId}';

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final List<Guild> guilds = ref.watch(soundboardGuildsProvider);
    final Map<String?, JoinSound> chosen = ref.watch(joinSoundsProvider);
    final List<JoinSoundOption> options = ref.watch(
      joinSoundOptionsProvider(_guildId),
    );
    final JoinSound? current = chosen[_guildId];
    final JoinSoundOption? currentOption = options
        .where((JoinSoundOption option) => option.matches(current))
        .firstOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: _kGap,
      children: <Widget>[
        FluxerSettingsCompactSelectRow<String>(
          label: l10n.entranceSoundAppliesTo,
          value: _guildId ?? _kAll,
          controlWidth: FluxerSettingsSelectWidth.large,
          menuMinWidth: _kMenuMinWidth,
          items: <FluxerSelectItem<String>>[
            FluxerSelectItem<String>(
              value: _kAll,
              label: l10n.entranceSoundScopeGuilds,
            ),
            for (final Guild guild in guilds)
              FluxerSelectItem<String>(value: guild.id, label: guild.name),
          ],
          onChanged: _chooseScope,
        ),
        FluxerSettingsCompactSelectRow<String>(
          label: l10n.joinSoundLabel,
          value: _value(current),
          enabled: !_saving,
          controlWidth: FluxerSettingsSelectWidth.large,
          menuMinWidth: _kMenuMinWidth,
          items: <FluxerSelectItem<String>>[
            FluxerSelectItem<String>(value: _kNone, label: l10n.joinSoundNone),
            for (final JoinSoundOption option in options)
              FluxerSelectItem<String>(
                value: _value(option.joinSound),
                label: option.sound.name,
                description: switch (option.source) {
                  JoinSoundSource.standard => l10n.joinSoundDefault,
                  JoinSoundSource.guild => option.guildName,
                  JoinSoundSource.earlier => l10n.joinSoundEarlier,
                },
              ),
            if (current != null && currentOption == null)
              FluxerSelectItem<String>(
                value: _value(current),
                label: l10n.joinSoundMissing,
              ),
          ],
          onChanged: (String value) => unawaited(
            _choose(
              options
                      .where(
                        (JoinSoundOption option) =>
                            _value(option.joinSound) == value,
                      )
                      .firstOrNull
                      ?.joinSound ??
                  (value == _kNone ? null : current),
            ),
          ),
        ),
        Text(
          _guildId == null
              ? l10n.joinSoundAllHint
              : current == null && chosen.containsKey(null)
              ? l10n.joinSoundInheritedHint
              : l10n.joinSoundGuildHint,
          style: context.textStyles.bodySmall.copyWith(
            fontSize: 13,
            height: 20 / 13,
            color: context.colors.textPrimaryMuted,
          ),
        ),
        if (currentOption case final JoinSoundOption option)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: FluxerButton.secondary(
              label: l10n.soundboardPreview,
              size: FluxerButtonSize.small,
              fitContent: true,
              onPressed: () => _preview(option.sound),
            ),
          ),
        EarlierJoinSounds(
          current: current,
          enabled: !_saving,
          onPreview: _preview,
          onUse: (SoundboardSound sound) => unawaited(
            _choose(
              JoinSound(soundId: sound.id, guildId: kDefaultSoundsGuildId),
            ),
          ),
          onDelete: (SoundboardSound sound) => unawaited(_deleteEarlier(sound)),
        ),
      ],
    );
  }
}
