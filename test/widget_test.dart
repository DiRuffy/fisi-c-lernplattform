import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fisi_c_lernplattform/data/curriculum_data.dart';
import 'package:fisi_c_lernplattform/main.dart';
import 'package:fisi_c_lernplattform/models/course_models.dart';
import 'package:fisi_c_lernplattform/providers/progress_provider.dart';
import 'package:fisi_c_lernplattform/utils/code_validator.dart';

void main() {
  group('10-Tage-Curriculum Integritätsprüfung', () {
    test('Enthält exakt 10 vollständig ausgearbeitete Tage mit allen 4 Aufgabentypen', () {
      expect(CurriculumData.days.length, 10);

      final seenIds = <String>{};
      for (int i = 0; i < 10; i++) {
        final day = CurriculumData.days[i];
        expect(day.dayNumber, i + 1);
        expect(day.learningGoals.length, greaterThanOrEqualTo(3));
        expect(day.theorySections.length, greaterThanOrEqualTo(2));
        expect(day.exercises.length, greaterThanOrEqualTo(4));

        final types = day.exercises.map((e) => e.type).toSet();
        expect(types, contains(ExerciseType.multipleChoice));
        expect(types, contains(ExerciseType.exactInput));
        expect(types, contains(ExerciseType.bugFinder));
        expect(types, contains(ExerciseType.idePractice));

        for (final ex in day.exercises) {
          expect(seenIds.add(ex.id), isTrue, reason: 'Doppelte Aufgaben-ID: ${ex.id}');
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
    test('Prüft exakte Konsolenausgaben inkl. Leerzeichen innerhalb von Texten', () {
      expect(
        CodeValidator.checkExactAnswer(
          userInput: '  RAM-Belegung: 75% (11.99 GB)  ',
          acceptedAnswers: ['RAM-Belegung: 75% (11.99 GB)'],
          normalizeCWhitespace: false,
        ),
        isTrue,
      );
      expect(
        CodeValidator.checkExactAnswer(
          userInput: 'RAM-Belegung: 75% (11.98 GB)',
          acceptedAnswers: ['RAM-Belegung: 75% (11.99 GB)'],
          normalizeCWhitespace: false,
        ),
        isFalse,
      );
    });

    test('Toleriert optionale Leerzeichen in C-Code außerhalb von Strings', () {
      expect(
        CodeValidator.checkExactAnswer(
          userInput: 'scanf( "%lf" , &cpuTemp ) ;',
          acceptedAnswers: ['scanf("%lf", &cpuTemp);'],
          normalizeCWhitespace: true,
        ),
        isTrue,
      );
      // Innerhalb von Strings bleiben Leerzeichen signifikant:
      expect(
        CodeValidator.checkExactAnswer(
          userInput: r'printf("Pruefe   DNS-Server...\n");',
          acceptedAnswers: [r'printf("Pruefe DNS-Server...\n");'],
          normalizeCWhitespace: true,
        ),
        isFalse,
      );
    });
  });

  group('ProgressProvider & Gamification Persistenz', () {
    test('Speichert gelöste Aufgaben, XP, Rang und Spaced-Repetition-Liste', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final provider = ProgressProvider();
      await provider.loadFromPrefs(prefs);

      expect(provider.earnedXp, 0);
      expect(provider.currentRank.title, 'C-Azubi');
      expect(provider.dayStatus(1), ModuleStatus.open);

      // Fehlversuch landet in Spaced Repetition
      provider.recordWrongAttempt('d1_mc1');
      expect(provider.isExerciseInReview('d1_mc1'), isTrue);

      // Aufgabe lösen
      provider.markExerciseCompleted('d1_mc1', solvedInReview: true);
      expect(provider.isExerciseCompleted('d1_mc1'), isTrue);
      expect(provider.isExerciseInReview('d1_mc1'), isFalse);
      expect(provider.earnedXp, 35); // 25 XP Basis + 10 Bonus-XP aus Wiederholung
      expect(provider.dayStatus(1), ModuleStatus.inProgress);

      // Tag 1 zurücksetzen
      await provider.resetDay(1);
      expect(provider.isExerciseCompleted('d1_mc1'), isFalse);
      expect(provider.dayStatus(1), ModuleStatus.open);
    });
  });

  testWidgets('App rendert deutsches Dashboard, Online-IDE-Button und Tag-1-Navigation', (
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

    expect(find.text('Grundlagen Programmieren mit C'), findsOneWidget);
    expect(find.text('C-Compiler öffnen'), findsOneWidget);
    expect(find.text('Jetzt mit Tag 1 starten'), findsOneWidget);

    await tester.tap(find.text('Jetzt mit Tag 1 starten'));
    await tester.pumpAndSettle();

    expect(find.text('TAG 1 VON 10'), findsOneWidget);
    expect(find.text('Lernziele – Nach diesem Modul kannst du:'), findsOneWidget);
  });
}
