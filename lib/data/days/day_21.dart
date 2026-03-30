import '../../models/models.dart';

/// Day 21 — Legs + Core
final day21 = WorkoutDay(
  dayNumber: 21, title: 'Legs + Core', focus: 'Legs', weekNumber: 3,
  description: 'Leg day with extra core work. You\'re 3 weeks in — amazing commitment!',
  warmUp: ['5 min warm-up', 'Dynamic stretching'],
  exercises: [
    const DayExercise(exerciseId: 'bodyweight_squats', sets: 3, reps: '15', restSeconds: 60),
    const DayExercise(exerciseId: 'hip_thrusts', sets: 3, reps: '12-15', restSeconds: 60),
    const DayExercise(exerciseId: 'leg_extensions', sets: 3, reps: '10-12', restSeconds: 45),
    const DayExercise(exerciseId: 'plank', sets: 3, reps: '40-45 sec', restSeconds: 30),
    const DayExercise(exerciseId: 'russian_twists', sets: 3, reps: '20 total', restSeconds: 30),
    const DayExercise(exerciseId: 'bicycle_crunches', sets: 3, reps: '20 total', restSeconds: 30),
  ],
  coolDown: ['Full body stretch 10 min'],
  estimatedMinutes: 50, difficulty: 3,
);
