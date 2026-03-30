import '../../models/models.dart';

/// Day 23 — Pull – Strength
final day23 = WorkoutDay(
  dayNumber: 23, title: 'Pull – Strength', focus: 'Pull', weekNumber: 4,
  description: 'Heavier pulling movements today. Focus on controlled reps.',
  warmUp: ['5 min warm-up'],
  exercises: [
    const DayExercise(exerciseId: 'bent_over_rows', sets: 4, reps: '8-10', restSeconds: 90, notes: 'Heavier dumbbells'),
    const DayExercise(exerciseId: 'lat_pulldown', sets: 4, reps: '8-10', restSeconds: 60),
    const DayExercise(exerciseId: 'cable_rows', sets: 3, reps: '10-12', restSeconds: 60),
    const DayExercise(exerciseId: 'face_pulls', sets: 3, reps: '12-15', restSeconds: 45),
    const DayExercise(exerciseId: 'bicep_curls', sets: 3, reps: '10-12', restSeconds: 45),
    const DayExercise(exerciseId: 'hammer_curls', sets: 3, reps: '10-12', restSeconds: 45),
  ],
  coolDown: ['Stretching 5 min'],
  estimatedMinutes: 50, difficulty: 4,
);
