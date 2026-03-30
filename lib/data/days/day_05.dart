import '../../models/models.dart';

/// Day 5 — Getting Comfortable
final day05 = WorkoutDay(
  dayNumber: 5, title: 'Getting Comfortable', focus: 'Full Body', weekNumber: 1,
  description: 'By now you should be more familiar with the gym. Let\'s add some variety to your exercises.',
  warmUp: ['5 min warm-up cardio', 'Dynamic stretching'],
  exercises: [
    const DayExercise(exerciseId: 'goblet_squats', sets: 3, reps: '10', restSeconds: 60, notes: 'Light dumbbell'),
    const DayExercise(exerciseId: 'incline_pushups', sets: 3, reps: '10-12', restSeconds: 60),
    const DayExercise(exerciseId: 'cable_rows', sets: 3, reps: '10-12', restSeconds: 60),
    const DayExercise(exerciseId: 'lateral_raises', sets: 3, reps: '12', restSeconds: 45, notes: 'Very light weight'),
    const DayExercise(exerciseId: 'leg_raises', sets: 3, reps: '10', restSeconds: 30),
  ],
  coolDown: ['Stretching routine 5 min'],
  estimatedMinutes: 40, difficulty: 2,
);
