import '../models/question.dart';

const List<Question> quizQuestions = [
  Question(
    text: 'What is the capital of France?',
    options: [
      'London',
      'Paris',
      'Madrid',
      'Rome',
    ],
    correctOptionIndex: 1,
  ),
  Question(
    text: 'Which language is used to build Flutter applications?',
    options: [
      'Java',
      'Kotlin',
      'Dart',
      'Swift',
    ],
    correctOptionIndex: 2,
  ),
  Question(
    text: 'Which widget arranges its children vertically?',
    options: [
      'Row',
      'Column',
      'Stack',
      'Container',
    ],
    correctOptionIndex: 1,
  ),
  Question(
    text: 'Which package provides Cubit in Flutter?',
    options: [
      'provider',
      'flutter_bloc',
      'get_it',
      'shared_preferences',
    ],
    correctOptionIndex: 1,
  ),
];