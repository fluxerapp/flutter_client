import 'package:fluxer_app/features/chat/domain/message_poll.dart';
import 'package:fluxer_app/material_ui.dart';
import 'package:fluxer_dart/export.dart';

typedef PollDraftLimits = ({
  int questionLength,
  int answers,
  int answerLength,
  int durationHours,
});

class PollDraftAnswer {
  PollDraftAnswer(this.key);

  final int key;
  final TextEditingController text = TextEditingController();
  final FocusNode focusNode = FocusNode();
  PollEmoji? emoji;

  void dispose() {
    text.dispose();
    focusNode.dispose();
  }
}

class PollDraftController extends ChangeNotifier {
  PollDraftController({required this.limits, this.canBeAnonymous = true}) {
    for (int i = 0; i < _kInitialAnswers; i++) {
      _answers.add(_createAnswer());
    }
    question.addListener(_handleQuestionChanged);
    durationHours = durationOptions.contains(_kDefaultDurationHours)
        ? _kDefaultDurationHours
        : durationOptions.last;
  }

  static const int _kInitialAnswers = 2;
  static const int _kDefaultDurationHours = 24;
  static const List<int> _kDurationPresets = <int>[1, 4, 8, 24, 72, 168];

  final PollDraftLimits limits;
  final bool canBeAnonymous;
  final TextEditingController question = TextEditingController();
  final FocusNode questionFocus = FocusNode();
  final List<PollDraftAnswer> _answers = <PollDraftAnswer>[];
  late int durationHours;
  bool allowMultiselect = false;
  bool _anonymousVoting = false;
  PollResultsVisibilityInput? _resultsVisibility;
  bool questionMissing = false;
  bool answersMissing = false;
  int _nextKey = 0;

  List<PollDraftAnswer> get answers => _answers;

  bool get anonymousVoting => canBeAnonymous && _anonymousVoting;

  PollResultsVisibilityInput get resultsVisibility =>
      _resultsVisibility ??
      (anonymousVoting
          ? PollResultsVisibilityInput.afterEnd
          : PollResultsVisibilityInput.always);

  bool get canAddAnswer => _answers.length < limits.answers;

  bool get canRemoveAnswer => _answers.length > 1;

  List<int> get durationOptions {
    final List<int> options = <int>[
      for (final int hours in _kDurationPresets)
        if (hours <= limits.durationHours) hours,
    ];
    return options.isEmpty ? const <int>[1] : options;
  }

  PollDraftAnswer? addAnswer() {
    if (!canAddAnswer) {
      return null;
    }
    final PollDraftAnswer answer = _createAnswer();
    _answers.add(answer);
    notifyListeners();
    return answer;
  }

  void removeAnswer(PollDraftAnswer answer) {
    if (!canRemoveAnswer || !_answers.remove(answer)) {
      return;
    }
    notifyListeners();
    WidgetsBinding.instance.addPostFrameCallback((_) => answer.dispose());
  }

  void setEmoji(PollDraftAnswer answer, PollEmoji? emoji) {
    answer.emoji = emoji;
    notifyListeners();
  }

  void insertQuestionEmoji(PollEmoji emoji) {
    final TextEditingValue value = question.value;
    final TextSelection selection = value.selection;
    final int start = selection.isValid ? selection.start : value.text.length;
    final int end = selection.isValid ? selection.end : value.text.length;
    final String wire = emoji.markdown;
    final String next = value.text.replaceRange(start, end, wire);
    if (next.length > limits.questionLength) {
      return;
    }
    question.value = TextEditingValue(
      text: next,
      selection: TextSelection.collapsed(offset: start + wire.length),
    );
  }

  void setDuration(int hours) {
    durationHours = hours;
    notifyListeners();
  }

  void setAllowMultiselect({required bool value}) {
    allowMultiselect = value;
    notifyListeners();
  }

  void setAnonymousVoting({required bool value}) {
    _anonymousVoting = value;
    notifyListeners();
  }

  void setResultsVisibility(PollResultsVisibilityInput value) {
    _resultsVisibility = value;
    notifyListeners();
  }

  PollCreateRequest? buildRequest() {
    final String trimmedQuestion = question.text.trim();
    final List<PollCreateRequestAnswers> filled = <PollCreateRequestAnswers>[
      for (final PollDraftAnswer answer in _answers)
        if (answer.text.text.trim() case final String text when text.isNotEmpty)
          PollCreateRequestAnswers(
            pollMedia: PollCreateRequestAnswersPollMedia(
              text: text,
              emoji: switch (answer.emoji) {
                null => null,
                PollEmoji(id: null, :final name) =>
                  PollCreateRequestAnswersPollMediaEmoji(name: name),
                PollEmoji(:final id, :final name, :final animated) =>
                  PollCreateRequestAnswersPollMediaEmoji(
                    id: id,
                    name: name,
                    animated: animated,
                  ),
              },
            ),
          ),
    ];
    questionMissing = trimmedQuestion.isEmpty;
    answersMissing = filled.isEmpty;
    notifyListeners();
    if (questionMissing || answersMissing) {
      return null;
    }
    return PollCreateRequest(
      question: PollCreateRequestQuestion(text: trimmedQuestion),
      answers: filled,
      duration: durationHours,
      allowMultiselect: allowMultiselect,
      anonymousVoting: anonymousVoting,
      resultsVisibility: resultsVisibility,
    );
  }

  PollDraftAnswer _createAnswer() {
    final PollDraftAnswer answer = PollDraftAnswer(_nextKey++);
    answer.text.addListener(() {
      if (answersMissing && answer.text.text.isNotEmpty) {
        answersMissing = false;
        notifyListeners();
      }
    });
    return answer;
  }

  void _handleQuestionChanged() {
    if (questionMissing && question.text.isNotEmpty) {
      questionMissing = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    question.dispose();
    questionFocus.dispose();
    for (final PollDraftAnswer answer in _answers) {
      answer.dispose();
    }
    super.dispose();
  }
}
