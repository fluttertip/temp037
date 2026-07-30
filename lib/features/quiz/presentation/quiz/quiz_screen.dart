import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/services.dart';
import '../quiz_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Consumer<QuizProvider>(
          builder: (context, quiz, _) => Text(
            quiz.currentCategory.isNotEmpty ? quiz.currentCategory : 'Quiz',
            style: AppTextStyles.headingMedium,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.read<QuizProvider>().resetQuiz();
            context.go('/home');
          },
        ),
      ),
      body: Consumer<QuizProvider>(
        builder: (context, quiz, _) {
          if (quiz.isLoadingQuestions) {
            return const Center(child: CircularProgressIndicator());
          }

          if (quiz.questionsError != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 64, color: AppColors.error),
                    const SizedBox(height: 16),
                    Text(
                      quiz.questionsError!,
                      style: AppTextStyles.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        context.read<QuizProvider>().selectCategory(quiz.currentCategory);
                      },
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (quiz.questions.isEmpty) {
            return Center(
              child: Text('No questions found', style: AppTextStyles.bodyLarge),
            );
          }

          final question = quiz.questions[quiz.currentQuestionIndex];

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Progress bar
                Row(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: (quiz.currentQuestionIndex + 1) / quiz.questions.length,
                          backgroundColor: Colors.grey[200],
                          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                          minHeight: 8,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      '${quiz.currentQuestionIndex + 1}/${quiz.questions.length}',
                      style: AppTextStyles.labelLarge,
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                // Question number
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Question ${quiz.currentQuestionIndex + 1}',
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Question text
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      question.question,
                      style: AppTextStyles.headingMedium.copyWith(
                        color: AppColors.textPrimary,
                        height: 1.4,
                      ),
                    ),
                  ),
                ).animate().fadeIn(duration: 400.ms, delay: 100.ms),

                const SizedBox(height: 24),

                // Options
                Expanded(
                  child: ListView.builder(
                    itemCount: question.options.length,
                    itemBuilder: (context, index) {
                      return _OptionTile(
                        option: question.options[index],
                        index: index,
                        isSelected: quiz.selectedOptionIndex == index,
                        isAnswered: quiz.isAnswered,
                        isCorrect: index == question.correctAnswer,
                      ).animate().fadeIn(
                        duration: 300.ms,
                        delay: (150 + index * 80).ms,
                      ).slideX(begin: 0.1, end: 0);
                    },
                  ),
                ),

                // Next/Finish button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (!quiz.isAnswered) return;
                      HapticFeedback.lightImpact();

                      if (quiz.isLastQuestion) {
                        context.go('/result');
                      } else {
                        quiz.nextQuestion();
                      }
                    },
                    icon: quiz.isAnswered ? const Icon(Icons.arrow_forward) : const SizedBox.shrink(),
                    label: Text(
                      !quiz.isAnswered
                          ? 'Select an answer'
                          : quiz.isLastQuestion
                              ? 'See Results'
                              : 'Next Question',
                      style: AppTextStyles.buttonText,
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: quiz.isAnswered ? AppColors.primary : Colors.grey[300],
                      foregroundColor: quiz.isAnswered ? Colors.white : Colors.grey[500],
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final String option;
  final int index;
  final bool isSelected;
  final bool isAnswered;
  final bool isCorrect;

  const _OptionTile({
    required this.option,
    required this.index,
    required this.isSelected,
    required this.isAnswered,
    required this.isCorrect,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor = AppColors.surface;
    Color borderColor = const Color(0xFFE5E7EB);
    Color textColor = AppColors.textPrimary;
    Widget? leadingIcon;

    if (isAnswered) {
      if (isSelected && isCorrect) {
        backgroundColor = AppColors.success.withValues(alpha: 0.1);
        borderColor = AppColors.success;
        textColor = AppColors.success;
        leadingIcon = const Icon(Icons.check_circle, color: AppColors.success);
      } else if (isSelected && !isCorrect) {
        backgroundColor = AppColors.error.withValues(alpha: 0.1);
        borderColor = AppColors.error;
        textColor = AppColors.error;
        leadingIcon = const Icon(Icons.cancel, color: AppColors.error);
      } else if (isCorrect) {
        backgroundColor = AppColors.success.withValues(alpha: 0.05);
        borderColor = AppColors.success.withValues(alpha: 0.5);
        leadingIcon = const Icon(Icons.check_circle_outline, color: AppColors.success);
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          if (!isAnswered) {
            HapticFeedback.selectionClick();
            context.read<QuizProvider>().selectOption(index);
          }
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor, width: isSelected || (isAnswered && isCorrect) ? 2 : 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.03),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              if (leadingIcon != null) ...[
                leadingIcon,
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  option,
                  style: AppTextStyles.bodyLarge.copyWith(
                    color: textColor,
                    fontWeight: isSelected || (isAnswered && isCorrect) ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
              if (!isAnswered)
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFFD1D5DB), width: 2),
                  ),
                  child: isSelected
                      ? Container(
                          margin: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary,
                          ),
                        )
                      : null,
                ),
            ],
          ),
        ),
      ),
    );
  }
}