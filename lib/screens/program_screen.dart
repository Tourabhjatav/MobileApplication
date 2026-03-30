import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/program_data.dart';
import '../data/progress_manager.dart';
import '../models/models.dart';
import 'workout_screen.dart';

class ProgramScreen extends StatefulWidget {
  const ProgramScreen({super.key});

  @override
  State<ProgramScreen> createState() => _ProgramScreenState();
}

class _ProgramScreenState extends State<ProgramScreen> {
  UserProgress? _progress;
  int _selectedWeek = 1;

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final progress = await ProgressManager.loadProgress();
    setState(() {
      _progress = progress;
      // Auto-select the current week
      final currentDay = progress.completedDays.length + 1;
      _selectedWeek = ((currentDay - 1) ~/ 7) + 1;
      if (_selectedWeek > 5) _selectedWeek = 5;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_progress == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: AppTheme.cyan500)),
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '30-Day Program',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${_progress!.completedDays.length} days completed',
                    style: const TextStyle(
                      color: AppTheme.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // Week selector
            SizedBox(
              height: 48,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: List.generate(5, (i) {
                  final week = i + 1;
                  final isSelected = _selectedWeek == week;
                  final weekNames = ['Foundation', 'Building', 'Progression', 'Strength', 'Final'];
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedWeek = week),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppTheme.cyan500.withOpacity(0.15)
                              : AppTheme.darkCard,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? AppTheme.cyan500
                                : Colors.white.withOpacity(0.05),
                          ),
                        ),
                        child: Text(
                          weekNames[i],
                          style: TextStyle(
                            color: isSelected ? AppTheme.cyan400 : AppTheme.textSecondary,
                            fontSize: 14,
                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 8),

            // Day list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                physics: const BouncingScrollPhysics(),
                itemCount: ProgramData.getWeek(_selectedWeek).length,
                itemBuilder: (context, index) {
                  final day = ProgramData.getWeek(_selectedWeek)[index];
                  final isCompleted = _progress!.completedDays.contains(day.dayNumber);
                  final isCurrent = day.dayNumber == _progress!.completedDays.length + 1;
                  final focusColor = AppTheme.getCategoryColor(day.focus);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: GestureDetector(
                      onTap: () {
                        if (!day.isRestDay || day.exercises.isNotEmpty) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => WorkoutScreen(
                                day: day,
                                onComplete: () async {
                                  await ProgressManager.completeDay(day.dayNumber);
                                  _loadProgress();
                                },
                              ),
                            ),
                          );
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: isCurrent
                              ? focusColor.withOpacity(0.08)
                              : AppTheme.darkCard,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isCurrent
                                ? focusColor.withOpacity(0.3)
                                : isCompleted
                                    ? AppTheme.green500.withOpacity(0.2)
                                    : Colors.white.withOpacity(0.05),
                            width: isCurrent ? 1.5 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            // Day number badge
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: isCompleted
                                    ? AppTheme.green500.withOpacity(0.15)
                                    : isCurrent
                                        ? focusColor.withOpacity(0.15)
                                        : AppTheme.darkSurfaceLight,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: isCompleted
                                    ? const Icon(Icons.check_rounded, color: AppTheme.green500, size: 22)
                                    : Text(
                                        '${day.dayNumber}',
                                        style: TextStyle(
                                          color: isCurrent ? focusColor : AppTheme.textSecondary,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            // Info
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          day.title,
                                          style: const TextStyle(
                                            color: AppTheme.textPrimary,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      if (isCurrent)
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                          decoration: BoxDecoration(
                                            color: focusColor.withOpacity(0.15),
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            'TODAY',
                                            style: TextStyle(
                                              color: focusColor,
                                              fontSize: 10,
                                              fontWeight: FontWeight.w700,
                                              letterSpacing: 1,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: focusColor.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          day.focus,
                                          style: TextStyle(
                                            color: focusColor,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                      if (!day.isRestDay) ...[
                                        const SizedBox(width: 8),
                                        Text(
                                          '${day.estimatedMinutes} min • ${day.exercises.length} exercises',
                                          style: const TextStyle(
                                            color: AppTheme.textTertiary,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            if (!day.isRestDay || day.exercises.isNotEmpty)
                              Icon(
                                Icons.chevron_right_rounded,
                                color: AppTheme.textTertiary,
                                size: 22,
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
