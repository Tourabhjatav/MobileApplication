import '../../models/models.dart';

/// Day 1 — Welcome to the Gym!
final day01 = WorkoutDay(
  dayNumber: 1, title: 'Welcome to the Gym!', focus: 'Full Body', weekNumber: 1,
  description: 'Your first workout! We start with basic movements to learn proper form. Take it easy and focus on technique.',
  warmUp: [
    '5 min brisk walking or light jog',
    'Arm circles (10 each direction)',
    'Leg swings (10 each leg)',
    'Hip circles (10 each direction)',
  ],
  exercises: [
    const DayExercise(exerciseId: 'bodyweight_squats', sets: 3, reps: '10', restSeconds: 60, notes: 'Focus on form, go slow'),
    const DayExercise(exerciseId: 'knee_pushups', sets: 3, reps: '8-10', restSeconds: 60, notes: 'Keep body straight'),
    const DayExercise(exerciseId: 'bent_over_rows', sets: 3, reps: '10', restSeconds: 60, notes: 'Use very light dumbbells'),
    const DayExercise(exerciseId: 'plank', sets: 3, reps: '15-20 sec', restSeconds: 30, notes: 'Start with shorter holds'),
    const DayExercise(exerciseId: 'lunges', sets: 2, reps: '8 each leg', restSeconds: 60, notes: 'Bodyweight only'),
  ],
  coolDown: ['Hamstring stretch (30s each)', 'Quad stretch (30s each)', 'Shoulder stretch (30s each)', 'Deep breathing 1 min'],
  estimatedMinutes: 35, difficulty: 1,
);
