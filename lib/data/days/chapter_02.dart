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
        'Variablen in C sind typisierte Platzhalter im Arbeitsspeicher. Jede Variable MUSS vor ihrem ersten Gebrauch deklariert werden – nur so weiß der Compiler, wie viele Bytes er reservieren soll (bei int meist 4 Byte) und wie die Bits interpretiert werden.',
        'Du kannst Deklaration (int num;) und Zuweisung (num = 5;) trennen oder elegant kombinieren: int num = 5;. Beim Benennen gelten in unserem Kurs klare Spielregeln:',
      ],
      bulletPoints: [
        'Konvention 1 (Stil): Variablennamen schreiben wir konsequent in snake_case (z. B. messwert_cm). Konstanten ebenfalls mit Unterstrich, aber komplett GROSS: EULER_KONSTANTE oder MAX_LENGTH.',
        'Regel 2 (Syntax-Pflicht): Muss mit einem Buchstaben oder Unterstrich \'_\' starten! Keine Rechen-/Sonderzeichen (+, -, *, /, &) und keine C-Keywords (for, int, while, return, ...).',
        '✅ Erlaubt: messwert_cm, num42_return_val, MAX_LENGTH, _call_me_ishmael',
        '🚫 Verboten: main-var (Minuszeichen!), too&late (&-Operator!), 4wall (startet mit Ziffer!)',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int num;                 // 1. Deklaration (reserviert meist 4 Byte)
    num = 5;                 // 2. Zuweisung

    int messwert_cm = 120;   // Kombiniert: Deklaration + Initialisierung
    const int MAX_LENGTH = 255;

    printf("num = %d, messwert_cm = %d, MAX = %d\\n",
           num, messwert_cm, MAX_LENGTH);
    return 0;
}''',
      codeCaption: 'Sauberes snake_case für Variablen & SCREAMING_SNAKE_CASE für Konstanten',
      calloutType: CalloutType.funFact,
      calloutTitle: 'Tipp: Teste dein Auge im „Variablen-Türsteher“-Minigame!',
      calloutText:
          'Links im Menü findest du unter „🎮 C-Arcade“ das Spiel „Variablen-Türsteher“ – dort kannst du genau diese Bezeichner-Regeln im Highscore-Modus trainieren!',
    ),
    TheorySection(
      title: '2.2 Speichergröße (sizeof) & Type Conversion (22/7)',
      paragraphs: [
        'Wie viel Platz frisst ein int wirklich? Das verrät dir der Operator sizeof(int). Aber aufgepasst: sizeof(...) liefert keinen normalen int zurück, sondern einen großen vorzeichenlosen Typ (size_t / unsigned long long). Mit einem expliziten Cast (int) wandelst du ihn passend für %d um!',
        'Noch spannender wird Type Conversion beim Rechnen: Teilst du zwei Ganzzahlen wie 22 / 7, schneidet C die Nachkommastellen radikal ab (= 3). Erst mit einer explicit type conversion per Cast-Operator (double)22 / 7 rechnet C mit Kommastellen:',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    // Explicit Type Conversion beim sizeof-Ergebnis:
    printf("Jede int-Variable nimmt %d Byte ein.\\n", (int)sizeof(int));

    double frac;
    frac = 22 / 7;           // Ganzzahldivision (3) -> implizit zu 3.0000!
    printf("%.4f\\n", frac); // Ausgabe: 3.0000

    frac = (double)22 / 7;   // Explicit Type Conversion -> 22.0 / 7!
    printf("%.4f\\n", frac); // Ausgabe: 3.1429
    return 0;
}''',
      codeCaption: 'Original-Klassiker aus Kapitel 2.2: 22/7 ohne Cast vs. mit (double)-Cast',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Implicit vs. Explicit Type Conversion!',
      calloutText:
          'Bei double frac = 22 / 7; passiert die implizite Umwandlung in double erst BEIM ZUWEISEN (=) – da ist das Unglück der Ganzzahldivision (22 / 7 = 3) rechts vom = aber längst passiert! Deshalb muss (double) vor die 22.',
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
          'Was gibt dieses C-Programm exakt auf der Konsole aus? (Tipp: Vergleiche Zuweisung 1 ohne Cast und Zuweisung 2 mit (double)-Cast!)',
      codeSnippet: '''#include <stdio.h>

int main(void) {
    double wert_a = 9 / 2;
    double wert_b = (double)9 / 2;
    printf("%.1f | %.1f", wert_a, wert_b);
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
        '    int sensor-wert = 42;',
        '    printf("Messung: %d\\n", sensor_wert);',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 4,
      acceptedFixedLines: [
        'int sensor_wert = 42;',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    int sensor_wert = 42;
    printf("Messung: %d\\n", sensor_wert);
    return 0;
}''',
      hints: [
        'Tipp 1: Schau dir Zeile 4 genau an – welches Zeichen steckt zwischen sensor und wert?',
        'Tipp 2: Bindestriche (-) gelten in C als Minus-Rechnung! In snake_case nutzt man den Unterstrich: int sensor_wert = 42;',
      ],
      explanation:
          'Bindestriche sind in C der Subtraktionsoperator (-). Gemäß den C-Regeln und der snake_case-Konvention lautet der korrekte Name sensor_wert.',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'c2_ide1',
      dayNumber: 2,
      title: 'Online-IDE Challenge: Datentyp-Inspektor & Pi-Näherung (22/7)',
      scenario:
          'Probiere die beiden Kernexperimente aus Kapitel 2 live im C-Compiler aus: Prüfe die Byte-Größen deiner wichtigsten Datentypen per sizeof und vergleiche den berühmten Pi-Bruch 22/7 mit und ohne explizitem Typecast!',
      requirements: [
        'Gib mit sizeof und (int)-Cast aus, wie viele Bytes char, short, int und double einnehmen.',
        'Deklariere Variablen in sauberem snake_case (z. B. pi_grob und pi_genau).',
        'Berechne einmal 22 / 7 ohne Cast und einmal (double)22 / 7 mit Cast und gib beide auf 4 Nachkommastellen (%.4f) aus.',
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    printf("=== Speicher-Check (sizeof) ===\\n");
    printf("int belegt %d Byte.\\n", (int)sizeof(int));
    // TODO 1: Gib auch die Groesse von char, short und double aus

    // TODO 2: Berechne pi_grob = 22/7 und pi_genau = (double)22/7
    //         und gib beide mit %.4f aus!

    return 0;
}''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    printf("=== Speicher-Check (sizeof) ===\\n");
    printf("char   belegt %d Byte.\\n", (int)sizeof(char));
    printf("short  belegt %d Byte.\\n", (int)sizeof(short));
    printf("int    belegt %d Byte.\\n", (int)sizeof(int));
    printf("double belegt %d Byte.\\n\\n", (int)sizeof(double));

    double pi_grob = 22 / 7;
    double pi_genau = (double)22 / 7;

    printf("Ohne Cast (22/7):         %.4f\\n", pi_grob);
    printf("Mit Cast  ((double)22/7): %.4f\\n", pi_genau);
    return 0;
}''',
      solutionExplanation:
          'Durch (int)sizeof(...) passt der Typ exakt zu %d (keine Warnung bei -Wall!), und der Vergleich 3.0000 vs. 3.1429 zeigt kristallklar den Unterschied zwischen Ganzzahldivision und explizitem Typecasting.',
      xp: 50,
    ),
  ],
);
