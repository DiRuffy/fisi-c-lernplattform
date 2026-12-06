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
    'Erklären, warum C eine hardwareunabhängige Hochsprache ist – aber trotzdem „Ecken und Kanten“ wie Undefined Behaviour hat.',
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
        'Ecken & Kanten: Du bist selbst der Boss über den Speicher! Baust du Mist (z. B. Lesen außerhalb reservierter Grenzen), droht „Undefined Behaviour“ – unvorhersehbares Verhalten.',
      ],
      calloutType: CalloutType.funFact,
      calloutTitle: 'Wusstest du schon? Warum heißt C eigentlich „C“?',
      calloutText:
          'Ganz pragmatischer Informatiker-Humor: Der direkte Vorgänger an den Bell Labs hieß schlicht „B“! Und das Buch „The C Programming Language“ von Kernighan & Ritchie gilt bis heute als die „K&R-Bibel“.',
    ),
    TheorySection(
      title: '1.2 Vom Text zur Rakete: hello.c → hello.obj → hello.exe',
      paragraphs: [
        'Dein Computer versteht kein einziges Wort Englisch wie return oder printf. Deshalb übersetzt der Compiler deinen Text-Quellcode (Endung .c) über eine Objektdatei (.obj bzw. unter Linux .o) in eine direkt ausführbare Binärdatei (.exe bzw. Linux-Binary).',
        'Auf der Konsole erledigst du das aus dem aktuellen Verzeichnis heraus mit gcc:',
      ],
      codeExample: '''// 1. Standard-Kompilierbefehl in der Konsole:
// gcc hello.c -o hello

// 2. Profi-Befehl mit ALLEN Warnungen eingeschaltet (-Wall):
// gcc hello.c -Wall -o hello

// Hinweis: Die Reihenfolge der Optionen (-Wall und -o hello) ist egal!
// Liegt ein Leerzeichen im Dateinamen? Dann ab in Anfuehrungszeichen:
// gcc "mein programm.c" -Wall -o "mein programm"''',
      codeCaption: 'Kompilieren auf der Kommandozeile mit GCC',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: Warnungen (-Wall) sind deine besten Freunde!',
      calloutText:
          'Warnungen (Warnings) brechen das Kompilieren NICHT ab – sie sind keine harten Fehler (Errors), sondern freundliche Hinweise des Compilers wie: „Hey, bist du sicher, dass du diese Variable unbenutzt lassen wolltest?“ Bearbeite Warnungen immer sofort!',
    ),
    TheorySection(
      title: '1.3 Dein erstes lauffähiges C-Programm',
      paragraphs: [
        'Jedes C-Programm startet exakt in der Funktion main(). Oben binden wir <stdio.h> (Standard Input/Output) ein, damit wir Text auf den Bildschirm zaubern können.',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    printf("Hallo Block 125! C macht richtig Laune.\\n");
    return 0;
}''',
      codeCaption: 'hello.c – bereit für den Compiler!',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Aktuelles Verzeichnis & Semikolon!',
      calloutText:
          '1. Damit gcc hello.c funktioniert, musst du dich im Terminal auch wirklich im Ordner befinden, in dem hello.c liegt (prüfen mit ls bzw. dir)!\n2. Jede normale Anweisung in C endet mit einem Semikolon (;) – #include hingegen NIE!',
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
              'Schön wär’s! C hat bewusst Ecken und Kanten: Manuelles Speichermanagement und Undefined Behaviour gehören zu den Dingen, auf die wir achten müssen.',
        ),
        McOption(
          text: 'C-Dateien mit der Endung .c werden ohne Compiler direkt vom Webbrowser ausgeführt.',
          explanation:
              'Falsch: .c-Dateien sind reiner Text-Quellcode und müssen zuerst durch einen Compiler (z. B. gcc) in Maschinencode übersetzt werden.',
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
      codeSnippet: '''// Aktuelles Verzeichnis enthaelt: start.c
// Gesucht: gcc-Befehl mit -Wall und Ausgabedatei start''',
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
      title: 'Finde den Bug: Compiler streikt in hello.c!',
      instructions:
          'Hier hat sich ein klassischer Einsteigerfehler eingeschlichen! Klicke auf die fehlerhafte Zeile im Code und repariere sie.',
      buggyLines: [
        '#include <stdio.h>;',
        '',
        'int main(void) {',
        '    printf("Kompiliervorgang erfolgreich!\\n");',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 1,
      acceptedFixedLines: [
        '#include <stdio.h>',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    printf("Kompiliervorgang erfolgreich!\\n");
    return 0;
}''',
      hints: [
        'Tipp 1: Schau mal ganz nach oben in Zeile 1! Ist #include eine normale C-Anweisung?',
        'Tipp 2: Präprozessor-Direktiven mit # dürfen KEIN Semikolon am Ende haben! Entferne das ; in Zeile 1.',
      ],
      explanation:
          '#include <stdio.h> ist eine Direktive für den Präprozessor und keine C-Anweisung. Ein Semikolon dahinter sorgt für unnötige Warnungen („extra tokens at end of #include directive“) oder Fehler!',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'c1_ide1',
      dayNumber: 1,
      title: 'Online-IDE Challenge: Deine Visitenkarte im Terminal',
      scenario:
          'Zeit für deinen ersten echten Run im Browser-Compiler! Baue ein kleines Begrüßungsprogramm für Block 125, das mehrzeilig deinen Kurs, die Erfinder von C und die Übersetzungskette ausgibt.',
      requirements: [
        'Binde oben #include <stdio.h> ein.',
        'Gib in main() mindestens 3 Zeilen mit printf() und Zeilenumbruch \\n aus.',
        'Nenne in deiner Ausgabe „K&R“ sowie die Kette „hello.c -> hello.obj -> hello.exe“.',
        'Beende main() sauber mit return 0;.',
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    printf("=== Block 125: Grundlagen C ===\\n");
    // TODO 1: Gib eine Zeile ueber K&R (Kernighan & Ritchie) aus

    // TODO 2: Gib die Kompilier-Kette hello.c -> hello.obj -> hello.exe aus

    return 0;
}''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    printf("=== Block 125: Grundlagen C ===\\n");
    printf("Entwickelt von: Kernighan & Ritchie (K&R)\\n");
    printf("Ablauf: hello.c -> hello.obj -> hello.exe\\n");
    return 0;
}''',
      solutionExplanation:
          'Mit \\n am Ende jedes Formatstrings sorgt printf() für saubere Zeilenumbrüche, und return 0; signalisiert dem Betriebssystem eine fehlerfreie Ausführung.',
      xp: 50,
    ),
  ],
);
