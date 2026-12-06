import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fisi_c_lernplattform/data/arcade_data.dart';
import 'package:fisi_c_lernplattform/data/curriculum_data.dart';
import 'package:fisi_c_lernplattform/main.dart';
import 'package:fisi_c_lernplattform/models/course_models.dart';
import 'package:fisi_c_lernplattform/providers/progress_provider.dart';
import 'package:fisi_c_lernplattform/utils/code_validator.dart';

void main() {
  group('Block 125 Curriculum & Arcade Integritätsprüfung', () {
    test('Enthält alle 8 Kapitel der Übersicht mit allen 4 Aufgabentypen', () {
      expect(CurriculumData.days.length, 8);
      expect(ArcadeData.bouncerItems.length, greaterThanOrEqualTo(10));
      expect(ArcadeData.formatterQuestions.length, greaterThanOrEqualTo(8));
      expect(ArcadeData.flashcards.length, greaterThanOrEqualTo(8));

      final seenIds = <String>{};
      for (int i = 0; i < 8; i++) {
        final chapter = CurriculumData.days[i];
        expect(chapter.dayNumber, i + 1);
        expect(chapter.learningGoals.length, greaterThanOrEqualTo(3));
        expect(chapter.theorySections.length, greaterThanOrEqualTo(2));
        expect(chapter.exercises.length, greaterThanOrEqualTo(4));

        final types = chapter.exercises.map((e) => e.type).toSet();
        expect(types, contains(ExerciseType.multipleChoice));
        expect(types, contains(ExerciseType.exactInput));
        expect(types, contains(ExerciseType.bugFinder));
        expect(types, contains(ExerciseType.idePractice));

        for (final ex in chapter.exercises) {
          expect(seenIds.add(ex.id), isTrue, reason: 'Doppelte ID: ${ex.id}');
          if (ex is MultipleChoiceExercise) {
            expect(ex.options.length, 4);
            expect(ex.correctIndex, inInclusiveRange(0, 3));
          } else if (ex is BugFinderExercise) {
            expect(ex.buggyLineNumber, inInclusiveRange(1, ex.buggyLines.length));
            expect(ex.acceptedFixedLines, isNotEmpty);
          } else if (ex is ExactInputExercise) {
            expect(ex.acceptedAnswers, isNotEmpty);
          }
        }
      }
    });
  });

  group('CodeValidator deterministische Eingabeprüfung', () {
    test('Prüft Formatierer-Ausgaben wie [  42|f] zeichengenau', () {
      expect(
        CodeValidator.checkExactAnswer(
          userInput: '[  42|f]',
          acceptedAnswers: ['[  42|f]'],
          normalizeCWhitespace: false,
        ),
        isTrue,
      );
      expect(
        CodeValidator.checkExactAnswer(
          userInput: '[ 42|f]',
          acceptedAnswers: ['[  42|f]'],
          normalizeCWhitespace: false,
        ),
        isFalse,
      );
    });

    test('Toleriert optionale Leerzeichen in C-Code außerhalb von Strings', () {
      expect(
        CodeValidator.checkExactAnswer(
          userInput: 'scanf( "%i" , &eingabe_port ) ;',
          acceptedAnswers: ['scanf("%i", &eingabe_port);'],
          normalizeCWhitespace: true,
        ),
        isTrue,
      );
    });
  });

  group('ProgressProvider Combos, Achievements & Highscores', () {
    test('Berechnet Combos, schaltet Erfolge frei und speichert Arcade-Rekorde', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final provider = ProgressProvider();
      await provider.loadFromPrefs(prefs);

      expect(provider.earnedXp, 0);
      expect(provider.currentCombo, 0);

      provider.markExerciseCompleted('c1_mc1');
      provider.markExerciseCompleted('c1_mc2');
      provider.markExerciseCompleted('c1_input1');

      expect(provider.currentCombo, 3);
      expect(provider.isAchievementUnlocked('ach_first_step'), isTrue);
      expect(provider.isAchievementUnlocked('ach_combo_3'), isTrue);

      provider.recordBouncerScore(10);
      expect(provider.bouncerHighscore, 10);
      expect(provider.isAchievementUnlocked('ach_snake_bouncer'), isTrue);

      provider.recordWrongAttempt('c1_bug1');
      expect(provider.currentCombo, 0);
      expect(provider.isExerciseInReview('c1_bug1'), isTrue);
    });
  });

  testWidgets('Rendert Block 125 Dashboard, C-Arcade, Spickzettel und Kapitel 1', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final provider = ProgressProvider();
    await provider.loadFromPrefs(prefs);

    await tester.pumpWidget(FisiCLernplattformApp(progressProvider: provider));
    await tester.pumpAndSettle();

    expect(find.text('125 Grundlagen Programmieren mit C'), findsWidgets);
    expect(find.text('C-Arcade Mini-Games'), findsOneWidget);
    expect(find.text('Block-125 Spickzettel'), findsWidgets);

    // Öffne C-Arcade
    await tester.tap(find.text('C-Arcade Mini-Games'));
    await tester.pumpAndSettle();
    expect(find.text('C-Arcade: Spielend Block 125 meistern!'), findsOneWidget);

    // Öffne Kapitel 1 über die Sidebar
    await tester.tap(find.text('1. Axiomatik des Programmablaufs'));
    await tester.pumpAndSettle();
    expect(find.textContaining('KAPITEL 1 VON 8'), findsOneWidget);
  });
}
