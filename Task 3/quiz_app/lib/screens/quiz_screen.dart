import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/quiz_cubit.dart';
import '../cubit/quiz_state.dart';
import '../models/question.dart';
import '../widgets/answer_option.dart';
import 'result_screen.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<QuizCubit, QuizState>(
      builder: (context, state) {
        final quizCubit = context.read<QuizCubit>();

        if (state.isFinished) {
          return ResultScreen(state: state);
        }

        final question = quizCubit.currentQuestion;

        return Scaffold(
          appBar: AppBar(title: const Text('Flutter Quiz'), centerTitle: true),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _QuestionCounter(
                    currentQuestion: state.currentIndex + 1,
                    totalQuestions: quizCubit.questions.length,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    question.text,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 32),
                  ...List.generate(question.options.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: AnswerOption(
                        text: question.options[index],
                        backgroundColor: _optionColor(
                          index: index,
                          question: question,
                          state: state,
                        ),
                        isEnabled: state.status == AnswerStatus.unanswered,
                        onTap: () {
                          quizCubit.selectAnswer(index);
                        },
                      ),
                    );
                  }),
                  if (state.status != AnswerStatus.unanswered) ...[
                    const SizedBox(height: 16),
                    _AnswerFeedback(status: state.status),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: quizCubit.nextQuestion,
                      child: Text(
                        state.currentIndex == quizCubit.questions.length - 1
                            ? 'See Result'
                            : 'Next Question',
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Color _optionColor({
    required int index,
    required Question question,
    required QuizState state,
  }) {
    if (state.status == AnswerStatus.unanswered) {
      return Colors.blue;
    }

    if (index == question.correctOptionIndex) {
      return Colors.green;
    }

    if (index == state.selectedOptionIndex) {
      return Colors.red;
    }

    return Colors.grey;
  }
}

class _QuestionCounter extends StatelessWidget {
  const _QuestionCounter({
    required this.currentQuestion,
    required this.totalQuestions,
  });

  final int currentQuestion;
  final int totalQuestions;

  @override
  Widget build(BuildContext context) {
    return Text(
      'Question $currentQuestion / $totalQuestions',
      style: Theme.of(context).textTheme.titleMedium,
      textAlign: TextAlign.center,
    );
  }
}

class _AnswerFeedback extends StatelessWidget {
  const _AnswerFeedback({required this.status});

  final AnswerStatus status;

  @override
  Widget build(BuildContext context) {
    final isCorrect = status == AnswerStatus.correct;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          isCorrect ? Icons.check_circle : Icons.cancel,
          color: isCorrect ? Colors.green : Colors.red,
        ),
        const SizedBox(width: 8),
        Text(
          isCorrect ? 'Correct' : 'Wrong',
          style: TextStyle(
            color: isCorrect ? Colors.green : Colors.red,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
