import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/features/ui/switch_group/fluxer_switch_group.dart';
import 'package:fluxer_app/features/voice/domain/stage_limits.dart';
import 'package:fluxer_app/features/voice/domain/stage_topic_mode.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_topic_defaults_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/features/voice/utils/stage/topic_form.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

const int _kNotifyEveryoneMaxMembers = 50000;

Future<void> showVoiceStageTopic(
  BuildContext context,
  WidgetRef ref, {
  required Channel channel,
  required StageTopicMode mode,
}) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final String currentTopic =
      ref.read(stageInstanceProvider(channel.id))?.topic ?? '';
  final StageTopicDefaults defaults = ref.read(stageTopicDefaultsProvider);
  final String guildId = channel.guildId;
  final int memberCount =
      ref.read(guildStreamByIdProvider(guildId)).value?.memberCount ?? 0;
  final VoiceStageTopicFormController controller =
      VoiceStageTopicFormController(
        mode: mode,
        channelId: channel.id,
        commands: StageCommands(ref),
        canNotify:
            mode == StageTopicMode.start &&
            ref.read(stagePermissionsProvider(channel.id)).canMentionEveryone,
        initialTopic: mode == StageTopicMode.edit
            ? currentTopic
            : stageTopicFromChannelTopic(
                defaults.lastTopic(channel.id) ?? channel.topic,
              ),
        notifyEveryone:
            defaults.notifyEveryone(channel.id) ??
            memberCount <= _kNotifyEveryoneMaxMembers,
        onSaved: (String topic, bool? notifyEveryone) => defaults.remember(
          channel.id,
          topic: topic,
          notifyEveryone: notifyEveryone,
        ),
      );
  final String title = mode == StageTopicMode.start
      ? l10n.stageStart
      : l10n.stageEditTopic;
  final String submitLabel = mode == StageTopicMode.start
      ? l10n.stageStart
      : l10n.stageSaveTopic;
  try {
    if (usesDesktopPointerUi(context) && !isMobileLayout(context)) {
      await FluxerModal.show<void>(
        context,
        title: title,
        centered: true,
        builder: (BuildContext dialogContext, VoidCallback close) =>
            VoiceStageTopicFields(
              controller: controller,
              onSubmitted: () => unawaited(_submit(dialogContext, controller)),
            ),
        actionsBuilder: (void Function([void result]) pop) => <Widget>[
          FluxerButton.secondary(onPressed: pop, label: l10n.cancel),
          ListenableBuilder(
            listenable: controller,
            builder: (BuildContext buttonContext, Widget? _) =>
                FluxerButton.primary(
                  label: submitLabel,
                  isLoading: controller.submitting,
                  onPressed: () =>
                      unawaited(_submit(buttonContext, controller)),
                ),
          ),
        ],
      );
      return;
    }
    await FluxerBottomSheet.show<void>(
      context,
      title: title,
      builder: (BuildContext sheetContext, VoidCallback close) => Padding(
        padding: EdgeInsets.fromLTRB(
          sheetContext.layout.s4,
          sheetContext.layout.s2,
          sheetContext.layout.s4,
          0,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            VoiceStageTopicFields(
              controller: controller,
              onSubmitted: () => unawaited(_submit(sheetContext, controller)),
            ),
            SizedBox(height: sheetContext.layout.s4),
            ListenableBuilder(
              listenable: controller,
              builder: (BuildContext buttonContext, Widget? _) =>
                  FluxerButton.primary(
                    label: submitLabel,
                    isLoading: controller.submitting,
                    onPressed: () =>
                        unawaited(_submit(buttonContext, controller)),
                  ),
            ),
          ],
        ),
      ),
    );
  } finally {
    controller.dispose();
  }
}

Future<void> _submit(
  BuildContext context,
  VoiceStageTopicFormController controller,
) async {
  final NavigatorState navigator = Navigator.of(context);
  final bool done = await controller.submit(FluxerLocalizations.of(context));
  if (done && navigator.mounted) {
    navigator.pop();
    return;
  }
  final String? error = controller.error;
  if (!done && error != null && context.mounted) {
    announceForScreenReader(context, error);
  }
}

class VoiceStageTopicFields extends StatelessWidget {
  const VoiceStageTopicFields({
    required this.controller,
    required this.onSubmitted,
    super.key,
  });

  final VoiceStageTopicFormController controller;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, Widget? _) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.layout.s4,
        children: <Widget>[
          FluxerInput(
            controller: controller.topic,
            label: l10n.stageTopicLabel,
            hint: l10n.stageTopicPlaceholder,
            errorText: controller.error,
            maxLength: StageLimits.topicMax,
            showCounter: true,
            counterMax: StageLimits.topicMax,
            autofocus: true,
            enabled: !controller.submitting,
            textInputAction: TextInputAction.done,
            onChanged: (_) => controller.clearError(),
            onSubmitted: (_) => onSubmitted(),
          ),
          if (controller.canNotify)
            FluxerSettingsSwitchItem(
              label: l10n.stageNotifyEveryone,
              description: l10n.stageNotifyEveryoneDescription,
              value: controller.notifyEveryone,
              enabled: !controller.submitting,
              onChanged: controller.setNotifyEveryone,
            ),
        ],
      ),
    );
  }
}
