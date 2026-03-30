import '../../models/models.dart';

/// Day 14 — Week 2 Complete!
final day14 = WorkoutDay(
  dayNumber: 14, title: 'Week 2 Complete!', focus: 'Full Body', weekNumber: 2,
  description: 'Light full body workout to cap off week 2. You\'re making real progress!',
  warmUp: ['5 min warm-up'],
  exercises: [
    const DayExercise(exerciseId: 'goblet_squats', sets: 3, reps: '12', restSeconds: 60),
    const DayExercise(exerciseId: 'pushups', sets: 3, reps: '8-10', restSeconds: 60),
    const DayExercise(exerciseId: 'lat_pulldown', sets: 3, reps: '10', restSeconds: 60),
    const DayExercise(exerciseId: 'lateral_raises', sets: 3, reps: '12', restSeconds: 45),
    const DayExercise(exerciseId: 'bicycle_crunches', sets: 3, reps: '20 total', restSeconds: 30),
  ],
  coolDown: ['Full body stretch 10 min'],
  estimatedMinutes: 40, difficulty: 2,
);
