import '../../models/course_models.dart';

final CourseDay chapter01 = CourseDay(
  dayNumber: 1,
  emoji: '⚙️',
  title: '1. Axiomatik des Programmablaufs',
  subtitle: 'K&R, Hochsprache vs. Assembler, Undefined Behaviour & Kompilieren mit gcc',
  fisiFocus: 'Vom Quellcode hello.c über hello.obj zur ausführbaren hello.exe – inklusive -Wall!',
  estimatedMinutes: 30,
  learningGoals: [
    'Die wichtigsten Merkmale von C nennen (Brian Kernighan & Dennis Ritchie „K&R“, prozedural, kompiliert, Systemsoftware).',
    'Erklären, warum C eine hardwareunabhängige Hochsprache ist – aber „Ecken und Kanten“ wie Undefined Behaviour hat.',
    'Die Übersetzungskette hello.c → hello.obj → hello.exe verstehen.',
    'Programme sicher mit gcc hello.c -Wall -o hello kompilieren und Compiler-Warnungen richtig einordnen.',
  ],
  theorySections: [
    TheorySection(
      title: '1.1 Was macht C eigentlich so legendär? („K&R“)',
      paragraphs: [
        'Willkommen in Block 125! Die Sprache C wurde Anfang der 1970er-Jahre von Brian Kernighan und Dennis Ritchie (kurz „K&R“) entwickelt, um das Betriebssystem UNIX zu programmieren. Bis heute läuft fast die halbe IT-Welt auf C: Linux-Kernel, Windows-Kernkomponenten, Router-Firmware und Datenbanken.',
        'Im Gegensatz zu kryptischem Assembler-Code (der nur auf genau einem CPU-Typ läuft) ist C eine echte Hochsprache: Dein Quellcode in einer .c-Textdatei ist unabhängig von der konkreten Hardware!',
      ],
      bulletPoints: [
        'Prozedural & schlank: Überschaubare Anzahl an Sprachelementen – kein unnötiger Ballast!',
        'Kompilierte Sprache: Es gibt verschiedene Compiler, z. B. cc bzw. gcc aus der GNU Compiler Collection (GCC).',
        'Maximale Performance: Extrem nah an der Hardware und deshalb der Goldstandard für Systemsoftware.',
        'Ecken & Kanten: Du bist selbst der Boss über den Speicher! Baust du Mist (z. B. vergessenes free() oder Lesen außerhalb reservierter Grenzen), droht „Undefined Behaviour“ – unvorhersehbares Verhalten.',
      ],
      calloutType: CalloutType.funFact,
      calloutTitle: 'Wusstest du schon? Warum heißt C eigentlich „C“?',
      calloutText:
          'Ganz pragmatischer Informatiker-Humor: Der direkte Vorgänger an den Bell Labs hieß schlicht „B“! Und das Buch „The C Programming Language“ von Kernighan & Ritchie gilt bis heute als die „K&R-Bibel“.',
    ),
    TheorySection(
      title: '1.2 Vom Text zur Rakete: hello.c → hello.obj → hello.exe',
      paragraphs: [
        'Dein Prozessor versteht kein einziges Wort Englisch wie return oder printf. Deshalb übersetzt der Compiler deinen Text-Quellcode (Endung .c) über eine Objektdatei (.obj bzw. unter Linux .o) in eine direkt ausführbare Binärdatei (.exe bzw. Linux-Binary).',
        'Auf der Konsole erledigst du das aus dem aktuellen Verzeichnis heraus mit gcc:',
      ],
      codeExample: '''// 1. Standard-Befehl: Uebersetzt hello.c zur ausfuehrbaren Datei "hello" (.exe)
//    Wichtig: Die Datei hello.c muss dafuer im aktuellen Verzeichnis liegen!
gcc hello.c -o hello

// 2. Profi-Befehl: Schaltet mit -Wall ALLE wichtigen Compiler-Warnungen ein!
//    Die Reihenfolge von -Wall und -o <datei> ist dabei voellig egal:
gcc hello.c -Wall -o hello

// 3. Sonderfall Leerzeichen im Dateinamen -> immer in Anfuehrungszeichen setzen:
gcc "mein programm.c" -Wall -o "mein programm"''',
      codeCaption: 'Kompilieren auf der Kommandozeile mit GCC',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: Warnungen (-Wall) sind deine besten Freunde!',
      calloutText:
          'Warnungen (Warnings) brechen das Kompilieren NICHT ab – sie sind keine harten Fehler (Errors), sondern freundliche Hinweise des Compilers wie: „Hey, bist du sicher, dass das so stimmt?“ Bearbeite Warnungen immer sofort!',
    ),
    TheorySection(
      title: '1.3 Dein erstes vollständig kommentiertes C-Programm',
      paragraphs: [
        'Jedes C-Programm startet exakt in der Funktion main(). Ganz oben binden wir <stdio.h> (Standard Input/Output) ein, damit der Compiler die Ausgabefunktion printf() kennt.',
      ],
      codeExample: '''// Präprozessor-Direktive: Bindet die Standard-Ein-/Ausgabe-Bibliothek ein (KEIN Semikolon!)
#include <stdio.h>

// Hauptfunktion main(): Genau hier startet das Betriebssystem unser Programm
int main(void) {
    // printf() gibt Text auf dem Bildschirm aus; \\n sorgt fuer einen Zeilenumbruch
    printf("Hallo Block 125!\\n");

    // Eine zweite Zeile direkt darunter ausgeben
    printf("Kompilierte C-Programme sind pfeilschnell!\\n");

    // return 0; meldet ans Betriebssystem: "Programm fehlerfrei beendet!"
    return 0;
}''',
      codeCaption: 'hello.c – Zeile für Zeile erklärt',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Aktuelles Verzeichnis & Semikolon!',
      calloutText:
          '1. Damit gcc hello.c funktioniert, musst du dich im Terminal wirklich im Ordner befinden, in dem hello.c liegt!\n2. Jede normale Anweisung in C endet mit einem Semikolon (;) – Präprozessor-Zeilen mit # (wie #include) hingegen NIE!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'c1_mc1',
      dayNumber: 1,
      title: 'Merkmale der Sprache C & K&R',
      question:
          'Welche Aussage über die Programmiersprache C trifft laut der Kurs-Übersicht zu?',
      options: [
        McOption(
          text: 'C ist eine Hardware-spezifische Assembler-Sprache, die auf jedem Prozessor komplett neu geschrieben werden muss.',
          explanation:
              'Falsch: Genau im Gegensatz zu Assembler ist C eine Hochsprache – der Quellcode ist unabhängig von der vorliegenden Hardware!',
        ),
        McOption(
          text: 'C wurde von Brian Kernighan und Dennis Ritchie („K&R“) entwickelt, ist prozedural, kompiliert und besonders stark für Systemsoftware.',
          explanation:
              'Volltreffer! K&R schufen eine kompakte, prozedurale und pfeilschnelle kompilierte Hochsprache.',
        ),
        McOption(
          text: 'C verhindert automatisch jedes Speicherproblem, sodass „Undefined Behaviour“ unmöglich ist.',
          explanation:
              'Schön wär’s! C hat bewusst Ecken und Kanten: Manuelles Speichermanagement und Undefined Behaviour erfordern sauberes Arbeiten.',
        ),
        McOption(
          text: 'C-Dateien mit der Endung .c werden ohne Compiler direkt ausgeführt.',
          explanation:
              'Falsch: .c-Dateien sind reiner Text-Quellcode und müssen zuerst durch einen Compiler (z. B. gcc) übersetzt werden.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'c1_mc2',
      dayNumber: 1,
      title: 'Was bewirkt das Flag -Wall beim Kompilieren?',
      question:
          'Du kompilierst dein Programm mit gcc hello.c -Wall -o hello. Welche Bedeutung hat die Option -Wall?',
      options: [
        McOption(
          text: 'Sie aktiviert eine Netzwerk-Firewall für das fertige Programm.',
          explanation:
              'Netter Wortwitz („Wall“), aber nein: -Wall steht für „Warn all“ (alle wichtigen Compiler-Warnungen einschalten)!',
        ),
        McOption(
          text: 'Sie schaltet alle wichtigen Compiler-Warnungen ein – das sind freundliche Anmerkungen (keine harten Fehler), die man möglichst beheben sollte.',
          explanation:
              'Exakt! Warnungen weisen frühzeitig auf verdächtige Stellen im Code hin, bevor zur Laufzeit Bugs entstehen.',
        ),
        McOption(
          text: 'Sie muss zwingend vor hello.c stehen, sonst stürzt gcc mit Syntaxfehler ab.',
          explanation:
              'Falsch: Die Reihenfolge von Optionen wie -o hello und -Wall beim Aufruf von gcc ist unwichtig!',
        ),
        McOption(
          text: 'Sie löscht die Quellcode-Datei hello.c nach erfolgreichem Übersetzen.',
          explanation:
              'Zum Glück nicht! Dein Quellcode hello.c bleibt selbstverständlich erhalten.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'c1_input1',
      dayNumber: 1,
      title: 'Konsolenbefehl zum Kompilieren mit Warnungen',
      prompt:
          'Schreibe den Konsolenbefehl auf, mit dem du die Datei start.c mithilfe von gcc inklusive aller Warnungen (-Wall) zur Ausgabedatei start kompilierst:',
      codeSnippet: '''// Aktuelles Verzeichnis enthaelt die Quellcode-Datei: start.c
// Gesucht: Der passende gcc-Befehl inkl. -Wall und -o start''',
      placeholder: 'gcc ...',
      acceptedAnswers: [
        'gcc start.c -Wall -o start',
        'gcc -Wall start.c -o start',
        'gcc -Wall -o start start.c',
        'gcc -o start -Wall start.c',
        'gcc start.c -o start -Wall',
        'gcc -o start start.c -Wall',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: Du brauchst vier Bausteine: gcc, die Quelldatei start.c, das Warnungs-Flag -Wall und -o start.',
        'Tipp 2: Wie im Skript gelernt, ist die Reihenfolge von -Wall und -o start egal – z. B.: gcc start.c -Wall -o start',
      ],
      sampleSolution: 'gcc start.c -Wall -o start',
      explanation:
          'gcc übersetzt start.c über den Zwischenschritt Objektcode in die ausführbare Datei start (-o start) und prüft dank -Wall direkt auf typische Stolperfallen.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'c1_bug1',
      dayNumber: 1,
      title: 'Finde den Bug: Compiler meckert schon in Zeile 1!',
      instructions:
          'Hier hat sich ein typischer Einsteigerfehler eingeschlichen! Klicke auf die fehlerhafte Zeile im Code und repariere sie.',
      buggyLines: [
        '#include <stdio.h>; // Bibliothek fuer printf einbinden',
        '',
        'int main(void) { // Startpunkt des Programms',
        '    printf("Kompiliervorgang erfolgreich!\\n"); // Text ausgeben',
        '    return 0; // Erfolgscode 0 ans Betriebssystem melden',
        '}',
      ],
      buggyLineNumber: 1,
      acceptedFixedLines: [
        '#include <stdio.h>',
        '#include <stdio.h> // Bibliothek fuer printf einbinden',
      ],
      fullFixedCode: '''// Richtig: Präprozessor-Direktiven mit # haben NIEMALS ein Semikolon am Ende!
#include <stdio.h>

int main(void) { // Startpunkt des Programms
    printf("Kompiliervorgang erfolgreich!\\n"); // Text ausgeben
    return 0; // Erfolgscode 0 ans Betriebssystem melden
}''',
      hints: [
        'Tipp 1: Schau ganz nach oben in Zeile 1! Ist #include eine normale C-Anweisung?',
        'Tipp 2: Präprozessor-Direktiven mit # dürfen KEIN Semikolon am Ende haben! Schreibe einfach: #include <stdio.h>',
      ],
      explanation:
          '#include <stdio.h> ist eine Direktive für den Präprozessor und keine C-Anweisung. Ein Semikolon dahinter löst sofort Warnungen bzw. Folgefehler aus!',
      xp: 35,
    ),
    CodeLabExercise(
      id: 'c1_lab1',
      dayNumber: 1,
      title: 'Code-Labor: Dein erstes komplettes C-Programm direkt im Browser!',
      scenario:
          'Schreibe direkt hier im integrierten Editor dein Begrüßungsprogramm für Block 125! Sobald alle Bausteine stimmen, führt die App deinen Code im integrierten Terminal aus.',
      checkRules: [
        CodeCheckRule(
          requirementLabel: 'Standard-Bibliothek #include <stdio.h> ganz oben einbinden (ohne Semikolon).',
          regExpPattern: r'#include\s*<\s*stdio\.h\s*>',
          hintIfMissing: 'Ergänze ganz oben die Zeile: #include <stdio.h>',
        ),
        CodeCheckRule(
          requirementLabel: 'Hauptfunktion int main(void) { ... } definieren.',
          regExpPattern: r'int\s+main\s*\(\s*(void)?\s*\)\s*\{',
          hintIfMissing: 'Starte deine Hauptfunktion mit: int main(void) {',
        ),
        CodeCheckRule(
          requirementLabel: 'Mit printf(...) einen Text inklusive Zeilenumbruch \\n und Semikolon ausgeben (nenne darin z. B. K&R).',
          regExpPattern: r'printf\s*\(\s*".*\\n.*"\s*\)\s*;',
          hintIfMissing: 'Nutze z. B.: printf("Entwickelt von K&R\\n"); (achte auf \\n und ; am Ende!).',
        ),
        CodeCheckRule(
          requirementLabel: 'Programm sauber mit return 0; abschließen.',
          regExpPattern: r'return\s+0\s*;',
          hintIfMissing: 'Schreibe vor die schließende Klammer }: return 0;',
        ),
      ],
      starterCode: '''// 1. Binde hier die Ein-/Ausgabe-Bibliothek <stdio.h> ein:
#include <stdio.h>

// 2. Einstiegspunkt des C-Programms:
int main(void) {
    // Erste Begruessungszeile ist schon fertig:
    printf("=== Block 125: Grundlagen C ===\\n");

    // TODO: Fuege eine weitere printf-Zeile mit \\n ueber K&R hinzu!


    // TODO: Beende main() sauber mit dem Exit-Code 0!

}''',
      simulatedTerminalOutput: '''=== Block 125: Grundlagen C ===
Entwickelt von: Kernighan & Ritchie (K&R)
Ablauf: hello.c -> hello.obj -> hello.exe

[Prozess beendet mit Exit-Code 0]''',
      solutionCode: '''// Standard-Header fuer printf() einbinden (ohne Semikolon!)
#include <stdio.h>

// Hauptfunktion: Hier beginnt die Ausfuehrung
int main(void) {
    // Ueberschrift mit Zeilenumbruch \\n ausgeben
    printf("=== Block 125: Grundlagen C ===\\n");

    // Infos zu den Erfindern und zum Kompiliervorgang ausgeben
    printf("Entwickelt von: Kernighan & Ritchie (K&R)\\n");
    printf("Ablauf: hello.c -> hello.obj -> hello.exe\\n");

    // 0 an das Betriebssystem zurueckgeben (= alles fehlerfrei!)
    return 0;
}''',
      solutionExplanation:
          'Perfekter Grundaufbau jedes C-Programms: #include <stdio.h> oben, int main(void) als Startpunkt, mit Semikolon abgeschlossene printf()-Aufrufe und return 0; am Schluss.',
      xp: 50,
    ),
  ],
);
