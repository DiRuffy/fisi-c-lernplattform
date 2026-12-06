import '../../models/course_models.dart';

final CourseDay chapter06 = CourseDay(
  dayNumber: 6,
  emoji: '🧭',
  title: '6. Pointer – Zeiger',
  subtitle: 'Keine Angst vor dem Sternchen: Speicheradressen (&), Dereferenzierung (*) & NULL',
  fisiFocus: 'Direktnavigation im Arbeitsspeicher – das Herzstück von C für Arrays & Systemfunktionen!',
  estimatedMinutes: 40,
  learningGoals: [
    'Verstehen, warum Kapitel 6 in unserem Kurs bewusst VOR Arrays & Funktionen kommt: Ein Pointer speichert einfach eine RAM-Hausnummer!',
    'Den Adressoperator & („Wo wohnst du?“) und den Dereferenzierungsoperator * („Was liegt in diesem Zimmer?“) sicher unterscheiden.',
    'Zeiger mit passendem Zieltyp deklarieren (int *zeiger = &num;) und Adressen mit %p sichtbar machen.',
    'Ungenutzte Zeiger konsequent mit NULL absichern, um gefährliches Undefined Behaviour zu verhindern.',
  ],
  theorySections: [
    TheorySection(
      title: '6.1 Das Hotelzimmer-Modell: Was ist ein Pointer wirklich?',
      paragraphs: [
        'Viele haben Respekt vor Zeigern – dabei hast du sie in Kapitel 3 bei scanf("%i", &num) längst benutzt! Stell dir deinen Arbeitsspeicher (RAM) wie einen langen Hotelflur mit nummerierten Zimmern vor.',
        'Steht int schatz = 99;, liegt die Zahl 99 z. B. in Zimmer 0x7ffe10. Ein Pointer (int *karte = &schatz;) ist einfach ein kleiner Notizzettel, auf dem NICHT die 99 steht, sondern die Zimmernummer 0x7ffe10!',
      ],
      bulletPoints: [
        '&schatz (Adressoperator): Verrät die Haus-/Zimmernummer von schatz im RAM.',
        'int *karte (Sternchen bei der Deklaration): Sagt dem Compiler: „karte ist eine Zeiger-Variable, die auf ein int-Zimmer zeigt.“',
        '*karte (Dereferenzierung im Code): „Geh zu der Zimmernummer auf dem Zettel und schau nach (oder ändere!), welcher Wert dort liegt!“',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int num = 42;
    int *zeiger = &num; // Zettel mit der Speicheradresse von num!

    printf("Adresse im RAM (%%p):   %p\\n", (void *)zeiger);
    printf("Wert ueber *zeiger:    %d\\n", *zeiger); // Liest 42!

    // Magie: Wir aendern den Wert ueber den Zeiger!
    *zeiger = 100;
    printf("Neuer Wert von `num`:  %d\\n", num);     // num ist jetzt 100!
    return 0;
}''',
      codeCaption: 'Fernsteuerung einer Variable über ihren Zeiger (*zeiger = 100)',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Eselsbrücke: & = Adresse holen | * = Zum Ziel springen!',
      calloutText:
          'Denk bei & an „Adresse“ (&num = Adresse von num) und bei * an einen Ziel-Stern auf der Schatzkarte (*zeiger = der Schatz am Zielort selbst)!',
    ),
    TheorySection(
      title: '6.2 Sicherheitsgurt im Speicher: NULL-Pointer statt Wildwest',
      paragraphs: [
        'Was passiert, wenn du int *wilder_zeiger; ohne Startwert anlegst? Auf dem Zettel steht irgendeine zufällige Hausnummer im RAM! Schreibst du dann *wilder_zeiger = 5;, überschreibst du fremden Speicher – willkommen im schlimmsten Undefined Behaviour!',
        'Goldene C-Regel: Zeigt ein Pointer (noch) auf keine echte Variable, setze ihn sofort auf NULL (aus <stdio.h> / <stddef.h>). Auf NULL kannst du jederzeit sicher mit if (zeiger != NULL) prüfen!',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int *sicherer_ptr = NULL; // Zeigt definiert ins „Nirgendwo“

    if (sicherer_ptr != NULL) {
        printf("Wert: %d\\n", *sicherer_ptr);
    } else {
        printf("Stopp! Zeiger ist NULL – kein Absturz riskiert.\\n");
    }
    return 0;
}''',
      codeCaption: 'Lebensversicherung gegen Abstürze: Initialisierung mit NULL & Vorab-Check',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Zieltyp muss passen!',
      calloutText:
          'Ein int * darf nur auf eine int-Variable zeigen, ein double * nur auf ein double! Denn beim Dereferenzieren (*ptr) muss C genau wissen, ob am Zielort 4 Bytes (int) oder 8 Bytes (double) gelesen werden müssen.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'c6_mc1',
      dayNumber: 6,
      title: 'Zettel vs. Zimmerinhalt unterscheiden',
      question:
          'Gegeben sei int messwert = 25; und int *ptr = &messwert;. Welcher Ausdruck liefert die Zahl 25?',
      options: [
        McOption(
          text: 'ptr',
          explanation:
              'Falsch: ptr ohne Sternchen ist der Zettel selbst – also die Speicheradresse (z. B. 0x7ffd...), nicht der Wert 25!',
        ),
        McOption(
          text: '*ptr',
          explanation:
              'Volltreffer! Das Sternchen dereferenziert den Zeiger, geht zur gespeicherten Adresse und holt dort den Wert 25 ab.',
        ),
        McOption(
          text: '&messwert',
          explanation:
              'Falsch: &messwert liefert ebenfalls die Speicheradresse von messwert.',
        ),
        McOption(
          text: '&ptr',
          explanation:
              'Falsch: &ptr wäre sogar die Speicheradresse der Zeigervariable selbst!',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'c6_mc2',
      dayNumber: 6,
      title: 'Warum initialisiert man freie Zeiger mit NULL?',
      question:
          'Welchen großen Vorteil hat int *daten_ptr = NULL; gegenüber einem uninitialisierten int *daten_ptr;?',
      options: [
        McOption(
          text: 'Ein uninitialisierter Zeiger zeigt auf eine zufällige Müll-Adresse; mit NULL ist er eindeutig als „leer“ markiert und lässt sich per if (daten_ptr != NULL) sicher abfragen.',
          explanation:
              'Exakt! Einen zufälligen Müll-Zeiger kann kein if-Check der Welt erkennen – NULL hingegen schon!',
        ),
        McOption(
          text: 'NULL sorgt dafür, dass man *daten_ptr = 99; jederzeit gefahrlos ausführen darf.',
          explanation:
              'Vorsicht! Einen NULL-Zeiger darf man NICHT dereferenzieren (*daten_ptr knallt bei NULL sofort) – NULL dient gerade dazu, vorher per if zu prüfen!',
        ),
        McOption(
          text: 'NULL halbiert die Größe des Pointers im Arbeitsspeicher.',
          explanation:
              'Falsch: Auf einem 64-Bit-System ist jede Zeigervariable immer 8 Byte groß, egal ob NULL oder gültige Adresse.',
        ),
        McOption(
          text: 'Es gibt keinen Unterschied, C setzt lokale Zeiger immer von allein auf NULL.',
          explanation:
              'Falsch: Lokale Variablen enthalten in C ohne explizite Zuweisung unvorhersehbare Zufallsbits!',
        ),
      ],
      correctIndex: 0,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'c6_input1',
      dayNumber: 6,
      title: 'Pointer-Spürsinn: Wer ändert hier wen?',
      prompt:
          'Verfolge die Zeiger-Spur im Kopf: Was gibt dieses Programm exakt auf der Konsole aus?',
      codeSnippet: '''#include <stdio.h>

int main(void) {
    int a = 10;
    int b = 20;
    int *p = &a;
    *p = *p + b;
    p = &b;
    *p = 5;
    printf("%d-%d", a, b);
    return 0;
}''',
      placeholder: '...-...',
      acceptedAnswers: [
        '30-5',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: Zuerst zeigt p auf a. *p = *p + b rechnet also a = 10 + 20 = 30!',
        'Tipp 2: Danach wird der Zettel p umgebogen auf die Adresse von b (p = &b), und *p = 5 setzt b auf 5!',
      ],
      sampleSolution: '30-5',
      explanation:
          'Solange p auf a zeigt, erhöht *p = *p + b die Variable a auf 30. Anschließend wechselt p mit p = &b das Ziel auf b und überschreibt b durch *p = 5 mit 5 -> Ausgabe: 30-5.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'c6_bug1',
      dayNumber: 6,
      title: 'Finde den Bug: Zeiger bekommt Zahl statt Hausnummer!',
      instructions:
          'Hier wollte jemand einen Zeiger auf pegel_db anlegen, hat aber die Zahl 80 als Speicheradresse eingetragen (Absturz-Garantie!). Klicke auf die fehlerhafte Zeile und korrigiere sie.',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    int pegel_db = 80;',
        '    int *pegel_ptr = pegel_db;',
        '    printf("Signalpegel: %d dB\\n", *pegel_ptr);',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 5,
      acceptedFixedLines: [
        'int *pegel_ptr = &pegel_db;',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    int pegel_db = 80;
    int *pegel_ptr = &pegel_db;
    printf("Signalpegel: %d dB\\n", *pegel_ptr);
    return 0;
}''',
      hints: [
        'Tipp 1: Ein Pointer speichert keine nackte int-Zahl wie 80, sondern die ADRESSE von pegel_db!',
        'Tipp 2: Setze in Zeile 5 den Adressoperator & vor pegel_db: int *pegel_ptr = &pegel_db;',
      ],
      explanation:
          'Ohne & würde pegel_ptr auf die geschützte Speicheradresse 0x50 (= 80) zeigen. Mit &pegel_db speichert der Zeiger die echte RAM-Adresse der Variable.',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'c6_ide1',
      dayNumber: 6,
      title: 'Online-IDE Challenge: RAM-Detektiv – Adressen live sichtbar machen',
      scenario:
          'Mach das Unsichtbare sichtbar! Schreibe ein kleines Experiment in der Online-IDE, das zwei int-Variablen anlegt, ihre echten Hexadezimal-Adressen im RAM mit %p ausgibt und dann über einen einzigen Zeiger nacheinander beide Variablen verändert.',
      requirements: [
        'Deklariere int server_a = 10; und int server_b = 20;.',
        'Lege einen Zeiger int *aktiv_ptr = &server_a; an und gib Adresse ((void *)aktiv_ptr mit %p) sowie Wert (*aktiv_ptr) aus.',
        'Verdopple den Wert über *aktiv_ptr *= 2;, biege aktiv_ptr dann auf &server_b um und erhöhe auch diesen Wert über den Zeiger um +5.',
        'Gib am Ende server_a und server_b direkt aus, um den Beweis zu sehen!',
      ],
      starterCode: '''#include <stdio.h>

int main(void) {
    int server_a = 10;
    int server_b = 20;

    // TODO 1: Zeiger int *aktiv_ptr auf server_a richten, Adresse (%p) & Wert ausgeben

    // TODO 2: Wert ueber *aktiv_ptr verdoppeln, dann auf &server_b umbiegen und +5 rechnen

    printf("Endstand -> server_a: %d | server_b: %d\\n", server_a, server_b);
    return 0;
}''',
      solutionCode: '''#include <stdio.h>

int main(void) {
    int server_a = 10;
    int server_b = 20;

    int *aktiv_ptr = &server_a;
    printf("server_a wohnt an Adresse %p (Startwert: %d)\\n",
           (void *)aktiv_ptr, *aktiv_ptr);
    *aktiv_ptr *= 2;

    aktiv_ptr = &server_b;
    printf("server_b wohnt an Adresse %p (Startwert: %d)\\n",
           (void *)aktiv_ptr, *aktiv_ptr);
    *aktiv_ptr += 5;

    printf("Endstand -> server_a: %d | server_b: %d\\n", server_a, server_b);
    return 0;
}''',
      solutionExplanation:
          'Wenn du auf die ausgegebenen %p-Adressen schaust, liegen server_a und server_b auf dem Stack oft exakt 4 Bytes (= sizeof(int)) nebeneinander! Und über denselben Zeiger konntest du beide Originale fernsteuern.',
      xp: 50,
    ),
  ],
);
