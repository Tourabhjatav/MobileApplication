import '../../models/models.dart';

/// Day 17 — Leg Day
final day17 = WorkoutDay(
  dayNumber: 17, title: 'Leg Day', focus: 'Legs', weekNumber: 3,
  description: 'Full leg workout. Push yourself a bit harder this week!',
  warmUp: ['5 min bike', 'Bodyweight squats x15', 'Leg swings'],
  exercises: [
    const DayExercise(exerciseId: 'goblet_squats', sets: 4, reps: '10', restSeconds: 90),
    const DayExercise(exerciseId: 'romanian_deadlift', sets: 3, reps: '10-12', restSeconds: 60),
    const DayExercise(exerciseId: 'leg_press', sets: 3, reps: '10-12', restSeconds: 90),
    const DayExercise(exerciseId: 'lunges', sets: 3, reps: '10 each', restSeconds: 60),
    const DayExercise(exerciseId: 'calf_raises', sets: 3, reps: '15-20', restSeconds: 30),
    const DayExercise(exerciseId: 'leg_curls', sets: 3, reps: '10-12', restSeconds: 45),
  ],
  coolDown: ['Lower body stretching 10 min'],
  estimatedMinutes: 50, difficulty: 3,
);
