import 'package:fluxer_app/features/chat/domain/message.dart';
import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_dart/export.dart' show PollResultsVisibility;

const String kPollChannelId = '200';
const String kPollMessageId = '500';

MessagePoll testPoll({
  String question = 'Lunch?',
  List<PollAnswer> answers = const <PollAnswer>[
    PollAnswer(id: 1, text: 'Pizza'),
    PollAnswer(id: 2, text: 'Sushi'),
    PollAnswer(id: 3, text: 'Tacos'),
  ],
  bool multiselect = false,
  bool anonymous = false,
  bool moderatorsSeeVotes = false,
  PollResultsVisibility results = PollResultsVisibility.always,
  bool countsHidden = false,
  bool finalized = false,
  DateTime? expiry,
  Map<int, PollAnswerCount> counts = const <int, PollAnswerCount>{},
}) => MessagePoll(
  question: question,
  answers: answers,
  expiry: expiry ?? DateTime.utc(2099),
  allowMultiselect: multiselect,
  anonymousVoting: anonymous,
  moderatorsSeeVotes: moderatorsSeeVotes,
  resultsVisibility: results,
  isFinalized: finalized,
  counts: counts,
  countsHidden: countsHidden,
);

Message testPollMessage(
  MessagePoll poll, {
  String authorId = '300',
  MessageDeliveryState deliveryState = MessageDeliveryState.sent,
}) => Message(
  id: kPollMessageId,
  channelId: kPollChannelId,
  authorId: authorId,
  authorName: 'author',
  content: '',
  timestamp: DateTime.utc(2026, 12, 11),
  deliveryState: deliveryState,
  poll: poll,
);
