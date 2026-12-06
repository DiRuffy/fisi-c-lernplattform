import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fisi_c_lernplattform/data/arcade_data.dart';
import 'package:fisi_c_lernplattform/data/curriculum_data.dart';
import 'package:fisi_c_lernplattform/data/format_specifiers_data.dart';
import 'package:fisi_c_lernplattform/main.dart';
import 'package:fisi_c_lernplattform/models/course_models.dart';
import 'package:fisi_c_lernplattform/providers/progress_provider.dart';
import 'package:fisi_c_lernplattform/utils/code_validator.dart';

String _stripCComments(String source) {
  final noBlock = source.replaceAll(RegExp(r'/\*[\s\S]*?\*/'), '');
  return noBlock.split('\n').map((line) {
    bool inQuotes = false;
    for (int i = 0; i < line.length - 1; i++) {
      if (line[i] == '"' && (i == 0 || line[i - 1] != r'\')) {
        inQuotes = !inQuotes;
      }
      if (!inQuotes && line[i] == '/' && line[i + 1] == '/') {
        return line.substring(0, i);
      }
    }
    return line;
  }).join('\n');
}

void main() {
  group('Block 125 Curriculum, Code-Labore & Formatierer-Übersicht', () {
    test('Alle 8 Kapitel enthalten 4 Aufgabentypen & valide In-App Code-Labore', () {
      expect(CurriculumData.days.length, 8);
      expect(FormatSpecifiersData.entries.length, greaterThanOrEqualTo(15));
      expect(ArcadeData.flashcards.length, greaterThanOrEqualTo(10));

      final seenIds = <String>{};
      for (int i = 0; i < 8; i++) {
        final chapter = CurriculumData.days[i];
        expect(chapter.dayNumber, i + 1);
        expect(chapter.exercises.length, greaterThanOrEqualTo(4));

        final types = chapter.exercises.map((e) => e.type).toSet();
        expect(types, contains(ExerciseType.multipleChoice));
        expect(types, contains(ExerciseType.exactInput));
        expect(types, contains(ExerciseType.bugFinder));
        expect(types, contains(ExerciseType.codeLab));

        for (final ex in chapter.exercises) {
          expect(seenIds.add(ex.id), isTrue, reason: 'Doppelte ID: ${ex.id}');
          if (ex is CodeLabExercise) {
            final cleanStarter = _stripCComments(ex.starterCode);
            final cleanSolution = _stripCComments(ex.solutionCode);

            // Jede Musterlösung muss ALLE Prüfregeln bestehen!
            for (final rule in ex.checkRules) {
              final re = RegExp(rule.regExpPattern, multiLine: true, dotAll: true);
              expect(
                re.hasMatch(cleanSolution),
                isTrue,
                reason: 'Musterlösung von ${ex.id} erfüllt Regel nicht: ${rule.requirementLabel}',
              );
            }

            // Starter-Code darf noch nicht alle Regeln erfüllen!
            final starterPassesAll = ex.checkRules.every(
              (r) => RegExp(r.regExpPattern, multiLine: true, dotAll: true).hasMatch(cleanStarter),
            );
            expect(
              starterPassesAll,
              isFalse,
              reason: 'Starter-Code von ${ex.id} erfüllt bereits alle Regeln!',
            );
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
    });
  });

  group('ProgressProvider Combos, Achievements & Highscores', () {
    test('Berechnet Combos und schaltet Erfolge frei', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final provider = ProgressProvider();
      await provider.loadFromPrefs(prefs);

      provider.markExerciseCompleted('c6_mc1');
      provider.markExerciseCompleted('c6_mc2');
      provider.markExerciseCompleted('c6_input1');
      expect(provider.currentCombo, 3);
      expect(provider.isAchievementUnlocked('ach_combo_3'), isTrue);
    });
  });

  testWidgets('Rendert 100% Standalone-App inkl. %-Formatierer-Übersicht & Kapitel 6 (Stack/Heap)', (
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
    expect(find.text('online-ide.com'), findsNothing);

    // Öffne %-Formatierer-Übersicht
    await tester.tap(find.text('%-Formatierer-Übersicht'));
    await tester.pumpAndSettle();
    expect(find.text('Große Übersicht aller %-Formatierer-Kürzel'), findsOneWidget);

    // Öffne Kapitel 6 (Pointer, Stack vs. Heap & malloc)
    await tester.scrollUntilVisible(
      find.text('6. Pointer, Stack vs. Heap & malloc()'),
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('6. Pointer, Stack vs. Heap & malloc()'));
    await tester.pumpAndSettle();
    expect(find.textContaining('KAPITEL 6 VON 8'), findsOneWidget);
  });
}
