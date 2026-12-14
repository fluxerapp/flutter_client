import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/features/chat/utils/messages/poll_format.dart';

class PollResult {
  const PollResult({
    required this.question,
    required this.totalVotes,
    required this.winnerVotes,
    this.winner,
  });

  final String question;
  final int totalVotes;
  final int winnerVotes;
  final PollAnswer? winner;

  double get winnerPercent => pollPercent(winnerVotes, totalVotes);

  static PollResult? fromEmbeds(List<Embed> embeds) {
    for (final Embed embed in embeds) {
      if (embed.type != EmbedType.pollResult) {
        continue;
      }
      final Map<String, String> fields = <String, String>{
        for (final EmbedField field in embed.fields) field.name: field.value,
      };
      final int? winnerId = int.tryParse(fields['victor_answer_id'] ?? '');
      final String emojiName = fields['victor_answer_emoji_name'] ?? '';
      return PollResult(
        question: fields['poll_question_text'] ?? '',
        totalVotes: int.tryParse(fields['total_votes'] ?? '') ?? 0,
        winnerVotes: int.tryParse(fields['victor_answer_votes'] ?? '') ?? 0,
        winner: winnerId == null
            ? null
            : PollAnswer(
                id: winnerId,
                text: fields['victor_answer_text'] ?? '',
                emoji: emojiName.isEmpty
                    ? null
                    : PollEmoji(
                        id: fields['victor_answer_emoji_id'],
                        name: emojiName,
                        animated:
                            fields['victor_answer_emoji_animated'] == 'true',
                      ),
              ),
      );
    }
    return null;
  }
}
