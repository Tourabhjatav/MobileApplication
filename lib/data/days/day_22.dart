import '../../models/models.dart';

/// Day 22 — Push – Strength
final day22 = WorkoutDay(
  dayNumber: 22, title: 'Push – Strength', focus: 'Push', weekNumber: 4,
  description: 'Week 4! Time to push a bit heavier. Increase weights slightly from last week.',
  warmUp: ['5 min cardio', 'Light warm-up sets'],
  exercises: [
    const DayExercise(exerciseId: 'bench_press', sets: 4, reps: '6-8', restSeconds: 120, notes: 'Go slightly heavier!'),
    const DayExercise(exerciseId: 'overhead_press', sets: 4, reps: '8-10', restSeconds: 90),
    const DayExercise(exerciseId: 'db_chest_press', sets: 3, reps: '10', restSeconds: 60),
    const DayExercise(exerciseId: 'lateral_raises', sets: 3, reps: '12-15', restSeconds: 45),
    const DayExercise(exerciseId: 'tricep_pushdowns', sets: 3, reps: '10-12', restSeconds: 45),
  ],
  coolDown: ['Stretching 5 min'],
  estimatedMinutes: 50, difficulty: 4,
);
