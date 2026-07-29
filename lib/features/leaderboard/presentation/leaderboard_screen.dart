import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  // Mock leaderboard data
  static const List<Map<String, dynamic>> _leaderboard = [
    {'rank': 1, 'name': 'QuizMaster', 'score': 9850, 'avatar': 'Q', 'color': Color(0xFFFFD700)},
    {'rank': 2, 'name': 'BrainWave', 'score': 9200, 'avatar': 'B', 'color': Color(0xFFC0C0C0)},
    {'rank': 3, 'name': 'KnowItAll', 'score': 8800, 'avatar': 'K', 'color': Color(0xFFCD7F32)},
    {'rank': 4, 'name': 'SmartCookie', 'score': 7900, 'avatar': 'S', 'color': AppColors.primary},
    {'rank': 5, 'name': 'TriviaKing', 'score': 7450, 'avatar': 'T', 'color': AppColors.primary},
    {'rank': 6, 'name': 'QuickMind', 'score': 6800, 'avatar': 'Q', 'color': AppColors.primary},
    {'rank': 7, 'name': 'FactFinder', 'score': 6200, 'avatar': 'F', 'color': AppColors.primary},
    {'rank': 8, 'name': 'GeniusLab', 'score': 5500, 'avatar': 'G', 'color': AppColors.primary},
    {'rank': 9, 'name': 'LearnFast', 'score': 4800, 'avatar': 'L', 'color': AppColors.primary},
    {'rank': 10, 'name': 'QuizBee', 'score': 4100, 'avatar': 'Q', 'color': AppColors.primary},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Leaderboard',
          style: AppTextStyles.headingMedium,
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Podium
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.15),
                  Colors.transparent,
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // 2nd place
                _PodiumItem(
                  rank: 2,
                  name: _leaderboard[1]['name'] as String,
                  avatar: _leaderboard[1]['avatar'] as String,
                  color: _leaderboard[1]['color'] as Color,
                  height: 80,
                  delay: 100,
                ),
                const SizedBox(width: 12),
                // 1st place
                _PodiumItem(
                  rank: 1,
                  name: _leaderboard[0]['name'] as String,
                  avatar: _leaderboard[0]['avatar'] as String,
                  color: _leaderboard[0]['color'] as Color,
                  height: 110,
                  isTop: true,
                  delay: 0,
                ),
                const SizedBox(width: 12),
                // 3rd place
                _PodiumItem(
                  rank: 3,
                  name: _leaderboard[2]['name'] as String,
                  avatar: _leaderboard[2]['avatar'] as String,
                  color: _leaderboard[2]['color'] as Color,
                  height: 60,
                  delay: 200,
                ),
              ],
            ),
          ),
          // Leaderboard list
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: _leaderboard.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final entry = _leaderboard[index];
                final isTop3 = index < 3;
                return _LeaderboardRow(
                  rank: entry['rank'] as int,
                  name: entry['name'] as String,
                  score: entry['score'] as int,
                  avatar: entry['avatar'] as String,
                  color: entry['color'] as Color,
                  isTop3: isTop3,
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

class _PodiumItem extends StatelessWidget {
  final int rank;
  final String name;
  final String avatar;
  final Color color;
  final double height;
  final bool isTop;
  final int delay;

  const _PodiumItem({
    required this.rank,
    required this.name,
    required this.avatar,
    required this.color,
    required this.height,
    this.isTop = false,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Crown for 1st
        if (isTop)
          const Icon(Icons.emoji_events, color: Color(0xFFFFD700), size: 28)
              .animate().fadeIn(duration: 400.ms, delay: delay.ms).scaleXY(begin: 0, end: 1),
        if (isTop) const SizedBox(height: 4),
        CircleAvatar(
          radius: isTop ? 24 : 20,
          backgroundColor: color,
          child: Text(
            avatar,
            style: TextStyle(
              color: Colors.white,
              fontSize: isTop ? 20 : 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ).animate().fadeIn(duration: 400.ms, delay: delay.ms).slideY(begin: 0.3, end: 0),
        const SizedBox(height: 4),
        Container(
          width: isTop ? 60 : 48,
          height: height,
          decoration: BoxDecoration(
            color: color.withValues(alpha: isTop ? 0.3 : 0.15),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: Center(
            child: Text(
              '#$rank',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: isTop ? 16 : 12,
              ),
            ),
          ),
        ).animate().fadeIn(duration: 400.ms, delay: (delay + 100).ms).slideY(begin: 0.5, end: 0),
      ],
    );
  }
}

class _LeaderboardRow extends StatelessWidget {
  final int rank;
  final String name;
  final int score;
  final String avatar;
  final Color color;
  final bool isTop3;
  final int index;

  const _LeaderboardRow({
    required this.rank,
    required this.name,
    required this.score,
    required this.avatar,
    required this.color,
    required this.isTop3,
    required this.index,
  });

  IconData _medalIcon() {
    switch (rank) {
      case 1: return Icons.emoji_events;
      case 2: return Icons.military_tech;
      case 3: return Icons.military_tech;
      default: return Icons.circle;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: isTop3 ? Border.all(color: color.withValues(alpha: 0.3), width: 1.5) : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Rank
          SizedBox(
            width: 32,
            child: isTop3
                ? Icon(_medalIcon(), color: color, size: 24)
                : Text(
                    '$rank',
                    style: AppTextStyles.titleLarge.copyWith(
                      color: AppColors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
          ),
          const SizedBox(width: 12),
          // Avatar
          CircleAvatar(
            radius: 18,
            backgroundColor: color.withValues(alpha: 0.2),
            child: Text(
              avatar,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Name
          Expanded(
            child: Text(
              name,
              style: AppTextStyles.titleMedium,
            ),
          ),
          // Score
          Text(
            score.toString(),
            style: AppTextStyles.titleLarge.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms, delay: (index * 60).ms).slideX(begin: 0.1, end: 0);
  }
}