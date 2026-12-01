import '../../models/course_models.dart';

final CourseDay day01 = CourseDay(
  dayNumber: 1,
  title: 'Einstieg, Programmaufbau & Compiler',
  subtitle: 'Vom Quellcode zur ausführbaren Binärdatei & Konsolenausgabe mit printf()',
  fisiFocus: 'Wie Linux-Tools (ls, ping, sshd) aus C-Quellcode entstehen & Exit-Codes im OS funktionieren',
  estimatedMinutes: 45,
  learningGoals: [
    'Den Grundaufbau jedes C-Programms (#include <stdio.h>, int main(void), return 0;) erklären und selbst schreiben.',
    'Texte und Werte mit printf(), Escape-Sequenzen (\\n, \\t) und Format-Spezifizierern (%d, %f, %c, %s) sauber ausgeben.',
    'Die vier Phasen des Compiler-Prozesses (Präprozessor, Compiler, Assembler, Linker) unterscheiden.',
    'Die Bedeutung des Rückgabewerts von main() als Exit-Code für Betriebssystem-Skripte (Bash / PowerShell) verstehen.',
  ],
  theorySections: [
    TheorySection(
      title: '1. Warum C für Fachinformatiker Systemintegration?',
      paragraphs: [
        'Als FiSi arbeitest du täglich mit Betriebssystemen, Netzwerken, Firewalls und Server-Diensten. Der Linux-Kernel, Windows-Kernteile, Webserver wie Nginx sowie fast alle Netzwerk-Tools (ping,ip, netstat, OpenSSH) sind in C geschrieben.',
        'Anders als Python oder PowerShell wird C nicht Zeile für Zeile interpretiert, sondern vor der Ausführung direkt in nativen Maschinencode der CPU übersetzt. Dadurch sind C-Programme extrem schnell, ressourcensparend und hardwarenah.',
      ],
      bulletPoints: [
        'Präprozessor: Verarbeitet Direktiven mit # (z. B. #include bindet Header-Dateien ein).',
        'Compiler: Übersetzt C-Code in plattformspezifischen Assembler-Code und prüft die Syntax.',
        'Assembler: Erzeugt daraus eine Objektdatei (.o) mit Maschinencode.',
        'Linker: Verbindet deine Objektdatei mit Systembibliotheken (z. B. der Standard-C-Bibliothek für printf) zur fertigen Programmdatei.',
      ],
      codeExample: '''// Kompilieren unter Linux im Terminal:
// gcc server_check.c -Wall -Wextra -o server_check
// Ausführen:
// ./server_check''',
      codeCaption: 'Typischer Aufruf des GNU C Compilers (GCC) auf einem Linux-Server',
      calloutType: CalloutType.fisiPraxis,
      calloutTitle: 'FiSi-Praxisbezug: Compiler-Flags -Wall -Wextra',
      calloutText:
          'Gewöhne dir beim Kompilieren mit gcc sofort die Flags -Wall und -Wextra an. Sie aktivieren wichtige Warnungen (z. B. falsche Datentypen in printf), bevor ein Programm im Produktivbetrieb abstürzt.',
    ),
    TheorySection(
      title: '2. Das Grundgerüst jedes C-Programms',
      paragraphs: [
        'Jedes ausführbare C-Programm benötigt exakt einen Einstiegspunkt: die Funktion main(). Dort beginnt das Betriebssystem mit der Ausführung.',
        'Damit wir Text auf der Standardausgabe (stdout) ausgeben können, binden wir ganz oben die Standard-Input/Output-Bibliothek über #include <stdio.h> ein.',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    printf(" Monitoring-Agent gestartet!\\n");
    printf("Status: Bereit auf Port 8080\\n");
    return 0;
}''',
      codeCaption: 'Minimales, sauberes C-Programm nach modernem Standard',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: Exit-Code an das Betriebssystem',
      calloutText:
          'return 0; am Ende von main() meldet dem Betriebssystem: „Alles fehlerfrei durchgelaufen!“ (unter Linux abfragbar mit echo \$?). Jeder Wert ungleich 0 (z. B. return 1;) signalisiert in Monitoring-Systemen wie Nagios/Icinga oder Cronjobs einen Fehler!',
    ),
    TheorySection(
      title: '3. Formatierte Ausgabe mit printf() & Format-Spezifizierern',
      paragraphs: [
        'Das „f“ in printf() steht für „formatted“. Anders als in vielen Skriptsprachen fügt printf() keinen automatischen Zeilenumbruch am Ende ein – dafür nutzt du die Escape-Sequenz \\n (Newline) oder \\t für einen Tabulator.',
        'Um Zahlen, Zeichen oder Texte in einen Ausgabetext einzusetzen, verwendest du Platzhalter (Format-Spezifizierer), die der Reihe nach durch die nachfolgenden Argumente ersetzt werden:',
      ],
      bulletPoints: [
        '%d oder %i – Ganze Zahlen mit Vorzeichen (int), z. B. Portnummer 443',
        '%f – Kommazahlen (float / double); mit %.2f rundest du die Ausgabe auf 2 Nachkommastellen!',
        '%c – Ein einzelnes Zeichen (char) in einfachen Anführungszeichen, z. B. \'A\'',
        '%s – Eine Zeichenkette / String in doppelten Anführungszeichen, z. B. "eth0"',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    printf("Interface: %s\\n", "eth0");
    printf("SSH-Port:  %d\\n", 22);
    printf("CPU-Last:  %.2f %%\\n", 37.456); // %% gibt ein einzelnes %-Zeichen aus!
    printf("Klasse:    %c\\n", 'C');
    return 0;
}''',
      codeCaption: 'Einsatz der wichtigsten Format-Spezifizierer in der Systemausgabe',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Anführungszeichen & Semikolon',
      calloutText:
          'In C gibt es einen strikten Unterschied zwischen doppelten Anführungszeichen "Text" (Strings) und einfachen Anführungszeichen \'A\' (ein einzelnes Zeichen). Außerdem muss jede reguläre Anweisung zwingend mit einem Semikolon (;) enden – Präprozessor-Zeilen wie #include <stdio.h> dürfen hingegen KEIN Semikolon am Ende haben!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'd1_mc1',
      dayNumber: 1,
      title: 'Rolle des Compilers & Linkers',
      question:
          'Welche Aufgabe übernimmt der Linker beim Übersetzen eines C-Programms mit gcc?',
      options: [
        McOption(
          text: 'Er ersetzt alle #include-Zeilen durch den Text der Header-Dateien.',
          explanation:
              'Nicht ganz: Das Einbinden von #include- und #define-Direktiven erledigt bereits ganz am Anfang der Präprozessor.',
        ),
        McOption(
          text: 'Er führt den C-Quellcode Zeile für Zeile direkt zur Laufzeit im Terminal aus.',
          explanation:
              'Falsch: Das wäre ein Interpreter (wie bei Bash oder Python). C wird vorab komplett in Maschinencode übersetzt.',
        ),
        McOption(
          text: 'Er verbindet den übersetzten Objektcode deines Programms mit benötigten Bibliotheken (z. B. für printf) zu einer ausführbaren Datei.',
          explanation:
              'Richtig! Der Linker fügt deinen Maschinencode (.o) und externe Bibliotheksfunktionen (wie printf aus der libc) zur fertigen Binärdatei zusammen.',
        ),
        McOption(
          text: 'Er formatiert deinen Quellcode optisch um und fügt fehlende Semikolons automatisch ein.',
          explanation:
              'Falsch: Weder Compiler noch Linker korrigieren Syntaxfehler automatisch – fehlende Semikolons führen zu einem Abbruch mit Fehlermeldung.',
        ),
      ],
      correctIndex: 2,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'd1_mc2',
      dayNumber: 1,
      title: 'Format-Spezifizierer richtig kombinieren',
      question:
          'Welche Ausgabe erzeugt folgender Aufruf auf der Konsole?',
      codeSnippet: '''printf("Host %s auf Port %d: %.1f ms", "srv01", 443, 12.84);''',
      options: [
        McOption(
          text: 'Host srv01 auf Port 443: 12.8 ms',
          explanation:
              'Exakt! %s setzt "srv01" ein, %d die Ganzzahl 443 und %.1f rundet 12.84 auf genau eine Nachkommastelle (12.8).',
        ),
        McOption(
          text: 'Host %s auf Port %d: %.1f ms',
          explanation:
              'Falsch: printf ersetzt gültige %-Platzhalter durch die übergebenen Werte hinter dem Komma.',
        ),
        McOption(
          text: 'Host srv01 auf Port 443: 12.84 ms',
          explanation:
              'Fast, aber %.1f begrenzt die Ausgabe explizit auf eine einzige Nachkommastelle (12.8 statt 12.84).',
        ),
        McOption(
          text: 'Es gibt einen Compilerfehler, weil Text und Zahlen nicht in einem printf stehen dürfen.',
          explanation:
              'Falsch: Genau das ist die Stärke von printf() – beliebig viele unterschiedliche Typen können in einem Formatstring kombiniert werden.',
        ),
      ],
      correctIndex: 0,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'd1_input1',
      dayNumber: 1,
      title: 'Exakte Konsolenausgabe bestimmen',
      prompt:
          'Was gibt das folgende C-Programm exakt auf der Konsole aus? (Hinweis: Achte auf das doppelte Prozentzeichen %% und die Rundung!)',
      codeSnippet: '''#include <stdio.h>

int main(void) {
    printf("RAM-Belegung: %d%% (%.2f GB)", 75, 11.986);
    return 0;
}''',
      placeholder: 'Exakte Ausgabe hier eingeben...',
      acceptedAnswers: [
        'RAM-Belegung: 75% (11.99 GB)',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: %d wird durch 75 ersetzt. Direkt danach erzeugt %% ein einzelnes %-Zeichen (ohne Leerzeichen dazwischen).',
        'Tipp 2: %.2f rundet 11.986 kaufmännisch auf 2 Nachkommastellen: aus .986 wird .99!',
      ],
      sampleSolution: 'RAM-Belegung: 75% (11.99 GB)',
      explanation:
          '%d gibt 75 aus, %% maskiert das Prozentzeichen zu einem einzelnen %, und %.2f rundet 11.986 auf zwei Dezimalstellen zu 11.99.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'd1_bug1',
      dayNumber: 1,
      title: 'Finde den Bug: Defekter Port-Statusbericht',
      instructions:
          'Dieses C-Programm lässt sich nicht kompilieren. Klicke auf die fehlerhafte Zeile und gib die korrigierte Code-Zeile ein!',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    printf("Pruefe DNS-Server...\\n")',
        '    printf("Antwort von Port %d erhalten.\\n", 53);',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 4,
      acceptedFixedLines: [
        r'printf("Pruefe DNS-Server...\n");',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    printf("Pruefe DNS-Server...\\n");
    printf("Antwort von Port %d erhalten.\\n", 53);
    return 0;
}''',
      hints: [
        'Tipp 1: Der GCC-Compiler meldet hier oft „error: expected \';\' before \'printf\'“ in Zeile 5 – der eigentliche Fehler liegt direkt am Ende der Zeile davor!',
        'Tipp 2: Schau dir das Ende von Zeile 4 genau an: Jede Funktionsanweisung in C muss mit einem Semikolon (;) abgeschlossen werden.',
      ],
      explanation:
          'In Zeile 4 fehlte das abschließende Semikolon (;). Wichtig für die Praxis: Compiler bemerken ein fehlendes Semikolon oft erst zu Beginn der nächsten Zeile (hier Zeile 5) – prüfe bei solchen Fehlermeldungen immer auch die vorherige Zeile!',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'd1_ide1',
      dayNumber: 1,
      title: 'Praxisaufgabe: System-Steckbrief für Server „srv-fisi-01“',
      scenario:
          'Du schreibst ein kleines Diagnose-Banner, das beim Login per SSH auf deinem Ausbildungs-Server die wichtigsten Eckdaten übersichtlich auf der Konsole ausgibt.',
      requirements: [
        'Binde die Standardbibliothek <stdio.h> ein und definiere int main(void).',
        'Gib mit printf() eine Überschrift mit Zeilenumbruch aus, z. B. "=== SYSTEM-STATUS ===".',
        'Gib Hostname ("srv-fisi-01"), SSH-Port (22) und Uptime in Tagen mit einer Nachkommastelle (14.5) über passende Format-Spezifizierer (%s, %d, %.1f) aus.',
        'Beende das Programm sauber mit Exit-Code 0.',
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    printf("=== SYSTEM-STATUS ===\\n");

    // TODO 1: Gib Hostname ("srv-fisi-01") mit %s aus
    
    // TODO 2: Gib SSH-Port (22) mit %d aus

    // TODO 3: Gib Uptime (14.5 Tage) mit %.1f aus

    return 0;
}''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    printf("=== SYSTEM-STATUS ===\\n");
    printf("Hostname: %s\\n", "srv-fisi-01");
    printf("SSH-Port: %d\\n", 22);
    printf("Uptime:   %.1f Tage\\n", 14.5);
    return 0;
}''',
      solutionExplanation:
          'Jede Zeile nutzt den exakt passenden Format-Spezifizierer (%s für den Text-String, %d für die Ganzzahl 22, %.1f für die Kommazahl) und schließt mit \\n für eine saubere mehrzeilige Konsolenausgabe ab.',
      xp: 50,
    ),
  ],
);
