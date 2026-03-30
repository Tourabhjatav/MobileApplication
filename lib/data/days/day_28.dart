import '../../models/models.dart';

/// Day 28 — Legs – Volume
final day28 = WorkoutDay(
  dayNumber: 28, title: 'Legs – Volume', focus: 'Legs', weekNumber: 4,
  description: 'High rep leg day. This will build endurance in your legs!',
  warmUp: ['5 min bike', 'Dynamic stretching'],
  exercises: [
    const DayExercise(exerciseId: 'bodyweight_squats', sets: 4, reps: '20', restSeconds: 45),
    const DayExercise(exerciseId: 'lunges', sets: 3, reps: '12 each', restSeconds: 60),
    const DayExercise(exerciseId: 'leg_extensions', sets: 3, reps: '15', restSeconds: 45),
    const DayExercise(exerciseId: 'leg_curls', sets: 3, reps: '15', restSeconds: 45),
    const DayExercise(exerciseId: 'hip_thrusts', sets: 3, reps: '15-20', restSeconds: 60),
    const DayExercise(exerciseId: 'calf_raises', sets: 4, reps: '20', restSeconds: 30),
  ],
  coolDown: ['Full lower body stretch 10 min'],
  estimatedMinutes: 50, difficulty: 3,
);
