import '../models/course_models.dart';
import 'days/chapter_01.dart';
import 'days/chapter_02.dart';
import 'days/chapter_03.dart';
import 'days/chapter_04.dart';
import 'days/chapter_05.dart';
import 'days/chapter_06.dart';
import 'days/chapter_07.dart';
import 'days/chapter_08.dart';

class CurriculumData {
  static final List<CourseDay> days = [
    chapter01,
    chapter02,
    chapter03,
    chapter04,
    chapter05,
    chapter06,
    chapter07,
    chapter08,
  ];

  static int get totalDays => days.length;

  static List<Exercise> get allExercises =>
      days.expand((day) => day.exercises).toList(growable: false);

  static int get totalExercises => allExercises.length;

  static int get maxPossibleXp =>
      allExercises.fold(0, (sum, ex) => sum + ex.xp);

  static CourseDay getDay(int dayNumber) {
    return days.firstWhere((d) => d.dayNumber == dayNumber, orElse: () => chapter01);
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
