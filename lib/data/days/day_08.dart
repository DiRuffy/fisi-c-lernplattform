import '../../models/course_models.dart';

final CourseDay day08 = CourseDay(
  dayNumber: 8,
  title: 'Arrays & Speicherbereiche',
  subtitle: 'Messreihen, Port-Listen und Paketgrößen im zusammenhängenden RAM verwalten',
  fisiFocus: 'Ping-Latenzreihen auswerten (Min/Max/Durchschnitt) & IT-Security-Gefahr „Out-of-Bounds“',
  estimatedMinutes: 50,
  learningGoals: [
    'Eindimensionale Arrays fester Größe deklarieren, initialisieren und per 0-basiertem Index adressieren.',
    'Die Elementanzahl eines lokalen Arrays dynamisch mit sizeof(arr) / sizeof(arr[0]) berechnen.',
    'Arrays sicher mit for-Schleifen durchlaufen, um Summen, Durchschnitt, Minimum und Maximum zu bestimmen.',
    'Erklären, warum C keine automatische Index-Prüfung besitzt und warum Out-of-Bounds-Zugriffe Sicherheitslücken verursachen.',
  ],
  theorySections: [
    TheorySection(
      title: '1. 1D-Arrays & der 0-basierte Index im RAM',
      paragraphs: [
        'Ein Array speichert mehrere Werte DESSELBEN Datentyps direkt hintereinander in einem zusammenhängenden Block im Arbeitsspeicher.',
        'Ganz wichtig: Die Nummerierung (der Index) startet in C IMMER bei 0! Ein Array mit 5 Elementen besitzt somit ausschließlich die gültigen Indizes 0, 1, 2, 3 und 4.',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int webPorts[4] = {80, 443, 8080, 8443};

    printf("Erster Port  (Index 0): %d\\n", webPorts[0]); // 80
    printf("Letzter Port (Index 3): %d\\n", webPorts[3]); // 8443

    // Anzahl der Elemente berechnen (Gesamtbytes / Bytes pro Element):
    int anzahl = sizeof(webPorts) / sizeof(webPorts[0]);

    for (int i = 0; i < anzahl; i++) {
        printf("Regel #%d erlaubt TCP-Port %d\\n", i + 1, webPorts[i]);
    }
    return 0;
}''',
      codeCaption: 'Deklaration, Längenberechnung und sicherer Schleifendurchlauf mit i < anzahl',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: Schleifenbedingung immer mit < anzahl (nicht <=)!',
      calloutText:
          'Startet deine Laufvariable bei int i = 0;, lautet die Abbruchbedingung IMMER i < anzahl. Damit ist der letzte besuchte Index automatisch anzahl - 1.',
    ),
    TheorySection(
      title: '2. Out-of-Bounds: Warum fehlende Grenzenprüfung so gefährlich ist',
      paragraphs: [
        'Aus Performancegründen prüft C zur Laufzeit NICHT, ob ein Index wie werte[10] überhaupt noch innerhalb eines 4er-Arrays liegt!',
        'Greifst du lesend oder schreibend über das Ende hinaus („Out-of-Bounds“), liest du fremde Speicherinhalte aus (wie beim berühmten OpenSSL-Heartbleed-Bug!) oder überschreibst Nachbarvariablen und Rücksprungadressen auf dem Stack (Buffer Overflow Exploit).',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    double latenzenMs[5] = {12.4, 8.9, 45.2, 11.0, 9.5};
    int n = sizeof(latenzenMs) / sizeof(latenzenMs[0]);

    double summe = 0.0;
    double maxLatenz = latenzenMs[0];

    for (int i = 0; i < n; i++) {
        summe += latenzenMs[i];
        if (latenzenMs[i] > maxLatenz) {
            maxLatenz = latenzenMs[i];
        }
    }

    printf("Durchschnitt: %.2f ms | Peak: %.2f ms\\n", summe / n, maxLatenz);
    return 0;
}''',
      codeCaption: 'Auswertung einer Ping-Messreihe: Durchschnitt und Spitzenwert (Peak)',
      calloutType: CalloutType.fisiPraxis,
      calloutTitle: 'FiSi-Praxisbezug: CVE-Sicherheitslücken verstehen',
      calloutText:
          'In BSI-Sicherheitswarnungen liest du oft „Out-of-bounds write“ oder „Stack-based buffer overflow“. Jetzt kennst du die exakte technische Ursache: Ein C-Programm hat Daten ohne Indexprüfung über die Array-Grenze hinaus in den RAM geschrieben!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'd8_mc1',
      dayNumber: 8,
      title: 'Gültige Array-Indizes bestimmen',
      question:
          'Du deklarierst int fehlerProStunde[24]; für einen Tagesbericht. Welcher Ausdruck greift korrekt auf das ALLERLETZTE Element dieses Arrays zu?',
      options: [
        McOption(
          text: 'fehlerProStunde[24]',
          explanation:
              'Achtung Out-of-Bounds! Bei 24 Elementen und Start bei 0 endet das Array bei Index 23. Index 24 liegt bereits außerhalb des reservierten Speichers!',
        ),
        McOption(
          text: 'fehlerProStunde[23]',
          explanation:
              'Richtig! Die 24 Elemente liegen auf den Plätzen 0 bis einschließlich 23 (24 - 1).',
        ),
        McOption(
          text: 'fehlerProStunde[-1]',
          explanation:
              'Vorsicht: Negative Indizes wie in Python gibt es in C NICHT! fehlerProStunde[-1] liest wild im Speicher VOR dem Array!',
        ),
        McOption(
          text: 'fehlerProStunde[1]',
          explanation:
              'Falsch: Index 1 ist bereits das zweite Element (das erste Element liegt auf Index 0).',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'd8_mc2',
      dayNumber: 8,
      title: 'Speicherberechnung mit sizeof bei Arrays',
      question:
          'Auf einem 64-Bit-System belegt ein int genau 4 Bytes. Welchen Wert liefert sizeof(ports) für int ports[10];?',
      options: [
        McOption(
          text: '10',
          explanation:
              'Nicht verwechseln: sizeof liefert immer die Gesamtgröße in BYTES, nicht die Elementanzahl! Für die Elementanzahl teilst du durch sizeof(ports[0]).',
        ),
        McOption(
          text: '4',
          explanation:
              'Falsch: 4 Bytes ist nur die Größe eines einzelnen Elements ports[0].',
        ),
        McOption(
          text: '40',
          explanation:
              'Exakt! 10 Elemente mal 4 Bytes pro int ergeben 40 zusammenhängende Bytes im Arbeitsspeicher.',
        ),
        McOption(
          text: '39',
          explanation:
              'Falsch: Auch wenn der höchste Index 9 ist, belegen 10 Elemente volle 10 * 4 = 40 Bytes.',
        ),
      ],
      correctIndex: 2,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'd8_input1',
      dayNumber: 8,
      title: 'Konsolenausgabe eines Array-Zugriffs berechnen',
      prompt:
          'Was gibt das folgende C-Programm exakt auf der Konsole aus?',
      codeSnippet: '''#include <stdio.h>

int main(void) {
    int vlan[5] = {10, 20, 30, 40, 50};
    vlan[2] = vlan[0] + vlan[4];
    printf("%d-%d", vlan[1], vlan[2]);
    return 0;
}''',
      placeholder: 'Exakte Ausgabe eingeben...',
      acceptedAnswers: [
        '20-60',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: vlan[0] ist 10, vlan[1] ist 20 und vlan[4] ist 50.',
        'Tipp 2: vlan[2] (vorher 30) wird überschrieben mit 10 + 50 = 60.',
      ],
      sampleSolution: '20-60',
      explanation:
          'Index 0 enthält 10, Index 4 enthält 50. Damit erhält vlan[2] den neuen Wert 60. printf gibt anschließend vlan[1] (20) und vlan[2] (60) getrennt durch Bindestrich als 20-60 aus.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'd8_bug1',
      dayNumber: 8,
      title: 'Finde den Bug: Klassischer Out-of-Bounds-Zugriff in der Schleife',
      instructions:
          'Beim Durchlaufen des 4er-Arrays greift die Schleife im letzten Durchlauf auf ungültigen Speicher außerhalb des Arrays zu! Klicke auf die fehlerhafte Zeile und repariere die Schleifenbedingung!',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    int dnsAntwortMs[4] = {14, 9, 22, 11};',
        '    int summe = 0;',
        '    for (int i = 0; i <= 4; i++) {',
        '        summe += dnsAntwortMs[i];',
        '    }',
        '    printf("Gesamtzeit: %d ms\\n", summe);',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 6,
      acceptedFixedLines: [
        'for (int i = 0; i < 4; i++) {',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    int dnsAntwortMs[4] = {14, 9, 22, 11};
    int summe = 0;
    for (int i = 0; i < 4; i++) {
        summe += dnsAntwortMs[i];
    }
    printf("Gesamtzeit: %d ms\\n", summe);
    return 0;
}''',
      hints: [
        'Tipp 1: Welche Indizes hat ein Array der Größe 4? Nur 0, 1, 2 und 3!',
        'Tipp 2: Wegen i <= 4 läuft die Schleife in Zeile 6 auch noch für i = 4 durch! Ersetze <= durch <.',
      ],
      explanation:
          'Mit i <= 4 liest dnsAntwortMs[4] hinter dem Array-Ende fremden Speicherinhalt aus (Out-of-Bounds Read), was die Summe verfälscht oder zum Absturz führt. Richtig ist i < 4.',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'd8_ide1',
      dayNumber: 8,
      title: 'Praxisaufgabe: Server-CPU-Last-Auswertung (Min, Max, Schnitt & Peaks)',
      scenario:
          'Dein Monitoring-Daemon hat über 8 Stunden hinweg stündlich die CPU-Auslastung (in Prozent) eines Datenbankservers in einem Array gespeichert. Werte die Messreihe vollautomatisch aus!',
      requirements: [
        'Lege das Array int cpuLast[8] = {34, 42, 88, 91, 65, 50, 95, 28}; an und bestimme die Länge n per sizeof.',
        'Durchlaufe das Array mit einer for-Schleife und berechne Summe, Minimalwert (min) und Maximalwert (max).',
        'Zähle gleichzeitig, in wie vielen Stunden der kritische Schwellenwert von >= 85 % erreicht oder überschritten wurde.',
        'Gib Durchschnitt (als double mit %.1f %), Minimum, Maximum und die Anzahl der Alarm-Stunden aus.',
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    int cpuLast[8] = {34, 42, 88, 91, 65, 50, 95, 28};
    int n = sizeof(cpuLast) / sizeof(cpuLast[0]);

    int summe = 0;
    int minLast = cpuLast[0];
    int maxLast = cpuLast[0];
    int alarmStunden = 0;

    // TODO 1: for-Schleife ueber alle n Messwerte

    // TODO 2: Durchschnitt als double berechnen und Bericht ausgeben

    return 0;
}''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    int cpuLast[8] = {34, 42, 88, 91, 65, 50, 95, 28};
    int n = sizeof(cpuLast) / sizeof(cpuLast[0]);

    int summe = 0;
    int minLast = cpuLast[0];
    int maxLast = cpuLast[0];
    int alarmStunden = 0;

    for (int i = 0; i < n; i++) {
        summe += cpuLast[i];
        if (cpuLast[i] < minLast) {
            minLast = cpuLast[i];
        }
        if (cpuLast[i] > maxLast) {
            maxLast = cpuLast[i];
        }
        if (cpuLast[i] >= 85) {
            alarmStunden++;
        }
    }

    double schnitt = (double)summe / n;
    printf("=== CPU-Tagesauswertung (%d Messpunkte) ===\\n", n);
    printf("Durchschnitt:  %.1f %%\\n", schnitt);
    printf("Minimum / Max: %d %% / %d %%\\n", minLast, maxLast);
    printf("Alarm-Stunden (>=85%%): %d\\n", alarmStunden);
    return 0;
}''',
      solutionExplanation:
          'Wichtig ist die Initialisierung von minLast und maxLast mit dem ersten echten Array-Element cpuLast[0] (statt 0, sonst bliebe minLast fälschlich 0!). In einem einzigen Schleifendurchlauf (O(n)) werden alle vier Kennzahlen ermittelt.',
      xp: 50,
    ),
  ],
);
