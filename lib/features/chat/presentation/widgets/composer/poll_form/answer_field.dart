import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/poll_form/emoji_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/poll_form/length_counter.dart';
import 'package:fluxer_app/features/chat/services/poll_draft_controller.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/features/ui/input/utf16_length_limiting_formatter.dart';
import 'package:fluxer_app/features/ui/tappable/fluxer_tappable.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/icons/phosphor.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class PollAnswerField extends StatelessWidget {
  const PollAnswerField({
    required this.channelId,
    required this.answer,
    required this.position,
    required this.maxLength,
    required this.onEmojiChanged,
    required this.onSubmitted,
    this.onRemove,
    super.key,
  });

  static const double kTouchRemoveSize = 44;
  static const double _kDesktopRemoveSize = 32;
  static const double _kRemoveIconSize = 18;

  final String channelId;
  final PollDraftAnswer answer;
  final int position;
  final int maxLength;
  final ValueChanged<PollEmoji?> onEmojiChanged;
  final VoidCallback onSubmitted;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final bool desktop = usesDesktopPointerUi(context);
    final double removeSize = desktop ? _kDesktopRemoveSize : kTouchRemoveSize;
    final VoidCallback? onRemove = this.onRemove;
    return Row(
      spacing: desktop ? 8 : 0,
      children: <Widget>[
        Expanded(
          child: FluxerInput(
            controller: answer.text,
            focusNode: answer.focusNode,
            hint: l10n.pollCreateAnswerHint(position),
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.sentences,
            inputFormatters: <Utf16LengthLimitingTextInputFormatter>[
              Utf16LengthLimitingTextInputFormatter(maxLength),
            ],
            onSubmitted: (_) => onSubmitted(),
            prefixIcon: Padding(
              padding: EdgeInsetsDirectional.only(start: desktop ? 4 : 0),
              child: Center(
                widthFactor: 1,
                heightFactor: 1,
                child: PollEmojiButton(
                  channelId: channelId,
                  emoji: answer.emoji,
                  onChanged: onEmojiChanged,
                ),
              ),
            ),
            suffixIcon: ListenableBuilder(
              listenable: answer.focusNode,
              builder: (BuildContext context, Widget? child) => AnimatedOpacity(
                opacity: answer.focusNode.hasFocus ? 1 : 0,
                duration: context.motion.fast,
                child: child,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Center(
                  widthFactor: 1,
                  heightFactor: 1,
                  child: PollLengthCounter(
                    controller: answer.text,
                    maxLength: maxLength,
                  ),
                ),
              ),
            ),
          ),
        ),
        if (onRemove != null)
          FluxerTappable(
            onTap: onRemove,
            semanticLabel: l10n.pollCreateRemoveAnswer(position),
            excludeChildSemantics: true,
            focusRingRadius: context.layout.radiusMd,
            builder: (BuildContext context, Set<WidgetState> states) {
              final bool hovered = states.contains(WidgetState.hovered);
              return Container(
                width: removeSize,
                height: removeSize,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: hovered
                      ? context.colors.backgroundModifierHover
                      : null,
                  borderRadius: context.layout.radiusMd,
                ),
                child: PhosphorIcon(
                  PhosphorIconsFill.trash,
                  size: _kRemoveIconSize,
                  color: hovered
                      ? context.colors.statusDanger
                      : context.colors.textTertiary,
                ),
              );
            },
          ),
      ],
    );
  }
}
