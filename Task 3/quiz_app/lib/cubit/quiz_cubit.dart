import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/question.dart';
import 'quiz_state.dart';

class QuizCubit extends Cubit<QuizState> {
  // Constructor to initialize the QuizCubit with a list of questions and the initial state.
  // The questions are stored as an unmodifiable list to prevent external modifications.
  // if not unmodifiable, the list of questions could be changed from outside the cubit, which could lead to unexpected behavior.
  QuizCubit({required List<Question> questions})
    : questions = List.unmodifiable(questions),
      super(const QuizState());
  final List<Question> questions;
  Question get currentQuestion => questions[state.currentIndex];
  void selectAnswer(int selectedIndex) {
    if (state.isFinished || state.status != AnswerStatus.unanswered) return;
    final question = currentQuestion;
    final isCorrect = selectedIndex == question.correctOptionIndex;
    emit(
      state.copyWith(
        status: isCorrect ? AnswerStatus.correct : AnswerStatus.wrong,
        selectedOptionIndex: selectedIndex,
        score: isCorrect ? state.score + 1 : state.score,
      ),
    );
  }

  void nextQuestion() {
    if (state.isFinished || state.status == AnswerStatus.unanswered) return;
    final isLastQuestion = state.currentIndex == questions.length - 1;
    if (isLastQuestion) {
      emit(state.copyWith(isFinished: true));
      return;
    }
    emit(
      state.copyWith(
        currentIndex: state.currentIndex + 1,
        status: AnswerStatus.unanswered,
        clearSelectedOption: true,
      ),
    );
  }

  void resetQuiz() {
    emit(const QuizState());
  }
}
