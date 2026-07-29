import 'package:flutter/material.dart';
import '../data/quiz_service.dart';

class QuizProvider extends ChangeNotifier {
  final QuizService _quizService = QuizService();

  // Categories
  List<QuizCategory> categories = [];
  bool isLoadingCategories = false;
  String? categoriesError;

  // Current quiz session
  List<QuizQuestion> questions = [];
  String currentCategory = '';
  int currentQuestionIndex = 0;
  int? selectedOptionIndex;
  bool isAnswered = false;
  bool isAnswerCorrect = false;
  int correctCount = 0;
  bool isLoadingQuestions = false;
  String? questionsError;

  Future<void> fetchCategories() async {
    if (categories.isNotEmpty) return;

    isLoadingCategories = true;
    categoriesError = null;
    notifyListeners();

    final result = await _quizService.fetchCategories();
    result.when(
      success: (data) {
        categories = data;
      },
      failure: (message, _) {
        categoriesError = message;
      },
    );
    isLoadingCategories = false;
    notifyListeners();
  }

  Future<void> selectCategory(String category) async {
    currentCategory = category;
    isLoadingQuestions = true;
    questionsError = null;
    notifyListeners();

    final result = await _quizService.fetchQuestions(category);
    result.when(
      success: (data) {
        questions = data;
        currentQuestionIndex = 0;
        correctCount = 0;
        selectedOptionIndex = null;
        isAnswered = false;
        isAnswerCorrect = false;
      },
      failure: (message, _) {
        questionsError = message;
      },
    );
    isLoadingQuestions = false;
    notifyListeners();
  }

  void selectOption(int index) {
    if (isAnswered) return;

    selectedOptionIndex = index;
    isAnswered = true;
    isAnswerCorrect = index == questions[currentQuestionIndex].correctAnswer;
    if (isAnswerCorrect) {
      correctCount++;
    }
    notifyListeners();
  }

  void nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      currentQuestionIndex++;
      selectedOptionIndex = null;
      isAnswered = false;
      isAnswerCorrect = false;
      notifyListeners();
    }
  }

  bool get isLastQuestion => currentQuestionIndex >= questions.length - 1;

  void resetQuiz() {
    currentQuestionIndex = 0;
    selectedOptionIndex = null;
    isAnswered = false;
    isAnswerCorrect = false;
    correctCount = 0;
    questions = [];
    currentCategory = '';
    notifyListeners();
  }
}