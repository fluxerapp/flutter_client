import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/instance/runtime_config.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/providers/instance/runtime_config_provider.dart';
import 'package:fluxer_app/features/chat/domain/cloud_composer_attachments.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/action_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/desktop_trailing_actions.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/expression_picker_actions.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/send_and_voice_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/slash_clear_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/slot.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/textarea_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_message_recording_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_morph.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/wide_composer_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/messages/length_limits_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/pending_composer_sticker_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/sticker_picker_provider.dart';
import 'package:fluxer_app/features/chat/providers/upload/cloud_upload_controller.dart';
import 'package:fluxer_app/features/chat/services/composer_context.dart';
import 'package:fluxer_app/features/chat/utils/composer/expression_tabs.dart';
import 'package:fluxer_app/features/chat/utils/composer/input_decoration.dart';
import 'package:fluxer_app/features/chat/utils/composer/sendable_content.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class ComposerLargeLayout extends ConsumerWidget {
  const ComposerLargeLayout({
    super.key,
    required this.composer,
    required this.perms,
  });

  static const double _kShowAllButtonsMinWidth = 500;
  static const double _kMaxViewportFraction = 0.5;
  static const int _kDesktopMaxLines = 1000;

  final ComposerContext composer;
  final ChannelMessagePermissions perms;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ComposerContext c = composer;
    final String channelId = ref.watch(
      chatViewModelProvider.select((s) => s.channelId),
    );
    final bool hasAttachments = ref.watch(
      cloudUploadControllerProvider(readAccountUserId(ref), channelId).select(
        (CloudComposerAttachments attachments) => attachments.items.isNotEmpty,
      ),
    );
    final Message? replyTo = ref.watch(
      chatViewModelProvider.select((ChatViewState state) => state.replyingTo),
    );
    final Message? editingMessage = ref.watch(
      chatViewModelProvider.select(
        (ChatViewState state) => state.editingMessage,
      ),
    );
    final bool hasPendingSticker = ref.watch(
      pendingComposerStickerProvider.select(
        (Map<String, StickerEntry> staged) => staged.containsKey(channelId),
      ),
    );
    final bool hasWideActionStack =
        replyTo != null ||
        editingMessage != null ||
        hasAttachments ||
        hasPendingSticker ||
        c.slashSession.focusedSlot != null;
    final int maxMessageLength = ref.watch(maxMessageLengthProvider);
    final int premiumMaxLength = ref.watch(premiumMaxMessageLengthProvider);
    final (
      bool showGifButton,
      bool showMemesButton,
      bool showStickersButton,
      bool showEmojiButton,
    ) = ref.watch(
      advancedPreferencesProvider.select(
        (AdvancedPreferencesState s) => (
          s.showGifButton,
          s.showMemesButton,
          s.showStickersButton,
          s.showEmojiButton,
        ),
      ),
    );
    final AdvancedPreferencesState composerButtonPrefs =
        AdvancedPreferencesState(
          showGifButton: showGifButton,
          showMemesButton: showMemesButton,
          showStickersButton: showStickersButton,
          showEmojiButton: showEmojiButton,
        );
    final bool gifEnabled = ref.watch(
      instanceRuntimeConfigProvider.select(
        (InstanceRuntimeConfig config) => config.gifEnabled,
      ),
    );
    final List<ExpressionPickerTab> composerButtonTabs =
        composerInputButtonVisibleTabs(
          perms: perms,
          advanced: composerButtonPrefs,
          gifEnabled: gifEnabled,
        );
    final List<ExpressionPickerTab> popoutTabs = expressionPanelVisibleTabs(
      perms,
      gifEnabled: gifEnabled,
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool touchActions = isTouchPrimaryInput(ref);
    final bool composerEnabled = perms.isComposerEnabled;
    final String hintText = perms.showsNoSendPermissionHint
        ? l10n.channelNoSendPermissionHint
        : c.resolveHintText(l10n);
    final bool plusAvailable = touchActions
        ? perms.canShowAttachControls ||
              c.send.watchCanCreatePoll(channelId, perms)
        : perms.isComposerEnabled;
    final InputDecoration inputDecoration = composerDesktopInputDecoration(
      context: context,
      hintText: hintText,
      enabled: composerEnabled,
      touchPrimary: touchActions,
    );
    return ListenableBuilder(
      listenable: c.voiceRecording,
      builder: (BuildContext context, Widget? _) {
        final bool recording = c.voiceRecording.isActive;
        final FluxerButtonSize actionSize = touchActions
            ? FluxerButtonSize.small
            : FluxerButtonSize.compact;
        final EdgeInsets wideRowPadding = WideComposerLayout.denseRowPadding(
          touchPrimary: touchActions,
        );
        return ComposerVoiceMorph(
          recording: recording,
          recordingChild: VoiceMessageRecordingBar(
            controller: c.voiceRecording,
            actionSize: actionSize,
            contentPadding: wideRowPadding.copyWith(
              top: WideComposerLayout.densePaddingYFor(
                touchPrimary: touchActions,
              ),
              bottom: WideComposerLayout.densePaddingYFor(
                touchPrimary: touchActions,
              ),
            ),
            backgroundShape: VoiceMessageRecordingBar.wideBackgroundShape(
              hasActionStack: hasWideActionStack,
            ),
            trailing: ComposerSendAndVoiceButton(
              perms: perms,
              hasSendable: false,
              isOverCharacterLimit: false,
              useHoldToRecord: false,
              voiceRecording: c.voiceRecording,
              onSend: () => unawaited(c.send.onSendPressed()),
              onNoSendPermission: c.send.showNoSendPermissionToast,
            ),
          ),
          idleChild: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints rowConstraints) {
              final bool showAllButtons =
                  touchActions ||
                  rowConstraints.maxWidth - wideRowPadding.horizontal >
                      _kShowAllButtonsMinWidth;
              return Padding(
                padding: wideRowPadding,
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: actionSize.height),
                  child: Row(
                    crossAxisAlignment: touchActions
                        ? CrossAxisAlignment.center
                        : CrossAxisAlignment.start,
                    children: <Widget>[
                      ComposerSlot(
                        visible: plusAvailable,
                        alignment: AlignmentDirectional.centerStart,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Builder(
                              builder: (BuildContext attachContext) {
                                if (!touchActions && c.slashSession.isActive) {
                                  return ComposerSlashClearButton(
                                    tooltip: l10n.composerCommandClear,
                                    onPressed: () {
                                      c.insert.clearSlashSession();
                                      c.keys.refocusComposerAfterSlashClear();
                                    },
                                  );
                                }
                                return ComposerActionButton(
                                  icon: PhosphorIconsBold.plus,
                                  iconSize: 20,
                                  tooltip: !touchActions
                                      ? l10n.composerPlusMenuOpen
                                      : perms.isAttachEnabled
                                      ? l10n.chatAttachmentSourceBrowse
                                      : l10n.composerPlusCreatePoll,
                                  onPressed: plusAvailable
                                      ? () => unawaited(
                                          c.attachments.onAttachPressed(
                                            attachContext,
                                          ),
                                        )
                                      : null,
                                );
                              },
                            ),
                            SizedBox(
                              width: touchActions
                                  ? WideComposerLayout.actionGap
                                  : WideComposerLayout.mouseContentGap,
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: touchActions
                            ? ChannelTextareaField(
                                composer: c,
                                channelId: channelId,
                                perms: perms,
                                maxMessageLength: maxMessageLength,
                                premiumMaxLength: premiumMaxLength,
                                minLines: 1,
                                maxLines: 5,
                                decoration: inputDecoration,
                              )
                            : ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxHeight:
                                      MediaQuery.sizeOf(context).height *
                                      _kMaxViewportFraction,
                                ),
                                child: ChannelTextareaField(
                                  composer: c,
                                  channelId: channelId,
                                  perms: perms,
                                  maxMessageLength: maxMessageLength,
                                  premiumMaxLength: premiumMaxLength,
                                  minLines: 1,
                                  maxLines: _kDesktopMaxLines,
                                  decoration: inputDecoration,
                                  fitLinesToHeight: true,
                                ),
                              ),
                      ),
                      SizedBox(
                        width: touchActions
                            ? WideComposerLayout.actionGap
                            : WideComposerLayout.mouseContentGap,
                      ),
                      ListenableBuilder(
                        listenable: c.controller,
                        builder: (BuildContext context, Widget? child) {
                          final String sendableWire = c.send.sendableWireText();
                          final bool hasSendable =
                              composerHasSendableContent(
                                ref,
                                channelId,
                                sendableWire,
                              ) ||
                              c.slashSession.isActive;
                          final bool isOverCharacterLimit =
                              c.send.composerContentLength(sendableWire) >
                              maxMessageLength;
                          if (!touchActions) {
                            return ComposerDesktopTrailingActions(
                              composer: c,
                              channelId: channelId,
                              perms: perms,
                              composerButtonTabs: showAllButtons
                                  ? composerButtonTabs
                                  : <ExpressionPickerTab>[
                                      for (final ExpressionPickerTab tab
                                          in composerButtonTabs)
                                        if (tab == ExpressionPickerTab.emojis)
                                          tab,
                                    ],
                              popoutTabs: popoutTabs,
                              hasSendable: hasSendable,
                              isOverCharacterLimit: isOverCharacterLimit,
                            );
                          }
                          return Wrap(
                            alignment: WrapAlignment.end,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: WideComposerLayout.actionGap,
                            children: <Widget>[
                              if (!hasSendable)
                                ComposerSlot(
                                  visible: composerButtonTabs.isNotEmpty,
                                  alignment: AlignmentDirectional.centerEnd,
                                  child: ComposerExpressionPickerActions(
                                    composer: c,
                                    channelId: channelId,
                                    perms: perms,
                                    composerButtonTabs: composerButtonTabs,
                                    popoutTabs: popoutTabs,
                                  ),
                                ),
                              if (!touchActions)
                                const WideComposerVoiceSeparator(),
                              ComposerSendAndVoiceButton(
                                perms: perms,
                                hasSendable: hasSendable,
                                isOverCharacterLimit: isOverCharacterLimit,
                                useHoldToRecord: false,
                                voiceRecording: c.voiceRecording,
                                onSend: () => unawaited(c.send.onSendPressed()),
                                onNoSendPermission:
                                    c.send.showNoSendPermissionToast,
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
