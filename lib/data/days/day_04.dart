import '../../models/course_models.dart';

final CourseDay day04 = CourseDay(
  dayNumber: 4,
  title: 'Verzweigungen (if / else & switch / case)',
  subtitle: 'Entscheidungslogik, Schwellenwert-Alarme und HTTP-/Port-Klassifizierung',
  fisiFocus: 'Monitoring-Alarmstufen (OK / WARNING / CRITICAL), Firewall-Entscheidungen & HTTP-Statuscodes',
  estimatedMinutes: 45,
  learningGoals: [
    'Mehrstufige Fallunterscheidungen mit if, else if und else übersichtlich strukturieren.',
    'Die gefährliche Verwechslung von Zuweisung (=) und Vergleich (==) in einer if-Bedingung sicher vermeiden.',
    'Diskrete Ganzzahl- und Zeichenwerte mit switch, case, break und default auswerten.',
    'Das „Fall-Through“-Verhalten bei fehlendem break im switch-Block verstehen.',
  ],
  theorySections: [
    TheorySection(
      title: '1. Bedingte Ausführung mit if, else if und else',
      paragraphs: [
        'Mit if prüft dein Programm eine Bedingung in runden Klammern. Nur wenn der Ausdruck wahr (ungleich 0) ist, wird der zugehörige Anweisungsblock in geschweiften Klammern { ... } ausgeführt.',
        'Bei mehrstufigen Schwellenwerten (z. B. Server-Temperatur) prüfst du immer vom strengsten Fall abwärts über else if bis zum Auffangblock else.',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    double cpuTemp = 84.5;

    if (cpuTemp >= 85.0) {
        printf("[CRITICAL] Notabschaltung droht! (%.1f C)\\n", cpuTemp);
    } else if (cpuTemp >= 70.0) {
        printf("[WARNING]  Luefterdrehzahl erhoehen (%.1f C)\\n", cpuTemp);
    } else {
        printf("[OK]       Temperatur im Normalbereich (%.1f C)\\n", cpuTemp);
    }
    return 0;
}''',
      codeCaption: 'Dreistufige Monitoring-Auswertung nach Icinga/Nagios-Vorbild',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: if (status = 1) statt if (status == 1)',
      calloutText:
          'Schreibst du versehentlich if (status = 1), weist C der Variable status die 1 zu! Da der Wert der Zuweisung 1 (also != 0) ist, gilt die Bedingung IMMER als wahr! Nutze für Vergleiche immer doppeltes Gleichheitszeichen == und setze selbst bei Einzeilern konsequent geschweifte Klammern { }.',
    ),
    TheorySection(
      title: '2. Mehrfachauswahl mit switch / case',
      paragraphs: [
        'Wenn du eine einzige Ganzzahl- oder char-Variable (kein float/double und kein String!) gegen feste Konstanten prüfst – etwa HTTP-Statuscodes oder Menü-Auswahlen im CLI-Tool –, ist switch deutlich übersichtlicher als lange else-if-Ketten.',
        'Jeder Zweig endet mit break;, um den switch-Block zu verlassen. Für alle unerwarteten Eingaben sorgt am Ende der default:-Zweig.',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int httpStatus = 404;

    switch (httpStatus) {
        case 200:
            printf("200 OK: Webseite erreichbar.\\n");
            break;
        case 301:
        case 302:
            printf("Redirect: Weiterleitung aktiv.\\n");
            break;
        case 404:
            printf("404 Not Found: Ressource fehlt!\\n");
            break;
        case 500:
            printf("500 Internal Server Error: Backend pruefen!\\n");
            break;
        default:
            printf("Unbekannter Statuscode: %d\\n", httpStatus);
            break;
    }
    return 0;
}''',
      codeCaption: 'Auswertung von HTTP-Statuscodes inklusive gewollter Gruppierung bei 301/302',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: Fall-Through ohne break',
      calloutText:
          'Vergisst du break; am Ende eines case-Zweigs, rauscht die Ausführung ohne erneute Prüfung direkt in den nächsten case-Block darunter („Fall-Through“). Für identische Aktionen (wie 301 und 302 oben) ist das praktisch – sonst aber ein klassischer Bug!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'd4_mc1',
      dayNumber: 4,
      title: 'Welche Datentypen erlaubt switch(...) in C?',
      question:
          'Welche der folgenden Variablen darf in C direkt als Ausdruck in switch(ausdruck) verwendet werden?',
      options: [
        McOption(
          text: 'double latenz = 12.5;',
          explanation:
              'Falsch: Gleitkommazahlen (float / double) sind in C in einem switch-Statement nicht erlaubt.',
        ),
        McOption(
          text: 'char menueWahl = \'s\'; (sowie Ganzzahltypen wie int)',
          explanation:
              'Richtig! switch() arbeitet in C ausschließlich mit ganzzahligen Typen (int, long, short, enum sowie char, da Zeichen intern als ASCII-Zahlen gespeichert sind).',
        ),
        McOption(
          text: 'char protokoll[] = "HTTPS";',
          explanation:
              'Falsch: Ganze Strings können in C nicht mit switch verglichen werden – dafür nutzt man strcmp() in if/else-Blöcken.',
        ),
        McOption(
          text: 'Beliebige Datentypen, genauso wie in Python match/case.',
          explanation:
              'Falsch: C übersetzt switch oft in schnelle Sprungtabellen im Maschinencode und erlaubt deshalb nur konstante Ganzzahlwerte.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'd4_mc2',
      dayNumber: 4,
      title: 'Was passiert beim vergessenen break?',
      question:
          'Welche Ausgabe erzeugt der folgende Codeausschnitt für int stufe = 2;?',
      codeSnippet: '''int stufe = 2;
switch (stufe) {
    case 1:
        printf("Info ");
        break;
    case 2:
        printf("Warnung ");
    case 3:
        printf("Alarm ");
        break;
    default:
        printf("Unbekannt");
}''',
      options: [
        McOption(
          text: 'Warnung ',
          explanation:
              'Vorsicht! Am Ende von case 2: fehlt die Anweisung break;. Das Programm bricht dort noch nicht ab!',
        ),
        McOption(
          text: 'Warnung Alarm ',
          explanation:
              'Richtig! Durch das fehlende break nach printf("Warnung "); läuft das Programm per „Fall-Through“ direkt in case 3 weiter und stoppt erst beim dortigen break;.',
        ),
        McOption(
          text: 'Warnung Alarm Unbekannt',
          explanation:
              'Falsch: In case 3 steht ein break;, sodass der default-Block nicht mehr ausgeführt wird.',
        ),
        McOption(
          text: 'Der Code lässt sich ohne break nicht kompilieren.',
          explanation:
              'Falsch: Fehlendes break ist syntaktisch gültiges C und erzeugt keinen Compilerfehler – genau deshalb ist es eine häufige Fehlerquelle.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'd4_input1',
      dayNumber: 4,
      title: 'Output-Analyse: Verschachtelte Firewall-Prüfung',
      prompt:
          'Was gibt das folgende Programm exakt auf der Konsole aus?',
      codeSnippet: '''#include <stdio.h>

int main(void) {
    int port = 22;
    int internNetz = 0;

    if (port == 443) {
        printf("ALLOW-HTTPS");
    } else if (port == 22 && internNetz == 1) {
        printf("ALLOW-SSH");
    } else {
        printf("DROP-PACKET");
    }
    return 0;
}''',
      placeholder: 'Exakte Ausgabe hier eingeben...',
      acceptedAnswers: [
        'DROP-PACKET',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: Ist port == 443 wahr? Nein, port ist 22.',
        'Tipp 2: Im else if steht port == 22 && internNetz == 1. Da internNetz gleich 0 ist, ist die UND-Verknüpfung falsch!',
      ],
      sampleSolution: 'DROP-PACKET',
      explanation:
          'Port 22 ist zwar korrekt, aber für ALLOW-SSH verlangt && gleichzeitig internNetz == 1. Da internNetz den Wert 0 hat, greift der abschließende else-Block und gibt DROP-PACKET aus.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'd4_bug1',
      dayNumber: 4,
      title: 'Finde den Bug: Falscher Root-Alarm trotz normalem User',
      instructions:
          'Obwohl userUid auf 1000 (normaler Benutzer) gesetzt ist, meldet das Programm IMMER „WARNUNG: Prozess laeuft als root!“. Klicke auf die fehlerhafte Zeile und behebe den logischen Bug!',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    int userUid = 1000;',
        '    if (userUid = 0) {',
        '        printf("Normaler Benutzer erkannt.\\n");',
        '    } else {',
        '        printf("Ausfuehrung geprueft (UID: %d)\\n", userUid);',
        '    }',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 5,
      acceptedFixedLines: [
        'if (userUid == 0) {',
        'if (0 == userUid) {',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    int userUid = 1000;
    if (userUid == 0) {
        printf("WARNUNG: Prozess laeuft als root (UID 0)!\\n");
    } else {
        printf("Ausfuehrung geprueft (UID: %d)\\n", userUid);
    }
    return 0;
}''',
      hints: [
        'Tipp 1: Schau dir den Operator in der runden Klammer von Zeile 5 genau an: Was passiert hier mit userUid?',
        'Tipp 2: userUid = 0 überschreibt userUid mit 0 (Zuweisung)! Für einen Vergleich brauchst du ==.',
      ],
      explanation:
          'In Zeile 5 stand eine Zuweisung (userUid = 0) statt eines Vergleichs (userUid == 0). Dadurch wurde userUid ungewollt auf 0 (root!) überschrieben und der Ausdruck selbst ergab 0 (falsch). Mit == bleibt userUid unverändert bei 1000.',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'd4_ide1',
      dayNumber: 4,
      title: 'Praxisaufgabe: Port- & Dienst-Klassifizierer',
      scenario:
          'Entwickle einen interaktiven Port-Scanner-Ratgeber für Auszubildende: Nach Eingabe einer Portnummer prüft das Programm zunächst per if/else, ob der Port gültig ist (1–65535), und gibt anschließend per switch/case den zugehörigen Standarddienst aus.',
      requirements: [
        'Lies eine Ganzzahl int port per scanf() ein.',
        'Prüfe zuerst mit if (port < 1 || port > 65535): Falls ungültig, gib eine Fehlermeldung aus und beende mit return 1;.',
        'Nutze für gültige Ports einen switch(port)-Block für mindestens 4 wichtige FiSi-Ports: 22 (SSH), 53 (DNS), 80 (HTTP), 443 (HTTPS) sowie einen default-Zweig.',
        'Gib zusätzlich per if / else if aus, ob es ein System-Port (1–1023), Registered Port (1024–49151) oder Dynamic Port (ab 49152) ist.',
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    int port = 0;
    printf("Portnummer eingeben (1-65535): ");
    scanf("%d", &port);

    // TODO 1: Gueltigkeitspruefung (1 bis 65535), sonst Fehlermeldung & return 1;

    // TODO 2: switch (port) fuer 22, 53, 80, 443 und default

    // TODO 3: Port-Kategorie (1-1023, 1024-49151, ab 49152) ausgeben

    return 0;
}''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    int port = 0;
    printf("Portnummer eingeben (1-65535): ");
    scanf("%d", &port);

    if (port < 1 || port > 65535) {
        printf("Fehler: Port %d liegt ausserhalb des gueltigen Bereichs (1-65535)!\\n", port);
        return 1;
    }

    switch (port) {
        case 22:
            printf("Dienst: SSH (Secure Shell)\\n");
            break;
        case 53:
            printf("Dienst: DNS (Domain Name System)\\n");
            break;
        case 80:
            printf("Dienst: HTTP (Unverschluesseltes Web)\\n");
            break;
        case 443:
            printf("Dienst: HTTPS (TLS-verschluesseltes Web)\\n");
            break;
        default:
            printf("Dienst: Sonstiger oder benutzerdefinierter Dienst\\n");
            break;
    }

    if (port <= 1023) {
        printf("Kategorie: Well-Known System Port (1-1023)\\n");
    } else if (port <= 49151) {
        printf("Kategorie: Registered Port (1024-49151)\\n");
    } else {
        printf("Kategorie: Dynamic / Private Port (49152-65535)\\n");
    }

    return 0;
}''',
      solutionExplanation:
          'Die Vorab-Prüfung (Guard Clause) fängt ungültige Ports direkt mit Exit-Code 1 ab. Danach kombiniert das Programm die Stärke von switch/case (exakte Dienst-Nummern) mit if/else if (Zahlenbereiche).',
      xp: 50,
    ),
  ],
);
