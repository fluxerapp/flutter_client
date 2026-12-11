import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/theme/fluxer_color_mix.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/poll_form/add_answer_button.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/poll_form/answer_field.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/poll_form/length_counter.dart';
import 'package:fluxer_app/features/chat/providers/channel/poll_access_provider.dart';
import 'package:fluxer_app/features/chat/services/poll_draft_controller.dart';
import 'package:fluxer_app/features/chat/utils/messages/poll_format.dart';
import 'package:fluxer_app/features/ui/input/fluxer_input.dart';
import 'package:fluxer_app/features/ui/input/utf16_length_limiting_formatter.dart';
import 'package:fluxer_app/features/ui/select/fluxer_select.dart';
import 'package:fluxer_app/features/ui/switch_group/fluxer_switch_group.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';

class PollForm extends ConsumerWidget {
  const PollForm({required this.channelId, required this.draft, super.key});

  final String channelId;
  final PollDraftController draft;

  void _focusNextAnswer(int index) {
    if (index + 1 < draft.answers.length) {
      draft.answers[index + 1].focusNode.requestFocus();
      return;
    }
    if (draft.answers[index].text.text.trim().isNotEmpty) {
      _addAnswer();
    }
  }

  void _addAnswer() {
    final PollDraftAnswer? answer = draft.addAnswer();
    if (answer == null) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (answer.focusNode.context != null) {
        answer.focusNode.requestFocus();
      }
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool canBeAnonymous = ref.watch(
      canPollBeAnonymousProvider(channelId),
    );
    return ListenableBuilder(
      listenable: draft,
      builder: (BuildContext context, _) {
        final FluxerLocalizations l10n = FluxerLocalizations.of(context);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          spacing: 20,
          children: <Widget>[
            _buildQuestion(context, l10n),
            _buildAnswers(context, l10n),
            FluxerSelect<int>(
              label: l10n.pollCreateDurationLabel,
              value: draft.durationHours,
              enableSearch: false,
              stretch: true,
              items: <FluxerSelectItem<int>>[
                for (final int hours in draft.durationOptions)
                  FluxerSelectItem<int>(
                    value: hours,
                    label: formatPollDuration(l10n, hours),
                  ),
              ],
              onChanged: draft.setDuration,
            ),
            FluxerSwitchGroup(
              children: <Widget>[
                FluxerSwitchGroupItem(
                  label: l10n.pollCreateAllowMultiple,
                  value: draft.allowMultiselect,
                  onChanged: (bool value) =>
                      draft.setAllowMultiselect(value: value),
                ),
                if (canBeAnonymous)
                  FluxerSwitchGroupItem(
                    label: l10n.pollCreateAnonymous,
                    value: draft.anonymousVoting,
                    onChanged: (bool value) =>
                        draft.setAnonymousVoting(value: value),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }

  TextStyle _labelStyle(BuildContext context, FontWeight weight) =>
      usesDesktopPointerUi(context)
      ? context.textStyles.label.copyWith(
          color: context.colors.textPrimary,
          fontSize: 14,
          fontWeight: weight,
          height: 20 / 14,
        )
      : context.textStyles.label.copyWith(
          color: context.colors.textSecondary,
          fontWeight: FontWeight.bold,
        );

  Widget _buildQuestion(BuildContext context, FluxerLocalizations l10n) {
    final int maxLength = draft.limits.questionLength;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: ExcludeSemantics(
                child: Text(
                  l10n.pollCreateQuestionLabel,
                  style: _labelStyle(context, FontWeight.w500),
                ),
              ),
            ),
            PollLengthCounter(controller: draft.question, maxLength: maxLength),
          ],
        ),
        Semantics(
          label: l10n.pollCreateQuestionLabel,
          child: FluxerInput(
            controller: draft.question,
            focusNode: draft.questionFocus,
            hint: l10n.pollCreateQuestionHint,
            errorText: draft.questionMissing
                ? l10n.pollCreateQuestionRequired
                : null,
            minLines: 1,
            maxLines: 4,
            autofocus: usesDesktopPointerUi(context),
            textCapitalization: TextCapitalization.sentences,
            inputFormatters: <Utf16LengthLimitingTextInputFormatter>[
              Utf16LengthLimitingTextInputFormatter(maxLength),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAnswers(BuildContext context, FluxerLocalizations l10n) {
    final List<PollDraftAnswer> answers = draft.answers;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.pollCreateAnswersLabel,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        spacing: 8,
        children: <Widget>[
          ExcludeSemantics(
            child: Text(
              l10n.pollCreateAnswersLabel,
              style: _labelStyle(context, FontWeight.w600),
            ),
          ),
          for (final (int index, PollDraftAnswer answer) in answers.indexed)
            PollAnswerField(
              key: ValueKey<int>(answer.key),
              channelId: channelId,
              answer: answer,
              position: index + 1,
              maxLength: draft.limits.answerLength,
              onEmojiChanged: (PollEmoji? emoji) =>
                  draft.setEmoji(answer, emoji),
              onSubmitted: () => _focusNextAnswer(index),
              onRemove: draft.canRemoveAnswer
                  ? () => draft.removeAnswer(answer)
                  : null,
            ),
          if (draft.answersMissing)
            Semantics(
              liveRegion: true,
              child: Text(
                l10n.pollCreateAnswerRequired,
                style: context.textStyles.bodySmall.copyWith(
                  color: fluxerCssColorMix(
                    context.colors.statusDanger,
                    context.colors.textPrimary,
                    0.78,
                  ),
                  fontSize: 14,
                  height: 20 / 14,
                ),
              ),
            ),
          if (draft.canAddAnswer)
            Padding(
              padding: EdgeInsetsDirectional.only(
                end: draft.canRemoveAnswer && !usesDesktopPointerUi(context)
                    ? PollAnswerField.kTouchRemoveSize
                    : 0,
              ),
              child: PollAddAnswerButton(onPressed: _addAnswer),
            ),
        ],
      ),
    );
  }
}
