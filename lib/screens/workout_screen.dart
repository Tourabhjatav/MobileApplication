import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/exercise_data.dart';
import '../models/models.dart';
import '../widgets/exercise_preview_card.dart';
import 'exercise_flow_screen.dart';
import 'exercise_detail_screen.dart';

class WorkoutScreen extends StatefulWidget {
  final WorkoutDay day;
  final VoidCallback onComplete;

  const WorkoutScreen({super.key, required this.day, required this.onComplete});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  @override
  Widget build(BuildContext context) {
    final focusColor = AppTheme.getCategoryColor(widget.day.focus);

    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, color: AppTheme.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Day ${widget.day.dayNumber}',
              style: TextStyle(color: focusColor, fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 1),
            ),
            Text(
              widget.day.title,
              style: const TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Description
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: focusColor.withAlpha(15),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: focusColor.withAlpha(30)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline_rounded, color: focusColor, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      widget.day.description,
                      style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, height: 1.4),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // START WORKOUT button (launches ExerciseFlowScreen)
            if (widget.day.exercises.isNotEmpty) ...[
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ExerciseFlowScreen(
                          day: widget.day,
                          onComplete: () {
                            widget.onComplete();
                            Navigator.pop(context); // Pop back to home/program
                          },
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: focusColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.play_circle_filled_rounded, size: 24),
                      SizedBox(width: 10),
                      Text(
                        'START EXERCISE-BY-EXERCISE',
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, letterSpacing: 0.5),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  'Swipe through each exercise with guided animation',
                  style: TextStyle(color: AppTheme.textTertiary, fontSize: 12),
                ),
              ),
            ],

            // Warm-up
            if (widget.day.warmUp.isNotEmpty) ...[
              const SizedBox(height: 24),
              _buildSectionTitle('🔥 Warm-Up', AppTheme.orange400),
              const SizedBox(height: 10),
              ...widget.day.warmUp.map((w) => _buildChecklistItem(w)),
            ],

            // Exercise list
            if (widget.day.exercises.isNotEmpty) ...[
              const SizedBox(height: 24),
              _buildSectionTitle('💪 Exercises (${widget.day.exercises.length})', AppTheme.cyan400),
              const SizedBox(height: 12),
              ...widget.day.exercises.asMap().entries.map(
                (entry) => _buildExerciseItem(entry.key, entry.value, focusColor),
              ),
            ],

            // Cool-down
            if (widget.day.coolDown.isNotEmpty) ...[
              const SizedBox(height: 24),
              _buildSectionTitle('🧊 Cool-Down', AppTheme.stretchColor),
              const SizedBox(height: 10),
              ...widget.day.coolDown.map((c) => _buildChecklistItem(c)),
            ],

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color color) {
    return Text(
      title,
      style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.w700),
    );
  }

  Widget _buildChecklistItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppTheme.textTertiary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseItem(int index, DayExercise dayExercise, Color focusColor) {
    final exercise = ExerciseData.getExercise(dayExercise.exerciseId);
    if (exercise == null) return const SizedBox();

    return ExercisePreviewCard(
      exercise: exercise,
      dayExercise: dayExercise,
      index: index,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ExerciseDetailScreen(
              exercise: exercise,
              dayExercise: dayExercise,
            ),
          ),
        );
      },
    );
  }
}
