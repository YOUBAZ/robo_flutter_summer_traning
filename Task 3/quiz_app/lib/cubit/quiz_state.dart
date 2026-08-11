enum AnswerStatus { correct, wrong, unanswered }

class QuizState {
  const QuizState({
    this.currentIndex = 0,
    this.score = 0,
    this.status = AnswerStatus.unanswered,
    this.selectedOptionIndex,
    this.isFinished = false,
  });
  final int currentIndex;
  final int score;
  final AnswerStatus status;
  final int? selectedOptionIndex;
  final bool isFinished;

  QuizState copyWith({
    int? currentIndex,
    int? score,
    AnswerStatus? status,
    int? selectedOptionIndex,
    bool? isFinished,
    bool? clearSelectedOption,
  }) {
    return QuizState(
      currentIndex: currentIndex ?? this.currentIndex,
      score: score ?? this.score,
      status: status ?? this.status,
      selectedOptionIndex: clearSelectedOption == true
          ? null
          : selectedOptionIndex ?? this.selectedOptionIndex,
      isFinished: isFinished ?? this.isFinished,
    );
  }
}
