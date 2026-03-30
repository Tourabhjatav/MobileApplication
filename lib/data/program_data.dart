import '../models/models.dart';

// Import all 30 day files
import 'days/day_01.dart';
import 'days/day_02.dart';
import 'days/day_03.dart';
import 'days/day_04.dart';
import 'days/day_05.dart';
import 'days/day_06.dart';
import 'days/day_07.dart';
import 'days/day_08.dart';
import 'days/day_09.dart';
import 'days/day_10.dart';
import 'days/day_11.dart';
import 'days/day_12.dart';
import 'days/day_13.dart';
import 'days/day_14.dart';
import 'days/day_15.dart';
import 'days/day_16.dart';
import 'days/day_17.dart';
import 'days/day_18.dart';
import 'days/day_19.dart';
import 'days/day_20.dart';
import 'days/day_21.dart';
import 'days/day_22.dart';
import 'days/day_23.dart';
import 'days/day_24.dart';
import 'days/day_25.dart';
import 'days/day_26.dart';
import 'days/day_27.dart';
import 'days/day_28.dart';
import 'days/day_29.dart';
import 'days/day_30.dart';

class ProgramData {
  /// Complete 30-day program assembled from individual day files.
  /// Each day is defined in its own file under lib/data/days/ for easy management.
  static final List<WorkoutDay> thirtyDayProgram = [
    // ===== WEEK 1: FOUNDATION =====
    day01, day02, day03, day04, day05, day06, day07,
    // ===== WEEK 2: BUILDING =====
    day08, day09, day10, day11, day12, day13, day14,
    // ===== WEEK 3: PROGRESSION =====
    day15, day16, day17, day18, day19, day20, day21,
    // ===== WEEK 4: STRENGTH =====
    day22, day23, day24, day25, day26, day27, day28,
    // ===== DAYS 29-30: FINAL =====
    day29, day30,
  ];

  static WorkoutDay getDay(int dayNumber) {
    return thirtyDayProgram.firstWhere((d) => d.dayNumber == dayNumber,
        orElse: () => thirtyDayProgram.last);
  }

  static List<WorkoutDay> getWeek(int weekNumber) {
    return thirtyDayProgram.where((d) => d.weekNumber == weekNumber).toList();
  }
}
