import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../auth/presentation/auth_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Profile'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Avatar
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: AppColors.primaryGradient,
                  ),
                ),
                child: const Icon(
                  Icons.person,
                  size: 50,
                  color: Colors.white,
                ),
              ).animate().fadeIn(duration: 600.ms).scaleXY(begin: 0.8, end: 1.0),
              const SizedBox(height: 24),

              Text(
                user?.displayName ?? 'User',
                style: AppTextStyles.displayMedium,
              ).animate().fadeIn(duration: 600.ms, delay: 100.ms),
              const SizedBox(height: 8),

              Text(
                user?.email ?? '',
                style: AppTextStyles.bodyLarge,
              ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
              const SizedBox(height: 8),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: (user?.emailVerified ?? false)
                      ? AppColors.success.withOpacity(0.1)
                      : AppColors.warning.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  (user?.emailVerified ?? false) ? 'Email Verified' : 'Email Not Verified',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: (user?.emailVerified ?? false)
                        ? AppColors.success
                        : AppColors.warning,
                  ),
                ),
              ).animate().fadeIn(duration: 600.ms, delay: 300.ms),
              const SizedBox(height: 48),

              // Profile info card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _ProfileInfoRow(
                        icon: Icons.email_outlined,
                        label: 'Email',
                        value: user?.email ?? 'N/A',
                      ),
                      const Divider(height: 24),
                      _ProfileInfoRow(
                        icon: Icons.verified_user_outlined,
                        label: 'Account Status',
                        value: user?.emailVerified ?? false ? 'Active' : 'Pending Verification',
                      ),
                      const Divider(height: 24),
                      _ProfileInfoRow(
                        icon: Icons.calendar_today_outlined,
                        label: 'Provider',
                        value: 'Email / Google',
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(duration: 600.ms, delay: 400.ms),
              const SizedBox(height: 48),

              // Sign Out
 SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await auth.signOut();
                    if (context.mounted) context.go('/login');
                  },
                  icon: const Icon(Icons.logout),
                  label: Text('Sign Out', style: AppTextStyles.buttonText),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
              ).animate().fadeIn(duration: 600.ms, delay: 500.ms),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _ProfileInfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 24),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTextStyles.labelSmall),
            const SizedBox(height: 2),
            Text(value, style: AppTextStyles.titleLarge),
          ],
        ),
      ],
    );
  }
}