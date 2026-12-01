import '../../models/course_models.dart';

final CourseDay day02 = CourseDay(
  dayNumber: 2,
  title: 'Variablen, Datentypen, sizeof & Eingabe',
  subtitle: 'Speichergrößen verstehen, Überläufe vermeiden und Benutzereingaben lesen',
  fisiFocus: 'RAM-Verbrauch in Bytes, Portnummern-Bereiche (0–65535) & sichere Eingabe mit fgets()',
  estimatedMinutes: 50,
  learningGoals: [
    'Variablen mit passenden elementaren Datentypen (int, long, float, double, char, bool) deklarieren und initialisieren.',
    'Mit dem Operator sizeof den exakten Speicherbedarf in Bytes ermitteln und Wertebereichs-Überläufe (Integer Overflow) erkennen.',
    'Zahlenwerte interaktiv mit scanf() und dem Adressoperator & einlesen.',
    'Den Unterschied zwischen scanf() und der puffersicheren Texteingabe mit fgets() erklären.',
  ],
  theorySections: [
    TheorySection(
      title: '1. Statische Typisierung & Datentypen im RAM',
      paragraphs: [
        'C ist statisch typisiert: Jede Variable reserviert einen festen Bereich im Arbeitsspeicher (RAM) und muss vor der ersten Nutzung mit ihrem Datentyp deklariert werden.',
        'Für Wahrheitswerte (true / false) bindest du in modernem C (ab C99) den Header <stdbool.h> ein. Ohne Initialisierung enthält eine lokale Variable in C zufälligen „Speichermüll“ (Garbage Value), der vorher an dieser RAM-Stelle lag!',
      ],
      bulletPoints: [
        'char (1 Byte = 8 Bit): Einzelnes ASCII-Zeichen (\'A\') oder kleine Ganzzahl (-128 bis 127).',
        'int (meist 4 Byte = 32 Bit): Ganze Zahlen von ca. -2,14 Mrd. bis +2,14 Mrd.',
        'long / long long (4 bzw. 8 Byte): Große Ganzzahlen, z. B. Dateigrößen in Bytes oder Zeitstempel.',
        'float (4 Byte, ~6–7 Stellen Genauigkeit) & double (8 Byte, ~15 Stellen Genauigkeit): Gleitkommazahlen (Standardempfehlung: double!).',
        'bool (aus <stdbool.h>, 1 Byte): Speichert true (1) oder false (0).',
      ],
      codeExample: '''#include <stdio.h>
#include <stdbool.h>

int main(void) {
    int port = 443;
    long trafficBytes = 1073741824L; // 1 GiB
    double latenzMs = 4.38;
    char protokollKuerzel = 'T';     // TCP
    bool dienstAktiv = true;

    printf("Port %d (%c) aktiv=%d | Latenz: %.2f ms\\n",
           port, protokollKuerzel, dienstAktiv, latenzMs);
    printf("Traffic: %ld Bytes\\n", trafficBytes);
    return 0;
}''',
      codeCaption: 'Sauber initialisierte Variablen verschiedener C-Datentypen',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Nicht initialisierte Variablen!',
      calloutText:
          'Schreibst du nur int fehlerZaehler; ohne = 0;, steht kein automatischer Startwert 0 darin, sondern ein zufälliger alter RAM-Wert (z. B. -842150451). Initialisiere lokale Variablen deshalb IMMER direkt bei der Deklaration!',
    ),
    TheorySection(
      title: '2. Speicherbedarf prüfen mit sizeof & Wertebereiche',
      paragraphs: [
        'Die exakte Größe von Datentypen wie int oder long kann je nach Prozessorarchitektur (32-Bit-Mikrocontroller vs. 64-Bit-Linux-Server) variieren. Mit dem Operator sizeof(typ) fragst du zur Compilezeit ab, wie viele Bytes ein Typ oder eine Variable belegt.',
        'Für das Ergebnis von sizeof (Datentyp size_t) nutzt man in printf() den Format-Spezifizierer %zu.',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    printf("char:   %zu Byte\\n", sizeof(char));
    printf("int:    %zu Bytes\\n", sizeof(int));
    printf("double: %zu Bytes\\n", sizeof(double));
    return 0;
}''',
      codeCaption: 'Abfrage der Speichergrößen auf der Zielplattform mit sizeof',
      calloutType: CalloutType.fisiPraxis,
      calloutTitle: 'FiSi-Praxisbezug: Integer Overflow im Netzwerk & Monitoring',
      calloutText:
          'Ein klassischer 32-Bit-int fasst maximal 2.147.483.647 (~2,14 GB). Zählst du damit den Netzwerk-Traffic eines Gigabit-Switches in Bytes, läuft die Zahl nach wenigen Sekunden ins Negative über (Integer Overflow)! Für große Byte-Zähler nutzt man deshalb 64-Bit-Typen wie long long oder uint64_t.',
    ),
    TheorySection(
      title: '3. Benutzereingaben mit scanf() und fgets()',
      paragraphs: [
        'Mit scanf() liest du formatierte Werte von der Tastatur (stdin) ein. Damit scanf() den eingelesenen Wert direkt in den Speicherplatz deiner Variable schreiben kann, musst du den Adressoperator & vor den Variablennamen setzen!',
        'Für ganze Textzeilen (z. B. Hostnamen oder Log-Kommentare mit Leerzeichen) ist fgets() die sichere Wahl, weil du dort eine exakte maximale Zeichenanzahl angibst und so gefährliche Speicherüberläufe (Buffer Overflows) verhinderst.',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int zielPort = 0;
    char hostname[64];

    printf("Hostname eingeben: ");
    fgets(hostname, sizeof(hostname), stdin); // Sicher: liest max. 63 Zeichen + '\\0'

    printf("Ziel-Port eingeben: ");
    scanf("%d", &zielPort); // WICHTIG: & uebergibt die Speicheradresse von zielPort!

    printf("Pruefe Port %d auf Zielsystem %s", zielPort, hostname);
    return 0;
}''',
      codeCaption: 'Sichere Kombination aus fgets() für Text und scanf() mit & für Zahlen',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Vergessenes & bei scanf() & %lf bei double',
      calloutText:
          '1. Fehlt das & bei scanf("%d", zielPort);, greift das Programm auf eine falsche Speicheradresse zu und stürzt sofort mit einem „Segmentation fault“ ab!\n2. Beim Einlesen eines double mit scanf() musst du zwingend %lf (long float) statt %f verwenden!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'd2_mc1',
      dayNumber: 2,
      title: 'Passender Datentyp für großen Datei-Download',
      question:
          'Du schreibst ein Backup-Tool in C, das die exakte Größe eines 25 GB großen Server-Images in einzelnen Bytes speichern soll. Welcher Datentyp verhindert auf allen gängigen Systemen zuverlässig einen Überlauf?',
      options: [
        McOption(
          text: 'char',
          explanation:
              'Falsch: Ein char speichert nur 1 Byte (-128 bis 127 bzw. 0 bis 255).',
        ),
        McOption(
          text: 'int',
          explanation:
              'Vorsicht Falle: Ein 32-Bit-int endet bei ca. 2,14 Milliarden Bytes (~2 GB). Bei 25 GB käme es sofort zum Integer Overflow!',
        ),
        McOption(
          text: 'bool',
          explanation:
              'Falsch: bool speichert lediglich die Wahrheitswerte true (1) oder false (0).',
        ),
        McOption(
          text: 'long long',
          explanation:
              'Richtig! long long garantiert mindestens 64 Bit (bis ca. 9 Trillionen Bytes) und speichert 25 GB in Bytes mühelos.',
        ),
      ],
      correctIndex: 3,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'd2_mc2',
      dayNumber: 2,
      title: 'Warum fgets() statt unbegrenztem scanf("%s", ...)?',
      question:
          'Warum gilt fgets(puffer, sizeof(puffer), stdin) in der IT-Sicherheit als deutlich sicherer als ein einfaches scanf("%s", puffer)?',
      options: [
        McOption(
          text: 'Weil fgets() automatisch alle Eingaben mit AES-256 verschlüsselt.',
          explanation:
              'Falsch: fgets() liest lediglich Zeichen von einem Eingabestrom, ohne jegliche Kryptografie.',
        ),
        McOption(
          text: 'Weil fgets() die maximale Puffergröße beachtet (Schutz vor Buffer Overflows) und auch Leerzeichen in einer Zeile mitliest.',
          explanation:
              'Exakt! Durch Übergabe von sizeof(puffer) liest fgets() niemals über das Array-Ende hinaus und bricht – anders als %s – nicht beim ersten Leerzeichen ab.',
        ),
        McOption(
          text: 'Weil scanf() unter Linux generell nicht mehr existiert.',
          explanation:
              'Falsch: scanf() ist weiterhin fester Bestandteil von <stdio.h> und für kontrollierte Zahleneingaben (oder mit Längenbegrenzung) nutzbar.',
        ),
        McOption(
          text: 'Weil fgets() doppelt so wenig RAM für int-Variablen benötigt.',
          explanation:
              'Falsch: fgets() liest Text in ein char-Array und ändert nichts an der Größe von int-Variablen.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'd2_input1',
      dayNumber: 2,
      title: 'Lückentext: Kommazahl vom Typ double einlesen',
      prompt:
          'Ergänze die komplette fehlende scanf-Anweisung (inkl. Semikolon), um die Variable double cpuTemp; über die Tastatur einzulesen:',
      codeSnippet: '''double cpuTemp = 0.0;
printf("Aktuelle CPU-Temperatur eingeben: ");
// Deine Zeile hier:''',
      placeholder: 'scanf(...);',
      acceptedAnswers: [
        'scanf("%lf", &cpuTemp);',
      ],
      caseSensitive: true,
      normalizeCWhitespace: true,
      hints: [
        'Tipp 1: Für den Datentyp double verlangt scanf() den Format-Spezifizierer "%lf" (nicht nur "%f").',
        'Tipp 2: Vergiss nicht den Adressoperator & direkt vor cpuTemp und das Semikolon am Ende: scanf("%lf", &cpuTemp);',
      ],
      sampleSolution: 'scanf("%lf", &cpuTemp);',
      explanation:
          'Bei scanf() benötigt double zwingend "%lf" (long float), damit 8 Bytes korrekt beschrieben werden. Zudem übergibt &cpuTemp die benötigte Speicheradresse.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'd2_bug1',
      dayNumber: 2,
      title: 'Finde den Bug: Absturz (Segfault) bei der VLAN-Eingabe',
      instructions:
          'Beim Ausführen stürzt dieses Programm sofort nach dem Eintippen der VLAN-ID ab. Klicke auf die fehlerhafte Zeile und korrigiere sie!',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    int vlanId = 1;',
        '    printf("Bitte VLAN-ID eingeben: ");',
        '    scanf("%d", vlanId);',
        '    printf("Konfiguriere VLAN %d...\\n", vlanId);',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 6,
      acceptedFixedLines: [
        'scanf("%d", &vlanId);',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    int vlanId = 1;
    printf("Bitte VLAN-ID eingeben: ");
    scanf("%d", &vlanId);
    printf("Konfiguriere VLAN %d...\\n", vlanId);
    return 0;
}''',
      hints: [
        'Tipp 1: Woher weiß scanf(), an welche Adresse im Arbeitsspeicher die Zahl geschrieben werden soll?',
        'Tipp 2: Vor dem Variablennamen vlanId in Zeile 6 fehlt der Adressoperator &.',
      ],
      explanation:
          'Ohne das Kaufmanns-Und (&vlanId) übergibst du den Wert 1 statt der Speicheradresse. scanf() versucht dann, in die geschützte Speicheradresse 0x1 zu schreiben, was das Betriebssystem sofort mit einem Segmentation Fault abbricht.',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'd2_ide1',
      dayNumber: 2,
      title: 'Praxisaufgabe: Speicher-Diagnose & Port-Konfigurator',
      scenario:
          'Schreibe ein kleines Diagnose-Skript in C, das zunächst die Byte-Größen von int, long und double auf der Plattform ausgibt und anschließend vom Administrator eine Portnummer sowie ein Antwortzeit-Limit (double) einliest.',
      requirements: [
        'Gib mit sizeof() und %zu die Speichergrößen von int, long und double in Bytes aus.',
        'Deklariere und initialisiere int dienstPort = 0; und double maxLatenz = 0.0;.',
        'Lies beide Werte nacheinander mit scanf() korrekt über die Konsole ein (achte auf & und %lf!).',
        'Gib zur Kontrolle beide eingelesenen Werte sauber formatiert wieder aus.',
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    printf("=== Plattform-Speichercheck ===\\n");
    // TODO 1: Gib sizeof(int), sizeof(long) und sizeof(double) mit %zu aus

    int dienstPort = 0;
    double maxLatenz = 0.0;

    // TODO 2: dienstPort per scanf einlesen
    printf("Portnummer eingeben: ");

    // TODO 3: maxLatenz (in ms) per scanf einlesen
    printf("Max. Latenz in ms eingeben: ");

    // TODO 4: Kontrollausgabe
    
    return 0;
}''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    printf("=== Plattform-Speichercheck ===\\n");
    printf("Groesse int:    %zu Bytes\\n", sizeof(int));
    printf("Groesse long:   %zu Bytes\\n", sizeof(long));
    printf("Groesse double: %zu Bytes\\n\\n", sizeof(double));

    int dienstPort = 0;
    double maxLatenz = 0.0;

    printf("Portnummer eingeben: ");
    scanf("%d", &dienstPort);

    printf("Max. Latenz in ms eingeben: ");
    scanf("%lf", &maxLatenz);

    printf("Ueberwachung aktiv: Port %d (Limit: %.2f ms)\\n", dienstPort, maxLatenz);
    return 0;
}''',
      solutionExplanation:
          'sizeof liefert einen Wert vom Typ size_t (%zu). Beim Einlesen per scanf wird für int "%d" mit &dienstPort und für double "%lf" mit &maxLatenz genutzt; bei der Ausgabe mit printf genügt für double "%.2f".',
      xp: 50,
    ),
  ],
);
