import '../../models/models.dart';

/// Day 20 — Pull Day B
final day20 = WorkoutDay(
  dayNumber: 20, title: 'Pull Day B', focus: 'Pull', weekNumber: 3,
  description: 'Focus on the mind-muscle connection — really feel each rep in your back and biceps.',
  warmUp: ['5 min warm-up'],
  exercises: [
    const DayExercise(exerciseId: 'bent_over_rows', sets: 4, reps: '10', restSeconds: 60),
    const DayExercise(exerciseId: 'lat_pulldown', sets: 3, reps: '10-12', restSeconds: 60),
    const DayExercise(exerciseId: 'face_pulls', sets: 3, reps: '12-15', restSeconds: 45),
    const DayExercise(exerciseId: 'bicep_curls', sets: 3, reps: '10-12', restSeconds: 45),
    const DayExercise(exerciseId: 'cable_rows', sets: 3, reps: '10-12', restSeconds: 60),
  ],
  coolDown: ['Stretching 5 min'],
  estimatedMinutes: 45, difficulty: 3,
);
