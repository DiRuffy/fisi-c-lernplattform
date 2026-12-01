import '../../models/course_models.dart';

final CourseDay day05 = CourseDay(
  dayNumber: 5,
  title: 'Schleifen (for, while, do-while)',
  subtitle: 'Wiederholungen automatisieren, IP-Bereiche scannen und Endlosschleifen verhindern',
  fisiFocus: 'Subnetz-Host-Scans (.1 bis .254), Retry-Mechanismen bei Verbindungsabbrüchen & CLI-Menüs',
  estimatedMinutes: 45,
  learningGoals: [
    'Zählschleifen mit for(Initialisierung; Bedingung; Schritt) sicher für feste Durchlaufzahlen formulieren.',
    'Kopfgesteuerte (while) und fußgesteuerte Schleifen (do-while) situationsgerecht auswählen.',
    'Schleifendurchläufe gezielt mit break (Sofortabbruch) und continue (aktuellen Durchlauf überspringen) steuern.',
    'Endlosschleifen und Off-by-One-Fehler (< vs. <=) frühzeitig erkennen und verhindern.',
  ],
  theorySections: [
    TheorySection(
      title: '1. Die for-Schleife: Ideal für bekannte Anzahl an Durchläufen',
      paragraphs: [
        'Wenn du vorher weißt, wie oft ein Block wiederholt werden soll – z. B. alle nutzbaren Host-Adressen von .1 bis .254 in einem /24-Subnetz oder 5 Ping-Versuche –, ist die for-Schleife das Werkzeug der Wahl.',
        'Im Schleifenkopf stehen durch Semikolons getrennt drei Teile: 1. Startwert (int i = 1), 2. Laufbedingung (i <= 5) und 3. Änderung nach jedem Durchlauf (i++).',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    for (int host = 1; host <= 5; host++) {
        printf("Pinge 192.168.10.%d ... OK\\n", host);
    }
    return 0;
}''',
      codeCaption: 'Kompakte Zählschleife zum Durchlaufen aufeinanderfolgender IP-Endungen',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: Kurzschreibweise i++ und i--',
      calloutText:
          'i++ erhöht die Variable i um exakt 1 (entspricht i = i + 1 oder i += 1). Umgekehrt verringert i-- den Wert um 1 (z. B. für einen Countdown).',
    ),
    TheorySection(
      title: '2. while vs. do-while: Wann welche Schleife?',
      paragraphs: [
        'Die while-Schleife prüft die Bedingung VOR dem ersten Durchlauf (kopfgesteuert). Ist die Bedingung schon zu Beginn falsch, wird der Rumpf 0-mal ausgeführt.',
        'Die do-while-Schleife prüft die Bedingung erst NACH dem Rumpf (fußgesteuert) und läuft daher garantiert mindestens 1-mal durch – ideal für interaktive Konsolenmenüs oder Passwortabfragen! Achte auf das Pflicht-Semikolon hinter while(...);.',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int versuch = 1;
    int maxVersuche = 3;

    while (versuch <= maxVersuche) {
        printf("SSH-Reconnect Versuch %d/%d...\\n", versuch, maxVersuche);
        versuch++; // Ohne diese Zeile entsteht eine 100%-CPU-Endlosschleife!
    }

    int auswahl = 0;
    do {
        printf("Menue: [1] Status  [0] Beenden -> ");
        scanf("%d", &auswahl);
    } while (auswahl != 0);

    return 0;
}''',
      codeCaption: 'while für Verbindungs-Retries vs. do-while für Benutzermenüs',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Endlosschleifen fressen 100 % CPU-Kern!',
      calloutText:
          'Vergisst du in einer while-Schleife die Veränderung der Laufvariable (z. B. versuch++), bleibt die Bedingung ewig wahr: Ein Server-Daemon blockiert dann einen kompletten CPU-Kern bei 100 % Last! Im Terminal brichst du ein hängendes Programm mit Strg + C (SIGINT) ab.',
    ),
    TheorySection(
      title: '3. Steuerung mit break und continue',
      paragraphs: [
        'Manchmal möchtest du innerhalb einer Schleife auf Sonderfälle reagieren:',
      ],
      bulletPoints: [
        'break; beendet die gesamte Schleife sofort (z. B. sobald der gesuchte offene Port gefunden wurde).',
        'continue; überspringt nur den Rest des aktuellen Durchlaufs und springt direkt zur nächsten Runde (z. B. Gateway-IP .1 beim Client-Scan auslassen).',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    for (int ip = 1; ip <= 6; ip++) {
        if (ip == 1) {
            continue; // Gateway .1 ueberspringen
        }
        if (ip == 5) {
            printf("Ziel-Server auf .%d gefunden -> Scan stoppen!\\n", ip);
            break;    // Schleife komplett verlassen
        }
        printf("Scanne Client .%d\\n", ip);
    }
    return 0;
}''',
      codeCaption: 'Gezieltes Überspringen mit continue und vorzeitiger Abbruch mit break',
      calloutType: CalloutType.fisiPraxis,
      calloutTitle: 'FiSi-Praxisbezug: Off-by-One-Fehler bei Netzwerkbereichen',
      calloutText:
          'Ein /24-Netz hat die Adressen .0 (Netz-ID), .1 bis .254 (Hosts) und .255 (Broadcast). Prüfe bei Schleifengrenzen immer genau, ob du < 255 (stoppt bei 254) oder <= 255 (inklusive Broadcast!) meinst.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'd5_mc1',
      dayNumber: 5,
      title: 'Unterschied zwischen while und do-while',
      question:
          'Worin besteht der entscheidende Unterschied zwischen einer while-Schleife und einer do-while-Schleife in C?',
      options: [
        McOption(
          text: 'do-while kann nur rückwärts zählen, während while nur vorwärts zählt.',
          explanation:
              'Falsch: Beide Schleifentypen können beliebige Bedingungen und Zählrichtungen verwenden.',
        ),
        McOption(
          text: 'Der Rumpf einer do-while-Schleife wird garantiert mindestens einmal ausgeführt, da die Bedingung erst am Ende geprüft wird.',
          explanation:
              'Richtig! Da do-while fußgesteuert ist, läuft der Codeblock zuerst einmal durch und prüft erst danach die Bedingung hinter while(...);.',
        ),
        McOption(
          text: 'while-Schleifen sind in C doppelt so schnell wie for-Schleifen.',
          explanation:
              'Falsch: Der C-Compiler übersetzt for- und while-Schleifen in nahezu identischen, hochoptimierten Maschinencode.',
        ),
        McOption(
          text: 'In einer do-while-Schleife darf kein if-Block vorkommen.',
          explanation:
              'Falsch: Schleifen und Verzweigungen lassen sich beliebig ineinander verschachteln.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'd5_mc2',
      dayNumber: 5,
      title: 'Wirkung von continue in einer Zählschleife',
      question:
          'Wie viele Zahlen gibt die folgende Schleife insgesamt auf der Konsole aus?',
      codeSnippet: '''for (int i = 1; i <= 5; i++) {
    if (i == 3) {
        continue;
    }
    printf("%d ", i);
}''',
      options: [
        McOption(
          text: '2 Zahlen (1 2), weil die Schleife bei i == 3 komplett abbricht.',
          explanation:
              'Verwechslungsgefahr: Einen kompletten Abbruch würde break; bewirken! continue; überspringt nur den aktuellen Durchlauf.',
        ),
        McOption(
          text: '4 Zahlen (1 2 4 5), weil nur der Durchlauf für i == 3 übersprungen wird.',
          explanation:
              'Exakt! Bei i == 3 springt continue direkt zum Inkrement i++ (auf 4), sodass 1, 2, 4 und 5 ausgegeben werden.',
        ),
        McOption(
          text: '5 Zahlen (1 2 3 4 5), da continue keine Wirkung in for-Schleifen hat.',
          explanation:
              'Falsch: continue überspringt das nachfolgende printf() für den Wert 3.',
        ),
        McOption(
          text: 'Unendlich viele Zahlen (Endlosschleife), weil i++ übersprungen wird.',
          explanation:
              'Guter Gedanke, aber in einer for-Schleife springt continue immer direkt zum Inkrement-Teil (i++) im Schleifenkopf – anders als in einer while-Schleife, wenn i++ ganz unten stünde!',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'd5_input1',
      dayNumber: 5,
      title: 'Exakter Konsolen-Output einer Schleife mit break',
      prompt:
          'Was gibt dieses C-Programm exakt auf der Konsole aus? (Achte auf die Leerzeichen bzw. Trennzeichen!)',
      codeSnippet: '''#include <stdio.h>

int main(void) {
    int summe = 0;
    for (int k = 2; k <= 8; k += 2) {
        if (k == 8) {
            break;
        }
        summe += k;
    }
    printf("Summe=%d", summe);
    return 0;
}''',
      placeholder: 'Exakte Ausgabe eingeben...',
      acceptedAnswers: [
        'Summe=12',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: k startet bei 2 und wächst jeweils um +2 (also 2, 4, 6, 8).',
        'Tipp 2: Sobald k == 8 erreicht wird, beendet break die Schleife VOR der Addition! Es werden also nur 2 + 4 + 6 addiert.',
      ],
      sampleSolution: 'Summe=12',
      explanation:
          'Die Schleife addiert k = 2 (summe = 2), k = 4 (summe = 6) und k = 6 (summe = 12). Bei k = 8 greift break; sofort vor summe += k;, daher lautet die Ausgabe Summe=12.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'd5_bug1',
      dayNumber: 5,
      title: 'Finde den Bug: Heimtückisches Semikolon hinter dem for-Kopf',
      instructions:
          'Dieses Skript soll dreimal „Ping gesendet“ ausgeben, gibt es aber nur ein einziges Mal aus! Klicke auf die fehlerhafte Zeile und entferne den versteckten Bug!',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    for (int i = 1; i <= 3; i++); {',
        '        printf("Ping %d gesendet\\n", i);',
        '    }',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 4,
      acceptedFixedLines: [
        'for (int i = 1; i <= 3; i++) {',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    for (int i = 1; i <= 3; i++) {
        printf("Ping %d gesendet\\n", i);
    }
    return 0;
}''',
      hints: [
        'Tipp 1: Schau ganz genau zwischen die schließende runde Klammer ) und die öffnende geschweifte Klammer { in Zeile 4!',
        'Tipp 2: Das Semikolon direkt hinter for (...); beendet die Schleife als leere Anweisung (und i wäre außerhalb der Schleife nicht einmal mehr gültig!). Entferne das überflüssige Semikolon vor {.',
      ],
      explanation:
          'Ein Semikolon direkt hinter for (...); erzeugt eine „leere Schleife“, die dreimal nichts tut. Der nachfolgende Block { ... } gehört dann gar nicht mehr zur Schleife (und i aus dem for-Kopf existiert dort nicht mehr!).',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'd5_ide1',
      dayNumber: 5,
      title: 'Praxisaufgabe: Subnetz-Ping-Simulator & Statistik',
      scenario:
          'Simuliere einen automatisierten Subnetz-Scan über die Host-Endungen .1 bis .15 im Netz 192.168.178.0/24: Das Gateway (.1) soll übersprungen werden, alle geraden Endungen antworten („ONLINE“), ungerade antworten nicht („TIMEOUT“). Am Ende soll die Gesamtzahl erreichbarer Hosts ausgegeben werden.',
      requirements: [
        'Nutze eine for-Schleife von int host = 1 bis einschließlich 15.',
        'Überspringe die Gateway-Adresse host == 1 mit einer kurzen Meldung und continue;.',
        'Prüfe mit Modulo (host % 2 == 0): Falls gerade, gib „192.168.178.X -> ONLINE“ aus und erhöhe einen Zähler onlineCount++; andernfalls gib „TIMEOUT“ aus.',
        'Gib nach der Schleife die Statistik „Erreichbare Hosts: X von 14 geprueften Systemen“ aus.',
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    int onlineCount = 0;

    // TODO 1: for-Schleife von host = 1 bis einschliesslich 15
    
        // TODO 2: Gateway host == 1 mit continue ueberspringen

        // TODO 3: Gerade Hosts als ONLINE zaehlen, ungerade als TIMEOUT melden

    // TODO 4: Abschluss-Statistik ausgeben

    return 0;
}''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    int onlineCount = 0;

    for (int host = 1; host <= 15; host++) {
        if (host == 1) {
            printf("192.168.178.%d -> [GATEWAY uebersprungen]\\n", host);
            continue;
        }

        if (host % 2 == 0) {
            printf("192.168.178.%d -> ONLINE\\n", host);
            onlineCount++;
        } else {
            printf("192.168.178.%d -> TIMEOUT\\n", host);
        }
    }

    printf("\\nScan beendet: %d von 14 geprueften Hosts sind ONLINE.\\n", onlineCount);
    return 0;
}''',
      solutionExplanation:
          'Die for-Schleife durchläuft exakt die Host-IDs 1 bis 15. Mit continue wird .1 sauber ausgelassen, und host % 2 == 0 unterscheidet deterministisch gerade und ungerade Endungen inklusive Hochzählen von onlineCount.',
      xp: 50,
    ),
  ],
);
