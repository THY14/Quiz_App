import '../../models/question.dart';
import '../../models/quiz.dart';

class QuizMockRepository {
  Quiz loadQuiz() {
    return Quiz(
      title: "General Knowledge Quiz",
      questions: [
        Question(
          text: "What is the capital city of Japan?",
          choices: ["Tokyo", "Seoul", "Beijing", "Bangkok"],
          correctIndex: 0,
        ),
        Question(
          text: "Which planet is known as the Red Planet?",
          choices: ["Venus", "Mars", "Jupiter", "Saturn"],
          correctIndex: 1,
        ),
        Question(
          text: "What is the largest ocean on Earth?",
          choices: ["Atlantic Ocean", "Indian Ocean", "Pacific Ocean", "Arctic Ocean"],
          correctIndex: 2,
        ),
      ],
    );
  }
}
