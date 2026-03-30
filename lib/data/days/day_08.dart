import '../../models/models.dart';

/// Day 8 — Upper Body Focus
final day08 = WorkoutDay(
  dayNumber: 8, title: 'Upper Body Focus', focus: 'Upper Body', weekNumber: 2,
  description: 'This week we split workouts into upper and lower body. This lets us train each area harder.',
  warmUp: ['5 min cardio', 'Arm circles', 'Band pull-aparts if available'],
  exercises: [
    const DayExercise(exerciseId: 'bench_press', sets: 3, reps: '8-10', restSeconds: 90, notes: 'Use just the bar or very light'),
    const DayExercise(exerciseId: 'bent_over_rows', sets: 3, reps: '10', restSeconds: 60),
    const DayExercise(exerciseId: 'overhead_press', sets: 3, reps: '10', restSeconds: 60),
    const DayExercise(exerciseId: 'bicep_curls', sets: 3, reps: '10-12', restSeconds: 45),
    const DayExercise(exerciseId: 'tricep_pushdowns', sets: 3, reps: '10-12', restSeconds: 45),
  ],
  coolDown: ['Upper body stretching 5 min'],
  estimatedMinutes: 45, difficulty: 2,
);
