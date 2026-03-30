import '../../models/models.dart';

/// Day 11 — Upper Body B
final day11 = WorkoutDay(
  dayNumber: 11, title: 'Upper Body B', focus: 'Upper Body', weekNumber: 2,
  description: 'Different exercises to target your upper body from new angles.',
  warmUp: ['5 min cardio warm-up', 'Dynamic stretching'],
  exercises: [
    const DayExercise(exerciseId: 'db_chest_press', sets: 3, reps: '10-12', restSeconds: 60),
    const DayExercise(exerciseId: 'cable_rows', sets: 3, reps: '10-12', restSeconds: 60),
    const DayExercise(exerciseId: 'arnold_press', sets: 3, reps: '10', restSeconds: 60),
    const DayExercise(exerciseId: 'hammer_curls', sets: 3, reps: '10-12', restSeconds: 45),
    const DayExercise(exerciseId: 'overhead_tricep', sets: 3, reps: '10-12', restSeconds: 45),
  ],
  coolDown: ['Upper body stretching 5 min'],
  estimatedMinutes: 45, difficulty: 2,
);
