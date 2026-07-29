import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 4));
    if (mounted) {
      context.go('/auth-state');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Main quiz animation
            Lottie.asset(
              'assets/animations/quizstartscreen.json',
              height: 160,
              repeat: true,
            ),
            const SizedBox(height: 8),
            // Text animation overlay
            Lottie.asset(
              'assets/animations/txtanimation.json',
              height: 80,
              repeat: true,
            ),
            const SizedBox(height: 24),
            Text(
              'QuizMaster',
              style: AppTextStyles.displayLarge.copyWith(
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Test your knowledge',
              style: AppTextStyles.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}