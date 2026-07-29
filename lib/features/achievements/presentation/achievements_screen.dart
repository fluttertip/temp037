import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  static const List<Map<String, dynamic>> _achievements = [
    {'icon': Icons.emoji_events, 'title': 'First Quiz', 'desc': 'Complete your first quiz', 'unlocked': true, 'color': Color(0xFFFFD700)},
    {'icon': Icons.star, 'title': 'Perfect Score', 'desc': 'Get 100% on any quiz', 'unlocked': true, 'color': Color(0xFF6C3CC8)},
    {'icon': Icons.local_fire_department, 'title': 'On Fire', 'desc': 'Complete 5 quizzes in a row', 'unlocked': true, 'color': Color(0xFFFF6B35)},
    {'icon': Icons.speed, 'title': 'Speed Demon', 'desc': 'Answer in under 5 seconds', 'unlocked': false, 'color': Color(0xFF00B4D8)},
    {'icon': Icons.school, 'title': 'Scholar', 'desc': 'Complete all categories', 'unlocked': false, 'color': Color(0xFF10B981)},
    {'icon': Icons.diversity_3, 'title': 'Social Butterfly', 'desc': 'Share 3 quiz results', 'unlocked': false, 'color': Color(0xFFEC4899)},
    {'icon': Icons.nights_stay, 'title': 'Night Owl', 'desc': 'Play a quiz after midnight', 'unlocked': false, 'color': Color(0xFF7C3AED)},
    {'icon': Icons.repeat, 'title': 'Persistent', 'desc': 'Retry a quiz 3 times', 'unlocked': true, 'color': Color(0xFF14B8A6)},
  ];

  @override
  Widget build(BuildContext context) {
    final unlockedCount = _achievements.where((a) => a['unlocked'] as bool).length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Achievements', style: AppTextStyles.headingMedium),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Stats header
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.primaryLight],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const Icon(Icons.emoji_events, color: Colors.white, size: 40),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$unlockedCount / ${_achievements.length}',
                      style: AppTextStyles.displayMedium.copyWith(
                        color: Colors.white,
                        fontSize: 28,
                      ),
                    ),
                    Text(
                      'Achievements Unlocked',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Progress ring
                SizedBox(
                  width: 48,
                  height: 48,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: unlockedCount / _achievements.length,
                        strokeWidth: 4,
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                      Center(
                        child: Text(
                          '${(unlockedCount / _achievements.length * 100).round()}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2, end: 0),

          // Grid of achievements
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _achievements.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.95,
              ),
              itemBuilder: (context, index) {
                final a = _achievements[index];
                return _AchievementCard(
                  icon: a['icon'] as IconData,
                  title: a['title'] as String,
                  desc: a['desc'] as String,
                  unlocked: a['unlocked'] as bool,
                  color: a['color'] as Color,
                  index: index,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _AchievementCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  final bool unlocked;
  final Color color;
  final int index;

  const _AchievementCard({
    required this.icon,
    required this.title,
    required this.desc,
    required this.unlocked,
    required this.color,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: unlocked
            ? Border.all(color: color.withValues(alpha: 0.25), width: 1.5)
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: unlocked ? 0.05 : 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: null,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: unlocked
                        ? color.withValues(alpha: 0.12)
                        : Colors.grey.withValues(alpha: 0.08),
                  ),
                  child: Icon(
                    icon,
                    color: unlocked ? color : Colors.grey,
                    size: 22,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  title,
                  style: AppTextStyles.titleSmall.copyWith(
                    color: unlocked ? AppColors.textPrimary : AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: Colors.grey,
                    fontSize: 10,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (!unlocked)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Icon(Icons.lock_outline, size: 12, color: Colors.grey.withValues(alpha: 0.5)),
                  ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(duration: 300.ms, delay: (index * 60).ms).scaleXY(begin: 0.9, end: 1.0);
  }
}