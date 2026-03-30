import '../../models/models.dart';

/// Day 24 — Legs – Strength
final day24 = WorkoutDay(
  dayNumber: 24, title: 'Legs – Strength', focus: 'Legs', weekNumber: 4,
  description: 'Heavier leg day. Your legs are much stronger than week 1!',
  warmUp: ['5 min bike', 'Bodyweight squats x15', 'Lunges x8 each'],
  exercises: [
    const DayExercise(exerciseId: 'goblet_squats', sets: 4, reps: '8-10', restSeconds: 90, notes: 'Heavier dumbbell'),
    const DayExercise(exerciseId: 'romanian_deadlift', sets: 4, reps: '8-10', restSeconds: 90),
    const DayExercise(exerciseId: 'leg_press', sets: 3, reps: '10-12', restSeconds: 90),
    const DayExercise(exerciseId: 'leg_curls', sets: 3, reps: '10-12', restSeconds: 45),
    const DayExercise(exerciseId: 'calf_raises', sets: 4, reps: '15-20', restSeconds: 30),
    const DayExercise(exerciseId: 'plank', sets: 3, reps: '45-60 sec', restSeconds: 30),
  ],
  coolDown: ['Lower body stretching 10 min'],
  estimatedMinutes: 55, difficulty: 4,
);
