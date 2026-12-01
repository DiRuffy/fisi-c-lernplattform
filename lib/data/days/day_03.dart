import '../../models/course_models.dart';

final CourseDay day03 = CourseDay(
  dayNumber: 3,
  title: 'Operatoren, Ganzzahldivision & Typecasting',
  subtitle: 'Sicher rechnen, Bedingungen verknüpfen und Rundungsfallen vermeiden',
  fisiFocus: 'Bandbreiten- & Einheitenrechner (MiB/GiB), Paket-Aufteilung mit Modulo (%) & Port-Filterlogik',
  estimatedMinutes: 45,
  learningGoals: [
    'Arithmetische Operatoren (+, -, *, /) und den Modulo-Operator (%) für Restwertberechnungen gezielt einsetzen.',
    'Die Stolperfalle der Ganzzahldivision (z. B. 5 / 2 ergibt 2) erkennen und mit explizitem Typecasting ((double)) lösen.',
    'Vergleichsoperatoren (==, !=, <, >, <=, >=) sicher von der Zuweisung (=) unterscheiden.',
    'Komplexe Prüfbedingungen mit den logischen Operatoren && (UND), || (ODER) und ! (NICHT) formulieren.',
  ],
  theorySections: [
    TheorySection(
      title: '1. Arithmetik, Ganzzahldivision & Typecasting',
      paragraphs: [
        'Rechnest du in C mit zwei Ganzzahlen (int / int), führt C IMMER eine Ganzzahldivision durch und schneidet alle Nachkommastellen gnadenlos ab – selbst wenn du das Ergebnis in einer double-Variable speicherst!',
        'Um eine echte Kommadivision zu erzwingen, wandelst du mindestens einen Operanden per explizitem Typecasting mit (double) vor der Division um.',
      ],
      bulletPoints: [
        'int / int → Ganzzahldivision: 7 / 2 ergibt 3 (Nachkommateil .5 fällt weg!)',
        '(double)7 / 2 → Gleitkommadivision: 7.0 / 2 ergibt 3.5',
        'Modulo % → Liefert den ganzzahligen Divisionsrest: 7 % 2 ergibt 1 (perfekt für „gerade/ungerade“ oder Zeitumrechnung Sekunden → Minuten + Restsekunden!)',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int belegtGb = 3;
    int gesamtGb = 4;

    double falschProzent = (belegtGb / gesamtGb) * 100;          // 3 / 4 ist 0 -> 0.0%!
    double richtigProzent = ((double)belegtGb / gesamtGb) * 100; // 3.0 / 4 ist 0.75 -> 75.0%!

    int laufzeitSek = 135;
    printf("Falsch:  %.1f %%\\n", falschProzent);
    printf("Richtig: %.1f %%\\n", richtigProzent);
    printf("Uptime:  %d Min und %d Sek\\n", laufzeitSek / 60, laufzeitSek % 60);
    return 0;
}''',
      codeCaption: 'Ganzzahldivision vs. Typecasting & Modulo-Zeitberechnung',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: (double)(a / b) castet zu spät!',
      calloutText:
          'Schreibst du (double)(3 / 4), wird zuerst in der Klammer 3 / 4 als int berechnet (= 0) und erst danach die 0 in 0.0 umgewandelt! Richtig ist (double)a / b, damit a vor der Division zu double wird.',
    ),
    TheorySection(
      title: '2. Vergleichs- und Logik-Operatoren für Systemregeln',
      paragraphs: [
        'Vergleichsoperatoren liefern in C den Wahrheitswert 1 (wahr / true) oder 0 (falsch / false). Mit logischen Operatoren verknüpfst du mehrere Bedingungen – ganz wie in Firewall-Regeln oder Monitoring-Schwellenwerten:',
      ],
      bulletPoints: [
        '== (gleich) und != (ungleich) – NIEMALS mit der einfachen Zuweisung = verwechseln!',
        '&& (Logisches UND): Nur wahr, wenn BEIDE Seiten wahr sind (z. B. port >= 1 && port <= 65535).',
        '|| (Logisches ODER): Wahr, sobald MINDESTENS EINE Seite wahr ist (z. B. port == 80 || port == 443).',
        '! (Logisches NICHT): Kehrt den Wahrheitswert um (!dienstAktiv).',
      ],
      codeExample: '''#include <stdio.h>
#include <stdbool.h>

int main(void) {
    int port = 443;
    bool istGueltig = (port >= 1 && port <= 65535);
    bool istWebPort = (port == 80 || port == 443);

    printf("Gueltiger TCP/UDP-Port: %d\\n", istGueltig);
    printf("Standard-Webserver:     %d\\n", istWebPort);
    return 0;
}''',
      codeCaption: 'Prüfung von Portbereichen mit && und ||',
      calloutType: CalloutType.fisiPraxis,
      calloutTitle: 'FiSi-Praxisbezug: MTU & Paket-Fragmentierung mit Modulo',
      calloutText:
          'Bei einer Nutzlast (Payload) von 4000 Bytes und maximal 1460 Bytes pro TCP-Segment verrät dir daten / 1460 sofort die Anzahl voller Pakete (2) und daten % 1460 die Größe des letzten Restpakets (1080 Bytes)!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'd3_mc1',
      dayNumber: 3,
      title: 'Ergebnis einer Ganzzahl-Rechnung',
      question:
          'Welchen Wert hat die Variable ergebnis nach der Ausführung folgender Zeilen?',
      codeSnippet: '''int pakete = 9;
int leitungen = 2;
double ergebnis = pakete / leitungen;''',
      options: [
        McOption(
          text: '4.5',
          explanation:
              'Vorsicht Stolperfalle! Obwohl ergebnis vom Typ double ist, stehen rechts vom = zwei int-Variablen. 9 / 2 wird zuerst als Ganzzahldivision berechnet (= 4).',
        ),
        McOption(
          text: '4.0',
          explanation:
              'Richtig! Rechts wird int / int gerechnet: 9 / 2 ergibt die Ganzzahl 4. Beim Speichern in double ergebnis wird daraus 4.0.',
        ),
        McOption(
          text: '5.0',
          explanation:
              'Falsch: C rundet bei der Ganzzahldivision niemals kaufmännisch auf, sondern schneidet Nachkommastellen ab.',
        ),
        McOption(
          text: '1.0',
          explanation:
              'Falsch: 1 wäre der Divisionsrest bei Verwendung des Modulo-Operators (9 % 2), nicht bei /.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'd3_mc2',
      dayNumber: 3,
      title: 'Privilegierte System-Ports (Well-Known Ports) prüfen',
      question:
          'Welcher C-Ausdruck prüft fachlich und syntaktisch korrekt, ob eine Variable int port im gültigen Bereich der „Well-Known System Ports“ von einschließlich 1 bis einschließlich 1023 liegt?',
      options: [
        McOption(
          text: '1 <= port <= 1023',
          explanation:
              'Gefährliche C-Falle! C wertet zuerst (1 <= port) zu 0 oder 1 aus und prüft danach (0 <= 1023) bzw. (1 <= 1023) – das wäre IMMER wahr, selbst für Port 99999!',
        ),
        McOption(
          text: 'port >= 1 || port <= 1023',
          explanation:
              'Falsch: Mit ODER (||) wäre auch Port 8080 wahr (da >= 1) und auch -50 wahr (da <= 1023). Beide Grenzen müssen gleichzeitig gelten!',
        ),
        McOption(
          text: 'port >= 1 && port <= 1023',
          explanation:
              'Exakt! Beide Teilbedingungen müssen gleichzeitig erfüllt sein, daher werden sie mit dem logischen UND (&&) verknüpft.',
        ),
        McOption(
          text: 'port = 1 && port = 1023',
          explanation:
              'Falsch: Ein einzelnes = ist eine Zuweisung und kein Vergleich.',
        ),
      ],
      correctIndex: 2,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'd3_input1',
      dayNumber: 3,
      title: 'Output bestimmen: Modulo & Division kombinieren',
      prompt:
          'Was gibt das folgende C-Programm exakt auf der Konsole aus?',
      codeSnippet: '''#include <stdio.h>

int main(void) {
    int datenMb = 25;
    int blockGroesse = 8;
    printf("Bloecke: %d | Rest: %d MB", datenMb / blockGroesse, datenMb % blockGroesse);
    return 0;
}''',
      placeholder: 'Exakte Konsolenausgabe eingeben...',
      acceptedAnswers: [
        'Bloecke: 3 | Rest: 1 MB',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: Wie oft passt die 8 ganzzahlig in die 25? (3 * 8 = 24). Das ist das Ergebnis von 25 / 8.',
        'Tipp 2: Wie viel bleibt von 24 bis 25 übrig? Das ist der Divisionsrest 25 % 8.',
      ],
      sampleSolution: 'Bloecke: 3 | Rest: 1 MB',
      explanation:
          '25 / 8 ergibt in der Ganzzahldivision 3 (da 3 * 8 = 24). Der Modulo-Operator 25 % 8 liefert den verbleibenden Rest 1.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'd3_bug1',
      dayNumber: 3,
      title: 'Finde den Bug: Fehlerhafte Festplatten-Auslastung (0.0 %)',
      instructions:
          'Dieses Skript zeigt für 375 GB von 500 GB fälschlicherweise „0.0 %“ Auslastung an, weil falsch gecastet wurde. Klicke auf die fehlerhafte Berechnungszeile und korrigiere sie!',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    int belegtGb = 375;',
        '    int gesamtGb = 500;',
        '    double quote = (belegtGb / gesamtGb) * 100.0;',
        '    printf("Belegung: %.1f %%\\n", quote);',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 6,
      acceptedFixedLines: [
        'double quote = ((double)belegtGb / gesamtGb) * 100.0;',
        'double quote = (double)belegtGb / gesamtGb * 100.0;',
        'double quote = (belegtGb / (double)gesamtGb) * 100.0;',
        'double quote = ((double)belegtGb / (double)gesamtGb) * 100.0;',
        'double quote = (belegtGb * 100.0) / gesamtGb;',
        'double quote = belegtGb * 100.0 / gesamtGb;',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    int belegtGb = 375;
    int gesamtGb = 500;
    double quote = ((double)belegtGb / gesamtGb) * 100.0;
    printf("Belegung: %.1f %%\\n", quote);
    return 0;
}''',
      hints: [
        'Tipp 1: In Zeile 6 wird zuerst die Klammer (belegtGb / gesamtGb) berechnet: 375 / 500 ergibt als int-Division 0!',
        'Tipp 2: Setze (double) direkt vor belegtGb: double quote = ((double)belegtGb / gesamtGb) * 100.0;',
      ],
      explanation:
          'Da belegtGb und gesamtGb beide int sind, ergab 375 / 500 den Ganzzahlwert 0. Durch das explizite Typecasting (double)belegtGb wird eine Gleitkommadivision (375.0 / 500 = 0.75) erzwungen, was multipliziert mit 100.0 korrekt 75.0 % ergibt.',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'd3_ide1',
      dayNumber: 3,
      title: 'Praxisaufgabe: Downloadzeit- & Einheitenrechner für FiSis',
      scenario:
          'Ein Kunde fragt, wie lange das Übertragen eines Backups (in MiB) über eine Internetleitung (in Mbit/s) dauert. Achtung FiSi-Klassiker: 1 MiB = 8 Mebibit (vereinfacht Faktor 8 Bit pro Byte)!',
      requirements: [
        'Lies die Dateigröße in MiB (int dateiMib) und die Leitungsgeschwindigkeit in Mbit/s (int leitungMbits) ein (oder teste mit festen Werten wie 750 MiB und 100 Mbit/s).',
        'Berechne die Gesamtdauer in ganzen Sekunden: int gesamtSekunden = (dateiMib * 8) / leitungMbits; sowie die exakte Kommadauer per (double)-Typecast.',
        'Zerlege gesamtSekunden mithilfe von / 60 und % 60 in Minuten und Restsekunden.',
        'Gib sowohl die exakte Dauer (%.2f Sek.) als auch die Aufteilung „X Min Y Sek“ aus.',
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    int dateiMib = 750;      // gerne auch per scanf einlesen!
    int leitungMbits = 100;

    // TODO 1: Exakte Dauer in Sekunden als double berechnen (Typecast beachten!)
    double exakteSekunden = 0.0;

    // TODO 2: Ganze Sekunden, Minuten (/ 60) und Restsekunden (% 60) berechnen
    int gesamtSekunden = (dateiMib * 8) / leitungMbits;

    // TODO 3: Ergebnisse ausgeben

    return 0;
}''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    int dateiMib = 750;
    int leitungMbits = 100;

    printf("Dateigroesse in MiB eingeben: ");
    scanf("%d", &dateiMib);
    printf("Bandbreite in Mbit/s eingeben: ");
    scanf("%d", &leitungMbits);

    double exakteSekunden = (double)(dateiMib * 8) / leitungMbits;
    int gesamtSekunden = (dateiMib * 8) / leitungMbits;
    int minuten = gesamtSekunden / 60;
    int restSekunden = gesamtSekunden % 60;

    printf("Exakte Dauer: %.2f Sekunden\\n", exakteSekunden);
    printf("Gerundet:     %d Min und %d Sek\\n", minuten, restSekunden);
    return 0;
}''',
      solutionExplanation:
          'Durch (double)(dateiMib * 8) / leitungMbits erhalten wir die präzise Gleitkommadauer, während / 60 und % 60 die Ganzzahlsekunden sauber in volle Minuten und verbleibende Sekunden aufteilen.',
      xp: 50,
    ),
  ],
);
