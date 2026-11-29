import 'package:flutter/material.dart';

import '../../model/question.dart';
import '../theme/theme.dart';

class QuestionResultItem extends StatelessWidget {
  const QuestionResultItem({
    super.key,
    required this.questionNumber,
    required this.question,
    required this.playerAnswer,
  });

  final int questionNumber;
  final Question question;
  final String? playerAnswer;

  @override
  Widget build(BuildContext context) {
    final bool isCorrect = playerAnswer == question.goodAnswer;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 24.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor:
                isCorrect ? AppTheme.goodAnswer : AppTheme.badAnswer,
            child: Text(
              '$questionNumber',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  question.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Your answer: ${playerAnswer ?? "No answer"}',
                  style: TextStyle(
                    color: isCorrect ? AppTheme.goodAnswer : AppTheme.badAnswer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (!isCorrect)
                  Text(
                    'Correct answer: ${question.goodAnswer}',
                    style: TextStyle(
                      color: AppTheme.goodAnswer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
