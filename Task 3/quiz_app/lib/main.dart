import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app.dart';
import 'cubit/quiz_cubit.dart';
import 'data/quiz_questions.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => QuizCubit(questions: quizQuestions),
      child: const QuizApp(),
    ),
  );
}
