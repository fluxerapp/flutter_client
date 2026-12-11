import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:fluxer_dart/export.dart';

@immutable
class PollEmoji {
  const PollEmoji({required this.name, this.id, this.animated = false});

  factory PollEmoji.fromJson(Map<String, dynamic> json) => PollEmoji(
    id: json['id'] as String?,
    name: json['name'] as String? ?? '',
    animated: json['animated'] as bool? ?? false,
  );

  final String? id;
  final String name;
  final bool animated;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'name': name,
    'animated': animated,
  };

  @override
  bool operator ==(Object other) =>
      other is PollEmoji &&
      id == other.id &&
      name == other.name &&
      animated == other.animated;

  @override
  int get hashCode => Object.hash(id, name, animated);
}

@immutable
class PollAnswer {
  const PollAnswer({required this.id, required this.text, this.emoji});

  factory PollAnswer.fromJson(Map<String, dynamic> json) => PollAnswer(
    id: json['id'] as int,
    text: json['text'] as String? ?? '',
    emoji: json['emoji'] == null
        ? null
        : PollEmoji.fromJson(json['emoji'] as Map<String, dynamic>),
  );

  final int id;
  final String text;
  final PollEmoji? emoji;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'text': text,
    if (emoji != null) 'emoji': emoji!.toJson(),
  };

  @override
  bool operator ==(Object other) =>
      other is PollAnswer &&
      id == other.id &&
      text == other.text &&
      emoji == other.emoji;

  @override
  int get hashCode => Object.hash(id, text, emoji);
}

@immutable
class PollAnswerCount {
  const PollAnswerCount({required this.count, this.voted});

  factory PollAnswerCount.fromJson(Map<String, dynamic> json) =>
      PollAnswerCount(
        count: json['count'] as int? ?? 0,
        voted: json['voted'] as bool?,
      );

  static const PollAnswerCount none = PollAnswerCount(count: 0);

  final int count;
  final bool? voted;

  bool get hasVoted => voted ?? false;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'count': count,
    'voted': voted,
  };

  @override
  bool operator ==(Object other) =>
      other is PollAnswerCount &&
      count == other.count &&
      hasVoted == other.hasVoted;

  @override
  int get hashCode => Object.hash(count, hasVoted);
}

@immutable
class PollVoteDelta {
  const PollVoteDelta({
    required this.answerId,
    required this.isAdd,
    required this.isCurrentUser,
  });

  final int answerId;
  final bool isAdd;
  final bool isCurrentUser;
}

@immutable
class MessagePoll {
  const MessagePoll({
    required this.question,
    required this.answers,
    required this.expiry,
    this.allowMultiselect = false,
    this.anonymousVoting = false,
    this.isFinalized = false,
    this.counts = const <int, PollAnswerCount>{},
    this.hasResults = true,
  });

  factory MessagePoll.fromSdk(MessagePollResponse sdk) {
    final MessagePollResponseResults? results = sdk.results;
    return MessagePoll(
      question: sdk.question.text,
      answers: <PollAnswer>[
        for (final MessagePollResponseAnswers answer in sdk.answers)
          PollAnswer(
            id: answer.answerId,
            text: answer.pollMedia.text,
            emoji: switch (answer.pollMedia.emoji) {
              final MessagePollResponseAnswersPollMediaEmoji emoji => PollEmoji(
                id: emoji.id,
                name: emoji.name,
                animated: emoji.animated ?? false,
              ),
              null => null,
            },
          ),
      ],
      expiry: sdk.expiry.toUtc(),
      allowMultiselect: sdk.allowMultiselect,
      anonymousVoting: sdk.anonymousVoting,
      isFinalized: results?.isFinalized ?? false,
      counts: <int, PollAnswerCount>{
        for (final MessagePollResponseResultsAnswerCounts entry
            in results?.answerCounts ??
                const <MessagePollResponseResultsAnswerCounts>[])
          entry.id: PollAnswerCount(
            count: math.max(0, entry.count),
            voted: entry.meVoted,
          ),
      },
      hasResults: results != null,
    );
  }

  factory MessagePoll.fromRequest(
    PollCreateRequest request, {
    required DateTime createdAt,
  }) => MessagePoll(
    question: request.question.text,
    answers: <PollAnswer>[
      for (final (int index, PollCreateRequestAnswers answer)
          in request.answers.indexed)
        PollAnswer(
          id: index + 1,
          text: answer.pollMedia.text,
          emoji: switch (answer.pollMedia.emoji) {
            PollCreateRequestAnswersPollMediaEmoji(
              :final id,
              :final String name,
              :final animated,
            ) =>
              PollEmoji(id: id, name: name, animated: animated ?? false),
            _ => null,
          },
        ),
    ],
    expiry: createdAt.toUtc().add(Duration(hours: request.duration)),
    allowMultiselect: request.allowMultiselect,
    anonymousVoting: request.anonymousVoting,
  );

  factory MessagePoll.fromJson(Map<String, dynamic> json) => MessagePoll(
    question: json['question'] as String? ?? '',
    answers: <PollAnswer>[
      for (final Object? answer in json['answers'] as List<dynamic>)
        PollAnswer.fromJson(answer! as Map<String, dynamic>),
    ],
    expiry: DateTime.parse(json['expiry'] as String).toUtc(),
    allowMultiselect: json['allow_multiselect'] as bool? ?? false,
    anonymousVoting: json['anonymous_voting'] as bool? ?? false,
    isFinalized: json['is_finalized'] as bool? ?? false,
    counts: <int, PollAnswerCount>{
      for (final MapEntry<String, dynamic> entry
          in (json['counts'] as Map<String, dynamic>? ??
                  const <String, dynamic>{})
              .entries)
        int.parse(entry.key): PollAnswerCount.fromJson(
          entry.value as Map<String, dynamic>,
        ),
    },
    hasResults: json['has_results'] as bool? ?? true,
  );

