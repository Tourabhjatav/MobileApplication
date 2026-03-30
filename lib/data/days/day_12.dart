import '../../models/models.dart';

/// Day 12 — Lower Body B
final day12 = WorkoutDay(
  dayNumber: 12, title: 'Lower Body B', focus: 'Lower Body', weekNumber: 2,
  description: 'More leg work with different exercises to build a well-rounded foundation.',
  warmUp: ['5 min bike', 'Leg swings', 'Bodyweight lunges x8 each'],
  exercises: [
    const DayExercise(exerciseId: 'bodyweight_squats', sets: 3, reps: '15', restSeconds: 60),
    const DayExercise(exerciseId: 'lunges', sets: 3, reps: '10 each leg', restSeconds: 60),
    const DayExercise(exerciseId: 'leg_extensions', sets: 3, reps: '10-12', restSeconds: 45),
    const DayExercise(exerciseId: 'hip_thrusts', sets: 3, reps: '12-15', restSeconds: 60),
    const DayExercise(exerciseId: 'plank', sets: 3, reps: '30-40 sec', restSeconds: 30),
  ],
  coolDown: ['Full stretch 5 min'],
  estimatedMinutes: 45, difficulty: 2,
);
