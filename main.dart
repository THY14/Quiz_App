import 'package:flutter/material.dart';
import 'data/repositories/quiz_mock_repository.dart';
import 'models/quiz.dart';
import 'ui/screens/start_screen.dart';
import 'ui/screens/question_screen.dart';
import 'ui/screens/result_screen.dart';

void main() {
  final quiz = QuizMockRepository().loadQuiz();
  runApp(MyApp(quiz: quiz));
}

class MyApp extends StatefulWidget {
  final Quiz quiz;

  const MyApp({super.key, required this.quiz});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int screenIndex = 0;
  int questionIndex = 0;
  List<int> answers = [];

  void goToStart() {
    setState(() {
      screenIndex = 0;
      questionIndex = 0;
      answers = [];
    });
  }

  void startQuiz() {
    setState(() {
      screenIndex = 1;
    });
  }

  void answerQuestion(int choice) {
    answers.add(choice);

    if (questionIndex < widget.quiz.questions.length - 1) {
      setState(() {
        questionIndex++;
      });
    } else {
      setState(() {
        screenIndex = 2; // rs screen
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget screen;

    if (screenIndex == 0) {
      screen = StartScreen(onPressed: startQuiz);
    } else if (screenIndex == 1) {
      screen = QuestionScreen(
        quiz: widget.quiz,
        questionIndex: questionIndex,
        onPressed: answerQuestion,
      );
    } else {
      screen = ResultScreen(
        quiz: widget.quiz,
        answers: answers,
        onPressed: goToStart,
      );
    }

    return MaterialApp(home: Scaffold(body: screen));
  }
}
