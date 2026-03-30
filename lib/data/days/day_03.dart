import '../../models/models.dart';

/// Day 3 — Machine Day
final day03 = WorkoutDay(
  dayNumber: 3, title: 'Machine Day', focus: 'Full Body', weekNumber: 1,
  description: 'Today we introduce gym machines. Machines are great for beginners because they guide your movement path.',
  warmUp: ['5 min cardio (bike or treadmill)', 'Arm circles', 'Bodyweight squats x10'],
  exercises: [
    const DayExercise(exerciseId: 'chest_press_machine', sets: 3, reps: '10-12', restSeconds: 60, notes: 'Start with lightest weight'),
    const DayExercise(exerciseId: 'lat_pulldown', sets: 3, reps: '10-12', restSeconds: 60, notes: 'Pull to upper chest'),
    const DayExercise(exerciseId: 'leg_press', sets: 3, reps: '10-12', restSeconds: 90, notes: 'Don\'t lock knees'),
    const DayExercise(exerciseId: 'overhead_press', sets: 3, reps: '10', restSeconds: 60, notes: 'Light dumbbells'),
    const DayExercise(exerciseId: 'crunches', sets: 3, reps: '12-15', restSeconds: 30),
  ],
  coolDown: ['Full body stretch 5 min'],
  estimatedMinutes: 40, difficulty: 1,
);
