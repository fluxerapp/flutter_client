import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluxer_app/core/api/dio_error_message.dart';
import 'package:fluxer_app/core/theme/fluxer_theme_extension.dart';
import 'package:fluxer_app/features/chat/presentation/widgets/messages/reactions/reactor_row.dart';
import 'package:fluxer_app/features/chat/providers/messages/poll_voters_provider.dart';
import 'package:fluxer_app/features/ui/spinner/fluxer_loading_spinner.dart';
import 'package:fluxer_app/l10n/generated/fluxer_localizations.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_app/shared/providers/guild_user_display_provider.dart';

class PollVoterList extends ConsumerWidget {
  const PollVoterList({
    required this.channelId,
    required this.messageId,
    required this.answerId,
    required this.padding,
    this.controller,
    super.key,
  });

  static const double _kLoadMoreExtent = 200;

  final String channelId;
  final String messageId;
  final int answerId;
  final EdgeInsets padding;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final PollVotersProvider provider = pollVotersProvider(
      channelId: channelId,
      messageId: messageId,
      answerId: answerId,
    );
    final FluxerLocalizations l10n = FluxerLocalizations.of(context);
    final String? guildId = resolveGuildIdForChannel(ref, channelId);
    Widget message(String text, Color color) => Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: context.textStyles.label.copyWith(color: color),
        ),
      ),
    );
    return ref
        .watch(provider)
        .when(
          skipLoadingOnReload: true,
          loading: () => const Center(child: FluxerLoadingSpinner()),
          error: (Object error, _) => message(
            userFacingErrorMessage(error, l10n.networkErrorMessage),
            context.colors.textDanger,
          ),
          data: (PollVotersState data) {
            if (data.users.isEmpty) {
              return message(
                l10n.pollNoVotesYet,
                context.colors.textPrimaryMuted,
              );
            }
            return NotificationListener<ScrollNotification>(
              onNotification: (ScrollNotification notification) {
                if (notification.metrics.extentAfter < _kLoadMoreExtent) {
                  unawaited(ref.read(provider.notifier).loadMore());
                }
                return false;
              },
              child: ListView.builder(
                controller: controller,
                padding: padding,
                itemCount: data.users.length + (data.isLoadingMore ? 1 : 0),
                itemBuilder: (BuildContext context, int index) =>
                    index == data.users.length
                    ? const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: FluxerLoadingSpinner()),
                      )
                    : MessageReactorRow(
                        user: data.users[index],
                        guildId: guildId,
                      ),
              ),
            );
          },
        );
  }
}
