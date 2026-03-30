import '../../models/models.dart';

/// Day 16 — Pull Day
final day16 = WorkoutDay(
  dayNumber: 16, title: 'Pull Day', focus: 'Pull', weekNumber: 3,
  description: 'Pull exercises work back and biceps. Focus on squeezing your back muscles.',
  warmUp: ['5 min cardio', 'Band pull-aparts', 'Arm circles'],
  exercises: [
    const DayExercise(exerciseId: 'lat_pulldown', sets: 4, reps: '8-10', restSeconds: 60),
    const DayExercise(exerciseId: 'cable_rows', sets: 3, reps: '10-12', restSeconds: 60),
    const DayExercise(exerciseId: 'face_pulls', sets: 3, reps: '12-15', restSeconds: 45),
    const DayExercise(exerciseId: 'bicep_curls', sets: 3, reps: '10-12', restSeconds: 45),
    const DayExercise(exerciseId: 'hammer_curls', sets: 3, reps: '10-12', restSeconds: 45),
  ],
  coolDown: ['Back and bicep stretch 5 min'],
  estimatedMinutes: 45, difficulty: 3,
);
