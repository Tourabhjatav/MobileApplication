import '../../models/models.dart';

/// Day 19 — Push Day B
final day19 = WorkoutDay(
  dayNumber: 19, title: 'Push Day B', focus: 'Push', weekNumber: 3,
  description: 'Second push workout of the week with slightly different exercise selection.',
  warmUp: ['5 min warm-up', 'Dynamic stretching'],
  exercises: [
    const DayExercise(exerciseId: 'db_chest_press', sets: 4, reps: '10-12', restSeconds: 60),
    const DayExercise(exerciseId: 'incline_pushups', sets: 3, reps: '12-15', restSeconds: 60),
    const DayExercise(exerciseId: 'arnold_press', sets: 3, reps: '10', restSeconds: 60),
    const DayExercise(exerciseId: 'overhead_tricep', sets: 3, reps: '10-12', restSeconds: 45),
    const DayExercise(exerciseId: 'lateral_raises', sets: 3, reps: '12-15', restSeconds: 45),
  ],
  coolDown: ['Stretching 5 min'],
  estimatedMinutes: 45, difficulty: 3,
);
