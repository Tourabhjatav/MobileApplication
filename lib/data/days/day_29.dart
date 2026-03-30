import '../../models/models.dart';

/// Day 29 — Final Test
final day29 = WorkoutDay(
  dayNumber: 29, title: 'Final Test', focus: 'Full Body', weekNumber: 5,
  description: 'Benchmark workout! Do your best and compare to Day 1. You\'ll be amazed at your progress!',
  warmUp: ['5 min cardio', 'Full dynamic warm-up'],
  exercises: [
    const DayExercise(exerciseId: 'bodyweight_squats', sets: 3, reps: 'Max reps', restSeconds: 60, notes: 'Compare to Day 1'),
    const DayExercise(exerciseId: 'pushups', sets: 3, reps: 'Max reps', restSeconds: 60, notes: 'Compare to Day 1'),
    const DayExercise(exerciseId: 'plank', sets: 3, reps: 'Max hold', restSeconds: 60, notes: 'Compare to Day 1'),
    const DayExercise(exerciseId: 'bent_over_rows', sets: 3, reps: '10', restSeconds: 60, notes: 'Notice the weight increase'),
    const DayExercise(exerciseId: 'lunges', sets: 3, reps: '10 each', restSeconds: 60),
    const DayExercise(exerciseId: 'bicycle_crunches', sets: 3, reps: 'Max reps', restSeconds: 30),
  ],
  coolDown: ['Full body stretch 10 min'],
  estimatedMinutes: 45, difficulty: 3,
);
