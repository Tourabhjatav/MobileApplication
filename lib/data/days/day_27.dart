import '../../models/models.dart';

/// Day 27 — Pull – Volume
final day27 = WorkoutDay(
  dayNumber: 27, title: 'Pull – Volume', focus: 'Pull', weekNumber: 4,
  description: 'Mind-muscle connection focus. Really squeeze at the top of every rep.',
  warmUp: ['5 min warm-up'],
  exercises: [
    const DayExercise(exerciseId: 'lat_pulldown', sets: 4, reps: '12-15', restSeconds: 45),
    const DayExercise(exerciseId: 'cable_rows', sets: 4, reps: '12-15', restSeconds: 45),
    const DayExercise(exerciseId: 'face_pulls', sets: 3, reps: '15-20', restSeconds: 30),
    const DayExercise(exerciseId: 'bent_over_rows', sets: 3, reps: '12', restSeconds: 60),
    const DayExercise(exerciseId: 'bicep_curls', sets: 4, reps: '12-15', restSeconds: 45),
  ],
  coolDown: ['Stretching 5 min'],
  estimatedMinutes: 45, difficulty: 3,
);