  static MessagePoll? tryDecode(String? json) {
    if (json == null || json.isEmpty) {
      return null;
    }
    try {
      return MessagePoll.fromJson(jsonDecode(json) as Map<String, dynamic>);
    } on Object {
      return null;
    }
  }

  final String question;
  final List<PollAnswer> answers;
  final DateTime expiry;
  final bool allowMultiselect;
  final bool anonymousVoting;
  final bool isFinalized;
  final Map<int, PollAnswerCount> counts;
  final bool hasResults;

  PollAnswerCount countFor(int answerId) =>
      counts[answerId] ?? PollAnswerCount.none;

  List<int> get votedAnswerIds => <int>[
    for (final PollAnswer answer in answers)
      if (countFor(answer.id).hasVoted) answer.id,
  ];

  int get totalVotes => answers.fold(
    0,
    (int total, PollAnswer answer) => total + countFor(answer.id).count,
  );

  bool isClosedAt(DateTime now) => isFinalized || !expiry.isAfter(now);

  String encode() => jsonEncode(toJson());

  Map<String, dynamic> toJson() => <String, dynamic>{
    'question': question,
    'answers': <Map<String, dynamic>>[
      for (final PollAnswer answer in answers) answer.toJson(),
    ],
    'expiry': expiry.toIso8601String(),
    'allow_multiselect': allowMultiselect,
    'anonymous_voting': anonymousVoting,
    'is_finalized': isFinalized,
    'counts': <String, dynamic>{
      for (final MapEntry<int, PollAnswerCount> entry in counts.entries)
        '${entry.key}': entry.value.toJson(),
    },
    if (!hasResults) 'has_results': false,
  };

  MessagePoll applyVotes(Iterable<PollVoteDelta> deltas) {
    final Map<int, PollAnswerCount> next = Map<int, PollAnswerCount>.of(counts);
    for (final PollVoteDelta delta in deltas) {
      final PollAnswerCount current =
          next[delta.answerId] ?? PollAnswerCount.none;
      if (delta.isCurrentUser && current.hasVoted == delta.isAdd) {
        continue;
      }
      _put(
        next,
        delta.answerId,
        PollAnswerCount(
          count: math.max(0, current.count + (delta.isAdd ? 1 : -1)),
          voted: delta.isCurrentUser ? delta.isAdd : current.voted,
        ),
      );
    }
    return _withCounts(next);
  }

  MessagePoll withOwnVotes(Iterable<int> answerIds) {
    final Set<int> mine = answerIds.toSet();
    final Map<int, PollAnswerCount> next = <int, PollAnswerCount>{};
    for (final int id in <int>{...counts.keys, ...mine}) {
      _put(
        next,
        id,
        PollAnswerCount(count: countFor(id).count, voted: mine.contains(id)),
      );
    }
    return _withCounts(next);
  }

  MessagePoll withCurrentUserVotes(List<int> answerIds) {
    if (anonymousVoting) {
      return withOwnVotes(answerIds);
    }
    final List<int> current = votedAnswerIds;
    return applyVotes(<PollVoteDelta>[
      for (final int id in current)
        if (!answerIds.contains(id))
          PollVoteDelta(answerId: id, isAdd: false, isCurrentUser: true),
      for (final int id in answerIds)
        if (!current.contains(id))
          PollVoteDelta(answerId: id, isAdd: true, isCurrentUser: true),
    ]);
  }

  static MessagePoll? merge(MessagePoll? current, MessagePoll? incoming) =>
      current == null || incoming == null
      ? incoming ?? current
      : current.mergeUpdate(incoming);

  MessagePoll mergeUpdate(MessagePoll incoming) => MessagePoll(
    question: incoming.question,
    answers: incoming.answers,
    expiry: incoming.expiry,
    allowMultiselect: incoming.allowMultiselect,
    anonymousVoting: incoming.anonymousVoting,
    isFinalized: isFinalized || incoming.isFinalized,
    counts: incoming.hasResults
        ? <int, PollAnswerCount>{
            for (final MapEntry<int, PollAnswerCount> entry
                in incoming.counts.entries)
              entry.key: PollAnswerCount(
                count: entry.value.count,
                voted: entry.value.voted ?? counts[entry.key]?.voted,
              ),
          }
        : counts,
    hasResults: hasResults || incoming.hasResults,
  );

  MessagePoll _withCounts(Map<int, PollAnswerCount> next) => MessagePoll(
    question: question,
    answers: answers,
    expiry: expiry,
    allowMultiselect: allowMultiselect,
    anonymousVoting: anonymousVoting,
    isFinalized: isFinalized,
    counts: next,
    hasResults: hasResults,
  );

  static void _put(
    Map<int, PollAnswerCount> counts,
    int answerId,
    PollAnswerCount value,
  ) {
    if (value.count == 0 && !value.hasVoted) {
      counts.remove(answerId);
    } else {
      counts[answerId] = value;
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MessagePoll &&
          question == other.question &&
          expiry == other.expiry &&
          allowMultiselect == other.allowMultiselect &&
          anonymousVoting == other.anonymousVoting &&
          isFinalized == other.isFinalized &&
          listEquals(answers, other.answers) &&
          mapEquals(counts, other.counts);

  @override
  int get hashCode => Object.hash(
    question,
    expiry,
    allowMultiselect,
    anonymousVoting,
    isFinalized,
    Object.hashAll(answers),
    Object.hashAllUnordered(counts.values),
  );
}
