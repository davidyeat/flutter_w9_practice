import 'answer.dart';
import 'question.dart';

class Quiz {
  final String title;
  final List<Question> questions;
  final List<Answer> answers = [];

  Quiz({required this.title, required this.questions});
}
