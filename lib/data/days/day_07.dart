import '../../models/course_models.dart';

final CourseDay day07 = CourseDay(
  dayNumber: 7,
  title: 'Mehrdatei-Projekte & Header-Dateien',
  subtitle: 'Professionelle C-Projektstruktur mit .h-Schnittstellen, .c-Modulen & Include-Guards',
  fisiFocus: 'Wie echte Linux-/Open-Source-Projekte aufgebaut und mit gcc gemeinsam kompiliert werden',
  estimatedMinutes: 45,
  learningGoals: [
    'Die Aufgabenverteilung zwischen Header-Dateien (.h) und Quellcodedateien (.c) erklären.',
    'System-Header (<stdio.h>) und eigene Projekt-Header ("netzwerk.h") beim #include-Befehl unterscheiden.',
    'Include-Guards (#ifndef, #define, #endif) korrekt einsetzen, um Mehrfach-Einbindungen zu verhindern.',
    'Den passenden gcc-Befehl zum Kompilieren und Linken mehrerer .c-Dateien auf der Linux-Shell formulieren.',
  ],
  theorySections: [
    TheorySection(
      title: '1. Schnittstelle (.h) vs. Implementierung (.c)',
      paragraphs: [
        'In realen Projekten schreibt niemand 10.000 Zeilen C-Code in eine einzige main.c! Stattdessen teilt man Fachbereiche in Module auf – z. B. netzwerk.h / netzwerk.c und logger.h / logger.c.',
        'Merke dir die goldene Aufteilung:',
      ],
      bulletPoints: [
        'Header-Datei (.h): Enthält NUR das „Inhaltsverzeichnis“ (Funktionsprototypen, Konstanten mit #define, Datentyp-Definitionen) – also WAS das Modul kann.',
        'Quellcodedatei (.c): Enthält den eigentlichen Programmcode der Funktionen – also WIE es intern umgesetzt ist.',
        '#include <stdio.h> (spitze Klammern): Sucht im System-Include-Pfad des Compilers (/usr/include).',
        '#include "netzwerk.h" (Anführungszeichen): Sucht zuerst im aktuellen Projektordner!',
      ],
      codeExample: '''// --- Datei: netzwerk.h ---
#ifndef NETZWERK_H
#define NETZWERK_H

int istPrivatPort(int port);

#endif

// --- Datei: netzwerk.c ---
#include "netzwerk.h"

int istPrivatPort(int port) {
    return (port >= 49152 && port <= 65535);
}

// --- Datei: main.c ---
#include <stdio.h>
#include "netzwerk.h"

int main(void) {
    printf("Port 50000 privat? %d\\n", istPrivatPort(50000));
    return 0;
}''',
      codeCaption: 'Klassisches Drei-Dateien-Projekt aus Header, Modul-Implementierung und main.c',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: NIEMALS #include "netzwerk.c" schreiben!',
      calloutText:
          'Binde per #include ausschließlich .h-Header-Dateien ein – niemals .c-Dateien! Würdest du eine .c-Datei in mehreren Modulen inkludieren, bekäme der Linker doppelte Funktionsdefinitionen („multiple definition of ...“).',
    ),
    TheorySection(
      title: '2. Include-Guards & Kompilieren mehrerer Dateien mit gcc',
      paragraphs: [
        'Wenn Header A und Header B beide einen gemeinsamen Header config.h einbinden, würde dessen Inhalt ohne Schutz doppelt in dieselbe Übersetzungseinheit kopiert werden. Genau das verhindert der sogenannte Include-Guard aus #ifndef, #define und #endif!',
        'Beim Kompilieren übergibst du gcc alle .c-Dateien (NICHT die .h-Dateien, denn die werden über #include automatisch gefunden!):',
      ],
      codeExample: '''// Direktes Kompilieren & Linken aller .c-Module zu einer Programmdatei:
// gcc -Wall -Wextra main.c netzwerk.c logger.c -o monitor_tool

// Oder zweistufig (wie in Makefiles ueblich - spart Zeit bei grossen Projekten!):
// gcc -c main.c -o main.o
// gcc -c netzwerk.c -o netzwerk.o
// gcc main.o netzwerk.o -o monitor_tool''',
      codeCaption: 'Übersetzen von Mehrdatei-Projekten auf der Linux-Kommandozeile',
      calloutType: CalloutType.fisiPraxis,
      calloutTitle: 'FiSi-Praxisbezug: Quellcode-Pakete unter Linux bauen (make)',
      calloutText:
          'Wenn du als Admin ein C-Tool aus dem Quellcode installierst (make && sudo make install), führt das Tool „make“ im Hintergrund genau diese getrennten gcc -c Befehle aus, damit bei Änderungen nur die betroffene .c-Datei neu übersetzt werden muss.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'd7_mc1',
      dayNumber: 7,
      title: 'Spitze Klammern vs. Anführungszeichen bei #include',
      question:
          'Worin unterscheidet sich #include "firewall.h" von #include <stdio.h>?',
      options: [
        McOption(
          text: 'Anführungszeichen weisen den Präprozessor an, zuerst im eigenen Projektverzeichnis nach der Header-Datei zu suchen, bevor Systempfade durchsucht werden.',
          explanation:
              'Richtig! Eigene Projekt-Header bindet man mit "..." ein, Standard- und Systembibliotheken mit <...>.',
        ),
        McOption(
          text: 'Anführungszeichen sind nur unter Windows erlaubt, spitze Klammern nur unter Linux.',
          explanation:
              'Falsch: Beide Schreibweisen sind plattformübergreifender ANSI/ISO-C-Standard.',
        ),
        McOption(
          text: '#include "firewall.h" kompiliert die Datei erst zur Laufzeit nach.',
          explanation:
              'Falsch: Jede #include-Direktive wird vor dem eigentlichen Kompilieren vom Präprozessor verarbeitet.',
        ),
        McOption(
          text: 'Es gibt keinerlei Unterschied.',
          explanation:
              'Falsch: Die Suchreihenfolge der Verzeichnisse unterscheidet sich gezielt zwischen lokalem Projektordner und System-Include-Pfaden.',
        ),
      ],
      correctIndex: 0,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'd7_mc2',
      dayNumber: 7,
      title: 'Zweck von Include-Guards (#ifndef / #define / #endif)',
      question:
          'Welches konkrete Problem lösen Include-Guards in einer Header-Datei wie sensor.h?',
      options: [
        McOption(
          text: 'Sie schützen den Quellcode mit einem Passwort vor unbefugtem Lesen.',
          explanation:
              'Falsch: Präprozessor-Direktiven bieten keinen Zugriffsschutz.',
        ),
        McOption(
          text: 'Sie verhindern Compilerfehler durch doppelte Deklarationen, falls dieselbe Header-Datei über verschachtelte #include-Aufrufe mehrfach in eine .c-Datei eingebunden wird.',
          explanation:
              'Exakt! Beim ersten Einbinden wird das Makro (z. B. SENSOR_H) definiert; bei jedem weiteren Einbinden in derselben Übersetzungseinheit überspringt #ifndef den kompletten Inhalt.',
        ),
        McOption(
          text: 'Sie sorgen dafür, dass Speicherlecks im RAM automatisch bereinigt werden.',
          explanation:
              'Falsch: Include-Guards wirken ausschließlich zur Compilezeit im Präprozessor.',
        ),
        McOption(
          text: 'Sie ersetzen die main()-Funktion in Bibliotheken.',
          explanation:
              'Falsch: Jedes ausführbare Programm benötigt weiterhin genau eine main()-Funktion.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'd7_input1',
      dayNumber: 7,
      title: 'Lückentext: Include-Guard vervollständigen',
      prompt:
          'Welche Präprozessor-Zeile fehlt in Zeile 2 direkt unter #ifndef LOGGER_H, damit der Include-Guard wirksam aktiviert wird?',
      codeSnippet: '''#ifndef LOGGER_H
// Welche Zeile fehlt genau hier?

void schreibeLog(int fehlerCode);

#endif''',
      placeholder: '#define ...',
      acceptedAnswers: [
        '#define LOGGER_H',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: #ifndef prüft „if not defined LOGGER_H“. Damit diese Prüfung beim zweiten Mal fehlschlägt, muss das Symbol jetzt definiert werden!',
        'Tipp 2: Nutze die Direktive #define gefolgt vom exakten Namen LOGGER_H (ohne Semikolon!).',
      ],
      sampleSolution: '#define LOGGER_H',
      explanation:
          'Nach #ifndef LOGGER_H setzt #define LOGGER_H das Präprozessor-Symbol. Wird die Datei erneut inkludiert, ist LOGGER_H bereits definiert und der Block bis #endif wird sauber übersprungen.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'd7_bug1',
      dayNumber: 7,
      title: 'Finde den Bug: Linker-Fehler „multiple definition“ durch falsches #include',
      instructions:
          'In dieser main.c wurde ein typischer Anfängerfehler beim Einbinden des eigenen Moduls rechner gemacht, der bei Mehrdatei-Projekten zu Linker-Fehlern führt. Klicke auf die fehlerhafte Zeile und korrigiere sie!',
      buggyLines: [
        '#include <stdio.h>',
        '#include "rechner.c"',
        '',
        'int main(void) {',
        '    printf("Summe: %d\\n", addiere(10, 20));',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 2,
      acceptedFixedLines: [
        '#include "rechner.h"',
      ],
      fullFixedCode: '''#include <stdio.h>
#include "rechner.h"

int main(void) {
    printf("Summe: %d\\n", addiere(10, 20));
    return 0;
}''',
      hints: [
        'Tipp 1: Schau dir die Dateiendung in Zeile 2 genau an!',
        'Tipp 2: Per #include bindet man immer nur die Header-Datei (.h) ein, niemals die Implementierungsdatei (.c)!',
      ],
      explanation:
          'In Zeile 2 stand #include "rechner.c" statt #include "rechner.h". Beim gemeinsamen Kompilieren (gcc main.c rechner.c) wäre die Funktion addiere() dadurch doppelt vorhanden und der Linker bricht ab.',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'd7_ide1',
      dayNumber: 7,
      title: 'Praxisaufgabe: Saubere Header-Architektur simulieren & testen',
      scenario:
          'In einer einzelnen Online-IDE-Datei kannst du die Trennung aus Header-Schnittstelle (Konstanten per #define + Funktionsprototypen) und Modul-Implementierung direkt üben, sodass du den Code später 1:1 auf subnet.h, subnet.c und main.c aufteilen kannst.',
      requirements: [
        'Definiere oben mit #define STANDARD_MTU 1500 und #define IP_TCP_HEADER 40 zwei Modul-Konstanten.',
        'Deklariere darunter die Prototypen int berechneMss(int mtu); (Maximum Segment Size = MTU minus Header) und int istStandardMtu(int mtu);.',
        'Rufe beide Funktionen in main() für die Werte 1500 (Ethernet) und 1492 (PPPoE-DSL) auf und gib die nutzbare TCP-Nutzlast (MSS) aus.',
        'Implementiere beide Funktionen sauber unterhalb von main().',
      ],
      starterCode: '''#include <stdio.h>

// === Teil 1: Entspricht spaeter deiner "subnet.h" ===
#define STANDARD_MTU 1500
#define IP_TCP_HEADER 40

// TODO 1: Funktionsprototypen fuer berechneMss und istStandardMtu deklarieren


// === Teil 2: Entspricht deiner "main.c" ===
int main(void) {
    // TODO 2: Teste MTU 1500 (Ethernet) und MTU 1492 (PPPoE) und gib die MSS aus

    return 0;
}

// === Teil 3: Entspricht deiner "subnet.c" ===
// TODO 3: Funktionsdefinitionen implementieren
''',
      solutionCode: '''#include <stdio.h>

// === Teil 1: Schnittstelle (entspricht subnet.h mit Include-Guard) ===
#ifndef SUBNET_H
#define SUBNET_H

#define STANDARD_MTU 1500
#define IP_TCP_HEADER 40

int berechneMss(int mtu);
int istStandardMtu(int mtu);

#endif

// === Teil 2: Hauptprogramm (entspricht main.c) ===
int main(void) {
    int ethernetMtu = 1500;
    int pppoeMtu = 1492;

    printf("Ethernet MTU %d (Standard=%d) -> TCP-MSS: %d Bytes\\n",
           ethernetMtu, istStandardMtu(ethernetMtu), berechneMss(ethernetMtu));
    printf("PPPoE    MTU %d (Standard=%d) -> TCP-MSS: %d Bytes\\n",
           pppoeMtu, istStandardMtu(pppoeMtu), berechneMss(pppoeMtu));
    return 0;
}

// === Teil 3: Modul-Implementierung (entspricht subnet.c) ===
int berechneMss(int mtu) {
    return mtu - IP_TCP_HEADER;
}

int istStandardMtu(int mtu) {
    return mtu == STANDARD_MTU;
}''',
      solutionExplanation:
          'Die Struktur zeigt exakt, wie der C-Präprozessor arbeitet: Wenn main.c später #include "subnet.h" aufruft, setzt der Präprozessor genau den oberen Schnittstellenblock an diese Stelle ein.',
      xp: 50,
    ),
  ],
);
