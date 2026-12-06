import 'package:material_ui/material_ui.dart';

import '../../models/course_models.dart';
import 'bug_finder_card.dart';
import 'code_lab_card.dart';
import 'exact_input_card.dart';
import 'multiple_choice_card.dart';

class ExerciseCardBuilder extends StatelessWidget {
  final Exercise exercise;
  final int exerciseNumber;
  final bool isReviewMode;

  const ExerciseCardBuilder({
    super.key,
    required this.exercise,
    required this.exerciseNumber,
    this.isReviewMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return switch (exercise) {
      MultipleChoiceExercise mc => MultipleChoiceCard(
        key: ValueKey('mc_${mc.id}_$isReviewMode'),
        exercise: mc,
        exerciseNumber: exerciseNumber,
        isReviewMode: isReviewMode,
      ),
      ExactInputExercise input => ExactInputCard(
        key: ValueKey('input_${input.id}_$isReviewMode'),
        exercise: input,
        exerciseNumber: exerciseNumber,
        isReviewMode: isReviewMode,
      ),
      BugFinderExercise bug => BugFinderCard(
        key: ValueKey('bug_${bug.id}_$isReviewMode'),
        exercise: bug,
        exerciseNumber: exerciseNumber,
        isReviewMode: isReviewMode,
      ),
      CodeLabExercise lab => CodeLabCard(
        key: ValueKey('lab_${lab.id}_$isReviewMode'),
        exercise: lab,
        exerciseNumber: exerciseNumber,
        isReviewMode: isReviewMode,
      ),
    };
  }
}
