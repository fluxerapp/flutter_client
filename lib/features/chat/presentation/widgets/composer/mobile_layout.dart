import 'dart:async';
import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/providers/app/account_user_id.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/cloud_composer_attachments.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/enabled_opacity.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/mobile_composer_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/send_and_voice_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/slot.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/textarea_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_message_recording_bar.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/voice_morph.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/providers/messages/length_limits_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/attachment_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/bottom_input_slot_provider.dart';
import 'package:fluxer_app/features/chat/providers/pickers/expression_panel_provider.dart';
import 'package:fluxer_app/features/chat/providers/upload/cloud_upload_controller.dart';
import 'package:fluxer_app/features/chat/services/composer_context.dart';
import 'package:fluxer_app/features/chat/utils/composer/bottom_input_slot_layout.dart';
import 'package:fluxer_app/features/chat/utils/composer/input_decoration.dart';
import 'package:fluxer_app/features/chat/utils/composer/sendable_content.dart';
import 'package:fluxer_app/features/ui/ui.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ComposerMobileLayout extends ConsumerWidget {
  const ComposerMobileLayout({
    super.key,
    required this.composer,
    required this.perms,
    required this.header,
    required this.maxHeight,
  });

  static const double _kLockChipEnd = 8;
  static const double _kLockChipTop = -52;

  final ComposerContext composer;
  final ChannelMessagePermissions perms;
  final Widget? header;
  final double maxHeight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ComposerContext c = composer;
    final String channelId = ref.watch(
      chatViewModelProvider.select((s) => s.channelId),
    );
    ref.watch(
      cloudUploadControllerProvider(
        readAccountUserId(ref),
        channelId,
      ).select((CloudComposerAttachments a) => a.items.length),
    );
    final bool isAttachmentPanelOpen = ref.watch(attachmentPanelProvider);
    final bool plusAvailable =
        c.send.watchCanCreatePoll(channelId, perms) || perms.isAttachEnabled;
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);

    final int maxMessageLength = ref.watch(maxMessageLengthProvider);
    final int premiumMaxLength = ref.watch(premiumMaxMessageLengthProvider);
    final InputDecoration mobileDecoration = mobileComposerInputDecoration(
      context: context,
      hintText: perms.showsNoSendPermissionHint
          ? l10n.channelNoSendPermissionHint
          : c.resolveHintText(l10n),
      enabled: perms.isComposerEnabled,
    );
    return ListenableBuilder(
      listenable: c.voiceRecording,
      builder: (BuildContext context, Widget? _) {
        final bool recording = c.voiceRecording.isActive;
        return Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            MobileComposerBar(
              key: const ValueKey<String>('mobile-composer-bar'),
              header: header,
              maxHeight: maxHeight,
              headerMaxHeight: mobileComposerHeaderMaxHeight(
                screenHeight: MediaQuery.sizeOf(context).height,
                topInset: MediaQuery.paddingOf(context).top,
                keyboardHeight: math.max(
                  resolvedKeyboardInsetBottom(context),
                  ref.watch(
                    bottomInputSlotProvider.select(
                      (BottomInputSlotState state) => state.slotHeight,
                    ),
                  ),
                ),
              ),
              child: ComposerVoiceMorph(
                recording: recording,
                recordingChild: VoiceMessageRecordingBar(
                  controller: c.voiceRecording,
                  actionSize: FluxerButtonSize.compact,
                  rowExtent: MobileComposerLayout.sendExtent,
                  contentPadding: MobileComposerLayout.rowPadding,
                  backgroundShape:
                      VoiceMessageRecordingBar.mobileBackgroundShape(
                        hasHeader: header != null,
                      ),
                  trailing: ComposerSendAndVoiceButton(
                    perms: perms,
                    hasSendable: false,
                    isOverCharacterLimit: false,
                    useHoldToRecord: true,
                    voiceRecording: c.voiceRecording,
                    onSend: () => unawaited(c.send.onSendPressed()),
                    onNoSendPermission: c.send.showNoSendPermissionToast,
                  ),
                ),
                idleChild: Padding(
                  padding: MobileComposerLayout.rowPadding,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      ComposerSlot(
                        visible: plusAvailable,
                        alignment: AlignmentDirectional.centerStart,
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(
                            end: MobileComposerLayout.attachGap,
                          ),
                          child: _ButtonCell(
                            child: ComposerEnabledOpacity(
                              enabled: plusAvailable,
                              child: MobileComposerIconButton(
                                key: const ValueKey<String>(
                                  'mobile-composer-attach',
                                ),
                                icon: PhosphorIconsBold.plus,
                                turns: isAttachmentPanelOpen
                                    ? MobileComposerLayout.attachOpenTurns
                                    : 0,
                                semanticLabel: isAttachmentPanelOpen
                                    ? l10n.composerCloseAttachmentPanel
                                    : perms.isAttachEnabled
                                    ? l10n.chatAttachmentSourceBrowse
                                    : l10n.composerPlusCreatePoll,
                                onPressed: plusAvailable
                                    ? () => unawaited(
                                        c.attachments.onAttachPressed(context),
                                      )
                                    : null,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: MobileComposerTextGrowth(
                          child: ChannelTextareaField(
                            composer: c,
                            channelId: channelId,
                            perms: perms,
                            maxMessageLength: maxMessageLength,
                            premiumMaxLength: premiumMaxLength,
                            minLines: 1,
                            maxLines: MobileComposerLayout.maxLines,
                            decoration: mobileDecoration,
                            cursorColor: context.colors.interactiveNormal,
                            fitLinesToHeight: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: MobileComposerLayout.trailingGap),
                      ComposerSlot(
                        visible: perms.isComposerEnabled,
                        alignment: AlignmentDirectional.centerEnd,
                        child: _ButtonCell(
                          child: _PickerButton(composer: c, perms: perms),
                        ),
                      ),
                      ComposerSlot(
                        visible: perms.isComposerEnabled,
                        alignment: AlignmentDirectional.centerEnd,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            const SizedBox(
                              width: MobileComposerLayout.trailingGap,
                            ),
                            SizedBox.square(
                              dimension: MobileComposerLayout.sendExtent,
                              child: ListenableBuilder(
                                listenable: c.controller,
                                builder: (BuildContext context, Widget? child) {
                                  final String sendableWire = c.send
                                      .sendableWireText();
                                  final bool hasSendable =
                                      composerHasSendableContent(
                                        ref,
                                        channelId,
                                        sendableWire,
                                      ) ||
                                      c.slashSession.isActive;
                                  final bool isOverCharacterLimit =
                                      c.send.composerContentLength(
                                        sendableWire,
                                      ) >
                                      maxMessageLength;
                                  return ComposerSendAndVoiceButton(
                                    perms: perms,
                                    hasSendable: hasSendable,
                                    isOverCharacterLimit: isOverCharacterLimit,
                                    size: FluxerButtonSize.small,
                                    useHoldToRecord: true,
                                    voiceRecording: c.voiceRecording,
                                    onSend: () =>
                                        unawaited(c.send.onSendPressed()),
                                    onNoSendPermission:
                                        c.send.showNoSendPermissionToast,
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (recording && !c.voiceRecording.isLocked)
              PositionedDirectional(
                end: _kLockChipEnd,
                top: _kLockChipTop,
                child: VoiceMessageLockChip(controller: c.voiceRecording),
              ),
          ],
        );
      },
    );
  }
}

class _ButtonCell extends StatelessWidget {
  const _ButtonCell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MobileComposerLayout.buttonExtent,
      height: MobileComposerLayout.sendExtent,
      child: Center(child: child),
    );
  }
}

class _PickerButton extends ConsumerWidget {
  const _PickerButton({required this.composer, required this.perms});

  final ComposerContext composer;
  final ChannelMessagePermissions perms;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool isPanelOpen = ref.watch(expressionPanelProvider);
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);

    return ComposerEnabledOpacity(
      enabled: perms.isComposerEnabled,
      child: MobileComposerIconButton(
        key: const ValueKey<String>('mobile-composer-emoji'),
        icon: isPanelOpen
            ? PhosphorIconsFill.keyboard
            : PhosphorIconsFill.smiley,
        semanticLabel: isPanelOpen
            ? l10n.composerShowKeyboard
            : l10n.composerOpenExpressionPicker,
        onPressed: !perms.isComposerEnabled
            ? null
            : () {
                if (isPanelOpen) {
                  composer.send.closeComposerPanelsAndFocusComposer();
                } else {
                  composer.send.prepareComposerPanelFromKeyboard();
                  ref.read(attachmentPanelProvider.notifier).close();
                  ref.read(expressionPanelProvider.notifier).open();
                  FocusScope.of(context).unfocus();
                }
              },
      ),
    );
  }
}
