import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/limits/instance_limit_provider.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/composer/poll_form/form.dart';
import 'package:fluxer_app/features/chat/providers/channel/poll_access_provider.dart';
import 'package:fluxer_app/features/chat/providers/core/chat_view_model.dart';
import 'package:fluxer_app/features/chat/services/poll_draft_controller.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_bottom_sheet.dart';
import 'package:fluxer_app/features/ui/button/fluxer_button.dart';
import 'package:fluxer_app/features/ui/modal/fluxer_modal.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/input_modality_provider.dart';
import 'package:fluxer_dart/constants.dart';
import 'package:fluxer_dart/export.dart';

Future<void> showCreatePollSheet(
  BuildContext context,
  WidgetRef ref, {
  required String channelId,
}) async {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final ChatViewModel chat = ref.read(chatViewModelProvider.notifier);
  int limit(String key) => ref.read(instanceLimitProvider(key));
  final PollDraftController draft = PollDraftController(
    canBeAnonymous: ref.read(canPollBeAnonymousProvider(channelId)),
    limits: (
      questionLength: limit(LimitKeys.maxPollQuestionLength),
      answers: limit(LimitKeys.maxPollAnswers),
      answerLength: limit(LimitKeys.maxPollAnswerLength),
      durationHours: limit(LimitKeys.maxPollDurationHours),
    ),
  );
  final GlobalKey formKey = GlobalKey();
  final PollCreateRequest? request = usesDesktopPointerUi(context)
      ? await FluxerModal.show<PollCreateRequest>(
          context,
          title: l10n.pollCreateTitle,
          builder: (_, _) => _PollDraftOwner(
            key: formKey,
            draft: draft,
            child: PollForm(channelId: channelId, draft: draft),
          ),
          actionsBuilder: (void Function([PollCreateRequest? result]) pop) =>
              <Widget>[
                FluxerButton.primary(
                  label: l10n.pollCreatePost,
                  onPressed: () {
                    final PollCreateRequest? request = draft.buildRequest();
                    if (request != null) {
                      pop(request);
                      return;
                    }
                    if (formKey.currentContext case final BuildContext form) {
                      Scrollable.maybeOf(form)?.position.jumpTo(0);
                    }
                  },
                ),
                FluxerButton.secondary(label: l10n.cancel, onPressed: pop),
              ],
        )
      : await FluxerBottomSheet.showScrollable<PollCreateRequest>(
          context,
          title: l10n.pollCreateTitle,
          builder:
              (
                BuildContext sheetContext,
                ScrollController scrollController,
                VoidCallback close,
              ) => _PollDraftOwner(
                draft: draft,
                child: _CreatePollSheetBody(
                  channelId: channelId,
                  draft: draft,
                  scrollController: scrollController,
                ),
              ),
        );
  if (request != null) {
    await chat.sendPoll(channelId: channelId, poll: request);
  }
}

class _PollDraftOwner extends StatefulWidget {
  const _PollDraftOwner({required this.draft, required this.child, super.key});

  final PollDraftController draft;
  final Widget child;

  @override
  State<_PollDraftOwner> createState() => _PollDraftOwnerState();
}

class _PollDraftOwnerState extends State<_PollDraftOwner> {
  @override
  void dispose() {
    widget.draft.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _CreatePollSheetBody extends StatelessWidget {
  const _CreatePollSheetBody({
    required this.channelId,
    required this.draft,
    required this.scrollController,
  });

  final String channelId;
  final PollDraftController draft;
  final ScrollController scrollController;

  void _submit(BuildContext context) {
    final PollCreateRequest? request = draft.buildRequest();
    if (request != null) {
      Navigator.of(context).pop(request);
      return;
    }
    if (scrollController.hasClients) {
      scrollController.jumpTo(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final layout = context.layout;
    return Column(
      children: <Widget>[
        Expanded(
          child: SingleChildScrollView(
            controller: scrollController,
            padding: EdgeInsets.fromLTRB(
              layout.s4,
              layout.s2,
              layout.s4,
              layout.s4,
            ),
            child: PollForm(channelId: channelId, draft: draft),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            layout.s4,
            layout.s2,
            layout.s4,
            FluxerBottomSheet.scrollBottomPaddingOf(context),
          ),
          child: FluxerButton.primary(
            label: FluxerLocalizations.of(context).pollCreatePost,
            onPressed: () => _submit(context),
          ),
        ),
      ],
    );
  }
}
