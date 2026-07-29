import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  // Mock quiz history data
  static const List<Map<String, dynamic>> _history = [
    {'category': 'Science', 'score': '4/5', 'percentage': 80, 'date': 'Today, 2:30 PM', 'passed': true},
    {'category': 'History', 'score': '3/5', 'percentage': 60, 'date': 'Today, 11:15 AM', 'passed': true},
    {'category': 'Geography', 'score': '2/5', 'percentage': 40, 'date': 'Yesterday', 'passed': false},
    {'category': 'Math', 'score': '5/5', 'percentage': 100, 'date': 'Yesterday', 'passed': true},
    {'category': 'Technology', 'score': '4/5', 'percentage': 80, 'date': '2 days ago', 'passed': true},
    {'category': 'Sports', 'score': '3/5', 'percentage': 60, 'date': '3 days ago', 'passed': true},
    {'category': 'Entertainment', 'score': '1/5', 'percentage': 20, 'date': '4 days ago', 'passed': false},
    {'category': 'Science', 'score': '3/5', 'percentage': 60, 'date': '5 days ago', 'passed': true},
  ];

  @override
  Widget build(BuildContext context) {
    final avgScore = _history.fold<int>(0, (sum, h) => sum + (h['percentage'] as int)) ~/ _history.length;
    final passedCount = _history.where((h) => h['passed'] as bool).length;
    final streak = _calculateStreak();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Quiz History', style: AppTextStyles.headingMedium),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Stats row
          Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Row(
              children: [
                Expanded(child: _StatCard(icon: Icons.analytics_outlined, label: 'Avg Score', value: '$avgScore%', color: AppColors.primary)),
                const SizedBox(width: 10),
                Expanded(child: _StatCard(icon: Icons.check_circle_outline, label: 'Passed', value: '$passedCount', color: AppColors.success)),
                const SizedBox(width: 10),
                Expanded(child: _StatCard(icon: Icons.local_fire_department_outlined, label: 'Streak', value: '$streak', color: const Color(0xFFFF6B35))),
              ],
            ),
          ).animate().fadeIn(duration: 400.ms),

          // Section header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text('Recent Quizzes', style: AppTextStyles.titleLarge),
                const Spacer(),
                Text('${_history.length} total', style: AppTextStyles.labelSmall),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // List
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _history.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final h = _history[index];
                return _HistoryRow(
                  category: h['category'] as String,
                  score: h['score'] as String,
                  percentage: h['percentage'] as int,
                  date: h['date'] as String,
                  passed: h['passed'] as bool,
                  index: index,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  int _calculateStreak() {
    int streak = 0;
    for (final h in _history) {
      if (h['passed'] as bool) {
        streak++;
      } else {
        break;
      }
    }
    return streak;
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatCard({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 6),
          Text(
            value,
            style: AppTextStyles.headingMedium.copyWith(color: color, fontSize: 20),
          ),
          Text(
            label,
            style: AppTextStyles.labelSmall,
          ),
        ],
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  final String category;
  final String score;
  final int percentage;
  final String date;
  final bool passed;
  final int index;

  const _HistoryRow({
    required this.category,
    required this.score,
    required this.percentage,
    required this.date,
    required this.passed,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Category icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: passed
                  ? AppColors.success.withValues(alpha: 0.1)
                  : AppColors.error.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              passed ? Icons.check_circle : Icons.cancel,
              color: passed ? AppColors.success : AppColors.error,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(category, style: AppTextStyles.titleSmall),
                const SizedBox(height: 2),
                Text(date, style: AppTextStyles.labelSmall.copyWith(fontSize: 11)),
              ],
            ),
          ),
          // Score
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(score, style: AppTextStyles.titleLarge.copyWith(
                color: passed ? AppColors.success : AppColors.error,
                fontWeight: FontWeight.bold,
              )),
              Text('$percentage%', style: AppTextStyles.labelSmall),
            ],
          ),
          const SizedBox(width: 4),
          Icon(Icons.chevron_right, color: AppColors.textSecondary.withValues(alpha: 0.4), size: 18),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms, delay: (index * 50).ms).slideX(begin: 0.05, end: 0);
  }
}