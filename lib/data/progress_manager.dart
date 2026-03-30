import 'package:shared_preferences/shared_preferences.dart';
import '../models/models.dart';

class ProgressManager {
  static const String _keyCompletedDays = 'completed_days';
  static const String _keyCurrentStreak = 'current_streak';
  static const String _keyLongestStreak = 'longest_streak';
  static const String _keyTotalWorkouts = 'total_workouts';
  static const String _keyStartDate = 'start_date';
  static const String _keyAchievements = 'achievements';
  static const String _keyLastWorkoutDate = 'last_workout_date';

  static Future<UserProgress> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final completedDaysStr = prefs.getStringList(_keyCompletedDays) ?? [];
    final completedDays = completedDaysStr.map((e) => int.parse(e)).toSet();
    final currentStreak = prefs.getInt(_keyCurrentStreak) ?? 0;
    final longestStreak = prefs.getInt(_keyLongestStreak) ?? 0;
    final totalWorkouts = prefs.getInt(_keyTotalWorkouts) ?? 0;
    final startDateMs = prefs.getInt(_keyStartDate) ?? DateTime.now().millisecondsSinceEpoch;
    final achievementsStr = prefs.getStringList(_keyAchievements) ?? [];

    return UserProgress(
      completedDays: completedDays,
      currentStreak: currentStreak,
      longestStreak: longestStreak,
      totalWorkouts: totalWorkouts,
      startDate: DateTime.fromMillisecondsSinceEpoch(startDateMs),
      achievements: achievementsStr.toSet(),
    );
  }

  static Future<void> completeDay(int dayNumber) async {
    final prefs = await SharedPreferences.getInstance();
    final completedDaysStr = prefs.getStringList(_keyCompletedDays) ?? [];
    final completedDays = completedDaysStr.map((e) => int.parse(e)).toSet();

    if (completedDays.contains(dayNumber)) return;

    completedDays.add(dayNumber);
    await prefs.setStringList(
      _keyCompletedDays,
      completedDays.map((e) => e.toString()).toList(),
    );

    // Update streak
    final lastWorkoutStr = prefs.getString(_keyLastWorkoutDate);
    final today = DateTime.now();
    final todayStr = '${today.year}-${today.month}-${today.day}';

    int currentStreak = prefs.getInt(_keyCurrentStreak) ?? 0;

    if (lastWorkoutStr != null) {
      final parts = lastWorkoutStr.split('-');
      final lastDate = DateTime(
        int.parse(parts[0]),
        int.parse(parts[1]),
        int.parse(parts[2]),
      );
      final diff = today.difference(lastDate).inDays;
      if (diff <= 1) {
        currentStreak++;
      } else {
        currentStreak = 1;
      }
    } else {
      currentStreak = 1;
    }

    await prefs.setInt(_keyCurrentStreak, currentStreak);
    await prefs.setString(_keyLastWorkoutDate, todayStr);

    int longestStreak = prefs.getInt(_keyLongestStreak) ?? 0;
    if (currentStreak > longestStreak) {
      longestStreak = currentStreak;
      await prefs.setInt(_keyLongestStreak, longestStreak);
    }

    int totalWorkouts = prefs.getInt(_keyTotalWorkouts) ?? 0;
    totalWorkouts++;
    await prefs.setInt(_keyTotalWorkouts, totalWorkouts);

    // Check achievements
    await _checkAchievements(prefs, completedDays, currentStreak, totalWorkouts);
  }

  static Future<void> _checkAchievements(
    SharedPreferences prefs,
    Set<int> completedDays,
    int streak,
    int totalWorkouts,
  ) async {
    final achievements = (prefs.getStringList(_keyAchievements) ?? []).toSet();

    if (completedDays.length >= 1) achievements.add('first_workout');
    if (completedDays.length >= 7) achievements.add('one_week');
    if (completedDays.length >= 14) achievements.add('two_weeks');
    if (completedDays.length >= 21) achievements.add('three_weeks');
    if (completedDays.length >= 30) achievements.add('thirty_days');
    if (streak >= 3) achievements.add('streak_3');
    if (streak >= 7) achievements.add('streak_7');
    if (streak >= 14) achievements.add('streak_14');
    if (streak >= 30) achievements.add('streak_30');
    if (totalWorkouts >= 10) achievements.add('ten_workouts');
    if (totalWorkouts >= 20) achievements.add('twenty_workouts');

    await prefs.setStringList(_keyAchievements, achievements.toList());
  }

  static Future<void> resetProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyCompletedDays);
    await prefs.remove(_keyCurrentStreak);
    await prefs.remove(_keyLongestStreak);
    await prefs.remove(_keyTotalWorkouts);
    await prefs.remove(_keyStartDate);
    await prefs.remove(_keyAchievements);
    await prefs.remove(_keyLastWorkoutDate);
  }

  static List<Achievement> getAllAchievements(Set<String> unlocked) {
    return [
      Achievement(
        id: 'first_workout',
        title: 'First Step',
        description: 'Complete your first workout',
        icon: '🎯',
        isUnlocked: unlocked.contains('first_workout'),
      ),
      Achievement(
        id: 'one_week',
        title: 'One Week Down',
        description: 'Complete 7 days of training',
        icon: '📅',
        isUnlocked: unlocked.contains('one_week'),
      ),
      Achievement(
        id: 'two_weeks',
        title: 'Two Weeks Strong',
        description: 'Complete 14 days of training',
        icon: '💪',
        isUnlocked: unlocked.contains('two_weeks'),
      ),
      Achievement(
        id: 'three_weeks',
        title: 'Unstoppable',
        description: 'Complete 21 days of training',
        icon: '🔥',
        isUnlocked: unlocked.contains('three_weeks'),
      ),
      Achievement(
        id: 'thirty_days',
        title: 'Gym Warrior',
        description: 'Complete all 30 days!',
        icon: '🏆',
        isUnlocked: unlocked.contains('thirty_days'),
      ),
      Achievement(
        id: 'streak_3',
        title: 'Hat Trick',
        description: '3-day workout streak',
        icon: '⚡',
        isUnlocked: unlocked.contains('streak_3'),
      ),
      Achievement(
        id: 'streak_7',
        title: 'On Fire',
        description: '7-day workout streak',
        icon: '🔥',
        isUnlocked: unlocked.contains('streak_7'),
      ),
      Achievement(
        id: 'streak_14',
        title: 'Dedicated',
        description: '14-day workout streak',
        icon: '💎',
        isUnlocked: unlocked.contains('streak_14'),
      ),
      Achievement(
        id: 'streak_30',
        title: 'Legend',
        description: '30-day workout streak',
        icon: '👑',
        isUnlocked: unlocked.contains('streak_30'),
      ),
      Achievement(
        id: 'ten_workouts',
        title: 'Getting Serious',
        description: 'Complete 10 total workouts',
        icon: '🏋️',
        isUnlocked: unlocked.contains('ten_workouts'),
      ),
      Achievement(
        id: 'twenty_workouts',
        title: 'Iron Will',
        description: 'Complete 20 total workouts',
        icon: '🦾',
        isUnlocked: unlocked.contains('twenty_workouts'),
      ),
    ];
  }
}
