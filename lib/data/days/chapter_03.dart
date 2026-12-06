import '../../models/course_models.dart';

final CourseDay chapter03 = CourseDay(
  dayNumber: 3,
  emoji: '🎙️',
  title: '3. Ein- und Ausgabe (printf & scanf)',
  subtitle: 'Formatierte Strings, die komplette Formatierer-Tabelle (%4d, %x, %.2f) & der Adressoperator &',
  fisiFocus: 'Saubere Konsolentabellen mit %4d, Hexadezimal-Werte mit %x & Tastatureingaben direkt in den RAM lesen',
  estimatedMinutes: 35,
  learningGoals: [
    'Formatierte Ausgaben mit printf() und allen wichtigen Formatierern aus Kapitel 3.1 gestalten.',
    'Spezial-Formatierer wie %4d (Mindestbreite), %u, %lu, %hd sowie %x (Hexadezimal) und %o (Oktal) gezielt einsetzen.',
    'Kommazahlen mit %.2f auf die gewünschte Nachkommastellenzahl formatieren.',
    'Benutzereingaben über scanf("%i", &num) bzw. scanf("%d", &num) mithilfe des Adressoperators & fehlerfrei einlesen.',
  ],
  theorySections: [
    TheorySection(
      title: '3.1 Formatierte Ausgabe über printf & die Formatierer-Tabelle',
      paragraphs: [
        'Mit printf() gibst du formatierte Strings aus: Überall dort, wo ein %-Formatierer im Text steht, setzt C das nächste übergebene Argument ein.',
        'In Kapitel 3.1 unserer Übersicht stehen besonders nützliche Formatierer, mit denen du Zahlen rechtsbündig ausrichten oder sogar direkt ins Hexadezimal- oder Oktalsystem übersetzen kannst:',
      ],
      bulletPoints: [
        '%d (oder %i) → Dezimale Ganzzahl (int) | %4d → Dezimalzahl mit mindestens 4 Stellen Breite (füllt links mit Leerzeichen auf – genial für Tabellen!)',
        '%u → Vorzeichenlose Ganzzahl (unsigned int) | %lu → Große vorzeichenlose Zahl (unsigned long)',
        '%hd → Kurze Ganzzahl (short)',
        '%x → Hexadezimal (Basis 16, z. B. 255 wird zu ff) | %o → Oktal (Basis 8, wie bei Linux-Dateirechten 755!)',
        '%f, %.2f → Kommazahl (float / double) mit exakter Anzahl Nachkommastellen nach dem Punkt',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    double messwert = 12.34F;
    int farbe_rot = 255;

    printf("Der Wert von `messwert` ist %.2f\\n", messwert);
    printf("Tabellen-Ausrichtung mit %%4d: [%4d]\\n", 7);   // -> [   7]
    printf("255 in Hexadezimal (%%x):      %x\\n", farbe_rot); // -> ff
    printf("64 in Oktal (%%o):             %o\\n", 64);        // -> 100
    return 0;
}''',
      codeCaption: 'Praxiseinsatz der Formatierer aus der Übersichtstabelle',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: %4d für Spaltenbreite vs. %.2f für Nachkommastellen!',
      calloutText:
          'Steht die Zahl OHNE Punkt vor dem Buchstaben (%4d), bestimmt sie die Mindest-Gesamtbreite (4 Zeichen breit). Steht ein PUNKT davor (%.2f), bestimmt sie die Stellen NACH dem Dezimalpunkt!',
    ),
    TheorySection(
      title: '3.2 Eingabe über scanf & warum das & lebenswichtig ist',
      paragraphs: [
        'Damit dein Programm nicht jedes Mal mit denselben festen Zahlen rechnet, liest scanf() Tastatureingaben des Nutzers ein und legt den Wert direkt am Speicherort deiner Variable im RAM ab.',
        'Genau dafür braucht scanf() zwingend den Adressoperator & („Kaufmanns-Und“) vor dem Variablennamen – sonst wüsste scanf() gar nicht, in welches „Briefkastenfach“ im Arbeitsspeicher die Zahl gelegt werden soll!',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int num = 0;

    printf("Bitte eine ganze Zahl eingeben: ");
    scanf("%i", &num); // %i oder %d liest Ganzzahl an die Adresse &num!

    printf("Der eingegebene Wert ist %d\\n", num);
    return 0;
}''',
      codeCaption: 'Klassische Konsoleneingabe mit scanf("%i", &num)',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Vergessenes & = Sofort-Absturz!',
      calloutText:
          'Bei printf("%d", num) übergibst du nur den WERT (kein &!). Bei scanf("%i", &num) MUSS das & stehen! Fehlt es bei scanf, landet deine Eingabe irgendwo im fremden Speicher -> „Undefined Behaviour“ bzw. sofortiger Programmabsturz!',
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
              'Gefährlich falsch! Lässt du das & bei scanf weg, greift C auf eine ungültige Speicheradresse zu und stürzt meistens sofort ab.',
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
              'Falsch: Auch Hex- oder Kommazahlen benötigen bei scanf immer die Zieladresse.',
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
    int zahl = 42;
    int hex_wert = 15;
    printf("[%4d|%x]", zahl, hex_wert);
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
        'Tipp 2: Was ist 15 im Hexadezimalsystem (0-9, a=10, b=11, c=12, d=13, e=14, f=15)? Kleinbuchstabe f (weil kleines %x)!',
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
          'Der Compiler mit -Wall schlägt sofort Alarm, und beim Eintippen einer Zahl knallt das Programm weg. Klicke auf die fehlerhafte Zeile und füge das entscheidende Zeichen ein!',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    int eingabe_port = 0;',
        '    printf("Port eingeben: ");',
        '    scanf("%i", eingabe_port);',
        '    printf("Port %d gespeichert!\\n", eingabe_port);',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 6,
      acceptedFixedLines: [
        'scanf("%i", &eingabe_port);',
        'scanf("%d", &eingabe_port);',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    int eingabe_port = 0;
    printf("Port eingeben: ");
    scanf("%i", &eingabe_port);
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
    IdePracticeExercise(
      id: 'c3_ide1',
      dayNumber: 3,
      title: 'Online-IDE Challenge: Dein Zahlen-Konverter (Dezimal, Hex & Oktal)',
      scenario:
          'Als Systemintegrator begegnen dir Zahlen ständig in verschiedenen Darstellungen (IPv6/MACs in Hexadezimal, Linux-chmod-Rechte in Oktal). Baue einen universellen Zahlen-Umrechner mit scanf und printf!',
      requirements: [
        'Lies eine positive Ganzzahl int eingabe_zahl = 0; über scanf("%i", &eingabe_zahl); ein.',
        'Gib dieselbe Zahl formatiert als 4-stellige Dezimalzahl (%4d), als Hexadezimalzahl (%x) und als Oktalzahl (%o) aus.',
        'Lies zusätzlich einen double messwert mit scanf("%lf", &messwert) ein und gib ihn gerundet auf 2 Stellen (%.2f) aus.',
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    int eingabe_zahl = 0;
    double messwert = 0.0;

    printf("Ganze Zahl eingeben (z.B. 255): ");
    // TODO 1: eingabe_zahl mit scanf und & einlesen

    printf("Kommazahl eingeben (z.B. 12.3456): ");
    // TODO 2: messwert mit scanf("%lf", &messwert) einlesen

    // TODO 3: Tabelle mit %4d, %x, %o und %.2f ausgeben

    return 0;
}''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    int eingabe_zahl = 0;
    double messwert = 0.0;

    printf("Ganze Zahl eingeben (z.B. 255): ");
    scanf("%i", &eingabe_zahl);

    printf("Kommazahl eingeben (z.B. 12.3456): ");
    scanf("%lf", &messwert);

    printf("\\n=== Formatierer-Ausgabe ===\\n");
    printf("Dezimal (min. 4 Stellen): %4d\\n", eingabe_zahl);
    printf("Hexadezimal (Basis 16):   0x%x\\n", eingabe_zahl);
    printf("Oktal (Basis 8):          0%o\\n", eingabe_zahl);
    printf("Messwert gerundet:        %.2f\\n", messwert);
    return 0;
}''',
      solutionExplanation:
          'Das Tolle an printf: Im Speicher liegt eingabe_zahl immer als dieselbe Binärzahl – allein die Formatierer %4d, %x und %o entscheiden, in welchem Zahlensystem sie auf dem Bildschirm erscheint!',
      xp: 50,
    ),
  ],
);
