import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/exercise_data.dart';
import '../data/exercise_poses.dart';
import '../models/models.dart';
import '../widgets/stick_figure_animation.dart';
import '../widgets/timer_component.dart';

/// Full-screen exercise-by-exercise flow with PageView
class ExerciseFlowScreen extends StatefulWidget {
  final WorkoutDay day;
  final VoidCallback onComplete;

  const ExerciseFlowScreen({super.key, required this.day, required this.onComplete});

  @override
  State<ExerciseFlowScreen> createState() => _ExerciseFlowScreenState();
}

class _ExerciseFlowScreenState extends State<ExerciseFlowScreen> {
  late PageController _pageController;
  int _currentPage = 0;
  final Map<int, bool> _completedExercises = {};

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  int get _totalPages {
    int count = 0;
    if (widget.day.warmUp.isNotEmpty) count++; // warm-up page
    count += widget.day.exercises.length; // each exercise
    if (widget.day.coolDown.isNotEmpty) count++; // cool-down page
    count++; // completion page
    return count;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            _buildTopBar(),
            // Progress dots
            _buildProgressBar(),
            // PageView
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _totalPages,
                onPageChanged: (i) => setState(() => _currentPage = i),
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  return _buildPage(index);
                },
              ),
            ),
            // Bottom navigation
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _showExitDialog(),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.darkCard,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.close_rounded, color: AppTheme.textSecondary, size: 20),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Day ${widget.day.dayNumber}',
                  style: TextStyle(
                    color: AppTheme.getCategoryColor(widget.day.focus),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                  ),
                ),
                Text(
                  widget.day.title,
                  style: const TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppTheme.cyan500.withAlpha(30),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '${_currentPage + 1}/$_totalPages',
              style: const TextStyle(color: AppTheme.cyan400, fontSize: 13, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: LinearProgressIndicator(
          value: (_currentPage + 1) / _totalPages,
          minHeight: 4,
          backgroundColor: AppTheme.darkSurfaceLight,
          valueColor: AlwaysStoppedAnimation(AppTheme.getCategoryColor(widget.day.focus)),
        ),
      ),
    );
  }

  Widget _buildPage(int index) {
    final hasWarmup = widget.day.warmUp.isNotEmpty;
    final hasCooldown = widget.day.coolDown.isNotEmpty;
    final exerciseCount = widget.day.exercises.length;

    if (hasWarmup && index == 0) {
      return _buildWarmUpPage();
    }

    final exerciseStartIndex = hasWarmup ? 1 : 0;
    final exerciseEndIndex = exerciseStartIndex + exerciseCount;

    if (index >= exerciseStartIndex && index < exerciseEndIndex) {
      final exerciseIndex = index - exerciseStartIndex;
      return _buildExercisePage(exerciseIndex);
    }

    if (hasCooldown && index == exerciseEndIndex) {
      return _buildCoolDownPage();
    }

    return _buildCompletionPage();
  }

  Widget _buildWarmUpPage() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.orange500.withAlpha(30), AppTheme.red500.withAlpha(15)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.orange500.withAlpha(40)),
            ),
            child: Column(
              children: [
                const Text('🔥', style: TextStyle(fontSize: 48)),
                const SizedBox(height: 12),
                const Text(
                  'WARM-UP',
                  style: TextStyle(
                    color: AppTheme.orange400,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Get your body ready for the workout',
                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 14),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ...widget.day.warmUp.asMap().entries.map((entry) {
            return _buildWarmupItem(entry.key + 1, entry.value);
          }),
        ],
      ),
    );
  }

  Widget _buildWarmupItem(int num, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.darkCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withAlpha(13)),
        ),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: AppTheme.orange500.withAlpha(30),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  '$num',
                  style: const TextStyle(color: AppTheme.orange400, fontSize: 14, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(text, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14, height: 1.4)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExercisePage(int exerciseIndex) {
    final dayExercise = widget.day.exercises[exerciseIndex];
    final exercise = ExerciseData.getExercise(dayExercise.exerciseId);
    if (exercise == null) return const Center(child: Text('Exercise not found'));

    final poses = ExercisePoses.getPoses(dayExercise.exerciseId);
    final catColor = AppTheme.getCategoryColor(exercise.category);
    final isCompleted = _completedExercises[exerciseIndex] ?? false;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Exercise name and number
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: catColor.withAlpha(30),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Exercise ${exerciseIndex + 1} of ${widget.day.exercises.length}',
                  style: TextStyle(color: catColor, fontSize: 12, fontWeight: FontWeight.w700, letterSpacing: 0.5),
                ),
              ),
              const Spacer(),
              if (isCompleted)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.green500.withAlpha(30),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle, color: AppTheme.green400, size: 14),
                      SizedBox(width: 4),
                      Text('DONE', style: TextStyle(color: AppTheme.green400, fontSize: 11, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            exercise.name,
            style: const TextStyle(color: AppTheme.textPrimary, fontSize: 24, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            children: [
              _buildTag(exercise.category, catColor),
              _buildTag(exercise.equipment, AppTheme.textTertiary),
            ],
          ),

          const SizedBox(height: 16),

          // ANIMATION - the main feature
          StickFigureAnimation(
            startPose: poses.$1,
            endPose: poses.$2,
            accentColor: catColor,
            equipment: exercise.equipment,
            exerciseName: exercise.name,
          ),

          const SizedBox(height: 16),

          // Sets x Reps info
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [catColor.withAlpha(20), catColor.withAlpha(8)],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: catColor.withAlpha(40)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStat('Sets', '${dayExercise.sets}', catColor),
                Container(width: 1, height: 40, color: catColor.withAlpha(40)),
                _buildStat('Reps', dayExercise.reps, catColor),
                Container(width: 1, height: 40, color: catColor.withAlpha(40)),
                _buildStat('Rest', '${dayExercise.restSeconds}s', catColor),
              ],
            ),
          ),

          if (dayExercise.notes.isNotEmpty) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: catColor.withAlpha(15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: catColor.withAlpha(30)),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, color: catColor, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      dayExercise.notes,
                      style: TextStyle(color: catColor, fontSize: 13, fontStyle: FontStyle.italic),
                    ),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 20),

          // Step-by-step instructions
          const Text(
            '📋 How To Perform',
            style: TextStyle(color: AppTheme.textPrimary, fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...exercise.steps.map((step) => _buildStepCard(step, catColor)),

          // Common mistakes
          if (exercise.commonMistakes.isNotEmpty) ...[
            const SizedBox(height: 20),
            const Text(
              '⚠️ Watch Out For',
              style: TextStyle(color: AppTheme.red400, fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            ...exercise.commonMistakes.map((m) => _buildMistakeCard(m)),
          ],

          // Tips
          if (exercise.tips.isNotEmpty) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTheme.cyan500.withAlpha(15),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.cyan500.withAlpha(30)),
              ),
              child: Row(
                children: [
                  const Text('💡', style: TextStyle(fontSize: 18)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      exercise.tips,
                      style: const TextStyle(color: AppTheme.textSecondary, fontSize: 13, fontStyle: FontStyle.italic, height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
          ],

          // Rest timer
          const SizedBox(height: 20),
          TimerComponent(initialSeconds: dayExercise.restSeconds),

          // Mark complete button
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _completedExercises[exerciseIndex] = true;
                });
                // Auto-advance to next
                if (_currentPage < _totalPages - 1) {
                  _pageController.nextPage(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isCompleted ? AppTheme.darkSurfaceLight : catColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
              child: Text(
                isCompleted ? '✅ COMPLETED — NEXT →' : '✅ MARK COMPLETE & NEXT',
                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, letterSpacing: 0.5),
              ),
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildStepCard(ExerciseStep step, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.darkCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withAlpha(13)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: color.withAlpha(30),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  '${step.stepNumber}',
                  style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w700),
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
                    style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14, height: 1.5),
                  ),
                  if (step.breathingCue.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: step.breathingCue == 'INHALE'
                              ? AppTheme.cyan500.withAlpha(20)
                              : AppTheme.orange500.withAlpha(20),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          step.breathingCue == 'INHALE' ? '🫁 Breathe IN' : '💨 Breathe OUT',
                          style: TextStyle(
                            color: step.breathingCue == 'INHALE' ? AppTheme.cyan400 : AppTheme.orange400,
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
      ),
    );
  }

  Widget _buildMistakeCard(CommonMistake mistake) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.darkCard,
          borderRadius: BorderRadius.circular(14),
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
                    style: const TextStyle(color: AppTheme.red400, fontSize: 13, fontWeight: FontWeight.w600),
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
                    style: const TextStyle(color: AppTheme.green400, fontSize: 13),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoolDownPage() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.stretchColor.withAlpha(30), AppTheme.cyan500.withAlpha(15)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.stretchColor.withAlpha(40)),
            ),
            child: const Column(
              children: [
                Text('🧊', style: TextStyle(fontSize: 48)),
                SizedBox(height: 12),
                Text(
                  'COOL-DOWN',
                  style: TextStyle(
                    color: AppTheme.cyan400,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Stretch and relax your muscles',
                  style: TextStyle(color: AppTheme.textSecondary, fontSize: 14),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ...widget.day.coolDown.asMap().entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppTheme.darkCard,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white.withAlpha(13)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: AppTheme.stretchColor.withAlpha(30),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          '${entry.key + 1}',
                          style: const TextStyle(color: AppTheme.cyan400, fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(entry.value, style: const TextStyle(color: AppTheme.textPrimary, fontSize: 14, height: 1.4)),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCompletionPage() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppTheme.green500.withAlpha(30),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.emoji_events_rounded, color: AppTheme.green400, size: 56),
            ),
            const SizedBox(height: 24),
            const Text(
              '💪 Workout Complete!',
              style: TextStyle(color: AppTheme.textPrimary, fontSize: 26, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            Text(
              '${_completedExercises.length}/${widget.day.exercises.length} exercises completed',
              style: const TextStyle(color: AppTheme.textSecondary, fontSize: 16),
            ),
            const SizedBox(height: 8),
            const Text(
              'Great job! Rest well and come back stronger tomorrow!',
              style: TextStyle(color: AppTheme.textTertiary, fontSize: 14, height: 1.5),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  widget.onComplete();
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.green500,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: const Text(
                  '🎉 COMPLETE & SAVE PROGRESS',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: 0.5),
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Back without saving', style: TextStyle(color: AppTheme.textTertiary, fontSize: 13)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppTheme.darkSurface,
        border: Border(top: BorderSide(color: Colors.white.withAlpha(13))),
      ),
      child: Row(
        children: [
          if (_currentPage > 0)
            GestureDetector(
              onTap: () => _pageController.previousPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppTheme.darkCard,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.arrow_back_rounded, color: AppTheme.textSecondary, size: 18),
                    SizedBox(width: 4),
                    Text('PREV', style: TextStyle(color: AppTheme.textSecondary, fontSize: 13, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            )
          else
            const SizedBox(width: 80),
          const Spacer(),
          // Page dots
          Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(_totalPages.clamp(0, 12), (i) {
              final isActive = i == _currentPage;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: isActive ? 16 : 6,
                height: 6,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: isActive
                      ? AppTheme.getCategoryColor(widget.day.focus)
                      : AppTheme.darkSurfaceLighter,
                  borderRadius: BorderRadius.circular(3),
                ),
              );
            }),
          ),
          const Spacer(),
          if (_currentPage < _totalPages - 1)
            GestureDetector(
              onTap: () => _pageController.nextPage(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              ),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppTheme.getCategoryColor(widget.day.focus).withAlpha(30),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTheme.getCategoryColor(widget.day.focus).withAlpha(60)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('NEXT', style: TextStyle(color: AppTheme.getCategoryColor(widget.day.focus), fontSize: 13, fontWeight: FontWeight.w600)),
                    const SizedBox(width: 4),
                    Icon(Icons.arrow_forward_rounded, color: AppTheme.getCategoryColor(widget.day.focus), size: 18),
                  ],
                ),
              ),
            )
          else
            const SizedBox(width: 80),
        ],
      ),
    );
  }

  Widget _buildTag(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withAlpha(20),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600)),
    );
  }

  Widget _buildStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(color: AppTheme.textTertiary, fontSize: 12)),
      ],
    );
  }

  void _showExitDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppTheme.darkSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Exit Workout?', style: TextStyle(color: AppTheme.textPrimary)),
        content: const Text(
          'Your progress for this workout won\'t be saved.',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Continue Workout', style: TextStyle(color: AppTheme.cyan400)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: const Text('Exit', style: TextStyle(color: AppTheme.red400)),
          ),
        ],
      ),
    );
  }
}
