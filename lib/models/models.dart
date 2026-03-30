/// Data models for the Offline GYM app

class MuscleGroup {
  final String name;
  final bool isPrimary;

  const MuscleGroup(this.name, {this.isPrimary = true});
}

class ExerciseStep {
  final int stepNumber;
  final String instruction;
  final String breathingCue; // "INHALE", "EXHALE", ""

  const ExerciseStep({
    required this.stepNumber,
    required this.instruction,
    this.breathingCue = '',
  });
}

class CommonMistake {
  final String mistake;
  final String correction;

  const CommonMistake({required this.mistake, required this.correction});
}

/// Key positions of a stick figure for Canvas animation.
/// Each value is normalized (0.0 to 1.0).
class StickFigurePose {
  final PosePoint head;
  final PosePoint neck;
  final PosePoint leftShoulder;
  final PosePoint rightShoulder;
  final PosePoint leftElbow;
  final PosePoint rightElbow;
  final PosePoint leftHand;
  final PosePoint rightHand;
  final PosePoint hip;
  final PosePoint leftKnee;
  final PosePoint rightKnee;
  final PosePoint leftFoot;
  final PosePoint rightFoot;

  const StickFigurePose({
    this.head = const PosePoint(0.5, 0.12),
    this.neck = const PosePoint(0.5, 0.18),
    this.leftShoulder = const PosePoint(0.35, 0.22),
    this.rightShoulder = const PosePoint(0.65, 0.22),
    this.leftElbow = const PosePoint(0.25, 0.35),
    this.rightElbow = const PosePoint(0.75, 0.35),
    this.leftHand = const PosePoint(0.2, 0.48),
    this.rightHand = const PosePoint(0.8, 0.48),
    this.hip = const PosePoint(0.5, 0.5),
    this.leftKnee = const PosePoint(0.38, 0.68),
    this.rightKnee = const PosePoint(0.62, 0.68),
    this.leftFoot = const PosePoint(0.35, 0.88),
    this.rightFoot = const PosePoint(0.65, 0.88),
  });

  StickFigurePose lerp(StickFigurePose other, double t) {
    return StickFigurePose(
      head: head.lerp(other.head, t),
      neck: neck.lerp(other.neck, t),
      leftShoulder: leftShoulder.lerp(other.leftShoulder, t),
      rightShoulder: rightShoulder.lerp(other.rightShoulder, t),
      leftElbow: leftElbow.lerp(other.leftElbow, t),
      rightElbow: rightElbow.lerp(other.rightElbow, t),
      leftHand: leftHand.lerp(other.leftHand, t),
      rightHand: rightHand.lerp(other.rightHand, t),
      hip: hip.lerp(other.hip, t),
      leftKnee: leftKnee.lerp(other.leftKnee, t),
      rightKnee: rightKnee.lerp(other.rightKnee, t),
      leftFoot: leftFoot.lerp(other.leftFoot, t),
      rightFoot: rightFoot.lerp(other.rightFoot, t),
    );
  }
}

/// Simple 2D point to avoid dart:ui Offset conflict
class PosePoint {
  final double x;
  final double y;

  const PosePoint(this.x, this.y);

  PosePoint lerp(PosePoint other, double t) {
    return PosePoint(
      x + (other.x - x) * t,
      y + (other.y - y) * t,
    );
  }
}

class Exercise {
  final String id;
  final String name;
  final String category;
  final String equipment;
  final String difficulty;
  final List<MuscleGroup> targetMuscles;
  final List<ExerciseStep> steps;
  final List<CommonMistake> commonMistakes;
  final int sets;
  final String reps;
  final int restSeconds;
  final String tips;
  final StickFigurePose startPose;
  final StickFigurePose endPose;

  const Exercise({
    required this.id,
    required this.name,
    required this.category,
    required this.equipment,
    required this.difficulty,
    required this.targetMuscles,
    required this.steps,
    required this.commonMistakes,
    required this.sets,
    required this.reps,
    required this.restSeconds,
    this.tips = '',
    required this.startPose,
    required this.endPose,
  });
}

class DayExercise {
  final String exerciseId;
  final int sets;
  final String reps;
  final int restSeconds;
  final String notes;

  const DayExercise({
    required this.exerciseId,
    required this.sets,
    required this.reps,
    required this.restSeconds,
    this.notes = '',
  });
}

class WorkoutDay {
  final int dayNumber;
  final String title;
  final String focus;
  final int weekNumber;
  final String description;
  final bool isRestDay;
  final List<String> warmUp;
  final List<DayExercise> exercises;
  final List<String> coolDown;
  final int estimatedMinutes;
  final int difficulty;

  const WorkoutDay({
    required this.dayNumber,
    required this.title,
    required this.focus,
    required this.weekNumber,
    required this.description,
    this.isRestDay = false,
    this.warmUp = const [],
    this.exercises = const [],
    this.coolDown = const [],
    this.estimatedMinutes = 45,
    this.difficulty = 1,
  });
}

class UserProgress {
  final Set<int> completedDays;
  final int currentStreak;
  final int longestStreak;
  final int totalWorkouts;
  final DateTime startDate;
  final Set<String> achievements;

  UserProgress({
    Set<int>? completedDays,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.totalWorkouts = 0,
    DateTime? startDate,
    Set<String>? achievements,
  })  : completedDays = completedDays ?? {},
        startDate = startDate ?? DateTime.now(),
        achievements = achievements ?? {};

  int get currentDay => completedDays.length + 1;
  double get progressPercent => (completedDays.length / 30.0) * 100.0;
}

class Achievement {
  final String id;
  final String title;
  final String description;
  final String icon;
  final bool isUnlocked;

  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    this.isUnlocked = false,
  });
}

class Tip {
  final String id;
  final String title;
  final String icon;
  final String category;
  final List<String> content;

  const Tip({
    required this.id,
    required this.title,
    required this.icon,
    required this.category,
    required this.content,
  });
}
