import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/accessibility/utils/screen_reader_announce.dart';
import 'package:fluxer_app/features/channels/domain/channel.dart';
import 'package:fluxer_app/features/guilds/providers/guild_providers.dart';
import 'package:fluxer_app/features/shell/presentation/responsive_layout.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/checkbox/fluxer_checkbox.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/features/voice/domain/stage_limits.dart';
import 'package:fluxer_app/features/voice/domain/stage_topic_mode.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/badge_art.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/frame.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/intro.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/dialogs/sheet.dart';
import 'package:fluxer_app/features/voice/presentation/widgets/stage/live_button.dart';
import 'package:fluxer_app/features/voice/providers/stage_channels_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_start_draft_provider.dart';
import 'package:fluxer_app/features/voice/providers/stage_topic_defaults_provider.dart';
import 'package:fluxer_app/features/voice/utils/stage/commands.dart';
import 'package:fluxer_app/features/voice/utils/stage/topic_form.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

const int _kNotifyEveryoneMaxMembers = 50000;

Future<void> openStartStageDraft(
  BuildContext context,
  WidgetRef ref,
  Channel channel,
) async {
  if (channel.guildId.isEmpty ||
      ref.read(stageStartDraftStateProvider).isDrafting(channel.id)) {
    return;
  }
  final StageCommands commands = StageCommands(ref)
    ..beginStartDraft(channel.guildId, channel.id);
  try {
    await showVoiceStageTopic(
      context,
      ref,
      channel: channel,
      mode: StageTopicMode.start,
    );
  } finally {
    unawaited(commands.cancelStartDraft(channel.id));
  }
}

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
  final ProviderContainer container = ref.container;
  final VoiceStageTopicFormController controller =
      VoiceStageTopicFormController(
        mode: mode,
        channelId: channel.id,
        guildId: guildId,
        isDrafting: () =>
            container.read(stageStartDraftStateProvider).isDrafting(channel.id),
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
  ModalRoute<Object?>? route;
  Widget inRoute(BuildContext routeContext, Widget child) {
    route = ModalRoute.of(routeContext);
    return child;
  }

  final Listenable changes = Listenable.merge(<Listenable>[
    controller,
    controller.topic,
  ]);
  final String submitLabel = mode == StageTopicMode.start
      ? l10n.stageStart
      : l10n.stageSaveTopic;
  Widget submitButton() => ListenableBuilder(
    listenable: changes,
    builder: (BuildContext buttonContext, Widget? _) =>
        VoiceStageLiveButton.action(
          label: submitLabel,
          onPressed: controller.hasTopic && !controller.submitting
              ? () => unawaited(_submit(buttonContext, controller))
              : null,
        ),
  );
  Widget sheetSubmitButton() => ListenableBuilder(
    listenable: changes,
    builder: (BuildContext buttonContext, Widget? _) => FluxerButton.primary(
      label: submitLabel,
      isLoading: controller.submitting,
      onPressed: controller.hasTopic && !controller.submitting
          ? () => unawaited(_submit(buttonContext, controller))
          : null,
    ),
  );
  final bool dialog = usesDesktopPointerUi(context) && !isMobileLayout(context);
  try {
    if (mode == StageTopicMode.start && !dialog) {
      await FluxerBottomSheet.show<void>(
        context,
        builder: (BuildContext sheetContext, VoidCallback close) => inRoute(
          sheetContext,
          _StartStageSheet(
            controller: controller,
            submitButton: sheetSubmitButton(),
            onSubmitted: () => unawaited(_submit(sheetContext, controller)),
          ),
        ),
      );
      return;
    }
    if (mode == StageTopicMode.start) {
      await FluxerModal.showBare<void>(
        context,
        useRootNavigator: true,
        semanticLabel: l10n.stageStartTitle,
        builder: (BuildContext dialogContext, VoidCallback close) => inRoute(
          dialogContext,
          _StartStageDialog(
            controller: controller,
            onClose: close,
            submitButton: submitButton(),
            onSubmitted: () => unawaited(_submit(dialogContext, controller)),
          ),
        ),
      );
      return;
    }
    if (dialog) {
      await FluxerModal.show<void>(
        context,
        title: l10n.stageEditTopic,
        centered: true,
        builder: (BuildContext dialogContext, VoidCallback close) => inRoute(
          dialogContext,
          VoiceStageTopicFields(
            controller: controller,
            onSubmitted: () => unawaited(_submit(dialogContext, controller)),
          ),
        ),
        actionsBuilder: (void Function([void result]) pop) => <Widget>[
          FluxerButton.secondary(onPressed: pop, label: l10n.cancel),
          submitButton(),
        ],
      );
      return;
    }
    await FluxerBottomSheet.show<void>(
      context,
      title: l10n.stageEditTopic,
      builder: (BuildContext sheetContext, VoidCallback close) => inRoute(
        sheetContext,
        Padding(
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
              sheetSubmitButton(),
            ],
          ),
        ),
      ),
    );
  } finally {
    final ModalRoute<Object?>? shown = route;
    if (shown == null) {
      controller.dispose();
    } else {
      unawaited(shown.completed.whenComplete(controller.dispose));
    }
  }
}

