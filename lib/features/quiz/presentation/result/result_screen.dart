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
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 16),

                // Result icon
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isPassed
                        ? AppColors.success.withValues(alpha: 0.1)
                        : AppColors.error.withValues(alpha: 0.1),
                  ),
                  child: Icon(
                    isPassed ? Icons.emoji_events : Icons.replay,
                    size: 50,
                    color: isPassed ? AppColors.success : AppColors.error,
                  ),
                ).animate().fadeIn(duration: 600.ms).scaleXY(begin: 0.5, end: 1.0),
                const SizedBox(height: 20),

                Text(
                  isPassed ? 'Congratulations!' : 'Keep Practicing!',
                  style: AppTextStyles.displayMedium,
                  textAlign: TextAlign.center,
                ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
                const SizedBox(height: 8),

                Text(
                  isPassed
                      ? 'You did a great job!'
                      : 'Don\'t give up, try again!',
                  style: AppTextStyles.bodyLarge,
                  textAlign: TextAlign.center,
                ).animate().fadeIn(duration: 600.ms, delay: 300.ms),
                const SizedBox(height: 28),

                // Score card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 40),
                    child: Column(
                      children: [
                        Text(
                          '$correct/$totalQuestions',
                          style: AppTextStyles.scoreText,
                        ).animate().fadeIn(duration: 600.ms, delay: 400.ms),
                        const SizedBox(height: 6),
                        Text(
                          '${percentage.round()}%',
                          style: AppTextStyles.displayMedium.copyWith(
                            color: isPassed ? AppColors.success : AppColors.error,
                          ),
                        ).animate().fadeIn(duration: 600.ms, delay: 500.ms),
                        const SizedBox(height: 12),
                        Text(
                          'Correct Answers',
                          style: AppTextStyles.bodyMedium,
                        ).animate().fadeIn(duration: 600.ms, delay: 600.ms),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 28),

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
                const SizedBox(height: 32),

                // Buttons
                SizedBox(
                  width: double.infinity,
                  height: 52,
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
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 52,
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
                const SizedBox(height: 8),
              ],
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
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 6),
        Text(
          value,
          style: AppTextStyles.headingLarge.copyWith(color: color, fontWeight: FontWeight.bold),
        ),
        Text(label, style: AppTextStyles.labelSmall),
      ],
    );
  }
}