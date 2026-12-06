import '../../models/course_models.dart';

final CourseDay chapter02 = CourseDay(
  dayNumber: 2,
  emoji: '📦',
  title: '2. Datentypen, Variablen & Type Conversion',
  subtitle: 'Deklaration, snake_case-Regeln, sizeof und das legendäre 22/7-Experiment',
  fisiFocus: 'Saubere Namenskonventionen, Speicherbedarf in Bytes & implizite vs. explizite Typumwandlung',
  estimatedMinutes: 35,
  learningGoals: [
    'Variablen vor Gebrauch korrekt deklarieren (int num;), zuweisen (num = 5;) oder direkt initialisieren (int num = 5;).',
    'Die Namensregeln aus Kapitel 2.1 sicher anwenden: snake_case für Variablen, GROSSBUCHSTABEN für Konstanten und verbotene Namen sofort entlarven.',
    'Mit sizeof(...) die Speichergröße in Bytes abfragen und den Rückgabetyp beachten.',
    'Zwischen implicit type conversion und explicit type conversion ((double)22/7) unterscheiden.',
  ],
  theorySections: [
    TheorySection(
      title: '2.1 Variablen deklarieren & die goldenen Namensregeln',
      paragraphs: [
        'Variablen in C sind typisierte Platzhalter im Arbeitsspeicher. Jede Variable MUSS vor ihrem ersten Gebrauch deklariert werden – nur so weiß der Compiler, wie viele Bytes er reservieren soll (bei int meist 4 Byte) und wie mit den Bits umgegangen wird.',
        'Du kannst Deklaration (int num;) und Zuweisung (num = 5;) trennen oder in einem Schritt kombinieren: int num = 5;. Für die Namen gelten in unserem Kurs feste Regeln:',
      ],
      bulletPoints: [
        'Konvention 1 (Stil): Alle Variablennamen in snake_case schreiben (z. B. messwert_cm). Konstanten genauso mit Unterstrich, aber komplett GROSS: EULER_KONSTANTE oder MAX_LENGTH.',
        'Regel 2 (Syntax-Pflicht): Muss mit einem Buchstaben oder Unterstrich \'_\' starten! Keine reservierten Operatoren (+, -, *, /, &) und keine C-Keywords (for, int, while, return, ...).',
        '✅ Erlaubt: messwert_cm, num42_return_val, MAX_LENGTH, _call_me_ishmael',
        '🚫 Verboten: main-var (Minuszeichen!), too&late (&-Operator!), 4wall (startet mit Ziffer!)',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int num;                 // Schritt 1: Deklaration (reserviert meist 4 Byte im RAM)
    num = 5;                 // Schritt 2: Zuweisung legt die Zahl 5 in den Speicherplatz

    // Beides kombiniert in einer Zeile (Initialisierung im sauberen snake_case):
    int messwert_cm = 120;

    // Konstanten schreiben wir komplett GROSS mit Unterstrich:
    const int MAX_LENGTH = 255;

    // Werte kontrolliert auf der Konsole ausgeben:
    printf("num = %d, messwert_cm = %d, MAX = %d\\n",
           num, messwert_cm, MAX_LENGTH);

    return 0; // Programm fehlerfrei beenden
}''',
      codeCaption: 'Deklaration, Zuweisung & snake_case-Regeln ausführlich kommentiert',
      calloutType: CalloutType.funFact,
      calloutTitle: 'Tipp: Spiel den „Variablen-Türsteher“ in der C-Arcade!',
      calloutText:
          'Links im Menü findest du unter „🎮 C-Arcade“ das Spiel „Variablen-Türsteher“ – dort kannst du genau diese Bezeichner-Regeln direkt hier in der App im Highscore-Modus trainieren!',
    ),
    TheorySection(
      title: '2.2 Speichergröße (sizeof) & Type Conversion (22/7)',
      paragraphs: [
        'Mit dem Operator sizeof(int) ermittelst du, wie viele Bytes ein Datentyp (oder eine Variable) einnimmt. Aber aufgepasst: sizeof(...) liefert keinen normalen int, sondern einen großen vorzeichenlosen Typ (unsigned long long / size_t). Mit einem expliziten Cast (int) wandelst du ihn passend für %d um!',
        'Noch wichtiger ist Type Conversion beim Rechnen: Teilst du zwei Ganzzahlen wie 22 / 7, schneidet C alle Nachkommastellen radikal ab (= 3) und wandelt erst danach implizit in 3.0000 um. Mit einer explicit type conversion per Cast-Operator (double)22 / 7 erzwingst du echte Kommarechnung:',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    // sizeof(int) liefert keinen int -> mit (int) explizit passend fuer %d casten!
    printf("Jede int-Variable nimmt %d Byte ein.\\n", (int)sizeof(int));

    double frac; // Variable fuer Kommazahl (8 Byte Speicher) deklarieren

    // FALL 1: 22 und 7 sind beide int -> Ganzzahldivision ergibt 3!
    // Erst beim Speichern in frac wird 3 implizit zu 3.0000 umgewandelt:
    frac = 22 / 7;
    printf("%.4f\\n", frac); // -> gibt 3.0000 aus!

    // FALL 2: Explicit Type Conversion! (double)22 macht aus 22 die Kommazahl 22.0.
    // Jetzt rechnet C 22.0 / 7 mit echten Nachkommastellen:
    frac = (double)22 / 7;
    printf("%.4f\\n", frac); // -> gibt 3.1429 aus!

    return 0;
}''',
      codeCaption: 'Original-Klassiker aus Kapitel 2.2: 22/7 ohne Cast vs. mit (double)-Cast',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: (double)(22 / 7) klammert falsch!',
      calloutText:
          'Schreibst du (double)(22 / 7), berechnet C zuerst die Klammer (22 / 7 = 3) und macht erst danach 3.0000 daraus – zu spät! Das (double) muss direkt vor dem ersten Operanden stehen: (double)22 / 7.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'c2_mc1',
      dayNumber: 2,
      title: 'Regeln für Variablennamen (Kapitel 2.1)',
      question:
          'Welcher der folgenden vier Bezeichner ist in C syntaktisch GÜLTIG und hält sich an die Regeln aus Kapitel 2.1?',
      options: [
        McOption(
          text: 'main-var',
          explanation:
              'Verboten! Den Bindestrich interpretiert C als Minus-Operator (main minus var). Nutze stattdessen einen Unterstrich: main_var!',
        ),
        McOption(
          text: '4wall',
          explanation:
              'Verboten! Variablennamen dürfen NIEMALS mit einer Ziffer beginnen (Ziffern weiter hinten wie in wall_4 sind dagegen völlig okay).',
        ),
        McOption(
          text: 'num42_return_val',
          explanation:
              'Richtig! Startet mit einem Buchstaben, ist im sauberen snake_case geschrieben und obwohl „return“ als Teilwort darin vorkommt, ist der Gesamtname kein reserviertes Keyword!',
        ),
        McOption(
          text: 'too&late',
          explanation:
              'Verboten! Das Zeichen & ist in C ein reservierter Operator (Adress-/Bit-Operator) und darf nicht im Namen stehen.',
        ),
      ],
      correctIndex: 2,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'c2_mc2',
      dayNumber: 2,
      title: 'Warum liefert sizeof(...) mit %d ohne Cast eine Warnung?',
      question:
          'Wenn du mit eingeschaltetem -Wall kompilierst, warnt gcc bei printf("%d", sizeof(int));. Warum?',
      options: [
        McOption(
          text: 'Weil sizeof(int) kein int liefert, sondern einen vorzeichenlosen Größentyp (wie unsigned long long / size_t), den man z. B. mit (int)sizeof(int) explizit umwandeln kann.',
          explanation:
              'Punktlandung! Genau wie in Abschnitt 2.2 beschrieben liefert sizeof keinen int, weshalb %d ohne (int)-Cast bei -Wall eine Format-Warnung auslöst.',
        ),
        McOption(
          text: 'Weil sizeof() nur auf Variablen, aber niemals auf Datentypen wie int angewendet werden darf.',
          explanation:
              'Falsch: sizeof funktioniert sowohl mit Datentypen in Klammern sizeof(int) als auch mit Variablen sizeof(num).',
        ),
        McOption(
          text: 'Weil eine int-Variable in C gar keinen Speicherplatz belegt.',
          explanation:
              'Falsch: Eine int-Variable belegt auf gängigen Systemen 4 Byte.',
        ),
        McOption(
          text: 'Weil sizeof immer eine Kommazahl vom Typ double zurückgibt.',
          explanation:
              'Falsch: Speichergrößen in ganzen Bytes sind immer ganzzahlig.',
        ),
      ],
      correctIndex: 0,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'c2_input1',
      dayNumber: 2,
      title: 'Das Type-Conversion-Rätsel',
      prompt:
          'Was gibt dieses C-Programm exakt auf der Konsole aus? (Vergleiche Zuweisung 1 ohne Cast und Zuweisung 2 mit (double)-Cast!)',
      codeSnippet: '''#include <stdio.h>

int main(void) {
    double wert_a = 9 / 2;         // Beide Zahlen sind int -> Ganzzahldivision!
    double wert_b = (double)9 / 2; // Expliziter Typecast vor der 9!
    printf("%.1f | %.1f", wert_a, wert_b); // Beide auf 1 Nachkommastelle ausgeben
    return 0;
}''',
      placeholder: 'Exakte Ausgabe eingeben...',
      acceptedAnswers: [
        '4.0 | 4.5',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: Bei wert_a stehen zwei Ganzzahlen: 9 / 2 ergibt ganzzahlig 4, als %.1f ausgegeben also 4.0.',
        'Tipp 2: Bei wert_b erzwingt (double)9 eine echte Kommadivision: 9.0 / 2 ergibt 4.5!',
      ],
      sampleSolution: '4.0 | 4.5',
      explanation:
          'Ohne Cast schneidet die Ganzzahldivision 9 / 2 die Nachkommastelle ab (4 -> implizit 4.0). Mit explicit type conversion (double)9 / 2 wird mit Gleitkommazahlen gerechnet (4.5).',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'c2_bug1',
      dayNumber: 2,
      title: 'Finde den Bug: Verbotener Variablenname legt Compiler lahm!',
      instructions:
          'Einer der Variablennamen verstößt gegen die C-Regeln aus Kapitel 2.1! Klicke auf die fehlerhafte Zeile und ersetze das verbotene Zeichen konventionsgerecht nach snake_case.',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    int sensor-wert = 42; // Messwert speichern',
        '    printf("Messung: %d\\n", sensor_wert); // Messwert ausgeben',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 4,
      acceptedFixedLines: [
        'int sensor_wert = 42;',
        'int sensor_wert = 42; // Messwert speichern',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    // Richtig im snake_case mit Unterstrich statt Bindestrich:
    int sensor_wert = 42;
    printf("Messung: %d\\n", sensor_wert);
    return 0;
}''',
      hints: [
        'Tipp 1: Schau dir Zeile 4 genau an – welches Zeichen steckt zwischen sensor und wert?',
        'Tipp 2: Bindestriche (-) gelten in C als Minus-Rechnung! Schreibe: int sensor_wert = 42;',
      ],
      explanation:
          'Bindestriche sind in C der Subtraktionsoperator (-). Gemäß den C-Regeln und der snake_case-Konvention lautet der korrekte Name sensor_wert.',
      xp: 35,
    ),
    CodeLabExercise(
      id: 'c2_lab1',
      dayNumber: 2,
      title: 'Code-Labor: Speicher-Inspektor (sizeof) & das 22/7-Experiment',
      scenario:
          'Programmiere das Schlüssel-Experiment aus Kapitel 2.2 direkt hier im Editor nach: Gib die Byte-Größe von double per (int)sizeof(double) aus und berechne 22/7 mit explizitem (double)-Cast!',
      checkRules: [
        CodeCheckRule(
          requirementLabel: 'Speichergröße von double mit (int)sizeof(double) abfragen.',
          regExpPattern: r'\(\s*int\s*\)\s*sizeof\s*\(\s*double\s*\)',
          hintIfMissing: 'Nutze den Ausdruck (int)sizeof(double) in deinem printf-Aufruf.',
        ),
        CodeCheckRule(
          requirementLabel: 'Eine double-Variable im snake_case (z. B. pi_genau) mit (double)22 / 7 berechnen.',
          regExpPattern: r'double\s+[a-z][a-z0-9_]*\s*=\s*\(\s*double\s*\)\s*22\s*/\s*7\s*;',
          hintIfMissing: 'Schreibe z. B.: double pi_genau = (double)22 / 7;',
        ),
        CodeCheckRule(
          requirementLabel: 'Das Ergebnis mit dem Formatierer %.4f (4 Nachkommastellen) per printf ausgeben.',
          regExpPattern: r'printf\s*\(\s*".*%\.4f.*"',
          hintIfMissing: 'Verwende "%.4f\\n" im Formatstring von printf.',
        ),
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    // Beispiel fuer int ist bereits vorgegeben:
    printf("int belegt %d Byte.\\n", (int)sizeof(int));

    // TODO 1: Gib genauso mit (int)sizeof(double) die Byte-Groesse von double aus!


    // TODO 2: Lege eine double-Variable im snake_case (z.B. pi_genau) an
    //         und berechne (double)22 / 7 mit explizitem Cast!


    // TODO 3: Gib deine Variable mit %.4f auf 4 Nachkommastellen aus!


    return 0;
}''',
      simulatedTerminalOutput: '''int belegt 4 Byte.
double belegt 8 Byte.
Pi-Naeherung mit Cast: 3.1429

[Prozess beendet mit Exit-Code 0]''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    // sizeof liefert unsigned long long / size_t -> per (int) passend fuer %d wandeln
    printf("int belegt %d Byte.\\n", (int)sizeof(int));
    printf("double belegt %d Byte.\\n", (int)sizeof(double));

    // Explizite Typumwandlung (double) vor 22 verhindert die Ganzzahldivision!
    double pi_genau = (double)22 / 7;

    // Ausgabe auf exakt 4 Stellen nach dem Dezimalpunkt gerundet
    printf("Pi-Naeherung mit Cast: %.4f\\n", pi_genau);

    return 0;
}''',
      solutionExplanation:
          'Durch (int)sizeof(double) vermeidest du jede Compiler-Warnung bei -Wall, und (double)22 / 7 liefert präzise 3.1429 statt der abgeschnittenen Ganzzahl 3.0000.',
      xp: 50,
    ),
  ],
);
