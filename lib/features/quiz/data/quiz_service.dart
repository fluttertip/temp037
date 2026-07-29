import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/utils/result.dart';

class QuizService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<Result<List<QuizCategory>>> fetchCategories() async {
    try {
      final snapshot = await _firestore.collection('quizcategory').get();
      final categories = snapshot.docs.map((doc) {
        return QuizCategory(
          name: doc.id,
          imageUrl: doc['images'] as String? ?? '',
        );
      }).toList();
      return Success(categories);
    } catch (e) {
      return Failure('Failed to load categories.', error: e);
    }
  }

  Future<Result<List<QuizQuestion>>> fetchQuestions(String category) async {
    try {
      final snapshot = await _firestore
          .collection('quiz/category/$category')
          .get();

      final questions = snapshot.docs.take(10).map((doc) {
        final data = doc.data();
        return QuizQuestion(
          question: data['question'] as String? ?? '',
          options: List<String>.from(data['options'] as List? ?? []),
          correctAnswer: data['correctAnswer'] as int? ?? 0,
        );
      }).toList();

      if (questions.isEmpty) {
        return const Failure('No questions found for this category.');
      }

      return Success(questions);
    } catch (e) {
      return Failure('Failed to load questions.', error: e);
    }
  }
}

class QuizCategory {
  final String name;
  final String imageUrl;

  const QuizCategory({
    required this.name,
    required this.imageUrl,
  });
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswer;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswer,
  });
}