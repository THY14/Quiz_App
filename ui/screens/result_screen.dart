import 'package:flutter/material.dart';
import '../../models/quiz.dart';

class ResultScreen extends StatelessWidget {
  final Quiz quiz;
  final List<int> answers;
  final VoidCallback onPressed;

  const ResultScreen({
    super.key, 
    required this.quiz,
    required this.answers,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final score = _calculateScore();

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Your Score",
            style: TextStyle(fontSize: 26),
          ),
          SizedBox(height: 20),
          Text(
            "$score / ${quiz.questions.length}",
            style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 40),
          ElevatedButton(
            onPressed: onPressed,
            child: Text("Back to Home"),
          )
        ],
      ),
    );
  }

  int _calculateScore() {
    int score = 0;
    for (int i = 0; i < quiz.questions.length; i++) {
      if (answers[i] == quiz.questions[i].correctIndex) {
        score++;
      }
    }
    return score;
  }
}
