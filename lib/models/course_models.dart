enum CalloutType {
  merksatz,
  stolperfalle,
  fisiPraxis,
  funFact,
}

enum ModuleStatus {
  open,
  inProgress,
  completed,
}

enum ExerciseType {
  multipleChoice,
  exactInput,
  bugFinder,
  idePractice,
}

class TheorySection {
  final String title;
  final List<String> paragraphs;
  final List<String> bulletPoints;
  final String? codeExample;
  final String? codeCaption;
  final CalloutType? calloutType;
  final String? calloutTitle;
  final String? calloutText;

  const TheorySection({
    required this.title,
    required this.paragraphs,
    this.bulletPoints = const [],
    this.codeExample,
    this.codeCaption,
    this.calloutType,
    this.calloutTitle,
    this.calloutText,
  });
}

class McOption {
  final String text;
  final String explanation;

  const McOption({
    required this.text,
    required this.explanation,
  });
}

sealed class Exercise {
  final String id;
  final int dayNumber; // Entspricht Kapitel 1..8 aus Übersicht 125
  final String title;
  final int xp;

  const Exercise({
    required this.id,
    required this.dayNumber,
    required this.title,
    required this.xp,
  });

  ExerciseType get type;

  String get typeLabel => switch (type) {
    ExerciseType.multipleChoice => 'Quiz-Check',
    ExerciseType.exactInput => 'Code & Output-Rätsel',
    ExerciseType.bugFinder => 'Finde den Bug!',
    ExerciseType.idePractice => 'Online-IDE Challenge',
  };
}

class MultipleChoiceExercise extends Exercise {
  final String question;
  final String? codeSnippet;
  final List<McOption> options;
  final int correctIndex;

  const MultipleChoiceExercise({
    required super.id,
    required super.dayNumber,
    required super.title,
    required this.question,
    this.codeSnippet,
    required this.options,
    required this.correctIndex,
    super.xp = 25,
  });

  @override
  ExerciseType get type => ExerciseType.multipleChoice;
}

class ExactInputExercise extends Exercise {
  final String prompt;
  final String? codeSnippet;
  final String placeholder;
  final List<String> acceptedAnswers;
  final bool caseSensitive;
  final bool normalizeCWhitespace;
  final List<String> hints;
  final String sampleSolution;
  final String explanation;

  const ExactInputExercise({
    required super.id,
    required super.dayNumber,
    required super.title,
    required this.prompt,
    this.codeSnippet,
    required this.placeholder,
    required this.acceptedAnswers,
    this.caseSensitive = true,
    this.normalizeCWhitespace = false,
    required this.hints,
    required this.sampleSolution,
    required this.explanation,
    super.xp = 30,
  });

  @override
  ExerciseType get type => ExerciseType.exactInput;
}

class BugFinderExercise extends Exercise {
  final String instructions;
  final List<String> buggyLines;
  final int buggyLineNumber;
  final List<String> acceptedFixedLines;
  final String fullFixedCode;
  final List<String> hints;
  final String explanation;

  const BugFinderExercise({
    required super.id,
    required super.dayNumber,
    required super.title,
    required this.instructions,
    required this.buggyLines,
    required this.buggyLineNumber,
    required this.acceptedFixedLines,
    required this.fullFixedCode,
    required this.hints,
    required this.explanation,
    super.xp = 35,
  });

  @override
  ExerciseType get type => ExerciseType.bugFinder;

  String get buggyCode => buggyLines.join('\n');
}

class IdePracticeExercise extends Exercise {
  final String scenario;
  final List<String> requirements;
  final String starterCode;
  final String solutionCode;
  final String solutionExplanation;

  const IdePracticeExercise({
    required super.id,
    required super.dayNumber,
    required super.title,
    required this.scenario,
    required this.requirements,
    required this.starterCode,
    required this.solutionCode,
    required this.solutionExplanation,
    super.xp = 50,
  });

  @override
  ExerciseType get type => ExerciseType.idePractice;
}

class CourseDay {
  final int dayNumber; // Kapitelnummer 1..8
  final String emoji;
  final String title;
  final String subtitle;
  final String fisiFocus;
  final int estimatedMinutes;
  final List<String> learningGoals;
  final List<TheorySection> theorySections;
  final List<Exercise> exercises;

  const CourseDay({
    required this.dayNumber,
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.fisiFocus,
    this.estimatedMinutes = 35,
    required this.learningGoals,
    required this.theorySections,
    required this.exercises,
  });

  int get totalXp => exercises.fold(0, (sum, ex) => sum + ex.xp);
}

class LearnerRank {
  final String title;
  final String badgeEmoji;
  final int minXp;
  final int? nextRankXp;
  final String? nextRankTitle;

  const LearnerRank({
    required this.title,
    required this.badgeEmoji,
    required this.minXp,
    this.nextRankXp,
    this.nextRankTitle,
  });
}

class Achievement {
  final String id;
  final String emoji;
  final String title;
  final String description;

  const Achievement({
    required this.id,
    required this.emoji,
    required this.title,
    required this.description,
  });
}

class VariableBouncerItem {
  final String identifier;
  final bool isValidAndClean;
  final String reason;

  const VariableBouncerItem({
    required this.identifier,
    required this.isValidAndClean,
    required this.reason,
  });
}

class FormatterSprintQuestion {
  final String task;
  final String exampleCode;
  final List<String> choices;
  final int correctIndex;
  final String tip;

  const FormatterSprintQuestion({
    required this.task,
    required this.exampleCode,
    required this.choices,
    required this.correctIndex,
    required this.tip,
  });
}

class FlashcardItem {
  final String chapterTag;
  final String frontQuestion;
  final String backAnswer;
  final String? codeHint;

  const FlashcardItem({
    required this.chapterTag,
    required this.frontQuestion,
    required this.backAnswer,
    this.codeHint,
  });
}
