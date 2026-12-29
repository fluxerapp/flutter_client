import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/dio_error_message.dart';
import 'package:fluxer_app/core/talker.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/presentation/sheets/trim_sheet.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/settings/emoji_field.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_library_provider.dart';
import 'package:fluxer_app/features/soundboard/services/playback.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_sheet_actions.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button_size.dart';
import 'package:fluxer_app/features/ui/desktop_surface/fluxer_desktop_surface.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal_size.dart';
import 'package:fluxer_app/features/ui/slider/fluxer_slider.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/widgets/adjustable_semantics.dart';

sealed class SoundEditTarget {
  const SoundEditTarget();
}

final class NewSound extends SoundEditTarget {
  const NewSound({required this.sound, required this.suggestedName});

  final TrimmedSound sound;
  final String suggestedName;
}

final class ExistingSound extends SoundEditTarget {
  const ExistingSound(this.sound);

  final SoundboardSound sound;
}

Future<void> showSoundEditSheet(
  BuildContext context, {
  required String guildId,
  required SoundEditTarget target,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  return FluxerBottomSheet.show<void>(
    context,
    title: switch (target) {
      NewSound() => l10n.soundboardAddTitle,
      ExistingSound() => l10n.soundboardEditTitle,
    },
    bottomGap: false,
    reserveBottomInset: false,
    desktop: const FluxerDesktopPresentation(modalSize: FluxerModalSize.small),
    builder: (BuildContext context, VoidCallback close) =>
        SoundEditForm(guildId: guildId, target: target),
  );
}

class SoundEditForm extends ConsumerStatefulWidget {
  const SoundEditForm({required this.guildId, required this.target, super.key});

  final String guildId;
  final SoundEditTarget target;

  @override
  ConsumerState<SoundEditForm> createState() => _SoundEditFormState();
}

class _SoundEditFormState extends ConsumerState<SoundEditForm> {
  static const double _kGap = 12;
  static const double _kLabelGap = 6;

  late final TextEditingController _name = TextEditingController(
    text: switch (widget.target) {
      NewSound(:final String suggestedName) => suggestedName,
      ExistingSound(:final SoundboardSound sound) => sound.name,
    },
  );
  late SoundEmoji? _emoji = switch (widget.target) {
    ExistingSound(:final SoundboardSound sound) when sound.hasEmoji => (
      id: sound.emojiId,
      name: sound.emojiName,
    ),
    _ => null,
  };
  late double _volume = switch (widget.target) {
    NewSound() => 100,
    ExistingSound(:final SoundboardSound sound) =>
      (sound.volume * 100).roundToDouble(),
  };
  SoundPlayback? _preview;
  bool _saving = false;

  @override
  void dispose() {
    _preview?.stop();
    _name.dispose();
    super.dispose();
  }

  Future<void> _play() async {
    final SoundboardPlayback playback = ref.read(soundboardPlaybackProvider);
    _preview?.stop();
    final SoundPlayback? started = switch (widget.target) {
      NewSound(:final TrimmedSound sound) => playback.previewClip(
        sound.clip,
        _volume / 100,
      ),
      ExistingSound(:final SoundboardSound sound) => await playback.preview(
        sound.id,
        _volume / 100,
      ),
    };
    if (mounted) {
      _preview = started;
    } else {
      started?.stop();
    }
  }

  Future<void> _save() async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final GuildSoundLibrary library = ref.read(
      guildSoundLibraryProvider(widget.guildId).notifier,
    );
    final Toast toasts = ref.read(toastProvider.notifier);
    final SoundFields fields = (
      name: _name.text.trim(),
      volume: _volume / 100,
      emojiId: _emoji?.id,
      emojiName: _emoji?.id == null ? _emoji?.name : null,
    );
    setState(() => _saving = true);
    try {
      await switch (widget.target) {
        NewSound(:final TrimmedSound sound) => library.create(
          fields,
          sound.ogg,
        ),
        ExistingSound(:final SoundboardSound sound) => library.edit(
          sound.id,
          fields,
        ),
      };
      if (mounted) {
        Navigator.of(context).pop();
      }
    } on Object catch (error, stackTrace) {
      talker.warning('[Soundboard] Could not save a sound', error, stackTrace);
      toasts.show(
        FluxerToast(
          message: l10n.soundboardSaveFailed(
            userFacingErrorMessage(error, l10n.networkErrorMessage),
          ),
          variant: FluxerToastVariant.danger,
        ),
      );
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Flexible(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: context.layout.pageGutter,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: _kGap,
              children: <Widget>[
                FluxerInput(
                  controller: _name,
                  label: l10n.soundboardNameLabel,
                  maxLength: kSoundNameMaxLength,
                  autofocus: usesDesktopPointerUi(context),
                ),
                _field(
                  l10n.soundboardEmojiLabel,
                  SoundEmojiField(
                    guildId: widget.guildId,
                    emoji: _emoji,
                    onChanged: (SoundEmoji? emoji) =>
                        setState(() => _emoji = emoji),
                  ),
                ),
                _field(
                  l10n.soundboardVolumeLabel,
                  FluxerSlider(
                    value: _volume,
                    defaultValue: _volume,
                    factoryDefaultValue: 100,
                    step: 1,
                    semanticLabel: l10n.soundboardVolumeLabel,
                    semanticValue: (double value) =>
                        spokenPercent(l10n, value / 100),
                    onValueRender: (double value) =>
                        Text(spokenPercent(l10n, value / 100)),
                    onValueChange: (double value) =>
                        setState(() => _volume = value),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FluxerButton.secondary(
                    label: l10n.soundboardPreview,
                    size: FluxerButtonSize.small,
                    fitContent: true,
                    onPressed: () => unawaited(_play()),
                  ),
                ),
              ],
            ),
          ),
        ),
        ListenableBuilder(
          listenable: _name,
          builder: (BuildContext context, Widget? child) => FluxerSheetActions(
            actions: <Widget>[
              FluxerButton.secondary(
                label: l10n.cancel,
                fitContent: true,
                onPressed: () => Navigator.of(context).pop(),
              ),
              FluxerButton.primary(
                label: switch (widget.target) {
                  NewSound() => l10n.soundboardUploadAction,
                  ExistingSound() => l10n.save,
                },
                fitContent: true,
                isLoading: _saving,
                onPressed:
                    _saving || _name.text.trim().length < kSoundNameMinLength
                    ? null
                    : () => unawaited(_save()),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _field(String label, Widget child) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: _kLabelGap,
    children: <Widget>[
      ExcludeSemantics(
        child: Text(
          label,
          style: context.textStyles.label.copyWith(
            fontSize: 14,
            height: 20 / 14,
            fontWeight: FontWeight.w500,
            color: context.colors.textPrimary,
          ),
        ),
      ),
      child,
    ],
  );
}
