import '../../models/course_models.dart';

final CourseDay day09 = CourseDay(
  dayNumber: 9,
  title: 'Strings, Nullbyte \'\\0\' & <string.h>',
  subtitle: 'Zeichenketten auf Speicherebene verstehen, vergleichen und sicher einlesen',
  fisiFocus: 'Hostnamen, IP-Strings, Passwort-/Befehlsprüfung mit strcmp() & Newline-Bereinigung nach fgets()',
  estimatedMinutes: 50,
  learningGoals: [
    'Erklären, dass ein String in C ein char-Array mit abschließendem Nullbyte \'\\0\' ist (und daher +1 Byte Platz benötigt!).',
    'Die wichtigsten Funktionen aus <string.h> – insbesondere strlen() und strcmp() – fehlerfrei einsetzen.',
    'Verstehen, warum man Strings NIEMALS mit == vergleichen darf, sondern strcmp(a, b) == 0 nutzt.',
    'Benutzereingaben sicher mit fgets() einlesen und den mitgelesenen Zeilenumbruch \'\\n\' sauber entfernen.',
  ],
  theorySections: [
    TheorySection(
      title: '1. Es gibt keinen Datentyp „string“ in C: Das Geheimnis von \'\\0\'',
      paragraphs: [
        'In C ist ein String schlicht ein eindimensionales char-Array, dessen Ende durch ein unsichtbares Steuerzeichen markiert wird: das Nullbyte \'\\0\' (ASCII-Wert 0).',
        'Speicherst du den Text "SSH" (3 sichtbare Buchstaben), belegt das Array im RAM 4 Bytes: \'S\', \'S\', \'H\' und \'\\0\'! Plane bei Puffergrößen deshalb IMMER mindestens +1 Byte für den Null-Terminator ein.',
      ],
      codeExample: '''#include <stdio.h>
#include <string.h>

int main(void) {
    char dienst[] = "HTTPS"; // Compiler reserviert automatisch 6 Bytes ('H','T','T','P','S','\\0')

    printf("String:        %s\\n", dienst);
    printf("strlen():      %zu sichtbare Zeichen\\n", strlen(dienst)); // 5
    printf("sizeof(Array): %zu belegte Bytes im RAM\\n", sizeof(dienst)); // 6 (inkl. '\\0'!)
    return 0;
}''',
      codeCaption: 'Unterschied zwischen sichtbarer Zeichenlänge strlen() und Speichergröße sizeof()',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Zu kleines char-Array ohne Platz für \'\\0\'!',
      calloutText:
          'Schreibst du char ipv4[15]; für eine Adresse wie "192.168.178.100" (15 Zeichen), passt das abschließende \'\\0\' nicht mehr hinein! Für eine IPv4-Adresse brauchst du deshalb mindestens char ipv4[16];!',
    ),
    TheorySection(
      title: '2. Strings vergleichen mit strcmp() & sichere Eingabe mit fgets()',
      paragraphs: [
        'Vergleichst du zwei Strings mit if (eingabe == "admin"), vergleicht C NICHT den Textinhalt, sondern nur die Speicheradressen der beiden Arrays – und die sind unterschiedlich! Für Inhaltsvergleiche nutzt du zwingend strcmp(s1, s2) aus <string.h>.',
        'Achtung: strcmp(s1, s2) liefert genau 0 zurück, wenn beide Strings exakt gleich sind („0 Unterschiede“)! Außerdem liest fgets() beim Drücken der Enter-Taste das \'\\n\' mit ein – mit strcspn() schneidest du es elegant ab:',
      ],
      codeExample: '''#include <stdio.h>
#include <string.h>

int main(void) {
    char befehl[32];

    printf("Admin-Befehl eingeben (status / reboot): ");
    fgets(befehl, sizeof(befehl), stdin);

    // Entfernt das mitgelesene '\\n' am Ende (ersetzt es durch '\\0'):
    befehl[strcspn(befehl, "\\n")] = '\\0';

    if (strcmp(befehl, "status") == 0) {
        printf("Alle Dienste laufen fehlerfrei.\\n");
    } else if (strcmp(befehl, "reboot") == 0) {
        printf("Server wird neu gestartet...\\n");
    } else {
        printf("Unbekannter Befehl: '%s'\\n", befehl);
    }
    return 0;
}''',
      codeCaption: 'Praxistaugliches CLI-Kommando-Parsing mit fgets(), strcspn() und strcmp()',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: strcmp(a, b) == 0 bedeutet GLEICHHEIT!',
      calloutText:
          'Viele Einsteiger schreiben fälschlich if (strcmp(a, b)), weil sie denken, Gleichheit ergäbe true (1). In Wahrheit gibt strcmp() bei identischen Strings 0 zurück – schreibe daher IMMER explizit == 0!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'd9_mc1',
      dayNumber: 9,
      title: 'Speicherbedarf von Strings mit Nullbyte',
      question:
          'Wie groß muss ein char-Array mindestens deklariert werden, um eine MAC-Adresse im Format "AA:BB:CC:DD:EE:FF" (17 sichtbare Zeichen) sicher als C-String zu speichern?',
      options: [
        McOption(
          text: 'char mac[16];',
          explanation:
              'Zu klein: 16 Bytes reichen nicht einmal für die 17 sichtbaren Zeichen.',
        ),
        McOption(
          text: 'char mac[17];',
          explanation:
              'Klassische Stolperfalle! Für die 17 sichtbaren Zeichen reicht es knapp, aber für das zwingend nötige abschließende Nullbyte \'\\0\' fehlt das 18. Byte!',
        ),
        McOption(
          text: 'char mac[18];',
          explanation:
              'Richtig! 17 sichtbare Zeichen + 1 Byte für den Null-Terminator \'\\0\' erfordern mindestens 18 Bytes.',
        ),
        McOption(
          text: 'char mac[34]; weil jedes char in C immer 2 Bytes belegt.',
          explanation:
              'Falsch: Ein char belegt in C per Definition exakt 1 Byte.',
        ),
      ],
      correctIndex: 2,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'd9_mc2',
      dayNumber: 9,
      title: 'Rückgabewert von strcmp()',
      question:
          'Welchen Wert gibt strcmp("eth0", "eth0") aus <string.h> zurück?',
      options: [
        McOption(
          text: '1 (true), weil beide Zeichenketten übereinstimmen.',
          explanation:
              'Vorsicht! strcmp() liefert keinen bool, sondern die lexikografische Differenz (<0, 0 oder >0).',
        ),
        McOption(
          text: '0, weil es null Unterschiede zwischen den beiden Strings gibt.',
          explanation:
              'Exakt! Deshalb prüft man String-Gleichheit in C immer mit if (strcmp(a, b) == 0).',
        ),
        McOption(
          text: '4, weil der String vier Zeichen lang ist.',
          explanation:
              'Falsch: Die Länge 4 würde strlen("eth0") liefern, nicht strcmp().',
        ),
        McOption(
          text: '5, inklusive des Nullbytes am Ende.',
          explanation:
              'Falsch: 5 wäre sizeof("eth0").',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'd9_input1',
      dayNumber: 9,
      title: 'Output bestimmen: strlen() vs. sizeof() & String-Kürzung',
      prompt:
          'Was gibt das folgende C-Programm exakt auf der Konsole aus? (Beachte, was das manuelle Setzen von \'\\0\' bewirkt!)',
      codeSnippet: '''#include <stdio.h>
#include <string.h>

int main(void) {
    char host[] = "srv01.local";
    host[5] = '\\0';
    printf("%s (%zu)", host, strlen(host));
    return 0;
}''',
      placeholder: 'Exakte Ausgabe hier eingeben...',
      acceptedAnswers: [
        'srv01 (5)',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: Welches Zeichen steht auf Index 5 von "srv01.local"? Index 0=\'s\', 1=\'r\', 2=\'v\', 3=\'0\', 4=\'1\', 5=\'.\'!',
        'Tipp 2: Sowohl printf("%s") als auch strlen() stoppen sofort beim ersten \'\\0\', auf das sie treffen!',
      ],
      sampleSolution: 'srv01 (5)',
      explanation:
          'Durch host[5] = \'\\0\' wird der Punkt durch ein Nullbyte überschrieben. Für printf und strlen endet der String ab sofort exakt dort – ausgegeben wird daher srv01 (5).',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'd9_bug1',
      dayNumber: 9,
      title: 'Finde den Bug: Defekte Passwort-/Token-Prüfung mit ==',
      instructions:
          'Obwohl der Benutzer exakt "geheim123" eingibt, verweigert das Programm immer den Zugriff, weil die Strings falsch verglichen werden! Klicke auf die fehlerhafte Zeile und nutze strcmp() korrekt!',
      buggyLines: [
        '#include <stdio.h>',
        '#include <string.h>',
        '',
        'int main(void) {',
        '    char token[32] = "geheim123";',
        '    if (token == "geheim123") {',
        '        printf("Zugriff gewaehrt!\\n");',
        '    } else {',
        '        printf("Zugriff verweigert!\\n");',
        '    }',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 6,
      acceptedFixedLines: [
        'if (strcmp(token, "geheim123") == 0) {',
        'if (0 == strcmp(token, "geheim123")) {',
      ],
      fullFixedCode: '''#include <stdio.h>
#include <string.h>

int main(void) {
    char token[32] = "geheim123";
    if (strcmp(token, "geheim123") == 0) {
        printf("Zugriff gewaehrt!\\n");
    } else {
        printf("Zugriff verweigert!\\n");
    }
    return 0;
}''',
      hints: [
        'Tipp 1: In Zeile 6 vergleicht token == "geheim123" nur zwei unterschiedliche RAM-Adressen statt des Textinhalts!',
        'Tipp 2: Ersetze die Bedingung durch strcmp(token, "geheim123") == 0.',
      ],
      explanation:
          'Mit == werden bei Arrays lediglich Zeigeradressen verglichen. Erst strcmp(token, "geheim123") == 0 prüft Zeichen für Zeichen den tatsächlichen String-Inhalt auf Gleichheit.',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'd9_ide1',
      dayNumber: 9,
      title: 'Praxisaufgabe: Mini-Shell-Befehlsinterpreter & Passwort-Längencheck',
      scenario:
          'Baue einen kleinen Sicherheits- & CLI-Prüfer: Der Admin gibt ein neues Dienst-Passwort per fgets() ein. Dein Tool entfernt das Zeilenumbruch-Zeichen, prüft per strlen() die Mindestlänge (mind. 12 Zeichen) und stellt per strcmp() sicher, dass es nicht "Passwort1234" lautet.',
      requirements: [
        'Binde <stdio.h> und <string.h> ein und lege char passwort[64]; an.',
        'Lies die Eingabe sicher mit fgets(passwort, sizeof(passwort), stdin); ein und entferne das \'\\n\' mit passwort[strcspn(passwort, "\\n")] = \'\\0\';.',
        'Prüfe zuerst mit strcmp(): Falls das Passwort exakt "Passwort1234" oder "admin" lautet, lehne es als unsicher ab.',
        'Prüfe mit strlen(passwort), ob mindestens 12 Zeichen eingegeben wurden, und gib eine klare Sicherheitsbewertung inkl. Zeichenlänge aus.',
      ],
      starterCode: '''#include <stdio.h>
#include <string.h>

int main(void) {
    char passwort[64];

    printf("Neues Dienst-Passwort pruefen: ");
    fgets(passwort, sizeof(passwort), stdin);
    // Newline am Ende entfernen:
    passwort[strcspn(passwort, "\\n")] = '\\0';

    // TODO 1: Auf verbotene Standard-Passwoerter ("Passwort1234", "admin") mit strcmp pruefen

    // TODO 2: Mindestlaenge >= 12 Zeichen mit strlen() pruefen und Bewertung ausgeben

    return 0;
}''',
      solutionCode: '''#include <stdio.h>
#include <string.h>

int main(void) {
    char passwort[64];

    printf("Neues Dienst-Passwort pruefen: ");
    if (fgets(passwort, sizeof(passwort), stdin) == NULL) {
        return 1;
    }
    passwort[strcspn(passwort, "\\n")] = '\\0';

    size_t laenge = strlen(passwort);
    printf("Gepruefte Laenge: %zu Zeichen\\n", laenge);

    if (strcmp(passwort, "Passwort1234") == 0 || strcmp(passwort, "admin") == 0) {
        printf("[ABGELEHNT] Bekanntes Standard-Passwort auf Sperrliste!\\n");
    } else if (laenge < 12) {
        printf("[ZU KURZ]   BSI-Empfehlung verfehlt: Mindestens 12 Zeichen erforderlich!\\n");
    } else {
        printf("[AKZEPTIERT] Passwort erfuellt die Laengen- und Sperrlisten-Richtlinie.\\n");
    }

    return 0;
}''',
      solutionExplanation:
          'Die Kombination aus fgets() (Pufferschutz), strcspn() (Newline-Bereinigung), strcmp() == 0 (Sperrlisten-Abgleich) und strlen() bildet das sichere Standardmuster für Texteingaben in C.',
      xp: 50,
    ),
  ],
);
