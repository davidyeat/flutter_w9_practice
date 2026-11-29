import 'package:flutter/material.dart';

import '../../../model/answer.dart';
import '../../../model/question.dart';
import '../../widgets/app_button.dart';
import '../../widgets/question_result_item.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.score,
    required this.questions,
    required this.answers,
    required this.onReStartPressed,
  });

  final int score;
  final List<Question> questions;
  final List<Answer> answers;
  final VoidCallback onReStartPressed;

  String? _getPlayerAnswer(String questionId) {
    for (final answer in answers) {
      if (answer.questionId == questionId) {
        return answer.answerChoice;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "You got $score on ${questions.length} questions",
              style: const TextStyle(
                fontSize: 25,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            for (int i = 0; i < questions.length; i++)
              QuestionResultItem(
                questionNumber: i + 1,
                question: questions[i],
                playerAnswer: _getPlayerAnswer(questions[i].id),
              ),
            const SizedBox(height: 30),
            AppButton(
              "Restart Quiz",
              onTap: onReStartPressed,
              icon: Icons.restart_alt,
            ),
          ],
        ),
      ),
    );
  }
}
