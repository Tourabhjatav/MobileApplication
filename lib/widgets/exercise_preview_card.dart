import 'package:flutter/material.dart';
import '../models/models.dart' as m;
import '../data/exercise_poses.dart';
import '../theme/app_theme.dart';
import 'body_painter.dart';

/// A compact exercise card with a mini looping stick figure animation.
/// Designed for the workout day exercise list to give users a visual
/// preview of each movement.
class ExercisePreviewCard extends StatefulWidget {
  final m.Exercise exercise;
  final m.DayExercise dayExercise;
  final int index;
  final VoidCallback onTap;

  const ExercisePreviewCard({
    super.key,
    required this.exercise,
    required this.dayExercise,
    required this.index,
    required this.onTap,
  });

  @override
  State<ExercisePreviewCard> createState() => _ExercisePreviewCardState();
}

class _ExercisePreviewCardState extends State<ExercisePreviewCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    // Stagger start by index so not all cards animate in sync
    Future.delayed(Duration(milliseconds: widget.index * 200), () {
      if (mounted) _controller.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final catColor = AppTheme.getCategoryColor(widget.exercise.category);
    final poses = ExercisePoses.getPoses(widget.dayExercise.exerciseId);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          decoration: BoxDecoration(
            color: AppTheme.darkCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: catColor.withAlpha(25)),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Row(
              children: [
                // LEFT: Mini animation thumbnail
                _buildAnimationThumbnail(poses, catColor),
                // RIGHT: Exercise info
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Exercise name
                        Text(
                          widget.exercise.name,
                          style: const TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        // Category & equipment tags
                        Row(
                          children: [
                            _buildCategoryBadge(
                                widget.exercise.category, catColor),
                            const SizedBox(width: 6),
                            if (widget.exercise.equipment != 'Bodyweight')
                              _buildEquipmentTag(widget.exercise.equipment),
                          ],
                        ),
                        const SizedBox(height: 10),
                        // Sets × Reps × Rest
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppTheme.darkSurfaceLight.withAlpha(180),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildStatChip('SETS',
                                  '${widget.dayExercise.sets}', catColor),
                              Container(
                                width: 1,
                                height: 20,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                color: Colors.white.withAlpha(15),
                              ),
                              _buildStatChip('REPS',
                                  widget.dayExercise.reps, catColor),
                              Container(
                                width: 1,
                                height: 20,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                color: Colors.white.withAlpha(15),
                              ),
                              _buildStatChip(
                                  'REST',
                                  '${widget.dayExercise.restSeconds}s',
                                  catColor),
                            ],
                          ),
                        ),
                        // Target muscles preview
                        if (widget.exercise.targetMuscles.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            widget.exercise.targetMuscles
                                .where((m) => m.isPrimary)
                                .map((m) => m.name)
                                .join(' • '),
                            style: TextStyle(
                              color: catColor.withAlpha(180),
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                // Chevron
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Icon(Icons.chevron_right_rounded,
                      color: catColor.withAlpha(120), size: 22),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnimationThumbnail(
      (m.StickFigurePose, m.StickFigurePose) poses, Color catColor) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        final t = _animation.value;
        final currentPose = poses.$1.lerp(poses.$2, t);

        return Container(
          width: 110,
          height: 130,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                catColor.withAlpha(18),
                const Color(0xFF0A0E1A),
                catColor.withAlpha(8),
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
            border: Border(
              right: BorderSide(color: catColor.withAlpha(25)),
            ),
          ),
          child: Stack(
            children: [
              // The mini stick figure
              CustomPaint(
                size: const Size(110, 130),
                painter: RealisticBodyPainter(
                  pose: currentPose,
                  color: catColor,
                  progress: t,
                  equipment: widget.exercise.equipment,
                  showGround: true,
                  showMovementArrows: false,
                  showMuscleGlow: true,
                  lineScale: 0.55,
                ),
              ),
              // Exercise number badge
              Positioned(
                top: 6,
                left: 6,
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: catColor.withAlpha(50),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: catColor.withAlpha(80)),
                  ),
                  child: Center(
                    child: Text(
                      '${widget.index + 1}',
                      style: TextStyle(
                        color: catColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ),
              // Motion indicator (subtle pulse dot)
              Positioned(
                bottom: 6,
                right: 6,
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: catColor.withAlpha((100 + 100 * t).round()),
                    boxShadow: [
                      BoxShadow(
                        color: catColor.withAlpha(40),
                        blurRadius: 4,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCategoryBadge(String category, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withAlpha(25),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withAlpha(40)),
      ),
      child: Text(
        category.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _buildEquipmentTag(String equipment) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(8),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_getEquipmentIcon(equipment),
              color: AppTheme.textTertiary, size: 10),
          const SizedBox(width: 3),
          Text(
            equipment,
            style: const TextStyle(
              color: AppTheme.textTertiary,
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getEquipmentIcon(String equipment) {
    switch (equipment.toLowerCase()) {
      case 'dumbbells':
        return Icons.fitness_center;
      case 'barbell':
        return Icons.fitness_center;
      case 'cable':
        return Icons.cable;
      case 'machine':
        return Icons.precision_manufacturing_outlined;
      default:
        return Icons.sports_gymnastics;
    }
  }

  Widget _buildStatChip(String label, String value, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: AppTheme.textTertiary,
            fontSize: 8,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}
