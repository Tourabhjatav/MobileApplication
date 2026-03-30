import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/exercise_poses.dart';
import '../models/models.dart';
import '../widgets/stick_figure_animation.dart';
import '../widgets/timer_component.dart';

class ExerciseDetailScreen extends StatelessWidget {
  final Exercise exercise;
  final DayExercise? dayExercise;

  const ExerciseDetailScreen({super.key, required this.exercise, this.dayExercise});

  @override
  Widget build(BuildContext context) {
    final catColor = AppTheme.getCategoryColor(exercise.category);
    final poses = ExercisePoses.getPoses(exercise.id);

    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            backgroundColor: AppTheme.darkSurface,
            expandedHeight: 380,
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_rounded, color: AppTheme.textPrimary),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [catColor.withAlpha(30), AppTheme.darkBg],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 50, left: 16, right: 16),
                    child: StickFigureAnimation(
                      startPose: poses.$1,
                      endPose: poses.$2,
                      accentColor: catColor,
                      equipment: exercise.equipment,
                      exerciseName: exercise.name,
                    ),
                  ),
                ),
              ),
              title: Text(
                exercise.name,
                style: const TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Info chips
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildChip(exercise.category, catColor),
                      _buildChip(exercise.equipment, AppTheme.textTertiary),
                      _buildChip(exercise.difficulty, AppTheme.orange400),
                    ],
                  ),

                  // Sets & reps
                  const SizedBox(height: 20),
                  _buildInfoRow(catColor),

                  // Target muscles
                  const SizedBox(height: 24),
                  _buildSection('🎯 Target Muscles', catColor,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: exercise.targetMuscles.map((m) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: m.isPrimary
                                ? catColor.withAlpha(30)
                                : AppTheme.darkSurfaceLight,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: m.isPrimary
                                  ? catColor.withAlpha(60)
                                  : Colors.transparent,
                            ),
                          ),
                          child: Text(
                            '${m.name}${m.isPrimary ? ' ●' : ''}',
                            style: TextStyle(
                              color: m.isPrimary ? catColor : AppTheme.textSecondary,
                              fontSize: 13,
                              fontWeight: m.isPrimary ? FontWeight.w600 : FontWeight.w400,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  // Step-by-step instructions
                  const SizedBox(height: 24),
                  _buildSection('📋 Step-by-Step Guide', catColor,
                    child: Column(
                      children: exercise.steps.map((step) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: catColor.withAlpha(30),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Center(
                                  child: Text(
                                    '${step.stepNumber}',
                                    style: TextStyle(
                                      color: catColor,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      step.instruction,
                                      style: const TextStyle(
                                        color: AppTheme.textPrimary,
                                        fontSize: 14,
                                        height: 1.5,
                                      ),
                                    ),
                                    if (step.breathingCue.isNotEmpty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 4),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                          decoration: BoxDecoration(
                                            color: step.breathingCue == 'INHALE'
                                                ? AppTheme.cyan500.withAlpha(20)
                                                : AppTheme.orange500.withAlpha(20),
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            step.breathingCue == 'INHALE'
                                                ? '🫁 Breathe IN'
                                                : '💨 Breathe OUT',
                                            style: TextStyle(
                                              color: step.breathingCue == 'INHALE'
                                                  ? AppTheme.cyan400
                                                  : AppTheme.orange400,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  // Common mistakes
                  const SizedBox(height: 24),
                  _buildSection('⚠️ Common Mistakes', AppTheme.red400,
                    child: Column(
                      children: exercise.commonMistakes.map((mistake) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppTheme.darkCard,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.white.withAlpha(13)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Text('❌', style: TextStyle(fontSize: 14)),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        mistake.mistake,
                                        style: const TextStyle(
                                          color: AppTheme.red400,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    const Text('✅', style: TextStyle(fontSize: 14)),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        mistake.correction,
                                        style: const TextStyle(
                                          color: AppTheme.green400,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),

                  // Tips
                  if (exercise.tips.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.cyan500.withAlpha(15),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppTheme.cyan500.withAlpha(30)),
                      ),
                      child: Row(
                        children: [
                          const Text('💡', style: TextStyle(fontSize: 20)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              exercise.tips,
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
                    ),
                  ],

                  // Timer
                  const SizedBox(height: 24),
                  TimerComponent(initialSeconds: dayExercise?.restSeconds ?? exercise.restSeconds),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildInfoRow(Color color) {
    final sets = dayExercise?.sets ?? exercise.sets;
    final reps = dayExercise?.reps ?? exercise.reps;
    final rest = dayExercise?.restSeconds ?? exercise.restSeconds;

    return Row(
      children: [
        Expanded(child: _buildInfoCard('Sets', '$sets', color)),
        const SizedBox(width: 10),
        Expanded(child: _buildInfoCard('Reps', reps, color)),
        const SizedBox(width: 10),
        Expanded(child: _buildInfoCard('Rest', '${rest}s', color)),
      ],
    );
  }

  Widget _buildInfoCard(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.darkCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withAlpha(13)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: AppTheme.textTertiary, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, Color color, {required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }
}
