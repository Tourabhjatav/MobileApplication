import '../../models/models.dart';

/// Day 9 — Lower Body Focus
final day09 = WorkoutDay(
  dayNumber: 9, title: 'Lower Body Focus', focus: 'Lower Body', weekNumber: 2,
  description: 'Never skip leg day! Strong legs are the foundation of overall fitness.',
  warmUp: ['5 min bike or walking', 'Bodyweight squats x10', 'Leg swings'],
  exercises: [
    const DayExercise(exerciseId: 'goblet_squats', sets: 3, reps: '10-12', restSeconds: 60),
    const DayExercise(exerciseId: 'romanian_deadlift', sets: 3, reps: '10', restSeconds: 60, notes: 'Light dumbbells, focus on hip hinge'),
    const DayExercise(exerciseId: 'leg_press', sets: 3, reps: '10-12', restSeconds: 90),
    const DayExercise(exerciseId: 'calf_raises', sets: 3, reps: '15-20', restSeconds: 30),
    const DayExercise(exerciseId: 'leg_curls', sets: 3, reps: '10-12', restSeconds: 45),
  ],
  coolDown: ['Lower body stretching 5 min'],
  estimatedMinutes: 45, difficulty: 2,
);
