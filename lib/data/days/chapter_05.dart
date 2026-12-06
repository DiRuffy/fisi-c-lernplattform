import '../../models/course_models.dart';

final CourseDay chapter05 = CourseDay(
  dayNumber: 5,
  emoji: '🔁',
  title: '5. Kontrollstrukturen II: Iteration',
  subtitle: 'Schleifen-Power mit for, while & do-while – plus Modulo, break & continue',
  fisiFocus: 'Serien-Checks automatisieren, Eingaben wiederholt abfragen & Endlosschleifen zähmen',
  estimatedMinutes: 35,
  learningGoals: [
    'Zählschleifen mit for(Start; Bedingung; Schritt) sicher für feste Durchlaufzahlen einsetzen.',
    'Zwischen kopfgesteuerten (while) und fußgesteuerten Schleifen (do-while) wählen.',
    'Schleifen mit break (Sofort-Ausstieg) und continue (Runde überspringen) präzise steuern.',
    'Den Modulo-Operator (%) für Restwertberechnungen (gerade/ungerade, Vielfache) in Schleifen nutzen.',
  ],
  theorySections: [
    TheorySection(
      title: '5.1 Die drei Schleifen-Geschwister: for, while & do-while',
      paragraphs: [
        'Iteration bedeutet: Ein Codeblock wird so lange wiederholt, wie eine Laufbedingung erfüllt ist. Statt 100-mal printf per Copy-Paste untereinander zu schreiben, erledigt eine Schleife das in 3 Zeilen!',
        'Je nach Aufgabe wählst du das passende Werkzeug:',
      ],
      bulletPoints: [
        'for-Schleife: Du kennst die Anzahl der Runden vorher (z. B. pinge Host 1 bis 10). Kompakt: Startwert, Bedingung und Schrittweite (i++) stehen direkt in einer Zeile!',
        'while-Schleife (kopfgesteuert): Prüft ZUERST die Bedingung. Ist sie schon am Anfang falsch, läuft der Rumpf 0-mal!',
        'do-while-Schleife (fußgesteuert): Führt den Rumpf ERST einmal aus und prüft DANN unten bei while(...);. Perfekt für Benutzermenüs und Eingabe-Wiederholungen!',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    // 1. Klassische for-Zaehlschleife
    for (int runde = 1; runde <= 4; runde++) {
        printf("Check #%d abgeschlossen.\\n", runde);
    }

    // 2. do-while fuer garantierte Mindesteingabe (achte auf das ; am Ende!)
    int pin_eingabe = 0;
    do {
        printf("PIN eingeben (1234 zum Entsperren): ");
        scanf("%i", &pin_eingabe);
    } while (pin_eingabe != 1234);

    printf("Tresor offen!\\n");
    return 0;
}''',
      codeCaption: 'for für bekannte Rundenzahlen vs. do-while für interaktive Abfragen',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Endlosschleife & das verflixte Semikolon!',
      calloutText:
          '1. Vergisst du in einer while-Schleife das Hochzählen (zaehler++), läuft dein Programm bis in alle Ewigkeit bei 100 % CPU-Last (Abbruch im Terminal mit Strg + C)!\n2. Nach for (...) darf KEIN Semikolon stehen – nach do { ... } while (...); MUSS dagegen ein Semikolon stehen!',
    ),
    TheorySection(
      title: '5.2 Turbo-Steuerung mit break, continue & Modulo (%)',
      paragraphs: [
        'Innerhalb jeder Schleife hast du zwei Joker-Befehle: break sprengt die komplette Schleife sofort (Notausgang), während continue nur den Rest der aktuellen Runde überspringt und direkt zur nächsten Zahl hüpft.',
        'Zusammen mit dem Modulo-Operator % (Rest beim Teilen: 10 % 3 == 1, gerade Zahlen haben x % 2 == 0) baust du im Handumdrehen clevere Filter!',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    for (int host_id = 1; host_id <= 6; host_id++) {
        if (host_id % 2 != 0) {
            continue; // Ungerade Hosts ueberspringen!
        }
        printf("Gerader Server .%d geprueft!\\n", host_id);
    }
    return 0;
}''',
      codeCaption: 'Nur gerade Nummern verarbeiten mit Modulo (%) und continue',
      calloutType: CalloutType.funFact,
      calloutTitle: 'Schon gewusst? Woher kommt der Name „C++“?',
      calloutText:
          'Der Inkrement-Operator ++ (erhöhe um 1) aus unseren Schleifen stand Pate für den Namen des C-Nachfolgers „C++“ – also wortwörtlich „C, um eins hochgezählt“!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'c5_mc1',
      dayNumber: 5,
      title: 'Kopfgesteuert vs. fußgesteuert',
      question:
          'Wie oft wird printf("Hallo"); im folgenden Code ausgeführt, wenn int start_wert = 10; ist?',
      codeSnippet: '''int start_wert = 10;
do {
    printf("Hallo");
    start_wert++;
} while (start_wert < 5);''',
      options: [
        McOption(
          text: '0-mal, weil 10 nicht kleiner als 5 ist.',
          explanation:
              'Das würde für eine normale while-Schleife gelten! Hier steht aber do { ... } while (...);!',
        ),
        McOption(
          text: 'Genau 1-mal, weil do-while den Rumpf erst ausführt und die Bedingung erst am Fuß prüft.',
          explanation:
              'Volltreffer! do-while läuft immer mindestens einmal durch. Erst unten merkt while (11 < 5), dass Schluss ist.',
        ),
        McOption(
          text: '5-mal.',
          explanation:
              'Falsch: Bereits nach dem ersten Durchlauf ist start_wert == 11, damit ist start_wert < 5 sofort falsch.',
        ),
        McOption(
          text: 'Unendlich oft (Endlosschleife).',
          explanation:
              'Falsch: Da 11 < 5 falsch (0) ergibt, endet die Schleife direkt nach Runde 1.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'c5_mc2',
      dayNumber: 5,
      title: 'break vs. continue im Einsatz',
      question:
          'Welche Zahlenreihe gibt diese for-Schleife auf dem Bildschirm aus?',
      codeSnippet: '''for (int nr = 1; nr <= 5; nr++) {
    if (nr == 2) continue;
    if (nr == 5) break;
    printf("%d ", nr);
}''',
      options: [
        McOption(
          text: '1 3 4 ',
          explanation:
              'Stark kombiniert! nr == 1 wird gedruckt, nr == 2 per continue übersprungen, 3 und 4 werden gedruckt, und bei nr == 5 beendet break sofort die ganze Schleife!',
        ),
        McOption(
          text: '1 ',
          explanation:
              'Verwechselt: Bei nr == 2 steht continue (überspringen), nicht break!',
        ),
        McOption(
          text: '1 2 3 4 5 ',
          explanation:
              'Falsch: Sowohl continue als auch break verändern den Ablauf deutlich.',
        ),
        McOption(
          text: '1 3 4 5 ',
          explanation:
              'Fast, aber bei nr == 5 steht break VOR dem printf – die 5 schafft es also nicht mehr auf die Konsole!',
        ),
      ],
      correctIndex: 0,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'c5_input1',
      dayNumber: 5,
      title: 'Output-Rätsel: Aufsummieren in der Iteration',
      prompt:
          'Welchen Text gibt dieses Programm am Ende exakt aus?',
      codeSnippet: '''#include <stdio.h>

int main(void) {
    int summe = 0;
    for (int z = 1; z <= 4; z++) {
        summe = summe + z;
    }
    printf("Ergebnis: %d", summe);
    return 0;
}''',
      placeholder: 'Ergebnis: ...',
      acceptedAnswers: [
        'Ergebnis: 10',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: Die Schleife läuft für z = 1, 2, 3 und 4.',
        'Tipp 2: Rechne 1 + 2 + 3 + 4 zusammen und achte auf das Präfix "Ergebnis: "!',
      ],
      sampleSolution: 'Ergebnis: 10',
      explanation:
          'In den vier Iterationen wächst summe schrittweise: 0 + 1 = 1 -> + 2 = 3 -> + 3 = 6 -> + 4 = 10.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'c5_bug1',
      dayNumber: 5,
      title: 'Finde den Bug: Das Geister-Semikolon bremst die Schleife aus!',
      instructions:
          'Dieser Raketen-Countdown soll von 3 bis 1 herunterzählen, stürzt aber beim Kompilieren ab, weil ein einziges falsches Zeichen hinter dem for-Kopf klebt! Klicke auf die fehlerhafte Zeile und entferne den Störenfried.',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    for (int sek = 3; sek >= 1; sek--); {',
        '        printf("T minus %d...\\n", sek);',
        '    }',
        '    printf("Lift-off!\\n");',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 4,
      acceptedFixedLines: [
        'for (int sek = 3; sek >= 1; sek--) {',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    for (int sek = 3; sek >= 1; sek--) {
        printf("T minus %d...\\n", sek);
    }
    printf("Lift-off!\\n");
    return 0;
}''',
      hints: [
        'Tipp 1: Schau in Zeile 4 genau zwischen ) und {!',
        'Tipp 2: Das Semikolon hinter for (...); schließt die Schleife sofort leer ab! Entferne das ; vor der geschweiften Klammer.',
      ],
      explanation:
          'Ein Semikolon direkt nach for (...) beendet die Schleife als leere Anweisung. Dadurch gehört der Block { ... } nicht mehr zur Schleife und sek ist darin nicht einmal mehr bekannt!',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'c5_ide1',
      dayNumber: 5,
      title: 'Online-IDE Challenge: Das klassische FizzBuzz-Netzwerk-Spiel',
      scenario:
          'Der berühmteste Programmier-Klassiker in Bewerbungsgesprächen – im Systemintegrator-Gewand! Durchlaufe die Paket-Nummern 1 bis 20: Bei Vielfachen von 3 gib „PING“ aus, bei Vielfachen von 5 „PONG“, bei Vielfachen von BEIDEN (z. B. 15) „PING-PONG“, sonst die Zahl selbst!',
      requirements: [
        'Nutze eine for-Schleife von int paket_nr = 1 bis einschließlich 20.',
        'Prüfe ZUERST mit Modulo, ob paket_nr sowohl durch 3 als auch durch 5 teilbar ist (paket_nr % 3 == 0 && paket_nr % 5 == 0).',
        'Prüfe danach per else if auf % 3 == 0 („PING“) und % 5 == 0 („PONG“), sonst gib die Zahl mit %d aus.',
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    // TODO: for-Schleife von paket_nr = 1 bis 20
    // Tipp: Zuerst auf Teilbarkeit durch 3 UND 5 pruefen!

    return 0;
}''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    for (int paket_nr = 1; paket_nr <= 20; paket_nr++) {
        if (paket_nr % 3 == 0 && paket_nr % 5 == 0) {
            printf("%2d: PING-PONG!\\n", paket_nr);
        } else if (paket_nr % 3 == 0) {
            printf("%2d: PING\\n", paket_nr);
        } else if (paket_nr % 5 == 0) {
            printf("%2d: PONG\\n", paket_nr);
        } else {
            printf("%2d: Paket normal\\n", paket_nr);
        }
    }
    return 0;
}''',
      solutionExplanation:
          'Die Reihenfolge im if/else-if ist der Clou: Würde man zuerst auf % 3 == 0 prüfen, würde die 15 schon dort als normales PING abgefangen werden und nie zu PING-PONG gelangen!',
      xp: 50,
    ),
  ],
);
