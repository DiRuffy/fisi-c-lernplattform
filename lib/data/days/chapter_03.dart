import '../../models/course_models.dart';

final CourseDay chapter03 = CourseDay(
  dayNumber: 3,
  emoji: '🎙️',
  title: '3. Ein- und Ausgabe (printf & scanf)',
  subtitle: 'Formatierte Strings, die große %-Formatierer-Übersicht (%4d, %x, %.2f) & der Adressoperator &',
  fisiFocus: 'Saubere Konsolentabellen mit %4d, Hexadezimal-Werte mit %x & Tastatureingaben direkt in den RAM lesen',
  estimatedMinutes: 35,
  learningGoals: [
    'Formatierte Ausgaben mit printf() und allen Formatierer-Kürzeln aus der Übersichtstabelle sicher gestalten.',
    'Spezial-Formatierer wie %4d (Mindestbreite), %u, %lu, %hd sowie %x (Hexadezimal) und %o (Oktal) gezielt einsetzen.',
    'Kommazahlen mit %.2f runden und den wichtigen Unterschied zwischen printf("%f") und scanf("%lf") bei double kennen.',
    'Benutzereingaben über scanf("%i", &num) mithilfe des Adressoperators & fehlerfrei an den Speicherort schreiben.',
  ],
  theorySections: [
    TheorySection(
      title: '3.1 Ausgabe über printf & Übersicht der %-Formatierer-Kürzel',
      paragraphs: [
        'Mit printf() gibst du formatierte Strings aus: Jeder Formatierer beginnt mit einem Prozentzeichen (%) gefolgt von Buchstaben (und optionalen Breiten-/Nachkomma-Zahlen) und setzt das nächste übergebene Argument ein.',
        'Hier findest du die komplette Übersichtstabelle der wichtigsten %-Kürzel für unseren Kurs (noch mehr Details und Filter findest du links unter „%-Formatierer-Kürzel“!):',
      ],
      table: TheoryTable(
        headers: ['Kürzel', 'Datentyp / Bedeutung', 'Beispiel -> Ausgabe'],
        rows: [
          ['%d, %i', 'dezimale Ganzzahl (int)', 'printf("%d", -42) -> -42'],
          ['%4d', 'Ganzzahl mit min. 4 Stellen Breite', 'printf("[%4d]", 7) -> [   7]'],
          ['%u', 'unsigned int (vorzeichenlos >= 0)', 'printf("%u", 500U) -> 500'],
          ['%lu', 'unsigned long (große Zahl >= 0)', 'printf("%lu", 90000UL) -> 90000'],
          ['%hd', 'short (kleine 2-Byte-Ganzzahl)', 'printf("%hd", 12) -> 12'],
          ['%x, %o', 'Hexadezimal (Basis 16), Oktal (Basis 8)', '255 mit %x -> ff | 64 mit %o -> 100'],
          ['%f, %.2f', 'Kommazahl (mit Nachkommastellen)', '12.346 mit %.2f -> 12.35'],
          ['%c, %s', 'Einzelzeichen (\'A\'), String ("Text")', 'printf("%c | %s", \'C\', "Top")'],
          ['%p, %%', 'Pointer-Adresse im RAM, echtes %-Zeichen', 'printf("%d%%", 99) -> 99%'],
        ],
      ),
      codeExample: '''#include <stdio.h>

int main(void) {
    // 1. Kommazahl mit Suffix F (float) in double speichern:
    double messwert = 12.34F;

    // %.2f begrenzt die Ausgabe auf genau 2 Stellen nach dem Dezimalpunkt:
    printf("Der Wert von `messwert` ist %.2f\\n", messwert);

    // 2. %4d sorgt fuer mindestens 4 Zeichen Breite (fuellt links 3 Leerzeichen auf):
    printf("Rechtsbuendig mit %%4d: [%4d]\\n", 7);

    // 3. Dieselbe Zahl (255) einmal dezimal (%d) und einmal hexadezimal (%x) anzeigen:
    int farb_kanal = 255;
    printf("Dezimal: %d | Hexadezimal: %x | Oktal: %o\\n",
           farb_kanal, farb_kanal, 64);

    return 0;
}''',
      codeCaption: 'Einsatz der wichtigsten %-Formatierer mit ausführlichen Kommentaren',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: %4d (ohne Punkt) vs. %.2f (mit Punkt)!',
      calloutText:
          'Zahl OHNE Punkt (%4d) = Mindest-Gesamtbreite (super für bündige Tabellen!). Zahl MIT Punkt (%.2f) = Anzahl der Stellen NACH dem Komma/Punkt!',
    ),
    TheorySection(
      title: '3.2 Eingabe über scanf & warum das & unverzichtbar ist',
      paragraphs: [
        'Mit scanf() liest dein Programm Benutzereingaben von der Tastatur ein und legt den erhaltenen Wert direkt an einem Speicherort im Arbeitsspeicher ab.',
        'Genau dafür benötigt scanf() zwingend den Adressoperator & vor dem Variablennamen (&num = „Speicheradresse von num“)! Ohne & wüsste scanf() nicht, wohin im RAM geschrieben werden soll.',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int num = 0;          // Ganze Zahl deklarieren und sauber mit 0 vorbelegen
    double spannung = 0.0; // 8-Byte-Kommazahl vorbereiten

    // Ganzzahl einlesen: %i (oder %d) + Adressoperator & vor num!
    printf("Ganze Zahl eingeben: ");
    scanf("%i", &num);

    // WICHTIG bei double in scanf: Immer "%lf" (long float) statt "%f" nutzen!
    printf("Spannung in Volt eingeben: ");
    scanf("%lf", &spannung);

    // Bei printf uebergibst du nur die Werte selbst (KEIN & vor den Variablen!):
    printf("Eingegeben: num = %d, spannung = %.2f V\\n", num, spannung);

    return 0;
}''',
      codeCaption: 'Sicheres Zusammenspiel aus scanf (mit &) und printf (ohne &)',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Vergessenes & = Undefined Behaviour!',
      calloutText:
          'Bei printf("%d", num) willst du nur den WERT anzeigen (kein &!). Bei scanf("%i", &num) MUSS das & stehen! Fehlt es, schreibt scanf an eine Fantasie-Adresse im Speicher -> sofortiger Absturz!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'c3_mc1',
      dayNumber: 3,
      title: 'Formatierer-Tabelle sicher beherrschen',
      question:
          'Welche Kombination ordnet die Formatierer aus Kapitel 3.1 ihren Datentypen bzw. Zahlensystemen komplett richtig zu?',
      options: [
        McOption(
          text: '%u = unsigned int, %lu = unsigned long, %hd = short, %x = Hexadezimal',
          explanation:
              'Perfekt! Alle vier Zuordnungen entsprechen 1:1 der Formatierer-Tabelle unserer Übersicht.',
        ),
        McOption(
          text: '%u = Text-Unterstrich, %x = Kommazahl, %hd = Festplattengröße',
          explanation:
              'Kreativ geraten, aber falsch! %u steht für unsigned int, %x für Hexadezimal und %hd für short („half decimal“).',
        ),
        McOption(
          text: '%4d rundet eine Kommazahl auf 4 Nachkommastellen.',
          explanation:
              'Aufgepasst: %4d gibt eine dezimale Ganzzahl mit mindestens 4 Stellen Breite aus! Vier Nachkommastellen bei Kommazahlen wären %.4f.',
        ),
        McOption(
          text: '%o steht für „Output“ und gibt beliebige Texte aus.',
          explanation:
              'Falsch: %o gibt Ganzzahlen im Oktalsystem (Basis 8) aus; für Texte nutzt man %s.',
        ),
      ],
      correctIndex: 0,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'c3_mc2',
      dayNumber: 3,
      title: 'Rolle des Adressoperators & bei scanf',
      question:
          'Warum schreiben wir bei der Eingabe scanf("%i", &num); ein & vor num, bei printf("%d", num); aber nicht?',
      options: [
        McOption(
          text: 'Das & ist rein optische Dekoration und könnte bei scanf auch weggelassen werden.',
          explanation:
              'Gefährlich falsch! Lässt du das & bei scanf weg, greift C auf eine ungültige Speicheradresse zu und stürzt ab.',
        ),
        McOption(
          text: 'printf muss den Wert nur lesen; scanf hingegen muss den eingelesenen Wert an den Speicherort der Variable im RAM schreiben und benötigt dafür deren Speicheradresse (&num).',
          explanation:
              'Genau auf den Punkt gebracht! &num verrät scanf die genaue Zieladresse im Arbeitsspeicher.',
        ),
        McOption(
          text: 'Weil &num den eingegebenen Wert automatisch verdoppelt.',
          explanation:
              'Falsch: & ist der Adressoperator und verändert keinen Zahlenwert.',
        ),
        McOption(
          text: 'Weil %i ohne & nur Hexadezimalzahlen akzeptiert.',
          explanation:
              'Falsch: Jedes Einlesen einer Einzelvariable mit scanf benötigt die Zieladresse.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'c3_input1',
      dayNumber: 3,
      title: 'Output-Rätsel: Mindestbreite %4d & Hexadezimal %x',
      prompt:
          'Was gibt diese printf-Zeile exakt auf der Konsole aus? (Zähle bei %4d genau, wie viele Leerzeichen vor der 42 eingefügt werden, damit insgesamt 4 Stellen entstehen!)',
      codeSnippet: '''#include <stdio.h>

int main(void) {
    int zahl = 42;     // Zweistellige Dezimalzahl
    int hex_wert = 15; // 15 entspricht im Hex-System (0..9, a..f) dem Buchstaben f
    printf("[%4d|%x]", zahl, hex_wert); // %4d = min. 4 breit, %x = Hexadezimal
    return 0;
}''',
      placeholder: '[...|...]',
      acceptedAnswers: [
        '[  42|f]',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: "42" besteht schon aus 2 Ziffern. Damit %4d auf 4 Stellen Gesamtbreite kommt, stehen genau ZWEI Leerzeichen links vor der 42: "[  42".',
        'Tipp 2: 15 im Hexadezimalsystem ist der Kleinbuchstabe f (weil kleines %x)!',
      ],
      sampleSolution: '[  42|f]',
      explanation:
          '%4d richtet die zweistellige Zahl 42 rechtsbündig auf 4 Zeichen Breite aus ("  42"), und %x stellt die Dezimalzahl 15 als hexadezimales "f" dar.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'c3_bug1',
      dayNumber: 3,
      title: 'Finde den Bug: Speicherzugriffsfehler beim Einlesen!',
      instructions:
          'Mit -Wall schlägt gcc sofort Alarm, und beim Eintippen einer Zahl knallt das Programm weg. Klicke auf die fehlerhafte Zeile und füge das fehlende Zeichen ein!',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    int eingabe_port = 0; // Variable im RAM anlegen',
        '    printf("Port eingeben: "); // Benutzer auffordern',
        '    scanf("%i", eingabe_port); // Zahl von Tastatur lesen',
        '    printf("Port %d gespeichert!\\n", eingabe_port);',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 6,
      acceptedFixedLines: [
        'scanf("%i", &eingabe_port);',
        'scanf("%d", &eingabe_port);',
        'scanf("%i", &eingabe_port); // Zahl von Tastatur lesen',
        'scanf("%d", &eingabe_port); // Zahl von Tastatur lesen',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    int eingabe_port = 0; // Variable im RAM anlegen
    printf("Port eingeben: "); // Benutzer auffordern
    scanf("%i", &eingabe_port); // Richtig: & liefert die Speicheradresse!
    printf("Port %d gespeichert!\\n", eingabe_port);
    return 0;
}''',
      hints: [
        'Tipp 1: Vergleiche Zeile 6 mit dem Merksatz aus Kapitel 3.2!',
        'Tipp 2: Vor eingabe_port in scanf fehlt der Adressoperator &: scanf("%i", &eingabe_port);',
      ],
      explanation:
          'Ohne & übergibst du den Zahlenwert 0 statt der Speicheradresse von eingabe_port. Erst &eingabe_port zeigt scanf den gültigen Speicherort im RAM.',
      xp: 35,
    ),
    CodeLabExercise(
      id: 'c3_lab1',
      dayNumber: 3,
      title: 'Code-Labor: Zahlen-Konverter mit scanf (&) sowie %4d, %x & %.2f',
      scenario:
          'Baue direkt hier im Editor deinen eigenen Zahlen-Konverter: Lies eine Ganzzahl mit scanf und Adressoperator & ein und gib sie als 4-stellige Dezimalzahl (%4d) sowie als Hexadezimalzahl (%x) aus!',
      checkRules: [
        CodeCheckRule(
          requirementLabel: 'Ganzzahl eingabe_zahl per scanf("%i", &eingabe_zahl) oder "%d" mit & einlesen.',
          regExpPattern: r'scanf\s*\(\s*"%[id]"\s*,\s*&\s*eingabe_zahl\s*\)\s*;',
          hintIfMissing: 'Schreibe: scanf("%i", &eingabe_zahl); (mit & vor dem Namen!).',
        ),
        CodeCheckRule(
          requirementLabel: 'Ausgabe mit Mindestbreite %4d und Hexadezimal %x in printf verwenden.',
          regExpPattern: r'%4d[\s\S]*%x|%x[\s\S]*%4d',
          hintIfMissing: 'Nutze sowohl %4d als auch %x in deinen printf-Ausgaben.',
        ),
        CodeCheckRule(
          requirementLabel: 'Den Messwert messwert auf 2 Nachkommastellen gerundet mit %.2f ausgeben.',
          regExpPattern: r'%\.2f',
          hintIfMissing: 'Gib messwert mit dem Formatierer %.2f in printf aus.',
        ),
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    int eingabe_zahl = 255; // Startwert fuer unsere Simulation
    double messwert = 12.346; // Kommazahl zum Runden

    printf("Ganze Zahl eingeben: ");
    // TODO 1: Lies eingabe_zahl mit scanf und Adressoperator & ein!


    // TODO 2: Gib eingabe_zahl einmal mit %4d und einmal in Hex mit %x aus!


    // TODO 3: Gib messwert gerundet auf 2 Stellen nach dem Punkt mit %.2f aus!


    return 0;
}''',
      simulatedTerminalOutput: '''Ganze Zahl eingeben: 255
Dezimal (4 Stellen): [ 255] | Hexadezimal: ff
Messwert gerundet:   12.35

[Prozess beendet mit Exit-Code 0]''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    int eingabe_zahl = 255;   // Ganze Zahl vorbereiten
    double messwert = 12.346; // Kommazahl vorbereiten

    printf("Ganze Zahl eingeben: ");
    // &eingabe_zahl uebergibt den exakten Speicherort im RAM an scanf:
    scanf("%i", &eingabe_zahl);

    // %4d richtet auf min. 4 Zeichen aus, %x zeigt den Wert im Hex-System:
    printf("Dezimal (4 Stellen): [%4d] | Hexadezimal: %x\\n",
           eingabe_zahl, eingabe_zahl);

    // %.2f rundet 12.346 kaufmaennisch auf 2 Nachkommastellen (12.35):
    printf("Messwert gerundet:   %.2f\\n", messwert);

    return 0;
}''',
      solutionExplanation:
          'Im Speicher liegt immer dieselbe Binärzahl – allein die %-Formatierer (%4d, %x, %.2f) steuern, wie printf() die Bits für das menschliche Auge darstellt!',
      xp: 50,
    ),
  ],
);
