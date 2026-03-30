import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/progress_manager.dart';
import '../models/models.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  UserProgress? _progress;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final progress = await ProgressManager.loadProgress();
    setState(() => _progress = progress);
  }

  @override
  Widget build(BuildContext context) {
    if (_progress == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: AppTheme.cyan500)),
      );
    }

    final achievements = ProgressManager.getAllAchievements(_progress!.achievements);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your Progress',
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Track your 30-day journey',
                style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14),
              ),

              const SizedBox(height: 24),

              // Big stats
              _buildBigStatsRow(),

              const SizedBox(height: 24),

              // Calendar
              _buildCalendarSection(),

              const SizedBox(height: 24),

              // Achievements
              const Text(
                '🏆 Achievements',
                style: TextStyle(color: AppTheme.textPrimary, fontSize: 18, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              ...achievements.map((a) => _buildAchievementCard(a)),

              const SizedBox(height: 24),

              // Reset button
              Center(
                child: TextButton(
                  onPressed: () => _showResetDialog(),
                  child: const Text(
                    'Reset Progress',
                    style: TextStyle(color: AppTheme.textTertiary, fontSize: 13),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBigStatsRow() {
    return Row(
      children: [
        Expanded(
          child: _buildBigStat(
            '${_progress!.completedDays.length}',
            'Days\nCompleted',
            AppTheme.cyan500,
            Icons.calendar_today_rounded,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildBigStat(
            '${_progress!.currentStreak}',
            'Current\nStreak',
            AppTheme.orange500,
            Icons.local_fire_department_rounded,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildBigStat(
            '${_progress!.longestStreak}',
            'Best\nStreak',
            AppTheme.purple500,
            Icons.emoji_events_rounded,
          ),
        ),
      ],
    );
  }

  Widget _buildBigStat(String value, String label, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.15)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(color: color, fontSize: 28, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: AppTheme.textTertiary, fontSize: 11, height: 1.3),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '📅 30-Day Calendar',
            style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              crossAxisSpacing: 6,
              mainAxisSpacing: 6,
            ),
            itemCount: 30,
            itemBuilder: (context, index) {
              final dayNum = index + 1;
              final isCompleted = _progress!.completedDays.contains(dayNum);
              final isCurrent = dayNum == _progress!.completedDays.length + 1;

              return Container(
                decoration: BoxDecoration(
                  color: isCompleted
                      ? AppTheme.green500.withOpacity(0.2)
                      : isCurrent
                          ? AppTheme.cyan500.withOpacity(0.15)
                          : AppTheme.darkSurfaceLight,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isCompleted
                        ? AppTheme.green500.withOpacity(0.4)
                        : isCurrent
                            ? AppTheme.cyan500.withOpacity(0.4)
                            : Colors.transparent,
                    width: isCurrent ? 1.5 : 1,
                  ),
                ),
                child: Center(
                  child: isCompleted
                      ? const Icon(Icons.check, color: AppTheme.green400, size: 16)
                      : Text(
                          '$dayNum',
                          style: TextStyle(
                            color: isCurrent ? AppTheme.cyan400 : AppTheme.textTertiary,
                            fontSize: 12,
                            fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          // Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegendItem(AppTheme.green500, 'Done'),
              const SizedBox(width: 16),
              _buildLegendItem(AppTheme.cyan500, 'Today'),
              const SizedBox(width: 16),
              _buildLegendItem(AppTheme.darkSurfaceLight, 'Upcoming'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color.withOpacity(0.3),
            borderRadius: BorderRadius.circular(3),
            border: Border.all(color: color.withOpacity(0.5)),
          ),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: AppTheme.textTertiary, fontSize: 11)),
      ],
    );
  }

  Widget _buildAchievementCard(Achievement achievement) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: achievement.isUnlocked
              ? AppTheme.yellow400.withOpacity(0.06)
              : AppTheme.darkCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: achievement.isUnlocked
                ? AppTheme.yellow400.withOpacity(0.2)
                : Colors.white.withOpacity(0.05),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: achievement.isUnlocked
                    ? AppTheme.yellow400.withOpacity(0.1)
                    : AppTheme.darkSurfaceLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                  achievement.isUnlocked ? achievement.icon : '🔒',
                  style: TextStyle(fontSize: achievement.isUnlocked ? 22 : 18),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    achievement.title,
                    style: TextStyle(
                      color: achievement.isUnlocked ? AppTheme.textPrimary : AppTheme.textTertiary,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    achievement.description,
                    style: TextStyle(
                      color: achievement.isUnlocked ? AppTheme.textSecondary : AppTheme.textTertiary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            if (achievement.isUnlocked)
              Icon(Icons.check_circle_rounded, color: AppTheme.green400, size: 20),
          ],
        ),
      ),
    );
  }

  void _showResetDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.darkSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Reset Progress?', style: TextStyle(color: AppTheme.textPrimary)),
        content: const Text(
          'This will clear all your completed days, streaks, and achievements. This cannot be undone.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: AppTheme.textTertiary)),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await ProgressManager.resetProgress();
              _loadProgress();
            },
            child: const Text('Reset', style: TextStyle(color: AppTheme.red500)),
          ),
        ],
      ),
    );
  }
}
