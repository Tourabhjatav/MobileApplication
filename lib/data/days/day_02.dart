import '../../models/models.dart';

/// Day 2 — Active Recovery
final day02 = WorkoutDay(
  dayNumber: 2, title: 'Active Recovery', focus: 'Rest', weekNumber: 1,
  description: 'Your muscles are probably sore today — that\'s completely normal! This is called DOMS. Light stretching helps recovery.',
  isRestDay: true,
  warmUp: ['5 min easy walking'],
  coolDown: ['Full body stretch routine (15 min)', 'Hamstring stretch', 'Quad stretch', 'Chest stretch', 'Shoulder stretch', 'Child\'s pose 1 min'],
  estimatedMinutes: 20, difficulty: 1,
);
