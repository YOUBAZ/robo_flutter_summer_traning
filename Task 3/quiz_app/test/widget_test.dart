import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/app.dart';
import 'package:quiz_app/cubit/quiz_cubit.dart';
import 'package:quiz_app/data/quiz_questions.dart';

void main() {
  testWidgets('displays the first question and its options', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => QuizCubit(questions: quizQuestions),
        child: const QuizApp(),
      ),
    );

    expect(find.text('Question 1 / 4'), findsOneWidget);
    expect(find.text(quizQuestions.first.text), findsOneWidget);

    for (final option in quizQuestions.first.options) {
      expect(find.text(option), findsOneWidget);
    }
  });

  testWidgets('displays Correct after selecting the correct answer', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => QuizCubit(questions: quizQuestions),
        child: const QuizApp(),
      ),
    );

    final question = quizQuestions.first;
    final correctAnswer = question.options[question.correctOptionIndex];

    await tester.tap(find.text(correctAnswer));
    await tester.pump();

    expect(find.text('Correct'), findsOneWidget);
    expect(find.text('Next Question'), findsOneWidget);

    await tester.tap(find.text('Next Question'));
    await tester.pump();

    expect(find.text('Question 2 / 4'), findsOneWidget);
    expect(find.text(quizQuestions[1].text), findsOneWidget);
  });
}
