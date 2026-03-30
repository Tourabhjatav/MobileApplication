import '../../models/models.dart';

/// Day 7 — Week 1 Finish!
final day07 = WorkoutDay(
  dayNumber: 7, title: 'Week 1 Finish!', focus: 'Full Body', weekNumber: 1,
  description: 'Last workout of week 1! You\'ve made it through one full week. Be proud of yourself!',
  warmUp: ['5 min cardio', 'Dynamic warm-up'],
  exercises: [
    const DayExercise(exerciseId: 'bodyweight_squats', sets: 3, reps: '12', restSeconds: 60),
    const DayExercise(exerciseId: 'pushups', sets: 3, reps: '6-8', restSeconds: 60, notes: 'Try full push-ups, use knees if needed'),
    const DayExercise(exerciseId: 'bent_over_rows', sets: 3, reps: '10', restSeconds: 60),
    const DayExercise(exerciseId: 'overhead_press', sets: 3, reps: '10', restSeconds: 60),
    const DayExercise(exerciseId: 'plank', sets: 3, reps: '25-30 sec', restSeconds: 30),
    const DayExercise(exerciseId: 'calf_raises', sets: 3, reps: '15', restSeconds: 30),
  ],
  coolDown: ['Full stretch routine 10 min'],
  estimatedMinutes: 45, difficulty: 2,
);
