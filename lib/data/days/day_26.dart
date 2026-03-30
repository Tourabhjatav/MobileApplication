import '../../models/models.dart';

/// Day 26 — Push – Volume
final day26 = WorkoutDay(
  dayNumber: 26, title: 'Push – Volume', focus: 'Push', weekNumber: 4,
  description: 'Lighter weights, more reps. Feel the burn and focus on the squeeze!',
  warmUp: ['5 min warm-up'],
  exercises: [
    const DayExercise(exerciseId: 'chest_press_machine', sets: 4, reps: '12-15', restSeconds: 45),
    const DayExercise(exerciseId: 'incline_pushups', sets: 3, reps: '15-20', restSeconds: 45),
    const DayExercise(exerciseId: 'arnold_press', sets: 3, reps: '12', restSeconds: 45),
    const DayExercise(exerciseId: 'lateral_raises', sets: 4, reps: '15', restSeconds: 30),
    const DayExercise(exerciseId: 'overhead_tricep', sets: 3, reps: '12-15', restSeconds: 45),
    const DayExercise(exerciseId: 'pushups', sets: 3, reps: 'To failure', restSeconds: 60),
  ],
  coolDown: ['Stretching 5 min'],
  estimatedMinutes: 45, difficulty: 3,
);
