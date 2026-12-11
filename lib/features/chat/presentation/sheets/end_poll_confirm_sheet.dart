import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/providers/messages/poll_votes_provider.dart';
import 'package:fluxer_app/features/ui/bottom_sheet/fluxer_confirm_sheet.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';

Future<bool?> showEndPollConfirmSheet(
  BuildContext context,
  WidgetRef ref, {
  required Message message,
}) {
  final FluxerLocalizations l10n = FluxerLocalizations.of(context);
  final PollVotes votes = ref.read(pollVotesProvider);
  return FluxerConfirmSheet.show(
    context,
    title: l10n.pollEndTitle,
    description: l10n.pollEndBody,
    confirmLabel: l10n.pollEndConfirm,
    onConfirm: () => unawaited(
      votes.endPoll(channelId: message.channelId, messageId: message.id),
    ),
  );
}
