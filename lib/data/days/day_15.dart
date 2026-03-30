import '../../models/models.dart';

/// Day 15 — Push Day
final day15 = WorkoutDay(
  dayNumber: 15, title: 'Push Day', focus: 'Push', weekNumber: 3,
  description: 'Welcome to Push/Pull/Legs! Push exercises work chest, shoulders, and triceps.',
  warmUp: ['5 min cardio', 'Band pull-aparts', 'Light push-ups x10'],
  exercises: [
    const DayExercise(exerciseId: 'bench_press', sets: 4, reps: '8-10', restSeconds: 90),
    const DayExercise(exerciseId: 'db_chest_press', sets: 3, reps: '10-12', restSeconds: 60),
    const DayExercise(exerciseId: 'overhead_press', sets: 3, reps: '10', restSeconds: 60),
    const DayExercise(exerciseId: 'lateral_raises', sets: 3, reps: '12-15', restSeconds: 45),
    const DayExercise(exerciseId: 'tricep_pushdowns', sets: 3, reps: '10-12', restSeconds: 45),
    const DayExercise(exerciseId: 'pushups', sets: 2, reps: 'To failure', restSeconds: 60, notes: 'Burnout set!'),
  ],
  coolDown: ['Chest and shoulder stretch 5 min'],
  estimatedMinutes: 50, difficulty: 3,
);
