import '../models/course_models.dart';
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

class CurriculumData {
  static final List<CourseDay> days = [
    day01,
    day02,
    day03,
    day04,
    day05,
    day06,
    day07,
    day08,
    day09,
    day10,
  ];

  static int get totalDays => days.length;

  static List<Exercise> get allExercises =>
      days.expand((day) => day.exercises).toList(growable: false);

  static int get totalExercises => allExercises.length;

  static int get maxPossibleXp =>
      allExercises.fold(0, (sum, ex) => sum + ex.xp);

  static CourseDay getDay(int dayNumber) {
    return days.firstWhere((d) => d.dayNumber == dayNumber, orElse: () => day01);
  }

  static Exercise? findExerciseById(String id) {
    for (final day in days) {
      for (final ex in day.exercises) {
        if (ex.id == id) return ex;
      }
    }
    return null;
  }
}
