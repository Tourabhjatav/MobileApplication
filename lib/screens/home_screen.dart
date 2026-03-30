import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/program_data.dart';
import '../data/progress_manager.dart';
import '../models/models.dart';
import 'workout_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  UserProgress? _progress;
  late AnimationController _animController;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final progress = await ProgressManager.loadProgress();
    setState(() => _progress = progress);
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_progress == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: AppTheme.cyan500)),
      );
    }

    final currentDayNum = (_progress!.completedDays.length + 1).clamp(1, 30);
    final todayWorkout = ProgramData.getDay(currentDayNum);
    final completedCount = _progress!.completedDays.length;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              FadeTransition(
                opacity: _animController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'OFFLINE GYM',
                      style: TextStyle(
                        color: AppTheme.cyan400,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _getGreeting(),
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      completedCount == 0
                          ? 'Ready to start your fitness journey?'
                          : 'Day $currentDayNum of 30 • Keep pushing!',
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Progress overview card
              _buildProgressCard(completedCount),

              const SizedBox(height: 20),

              // Today's workout card
              _buildTodayWorkoutCard(todayWorkout, currentDayNum),

              const SizedBox(height: 20),

              // Quick stats row
              _buildQuickStats(),

              const SizedBox(height: 20),

              // Streak card
              if (_progress!.currentStreak > 0) _buildStreakCard(),

              const SizedBox(height: 20),

              // Motivational quote
              _buildMotivationCard(),
            ],
          ),
        ),
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning 💪';
    if (hour < 17) return 'Good Afternoon 🔥';
    return 'Good Evening 🌙';
  }

  Widget _buildProgressCard(int completed) {
    final percent = completed / 30.0;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.cyan700.withOpacity(0.3),
            AppTheme.purple500.withOpacity(0.15),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.cyan500.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                '30-Day Progress',
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppTheme.cyan500.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$completed / 30',
                  style: const TextStyle(
                    color: AppTheme.cyan400,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: percent,
              minHeight: 10,
              backgroundColor: AppTheme.darkSurfaceLight,
              valueColor: const AlwaysStoppedAnimation(AppTheme.cyan500),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${(percent * 100).toInt()}% Complete',
            style: const TextStyle(
              color: AppTheme.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTodayWorkoutCard(WorkoutDay workout, int dayNum) {
    final focusColor = AppTheme.getCategoryColor(workout.focus);
    final isCompleted = _progress!.completedDays.contains(dayNum);

    return GestureDetector(
      onTap: () {
        if (!workout.isRestDay || workout.exercises.isNotEmpty) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => WorkoutScreen(
                day: workout,
                onComplete: () async {
                  await ProgressManager.completeDay(dayNum);
                  _loadProgress();
                },
              ),
            ),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.darkCard,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isCompleted
                ? AppTheme.green500.withOpacity(0.3)
                : focusColor.withOpacity(0.2),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: focusColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'DAY $dayNum',
                    style: TextStyle(
                      color: focusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.darkSurfaceLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    workout.focus,
                    style: TextStyle(
                      color: focusColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Spacer(),
                if (isCompleted)
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppTheme.green500.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.check, color: AppTheme.green500, size: 18),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              workout.title,
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              workout.description,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 13,
                height: 1.4,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildInfoChip(Icons.timer_outlined, '${workout.estimatedMinutes} min'),
                const SizedBox(width: 12),
                _buildInfoChip(Icons.fitness_center, '${workout.exercises.length} exercises'),
                const SizedBox(width: 12),
                _buildDifficultyChip(workout.difficulty),
                const Spacer(),
                if (!isCompleted && !workout.isRestDay)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppTheme.cyan500, AppTheme.purple500],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'START',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppTheme.textTertiary, size: 14),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(color: AppTheme.textTertiary, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildDifficultyChip(int level) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        return Icon(
          Icons.bolt,
          size: 12,
          color: i < level ? AppTheme.orange400 : AppTheme.darkSurfaceLighter,
        );
      }),
    );
  }

  Widget _buildQuickStats() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            '🔥',
            '${_progress!.currentStreak}',
            'Streak',
            AppTheme.orange500,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            '💪',
            '${_progress!.totalWorkouts}',
            'Workouts',
            AppTheme.cyan500,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            '🏆',
            '${_progress!.achievements.length}',
            'Badges',
            AppTheme.purple500,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String emoji, String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.textTertiary,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStreakCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.orange500.withOpacity(0.15),
            AppTheme.red500.withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.orange500.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Text('🔥', style: TextStyle(fontSize: 32)),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${_progress!.currentStreak} Day Streak!',
                style: const TextStyle(
                  color: AppTheme.orange400,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'Best: ${_progress!.longestStreak} days • Keep it up!',
                style: const TextStyle(
                  color: AppTheme.textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMotivationCard() {
    final quotes = [
      '"The only bad workout is the one that didn\'t happen." 💪',
      '"Your body can stand almost anything. It\'s your mind you have to convince."',
      '"The pain you feel today will be the strength you feel tomorrow."',
      '"Don\'t wish for it. Work for it." 🔥',
      '"Every rep counts. Every day matters."',
      '"You don\'t have to be great to start, but you have to start to be great."',
    ];
    final quote = quotes[DateTime.now().day % quotes.length];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          const Text('💡', style: TextStyle(fontSize: 24)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              quote,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 14,
                fontStyle: FontStyle.italic,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
