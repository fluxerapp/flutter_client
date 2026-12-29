import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/dio_error_message.dart';
import 'package:fluxer_app/core/router/fluxer_router.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/settings/presentation/widgets/guild/expressions/upload_slot_info.dart';
import 'package:fluxer_app/features/settings/providers/guild/expression_limits_provider.dart';
import 'package:fluxer_app/features/settings/providers/guild/settings_tab_providers.dart';
import 'package:fluxer_app/features/settings/utils/expressions/file_picker.dart';
import 'package:fluxer_app/features/settings/utils/guild/expression_limits.dart';
import 'package:fluxer_app/features/settings/utils/guild/expression_permissions.dart';
import 'package:fluxer_app/features/soundboard/domain/sound.dart';
import 'package:fluxer_app/features/soundboard/presentation/sheets/edit_sheet.dart';
import 'package:fluxer_app/features/soundboard/presentation/sheets/trim_sheet.dart';
import 'package:fluxer_app/features/soundboard/presentation/widgets/settings/sound_row.dart';
import 'package:fluxer_app/features/soundboard/providers/guild_library_provider.dart';
import 'package:fluxer_app/features/soundboard/services/playback.dart';
import 'package:fluxer_app/features/soundboard/utils/confirm_delete.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/features/ui/toast/fluxer_toast.dart';
import 'package:fluxer_app/features/ui/toast/toast_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_app/shared/utils/api_error_presentation.dart';

class SoundboardGuildSettings extends ConsumerWidget {
  static const double _kSpinnerInset = 32;

  const SoundboardGuildSettings({
    required this.guildId,
    this.scrollController,
    super.key,
  });

  final String guildId;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final int permissions = ref.watch(
      guildSettingsPermissionsProvider(guildId),
    );
    final GuildExpressionLimits? limits = ref
        .watch(guildExpressionLimitsProvider(guildId))
        .value;
    final AsyncValue<List<SoundboardSound>> library = ref.watch(
      guildSoundLibraryProvider(guildId),
    );
    final List<SoundboardSound> sounds =
        library.value ?? const <SoundboardSound>[];
    final bool desktop = usesDesktopPointerUi(context);
    final double inset = desktop ? 0 : context.layout.s4;
    return CustomScrollView(
      controller: scrollController,
      slivers: <Widget>[
        if (canCreateGuildExpressions(permissions) && limits != null)
          SliverToBoxAdapter(
            child: GuildUploadSlotInfo(
              title: l10n.soundboardSlots,
              slotLabel: formatExpressionSlotCount(
                sounds.length,
                limits.maxSounds,
              ),
              description: l10n.soundboardUploadRequirements,
              uploadLabel: l10n.soundboardUpload,
              onUpload: () => unawaited(
                _upload(context, full: sounds.length >= limits.maxSounds),
              ),
            ),
          ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
            inset,
            desktop ? 0 : context.layout.s4,
            inset,
            context.layout.s4 + MediaQuery.paddingOf(context).bottom,
          ),
          sliver: library.hasError
              ? _hint(context, l10n.soundboardLoadFailed)
              : library.isLoading && !library.hasValue
              ? const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: _kSpinnerInset),
                    child: Center(child: FluxerLoadingSpinner()),
                  ),
                )
              : sounds.isEmpty
              ? _hint(context, l10n.soundboardGuildEmpty)
              : _list(context, ref, sounds, permissions),
        ),
      ],
    );
  }

  Widget _hint(BuildContext context, String text) => SliverToBoxAdapter(
    child: Text(
      text,
      style: context.textStyles.bodyMedium.copyWith(
        fontSize: 14,
        height: 20 / 14,
        color: context.colors.textPrimaryMuted,
      ),
    ),
  );

  Widget _list(
    BuildContext context,
    WidgetRef ref,
    List<SoundboardSound> sounds,
    int permissions,
  ) {
    final String? currentUserId = ref.watch(currentUserIdProvider);
    final bool canManage = canManageGuildExpressions(permissions);
    final bool canCreate = canCreateGuildExpressions(permissions);
    return DecoratedSliver(
      decoration: SoundSettingsRow.listDecorationOf(context),
      sliver: SliverPadding(
        padding: const EdgeInsets.all(1),
        sliver: SliverList.separated(
          itemCount: sounds.length,
          separatorBuilder: (BuildContext context, int index) =>
              SoundSettingsRow.dividerOf(context),
          itemBuilder: (BuildContext context, int index) {
            final SoundboardSound sound = sounds[index];
            final bool canModify =
                canManage ||
                canCreate &&
                    sound.userId != null &&
                    sound.userId == currentUserId;
            return SoundSettingsRow(
              key: ValueKey<String>(sound.id),
              sound: sound,
              onPreview: () => unawaited(
                ref
                    .read(soundboardPlaybackProvider)
                    .preview(sound.id, sound.volume),
              ),
              onEdit: canModify
                  ? () => unawaited(
                      showSoundEditSheet(
                        context,
                        guildId: guildId,
                        target: ExistingSound(sound),
                      ),
                    )
                  : null,
              onDelete: canModify
                  ? () => unawaited(_delete(context, ref, sound))
                  : null,
            );
          },
        ),
      ),
    );
  }

  Future<void> _upload(BuildContext context, {required bool full}) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    if (full) {
      await showErrorDialog(
        context,
        title: l10n.soundboardNoSlotsTitle,
        body: l10n.soundboardNoSlotsDescription,
      );
      return;
    }
    final ExpressionPickResult? file = await ExpressionFilePicker.pickSound();
    if (file == null || !context.mounted) {
      return;
    }
    final TrimmedSound? sound = await showSoundTrimSheet(
      context,
      fileName: file.name,
      bytes: file.bytes,
    );
    if (sound == null || !context.mounted) {
      return;
    }
    await showSoundEditSheet(
      context,
      guildId: guildId,
      target: NewSound(sound: sound, suggestedName: _suggestedName(file.name)),
    );
  }

  String _suggestedName(String fileName) {
    final String name = fileName.replaceFirst(RegExp(r'\.[^.]+$'), '').trim();
    return name.characters.take(kSoundNameMaxLength).toString();
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    SoundboardSound sound,
  ) async {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final GuildSoundLibrary library = ref.read(
      guildSoundLibraryProvider(guildId).notifier,
    );
    final Toast toasts = ref.read(toastProvider.notifier);
    if (!await confirmSoundDelete(
      context,
      description: l10n.soundboardDeleteDescription(sound.name),
    )) {
      return;
    }
    try {
      await library.delete(sound.id);
    } on Object catch (error) {
      toasts.show(
        FluxerToast(
          message: l10n.soundboardDeleteFailed(
            userFacingErrorMessage(error, l10n.networkErrorMessage),
          ),
          variant: FluxerToastVariant.danger,
        ),
      );
    }
  }
}
