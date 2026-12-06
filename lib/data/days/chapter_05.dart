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
        'Iteration bedeutet: Ein Codeblock wird so lange wiederholt, wie eine Laufbedingung erfüllt ist. Statt 100-mal printf untereinander zu kopieren, erledigt eine Schleife das sauber in wenigen Zeilen!',
        'Je nach Einsatzgebiet wählst du den passenden Schleifentyp:',
      ],
      bulletPoints: [
        'for-Schleife: Du kennst die Rundenzahl vorab (z. B. Host 1 bis 10). Startwert, Bedingung und Schrittweite (runde++) stehen kompakt in einer Zeile!',
        'while-Schleife (kopfgesteuert): Prüft ZUERST die Bedingung. Ist sie schon beim Start falsch, läuft der Rumpf 0-mal!',
        'do-while-Schleife (fußgesteuert): Führt den Rumpf ERST einmal aus und prüft DANN unten bei while(...);. Ideal für Benutzermenüs und PIN-Abfragen!',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    // 1. Klassische for-Zaehlschleife: Start bei 1, laeuft solange <= 4, erhoeht jeweils um +1
    for (int runde = 1; runde <= 4; runde++) {
        printf("Check #%d abgeschlossen.\\n", runde);
    }

    // 2. do-while-Schleife: Laeuft garantiert MINDESTENS einmal durch!
    int pin_eingabe = 0;
    do {
        printf("PIN eingeben (1234 zum Entsperren): ");
        scanf("%i", &pin_eingabe); // Adresse &pin_eingabe nicht vergessen!
    } while (pin_eingabe != 1234); // WICHTIG: Bei do-while steht hier ein Semikolon!

    printf("Tresor offen!\\n");
    return 0;
}''',
      codeCaption: 'for-Schleife vs. do-while-Schleife mit ausführlichen Inline-Kommentaren',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Endlosschleife & das verflixte Semikolon!',
      calloutText:
          '1. Vergisst du in einer while-Schleife das Hochzählen (zaehler++), läuft dein Programm endlos bei 100 % CPU-Last!\n2. Nach for (...) darf KEIN Semikolon stehen – nach do { ... } while (...); MUSS dagegen ein Semikolon stehen!',
    ),
    TheorySection(
      title: '5.2 Turbo-Steuerung mit break, continue & Modulo (%)',
      paragraphs: [
        'Innerhalb jeder Schleife hast du zwei Steuerbefehle: break beendet die komplette Schleife auf der Stelle (Notausgang), während continue nur den Rest der aktuellen Runde überspringt und direkt zur nächsten Zahl springt.',
        'Zusammen mit dem Modulo-Operator % (Rest beim ganzzahligen Teilen: 10 % 3 == 1; gerade Zahlen haben x % 2 == 0) baust du blitzschnell clevere Filter!',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    // Durchlaeuft die Host-Nummern 1 bis einschliesslich 6:
    for (int host_id = 1; host_id <= 6; host_id++) {
        // Modulo-Check: Falls Rest bei Division durch 2 ungleich 0 -> ungerade Zahl!
        if (host_id % 2 != 0) {
            continue; // Aktuellen Durchlauf abbrechen -> direkt weiter zu host_id++!
        }

        // Diese Zeile erreichen nur gerade Nummern (2, 4, 6):
        printf("Gerader Server .%d geprueft!\\n", host_id);
    }

    return 0;
}''',
      codeCaption: 'Filterung gerader Nummern mit Modulo (%) und continue',
      calloutType: CalloutType.funFact,
      calloutTitle: 'Schon gewusst? Woher kommt der Name „C++“?',
      calloutText:
          'Der Inkrement-Operator ++ (erhöhe um 1) aus unseren Schleifen stand Pate für den Namen des C-Nachfolgers „C++“ – wortwörtlich „C, um eins weitergezählt“!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'c5_mc1',
      dayNumber: 5,
      title: 'Kopfgesteuert vs. fußgesteuert',
      question:
          'Wie oft wird printf("Hallo"); im folgenden Code ausgeführt, wenn int start_wert = 10; ist?',
      codeSnippet: '''int start_wert = 10; // Startwert ist bereits groesser als 5!
do {
    printf("Hallo"); // Wird VOR der Bedingungspruefung ausgefuehrt
    start_wert++;    // Erhoeht von 10 auf 11
} while (start_wert < 5); // Pruefung erst am Fuss: 11 < 5 ist falsch!''',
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
              'Falsch: Bereits nach dem ersten Durchlauf ist start_wert == 11, damit endet die Schleife.',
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
    if (nr == 2) continue; // Runde 2 ueberspringen
    if (nr == 5) break;    // Bei 5 komplette Schleife abbrechen
    printf("%d ", nr);     // Aktuelle Nummer ausgeben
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
    int summe = 0; // Startet sauber initialisiert bei 0
    for (int z = 1; z <= 4; z++) { // Laeuft fuer z = 1, 2, 3 und 4
        summe = summe + z;         // Aktuelles z auf summe draufaddieren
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
          'Dieser Countdown stürzt beim Kompilieren ab, weil ein falsches Zeichen direkt hinter dem for-Kopf klebt! Klicke auf die fehlerhafte Zeile und entferne den Störenfried.',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    for (int sek = 3; sek >= 1; sek--); { // Von 3 bis 1 herunterzaehlen',
        '        printf("T minus %d...\\n", sek);',
        '    }',
        '    printf("Lift-off!\\n");',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 4,
      acceptedFixedLines: [
        'for (int sek = 3; sek >= 1; sek--) {',
        'for (int sek = 3; sek >= 1; sek--) { // Von 3 bis 1 herunterzaehlen',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    // Richtig: Kein Semikolon zwischen ) und { beim for-Kopf!
    for (int sek = 3; sek >= 1; sek--) {
        printf("T minus %d...\\n", sek);
    }
    printf("Lift-off!\\n");
    return 0;
}''',
      hints: [
        'Tipp 1: Schau in Zeile 4 genau zwischen ) und {!',
        'Tipp 2: Das Semikolon hinter for (...); schließt die Schleife sofort leer ab! Schreibe: for (int sek = 3; sek >= 1; sek--) {',
      ],
      explanation:
          'Ein Semikolon direkt nach for (...) beendet die Schleife als leere Anweisung. Dadurch gehört der Block { ... } nicht mehr zur Schleife und sek existiert darin nicht mehr!',
      xp: 35,
    ),
    CodeLabExercise(
      id: 'c5_lab1',
      dayNumber: 5,
      title: 'Code-Labor: Das klassische PING-PONG-Schleifenspiel (FizzBuzz)',
      scenario:
          'Programmiere den Bewerbungs-Klassiker direkt im Editor: Durchlaufe die Paketnummern 1 bis 15 in einer for-Schleife und prüfe per Modulo (%) auf Teilbarkeit durch 3 und 5!',
      checkRules: [
        CodeCheckRule(
          requirementLabel: 'for-Schleife von 1 bis einschließlich 15 formulieren.',
          regExpPattern: r'for\s*\(\s*int\s+[a-z_][a-z0-9_]*\s*=\s*1\s*;[^;]*15[^;]*;[^)]*\+\+',
          hintIfMissing: 'Starte z. B. mit: for (int nr = 1; nr <= 15; nr++) {',
        ),
        CodeCheckRule(
          requirementLabel: 'Modulo-Prüfung auf Teilbarkeit durch 3 (% 3 == 0) UND durch 5 (% 5 == 0) einbauen.',
          regExpPattern: r'%\s*3\s*==\s*0\s*&&[\s\S]*%\s*5\s*==\s*0',
          hintIfMissing: 'Prüfe zuerst: if (nr % 3 == 0 && nr % 5 == 0)',
        ),
        CodeCheckRule(
          requirementLabel: 'Ausgabe mit printf(...) innerhalb der Schleife erzeugen.',
          regExpPattern: r'printf\s*\(',
          hintIfMissing: 'Gib in jedem Zweig mit printf(...) das passende Wort bzw. die Zahl aus.',
        ),
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    // TODO 1: Starte eine for-Schleife fuer int nr = 1 bis nr <= 15:

        // TODO 2: Pruefe ZUERST mit &&, ob nr durch 3 UND durch 5 teilbar ist -> "PING-PONG"
        //         Sonst falls nr % 3 == 0 -> "PING"
        //         Sonst falls nr % 5 == 0 -> "PONG"
        //         Sonst -> normale Zahl ausgeben!


    return 0;
}''',
      simulatedTerminalOutput: ''' 1: normal
 2: normal
 3: PING
 4: normal
 5: PONG
 ...
15: PING-PONG!

[Prozess beendet mit Exit-Code 0]''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    // Zaehlschleife von Paket 1 bis einschliesslich Paket 15
    for (int nr = 1; nr <= 15; nr++) {
        // WICHTIG: Den Spezialfall (teilbar durch 3 UND 5, also 15) zuerst pruefen!
        if (nr % 3 == 0 && nr % 5 == 0) {
            printf("%2d: PING-PONG!\\n", nr);
        } else if (nr % 3 == 0) { // Nur durch 3 teilbar (3, 6, 9, 12)
            printf("%2d: PING\\n", nr);
        } else if (nr % 5 == 0) { // Nur durch 5 teilbar (5, 10)
            printf("%2d: PONG\\n", nr);
        } else {                  // Alle uebrigen Paketnummern
            printf("%2d: normal\\n", nr);
        }
    }

    return 0;
}''',
      solutionExplanation:
          'Die Reihenfolge im if/else-if ist entscheidend: Erst der Kombi-Check mit && fängt die 15 zuverlässig ab, bevor die Einzelchecks für 3 und 5 greifen!',
      xp: 50,
    ),
  ],
);