Future<void> _submit(
  BuildContext context,
  VoiceStageTopicFormController controller,
) async {
  final NavigatorState navigator = Navigator.of(context);
  final ModalRoute<Object?>? route = ModalRoute.of(context);
  final bool done = await controller.submit(FluxerLocalizations.of(context));
  if (done) {
    if (navigator.mounted && route != null && route.isActive) {
      if (route.isCurrent) {
        navigator.pop();
      } else {
        navigator.removeRoute(route);
      }
    }
    return;
  }
  final String? error = controller.error;
  if (!done && error != null && context.mounted) {
    announceForScreenReader(context, error);
  }
}

class _StartStageDialog extends StatelessWidget {
  const _StartStageDialog({
    required this.controller,
    required this.onClose,
    required this.submitButton,
    required this.onSubmitted,
  });

  final VoiceStageTopicFormController controller;
  final VoidCallback onClose;
  final Widget submitButton;
  final VoidCallback onSubmitted;

  static const double _kSubtitleSize = 14;
  static const double _kContentTop = 20;
  static const double _kContentSide = 16;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return VoiceStageDialogFrame(
      onClose: onClose,
      actions: <Widget>[
        FluxerButton.secondary(onPressed: onClose, label: l10n.cancel),
        submitButton,
      ],
      children: <Widget>[
        const VoiceStageBadgeArt(icon: PhosphorIconsFill.broadcast),
        VoiceStageDialogIntro(
          title: l10n.stageStartTitle,
          text: l10n.stageStartSubtitle,
          textSize: _kSubtitleSize,
          bottomPadding: 0,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(
            _kContentSide,
            _kContentTop,
            _kContentSide,
            _kContentSide,
          ),
          child: VoiceStageTopicFields(
            controller: controller,
            onSubmitted: onSubmitted,
          ),
        ),
      ],
    );
  }
}

class _StartStageSheet extends StatelessWidget {
  const _StartStageSheet({
    required this.controller,
    required this.submitButton,
    required this.onSubmitted,
  });

  final VoiceStageTopicFormController controller;
  final Widget submitButton;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    return VoiceStageDialogSheet(
      icon: PhosphorIconsFill.broadcast,
      title: l10n.stageStartTitle,
      text: l10n.stageStartSubtitle,
      body: VoiceStageTopicFields(
        controller: controller,
        onSubmitted: onSubmitted,
      ),
      actions: <Widget>[submitButton],
    );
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

  static const double _kNotifyGap = 2;
  static const double _kNotifyLabelSize = 15;
  static const double _kNotifyLabelLineHeight = 20;
  static const double _kNotifyDescriptionSize = 13;
  static const double _kNotifyDescriptionLineHeight = 18;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final colors = context.colors;
    return ListenableBuilder(
      listenable: Listenable.merge(<Listenable>[controller, controller.topic]),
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
            counterLength: () => controller.topicLength,
            counterMax: StageLimits.topicMax,
            autofocus: true,
            enabled: !controller.submitting,
            textInputAction: TextInputAction.done,
            onChanged: (_) => controller.clearError(),
            onSubmitted: (_) {
              if (controller.hasTopic) {
                onSubmitted();
              }
            },
          ),
          if (controller.canNotify)
            FluxerCheckbox(
              value: controller.notifyEveryone,
              enabled: !controller.submitting,
              label: l10n.stageNotifyEveryone,
              onChanged: (bool? value) =>
                  controller.setNotifyEveryone(value ?? false),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: _kNotifyGap,
                children: <Widget>[
                  Text(
                    l10n.stageNotifyEveryone,
                    style: context.textStyles.bodyMedium.copyWith(
                      color: colors.textPrimary,
                      fontSize: _kNotifyLabelSize,
                      fontWeight: FontWeight.w500,
                      height: _kNotifyLabelLineHeight / _kNotifyLabelSize,
                    ),
                  ),
                  Text(
                    l10n.stageNotifyEveryoneDescription,
                    style: context.textStyles.bodyMedium.copyWith(
                      color: colors.textSecondary,
                      fontSize: _kNotifyDescriptionSize,
                      fontWeight: FontWeight.w400,
                      height:
                          _kNotifyDescriptionLineHeight /
                          _kNotifyDescriptionSize,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
