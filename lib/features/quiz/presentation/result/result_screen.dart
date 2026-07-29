import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/services.dart';
import '../quiz_provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<QuizProvider>(
      builder: (context, quiz, _) {
        final totalQuestions = quiz.questions.length;
        final correct = quiz.correctCount;
        final percentage = totalQuestions > 0 ? (correct / totalQuestions) * 100 : 0.0;
        final isPassed = percentage >= 50;

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            title: const Text('Quiz Complete'),
            automaticallyImplyLeading: false,
          ),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Result icon
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isPassed
                          ? AppColors.success.withOpacity(0.1)
                          : AppColors.error.withOpacity(0.1),
                    ),
                    child: Icon(
                      isPassed ? Icons.emoji_events : Icons.replay,
                      size: 60,
                      color: isPassed ? AppColors.success : AppColors.error,
                    ),
                  ).animate().fadeIn(duration: 600.ms).scaleXY(begin: 0.5, end: 1.0),
                  const SizedBox(height: 24),

                  Text(
                    isPassed ? 'Congratulations!' : 'Keep Practicing!',
                    style: AppTextStyles.displayMedium,
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
                  const SizedBox(height: 12),

                  Text(
                    isPassed
                        ? 'You did a great job!'
                        : 'Don\'t give up, try again!',
                    style: AppTextStyles.bodyLarge,
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(duration: 600.ms, delay: 300.ms),
                  const SizedBox(height: 40),

                  // Score card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 48),
                      child: Column(
                        children: [
                          Text(
                            '$correct/$totalQuestions',
                            style: AppTextStyles.scoreText,
                          ).animate().fadeIn(duration: 600.ms, delay: 400.ms),
                          const SizedBox(height: 8),
                          Text(
                            '${percentage.round()}%',
                            style: AppTextStyles.displayMedium.copyWith(
                              color: isPassed ? AppColors.success : AppColors.error,
                            ),
                          ).animate().fadeIn(duration: 600.ms, delay: 500.ms),
                          const SizedBox(height: 16),
                          Text(
                            'Correct Answers',
                            style: AppTextStyles.bodyMedium,
                          ).animate().fadeIn(duration: 600.ms, delay: 600.ms),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _StatItem(
                        icon: Icons.check_circle,
                        label: 'Correct',
                        value: '$correct',
                        color: AppColors.success,
                      ),
                      const SizedBox(width: 48),
                      _StatItem(
                        icon: Icons.cancel,
                        label: 'Wrong',
                        value: '${totalQuestions - correct}',
                        color: AppColors.error,
                      ),
                    ],
                  ),
                  const SizedBox(height: 48),

                  // Buttons
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        quiz.resetQuiz();
                        context.go('/home');
                      },
                      icon: const Icon(Icons.home_outlined),
                      label: Text('Go Home', style: AppTextStyles.buttonText),
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                  ).animate().fadeIn(duration: 600.ms, delay: 700.ms),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        quiz.selectCategory(quiz.currentCategory);
                        context.go('/quiz');
                      },
                      icon: const Icon(Icons.replay),
                      label: Text('Play Again', style: AppTextStyles.labelLarge),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                    ),
                  ).animate().fadeIn(duration: 600.ms, delay: 800.ms),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 8),
        Text(
          value,
          style: AppTextStyles.displayMedium.copyWith(color: color),
        ),
        Text(label, style: AppTextStyles.labelSmall),
      ],
    );
  }
}