import '../../models/models.dart';

/// Day 10 — Cardio & Core
final day10 = WorkoutDay(
  dayNumber: 10, title: 'Cardio & Core', focus: 'Rest', weekNumber: 2,
  description: 'Active recovery with light cardio and core work.',
  isRestDay: true,
  warmUp: ['20 min walk/light jog at comfortable pace'],
  exercises: [
    const DayExercise(exerciseId: 'plank', sets: 3, reps: '30 sec', restSeconds: 30),
    const DayExercise(exerciseId: 'crunches', sets: 3, reps: '15', restSeconds: 30),
    const DayExercise(exerciseId: 'russian_twists', sets: 3, reps: '20 total', restSeconds: 30),
  ],
  coolDown: ['Full body stretch 10 min'],
  estimatedMinutes: 35, difficulty: 1,
);
