import '../../models/course_models.dart';

final CourseDay chapter04 = CourseDay(
  dayNumber: 4,
  emoji: '🔀',
  title: '4. Kontrollstrukturen I: Verzweigungen',
  subtitle: 'Programme treffen eigene Entscheidungen: if, else if, else & switch / case',
  fisiFocus: 'Grenzwerte prüfen, logische Bedingungen (&&, ||, !) kombinieren & Menü-/Statuscodes schalten',
  estimatedMinutes: 35,
  learningGoals: [
    'Vergleichsoperatoren (==, !=, <, >, <=, >=) und Logik-Operatoren (&&, ||, !) fehlerfrei formulieren.',
    'Ein- und mehrstufige Verzweigungen mit if, else if und else aufbauen.',
    'Den Klassiker-Bug if (x = 5) (Zuweisung) vs. if (x == 5) (Vergleich) im Schlaf erkennen.',
    'Mehrfachverzweigungen mit switch, case, break und default übersichtlich strukturieren.',
  ],
  theorySections: [
    TheorySection(
      title: '4.1 Wenn-Dann-Logik mit if, else if & Logik-Operatoren',
      paragraphs: [
        'Bisher liefen unsere Programme stur von Zeile 1 bis zum Ende durch. Mit Kontrollstrukturen für Verzweigungen reagiert dein Code endlich intelligent auf Eingaben und Messwerte!',
        'In C gilt: Das Ergebnis eines Vergleichs ist 1 (wahr) oder 0 (falsch). Mehrere Bedingungen verknüpfst du mit && (UND – beide müssen stimmen), || (ODER – mindestens eine stimmt) und ! (NICHT – kehrt um).',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int cpu_temp = 78;

    if (cpu_temp >= 85) {
        printf("[ALARM] Server sofort kuehlen!\\n");
    } else if (cpu_temp >= 70 && cpu_temp < 85) {
        printf("[WARNUNG] Luefter hochdrehen (%d Grad).\\n", cpu_temp);
    } else {
        printf("[OK] Alles im gruenen Bereich.\\n");
    }
    return 0;
}''',
      codeCaption: 'Saubere dreistufige Verzweigung mit kombiniertem Bereichs-Check (&&)',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle Nr. 1 in C: = ist KEIN Vergleich!',
      calloutText:
          'Schreibst du if (cpu_temp = 100), überschreibst du cpu_temp mit 100! Und weil 100 ungleich 0 ist, hält C die Bedingung auch noch IMMER für wahr! Zum Glück warnt dich gcc -Wall davor. Für Vergleiche gilt immer: doppeltes Gleichheitszeichen ==!',
    ),
    TheorySection(
      title: '4.2 Der elegante Schalter für feste Ganzzahlen: switch / case',
      paragraphs: [
        'Prüfst du eine einzelne Ganzzahl- oder char-Variable auf viele konkrete Einzelwerte (z. B. Menüpunkt 1, 2, 3 oder HTTP-Code 200, 404, 500), sparst du dir mit switch endlose else-if-Treppen.',
        'Vergiss am Ende jedes case-Blocks niemals das break; – sonst rutscht dein Programm einfach in den nächsten case darunter weiter („Fall-Through“)!',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int menue_wahl = 2;

    switch (menue_wahl) {
        case 1:
            printf("Starte Backup...\\n");
            break;
        case 2:
            printf("Pruefe Netzwerk-Status...\\n");
            break;
        default:
            printf("Unbekannte Auswahl: %d\\n", menue_wahl);
            break;
    }
    return 0;
}''',
      codeCaption: 'Übersichtliches Auswahlmenü mit switch, case, break und Auffangnetz default',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: Keine Bereichsketten wie 10 < x < 20 schreiben!',
      calloutText:
          'In der Mathematik schreibt man 10 < x < 20 – in C funktioniert das NICHT wie erwartet! Schreibe in C immer zwei getrennte Vergleiche mit UND: x > 10 && x < 20.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'c4_mc1',
      dayNumber: 4,
      title: 'Bereichsprüfung in C richtig formulieren',
      question:
          'Du möchtest prüfen, ob int port_nr im gültigen Bereich von einschließlich 1 bis einschließlich 65535 liegt. Welche Bedingung ist in C korrekt?',
      options: [
        McOption(
          text: 'if (1 <= port_nr <= 65535)',
          explanation:
              'Böse C-Falle! 1 <= port_nr ergibt 0 oder 1, und 0 bzw. 1 ist IMMER <= 65535 – selbst für port_nr = -999 oder 999999 wäre das wahr!',
        ),
        McOption(
          text: 'if (port_nr >= 1 && port_nr <= 65535)',
          explanation:
              'Genau richtig! Beide Teilbedingungen müssen gleichzeitig gelten und werden deshalb mit dem logischen UND (&&) verbunden.',
        ),
        McOption(
          text: 'if (port_nr >= 1 || port_nr <= 65535)',
          explanation:
              'Falsch: Mit ODER (||) wäre jede Zahl auf der Welt wahr, denn jede Zahl ist entweder >= 1 oder <= 65535!',
        ),
        McOption(
          text: 'if (port_nr = 1 && port_nr = 65535)',
          explanation:
              'Falsch: Einzelnes = ist eine Zuweisung und kein Vergleich.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'c4_mc2',
      dayNumber: 4,
      title: 'Fall-Through im switch-Block durchschauen',
      question:
          'Was gibt dieser switch-Ausschnitt für int code = 1; auf der Konsole aus?',
      codeSnippet: '''int code = 1;
switch (code) {
    case 1:
        printf("A");
    case 2:
        printf("B");
        break;
    default:
        printf("C");
}''',
      options: [
        McOption(
          text: 'A',
          explanation:
              'Schau genau hin: Hinter printf("A"); fehlt das break;!',
        ),
        McOption(
          text: 'AB',
          explanation:
              'Richtig! Ohne break in case 1 rutscht die Ausführung direkt in case 2 („Fall-Through“), gibt auch noch B aus und stoppt erst beim break; von case 2.',
        ),
        McOption(
          text: 'ABC',
          explanation:
              'Falsch: Am Ende von case 2 steht ein break;, daher wird default nicht mehr betreten.',
        ),
        McOption(
          text: 'C',
          explanation:
              'Falsch: Da code == 1 auf case 1 passt, springt switch nicht zu default.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'c4_input1',
      dayNumber: 4,
      title: 'Logik-Rätsel: UND, ODER & NICHT',
      prompt:
          'Was gibt das folgende Programm exakt auf der Konsole aus?',
      codeSnippet: '''#include <stdio.h>

int main(void) {
    int fehler_code = 0;
    int wartung_aktiv = 1;

    if (fehler_code == 0 && !wartung_aktiv) {
        printf("ONLINE");
    } else if (fehler_code == 0 && wartung_aktiv) {
        printf("WARTUNG");
    } else {
        printf("STOERUNG");
    }
    return 0;
}''',
      placeholder: 'Exakte Ausgabe eingeben...',
      acceptedAnswers: [
        'WARTUNG',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: wartung_aktiv ist 1 (wahr). Damit ist !wartung_aktiv (NICHT wahr) gleich 0 (falsch) -> das erste if scheitert!',
        'Tipp 2: Im else if sind sowohl fehler_code == 0 als auch wartung_aktiv wahr.',
      ],
      sampleSolution: 'WARTUNG',
      explanation:
          'Da wartung_aktiv gleich 1 ist, ergibt !wartung_aktiv falsch. Im zweiten Zweig (else if) sind beide Seiten von && wahr, daher wird exakt WARTUNG ausgegeben.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'c4_bug1',
      dayNumber: 4,
      title: 'Finde den Bug: Alarm schlägt trotz 0 Fehlern immer an!',
      instructions:
          'Obwohl anzahl_fehler sauber auf 0 steht, ruft dieses Programm jedes Mal „ALARM: 1 Fehler entdeckt!“ aus! Klicke auf die schuldige Zeile und repariere sie.',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    int anzahl_fehler = 0;',
        '    if (anzahl_fehler = 1) {',
        '        printf("ALARM: %d Fehler entdeckt!\\n", anzahl_fehler);',
        '    } else {',
        '        printf("System fehlerfrei.\\n");',
        '    }',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 5,
      acceptedFixedLines: [
        'if (anzahl_fehler == 1) {',
        'if (1 == anzahl_fehler) {',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    int anzahl_fehler = 0;
    if (anzahl_fehler == 1) {
        printf("ALARM: %d Fehler entdeckt!\\n", anzahl_fehler);
    } else {
        printf("System fehlerfrei.\\n");
    }
    return 0;
}''',
      hints: [
        'Tipp 1: Schau in die Bedingung in Zeile 5 – warum hat sich anzahl_fehler plötzlich von 0 auf 1 verändert?',
        'Tipp 2: Statt = (Zuweisung) brauchst du == für den Vergleich!',
      ],
      explanation:
          'In Zeile 5 überschrieb anzahl_fehler = 1 die Variable mit 1 und wertete den Ausdruck zu 1 (wahr) aus. Mit == bleibt anzahl_fehler unangetastet auf 0!',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'c4_ide1',
      dayNumber: 4,
      title: 'Online-IDE Challenge: HTTP-Status & Port-Wächter',
      scenario:
          'Schreibe ein Diagnose-Tool für Web-Admins: Der Benutzer gibt einen HTTP-Statuscode (z. B. 200, 301, 403, 404, 500) ein und erhält sofort eine präzise Klartext-Diagnose!',
      requirements: [
        'Lies int status_code per scanf("%i", &status_code); ein.',
        'Prüfe zuerst mit if (status_code < 100 || status_code > 599), ob die Zahl überhaupt ein gültiger HTTP-Code sein kann.',
        'Werte die bekanntesten Codes (200, 301, 403, 404, 500) in einem switch(status_code)-Block mit break und default aus.',
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    int status_code = 0;
    printf("HTTP-Statuscode eingeben (z.B. 200, 404, 500): ");
    scanf("%i", &status_code);

    // TODO 1: Ungueltige Zahlen (< 100 oder > 599) mit if abfangen

    // TODO 2: switch (status_code) fuer 200, 301, 403, 404, 500 + default

    return 0;
}''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    int status_code = 0;
    printf("HTTP-Statuscode eingeben (z.B. 200, 404, 500): ");
    scanf("%i", &status_code);

    if (status_code < 100 || status_code > 599) {
        printf("Ungueltiger Code %d! HTTP-Codes liegen zwischen 100 und 599.\\n", status_code);
        return 1;
    }

    switch (status_code) {
        case 200:
            printf("200 OK -> Anfrage erfolgreich!\\n");
            break;
        case 301:
            printf("301 Moved Permanently -> Weiterleitung pruefen.\\n");
            break;
        case 403:
            printf("403 Forbidden -> Zugriffsrechte fehlen!\\n");
            break;
        case 404:
            printf("404 Not Found -> Pfad oder Datei existiert nicht.\\n");
            break;
        case 500:
            printf("500 Internal Server Error -> Server-Logbuch pruefen!\\n");
            break;
        default:
            printf("Statuscode %d ist gueltig, aber kein hinterlegter Standardfall.\\n", status_code);
            break;
    }
    return 0;
}''',
      solutionExplanation:
          'if mit || fängt unmögliche Zahlenbereiche sauber ab, während switch/case die konkreten Statusnummern übersichtlich und schnell zuordnet.',
      xp: 50,
    ),
  ],
);
