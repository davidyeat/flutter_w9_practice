import 'package:flutter/material.dart';
import 'package:w9_practice/ui/screens/questions/question_screen.dart';
import 'package:w9_practice/ui/screens/result/result_screen.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';

enum QuizScreen { welcome, question, result }

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  QuizScreen _currentScreen = QuizScreen.welcome;
  int _currentQuestionIndex = 0;

  void onStartPressed() {
    setState(() {
      _currentScreen = QuizScreen.question;
      _currentQuestionIndex = 0;
    });
  }

  void onAnswerSelected(String answer) {
    final currentQuestion =
        widget.quizService.quiz.questions[_currentQuestionIndex];
    widget.quizService.setPlayerAnswer(
      questionId: currentQuestion.id,
      answerChoice: answer,
    );

    setState(() {
      if (_currentQuestionIndex <
          widget.quizService.quiz.questions.length - 1) {
        _currentQuestionIndex++;
      } else {
        _currentScreen = QuizScreen.result;
      }
    });
  }

  void onReStartPressed() {
    widget.quizService.resetAnswers();
    setState(() {
      _currentScreen = QuizScreen.welcome;
      _currentQuestionIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final Widget currentWidget = switch (_currentScreen) {
      QuizScreen.welcome => WelcomeScreen(
          title: widget.quizService.quiz.title,
          onStartPresssed: onStartPressed),
      QuizScreen.question => QuestionScreen(
          question: widget.quizService.quiz.questions[_currentQuestionIndex],
          onAnswerSelected: onAnswerSelected),
      QuizScreen.result => ResultScreen(
          score: widget.quizService.getScore(),
          questions: widget.quizService.quiz.questions,
          answers: widget.quizService.quiz.answers,
          onReStartPressed: onReStartPressed,
        )
    };

    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          child: currentWidget,
        ),
      ),
    );
  }
}
