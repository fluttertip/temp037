import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'auth_provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  State<EmailVerificationScreen> createState() => _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  bool _isChecking = false;
  bool _isSending = false;
  String? _message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.mark_email_unread_outlined,
                  size: 100,
                  color: AppColors.primary,
                ).animate().fadeIn(duration: 600.ms).scaleXY(begin: 0.8, end: 1.0),
                const SizedBox(height: 24),
                Text(
                  'Verify Your Email',
                  style: AppTextStyles.displayMedium,
                  textAlign: TextAlign.center,
                ).animate().fadeIn(duration: 600.ms, delay: 100.ms),
                const SizedBox(height: 16),
                Text(
                  'We\'ve sent a verification email to your address.\nPlease check your inbox and click the link.',
                  style: AppTextStyles.bodyLarge,
                  textAlign: TextAlign.center,
                ).animate().fadeIn(duration: 600.ms, delay: 200.ms),
                const SizedBox(height: 48),

                if (_message != null)
                  Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: _message!.contains('success') || _message!.contains('verified')
                          ? AppColors.success.withOpacity(0.1)
                          : AppColors.error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _message!.contains('success') || _message!.contains('verified')
                            ? AppColors.success.withOpacity(0.3)
                            : AppColors.error.withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          _message!.contains('success') || _message!.contains('verified')
                              ? Icons.check_circle_outline
                              : Icons.error_outline,
                          color: _message!.contains('success') || _message!.contains('verified')
                              ? AppColors.success
                              : AppColors.error,
                          size: 20,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _message!,
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: _message!.contains('success') || _message!.contains('verified')
                                  ? AppColors.success
                                  : AppColors.error,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                // Check verification button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton.icon(
                    onPressed: _isChecking
                        ? null
                        : () async {
                            setState(() {
                              _isChecking = true;
                              _message = null;
                            });
                            final auth = context.read<AuthProvider>();
                            final isVerified = await auth.checkEmailVerified();
                            if (isVerified && context.mounted) {
                              context.go('/home');
                            } else {
                              setState(() {
                                _message = 'Email not verified yet. Please check your inbox.';
                                _isChecking = false;
                              });
                            }
                          },
                    icon: _isChecking
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white),
                          )
                        : const Icon(Icons.refresh),
                    label: Text(
                      _isChecking ? 'Checking...' : 'I\'ve Verified',
                      style: AppTextStyles.buttonText,
                    ),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Resend button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: OutlinedButton.icon(
                    onPressed: _isSending
                        ? null
                        : () async {
                            setState(() {
                              _isSending = true;
                              _message = null;
                            });
                            final auth = context.read<AuthProvider>();
                            final error = await auth.sendVerificationEmail();
                            setState(() {
                              _isSending = false;
                              _message = error ?? 'Verification email sent successfully!';
                            });
                          },
                    icon: _isSending
                        ? const SizedBox(
                            height: 24,
                            width: 24,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          )
                        : const Icon(Icons.send_outlined),
                    label: Text(
                      _isSending ? 'Sending...' : 'Resend Email',
                      style: AppTextStyles.labelLarge,
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.primary),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Sign out
                TextButton(
                  onPressed: () async {
                    final auth = context.read<AuthProvider>();
                    await auth.signOut();
                    if (context.mounted) context.go('/login');
                  },
                  child: const Text('Sign out'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}