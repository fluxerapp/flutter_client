import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/enabled_opacity.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/expression_picker_actions.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/slot.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/wide_composer_layout.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/pickers/expression_picker.dart';
import 'package:fluxer_app/features/chat/providers/channel/message_permissions_provider.dart';
import 'package:fluxer_app/features/chat/providers/slowmode/blocked_provider.dart';
import 'package:fluxer_app/features/chat/services/composer_context.dart';
import 'package:fluxer_app/features/input/domain/keybind_combo.dart';
import 'package:fluxer_app/features/settings/providers/preferences/advanced_preferences_provider.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';

class ComposerDesktopTrailingActions extends ConsumerWidget {
  const ComposerDesktopTrailingActions({
    super.key,
    required this.composer,
    required this.channelId,
    required this.perms,
    required this.composerButtonTabs,
    required this.popoutTabs,
    required this.hasSendable,
    required this.isOverCharacterLimit,
  });

  final ComposerContext composer;
  final String channelId;
  final ChannelMessagePermissions perms;
  final List<ExpressionPickerTab> composerButtonTabs;
  final List<ExpressionPickerTab> popoutTabs;
  final bool hasSendable;
  final bool isOverCharacterLimit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool showSendButton = ref.watch(
      advancedPreferencesProvider.select(
        (AdvancedPreferencesState s) => s.showMessageSendButton,
      ),
    );
    final bool slowmodeBlocked = ref.watch(
      isSlowmodeBlockedProvider(
        channelId,
      ).select((AsyncValue<bool> value) => value.value ?? false),
    );
    final bool sendEnabled =
        perms.isComposerEnabled &&
        hasSendable &&
        !isOverCharacterLimit &&
        !slowmodeBlocked;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: WideComposerLayout.actionGap,
      children: <Widget>[
        ComposerSlot(
          visible: composerButtonTabs.isNotEmpty || popoutTabs.isNotEmpty,
          alignment: AlignmentDirectional.centerEnd,
          child: ComposerExpressionPickerActions(
            composer: composer,
            channelId: channelId,
            perms: perms,
            composerButtonTabs: composerButtonTabs,
            popoutTabs: popoutTabs,
          ),
        ),
        if (showSendButton && perms.isComposerEnabled) ...<Widget>[
          const WideComposerVoiceSeparator(),
          ComposerEnabledOpacity(
            enabled: sendEnabled,
            child: WideComposerMouseButton(
              icon: PhosphorIconsRegular.paperPlaneRight,
              tooltip: FluxerLocalizations.of(context).composerSendMessage,
              keybindCombo: const KeybindCombo(key: 'Enter'),
              onPressed: sendEnabled
                  ? () => unawaited(composer.send.onSendPressed())
                  : null,
            ),
          ),
        ],
      ],
    );
  }
}
