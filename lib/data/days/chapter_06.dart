import '../../models/course_models.dart';

final CourseDay chapter06 = CourseDay(
  dayNumber: 6,
  emoji: '🧭',
  title: '6. Pointer, Stack vs. Heap & malloc()',
  subtitle: 'Speicheradressen (&), Dereferenzierung (*), Stack vs. Heap sowie dynamisches RAM mit malloc & free',
  fisiFocus: 'Warum es Pointer wirklich gibt: Dynamisches Speichermanagement im RAM & Schutz vor Memory Leaks!',
  estimatedMinutes: 45,
  learningGoals: [
    'Den Adressoperator & („Wo wohnt die Variable?“) und den Dereferenzierungsoperator * („Wert an dieser Adresse lesen/ändern“) sicher beherrschen.',
    'Den fundamentalen Unterschied zwischen Stack (automatisch, klein, schnell) und Heap (dynamisch, groß, manuell verwaltet) erklären.',
    'Dynamischen Speicher zur Laufzeit mit malloc(sizeof(...)) aus <stdlib.h> anfordern und immer gegen NULL prüfen.',
    'Reservierten Heap-Speicher sauber mit free(ptr) wieder freigeben (kein Memory Leak!) und ptr = NULL setzen.',
  ],
  theorySections: [
    TheorySection(
      title: '6.1 Das Hotelzimmer-Modell: Adressoperator (&) & Dereferenzierung (*)',
      paragraphs: [
        'Stell dir den Arbeitsspeicher (RAM) wie einen langen Hotelflur mit nummerierten Zimmern vor. Steht im Code int schatz = 42;, liegt die Zahl 42 z. B. in Zimmer 0x7ffe10.',
        'Ein Pointer (int *zeiger = &schatz;) ist ein kleiner Notizzettel, auf dem NICHT die 42 steht, sondern genau diese Zimmernummer 0x7ffe10! Zeigt ein Pointer noch nirgendwohin, initialisieren wir ihn immer sicher mit NULL.',
      ],
      bulletPoints: [
        '&schatz (Adressoperator): Holt die Speicheradresse („Zimmernummer“) von schatz.',
        'int *zeiger (Sternchen bei der Deklaration): Definiert eine Zeiger-Variable für int-Adressen.',
        '*zeiger (Dereferenzierung im Code): Springt zur gespeicherten Adresse und liest/ändert den Wert dort!',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int num = 42;       // Normale int-Variable (wohnt auf dem Stack)
    int *zeiger = &num; // Zeiger speichert die RAM-Adresse von num

    // Mit %p machen wir die echte Speicheradresse sichtbar:
    printf("Adresse im RAM:     %p\\n", (void *)zeiger);

    // *zeiger (Dereferenzierung) holt den Wert an dieser Adresse (42):
    printf("Wert ueber *zeiger: %d\\n", *zeiger);

    // Fernsteuerung: Wir schreiben ueber den Zeiger eine 100 in das Zimmer!
    *zeiger = 100;
    printf("Neuer Wert in num:  %d\\n", num); // num ist jetzt 100!

    return 0;
}''',
      codeCaption: 'Zeiger-Grundlagen Zeile für Zeile kommentiert',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Eselsbrücke: & = Adresse holen | * = Zum Zielwert springen!',
      calloutText:
          'Denk bei & an „Adresse“ (&num = Adresse von num) und bei * an das Kreuz auf der Schatzkarte (*zeiger = der Schatz am Zielort)!',
    ),
    TheorySection(
      title: '6.2 Wo wohnen deine Daten? Stack vs. Heap im Direktvergleich',
      paragraphs: [
        'Jetzt lüften wir das größte Geheimnis von C: Warum braucht man Pointer überhaupt so dringend? Weil der Arbeitsspeicher deines Programms in zwei völlig unterschiedliche Welten aufgeteilt ist – den Stack und den Heap!',
        'Alle normalen lokalen Variablen (int num = 5;) landen auf dem Stack. Doch wenn dein Server-Programm erst zur Laufzeit erfährt, wie viel Speicher es braucht (oder Daten länger leben sollen als eine einzelne Funktion), bestellst du Speicher auf dem großen Heap – und Heap-Speicher hat KEINEN Variablennamen, sondern ist NUR über einen Pointer erreichbar!',
      ],
      table: TheoryTable(
        headers: ['Eigenschaft', 'Stack (Stapelspeicher)', 'Heap (Halde / Dynamisch)'],
        rows: [
          ['Verwaltung', 'Vollautomatisch vom Compiler', 'Manuell durch dich (malloc / free)'],
          ['Größe', 'Klein & begrenzt (meist 1–8 MB)', 'Riesig (fast der gesamte freie Server-RAM)'],
          ['Tempo', 'Extrem schnell', 'Minimal langsamer (Verwaltungsaufwand)'],
          ['Lebensdauer', 'Stirbt automatisch am Ende von { ... }', 'Bleibt bestehen, bis du free(ptr) aufrufst!'],
          ['Typischer Fehler', 'Stack Overflow (zu tiefer/großer Stapel)', 'Memory Leak (free vergessen!)'],
        ],
      ),
      calloutType: CalloutType.fisiPraxis,
      calloutTitle: 'FiSi-Praxisbezug: Was ist ein „Memory Leak“ auf einem Server?',
      calloutText:
          'Fordert ein C-Hintergrunddienst in einer Schleife immer wieder Speicher auf dem Heap an, ohne ihn je freizugeben, wächst der RAM-Verbrauch Stunde um Stunde bis auf 100 % – bis das Betriebssystem den Prozess per „Out-Of-Memory (OOM) Killer“ abschießt!',
    ),
    TheorySection(
      title: '6.3 Dynamischer Speicher mit malloc() & Aufräumen mit free()',
      paragraphs: [
        'Für den Heap bindest du <stdlib.h> (Standard Library) ein. Mit malloc(anzahl_bytes) („memory allocation“) reservierst du Bytes auf dem Heap und erhältst die Startadresse als Pointer zurück (oder NULL, falls der RAM voll ist!).',
        'Sobald du den Speicher nicht mehr brauchst, gibst du ihn mit free(ptr); an das Betriebssystem zurück und setzt ptr = NULL; (damit kein „Dangling Pointer“ auf bereits freigegebenen Speicher zurückbleibt!):',
      ],
      codeExample: '''#include <stdio.h>
#include <stdlib.h> // PFLICHT-Header fuer malloc() und free()!

int main(void) {
    // 1. Auf dem Heap exakt so viele Bytes anfordern, wie ein int benoetigt (meist 4 Byte):
    int *heap_zahl = malloc(sizeof(int));

    // 2. PFLICHT-SICHERHEITSCHECK: Hat das Betriebssystem uns Speicher gegeben?
    if (heap_zahl == NULL) {
        printf("Fehler: Kein freier Arbeitsspeicher mehr verfuegbar!\\n");
        return 1; // Sauber mit Fehlercode abbrechen statt abzustuerzen!
    }

    // 3. Heap-Speicher ueber Dereferenzierung (*heap_zahl) beschreiben und lesen:
    *heap_zahl = 2026;
    printf("Wert auf dem Heap: %d (Adresse: %p)\\n",
           *heap_zahl, (void *)heap_zahl);

    // 4. AUFRAEUMEN: Reservierten Speicher wieder ans Betriebssystem zurueckgeben!
    free(heap_zahl);

    // 5. Zeiger entschärfen (verhindert versehentliches "Use-After-Free"):
    heap_zahl = NULL;

    return 0;
}''',
      codeCaption: 'Der goldene 5-Schritte-Lebenszyklus für Heap-Speicher mit malloc() & free()',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: Nach free(ptr) niemals weiter *ptr nutzen!',
      calloutText:
          'Sobald du free(heap_zahl); aufgerufen hast, gehört das „Hotelzimmer“ wieder dem Betriebssystem! Greifst du danach trotzdem noch über *heap_zahl darauf zu („Use-After-Free“), entsteht gefährliches Undefined Behaviour. Setze den Zeiger nach free() deshalb immer direkt auf NULL!',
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
              'Falsch: ptr ohne Sternchen ist der Zettel selbst – also die Speicheradresse, nicht der Wert 25!',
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
      title: 'Stack vs. Heap & Memory Leaks verstehen',
      question:
          'Welche Aussage über Stack, Heap, malloc() und free() in C ist vollkommen richtig?',
      options: [
        McOption(
          text: 'Lokale Variablen auf dem Stack muss man am Ende von main() immer manuell mit free() löschen.',
          explanation:
              'Auf keinen Fall! Stack-Variablen räumt C automatisch auf – free() darf AUSSCHLIESSLICH für Heap-Speicher aus malloc/calloc/realloc aufgerufen werden!',
        ),
        McOption(
          text: 'Speicher aus malloc() liegt auf dem Heap, bleibt bis zum Aufruf von free() reserviert und liefert NULL zurück, falls kein RAM mehr verfügbar ist.',
          explanation:
              'Exakt richtig! Auf dem Heap hast du die volle Kontrolle – inklusive der Pflicht, auf NULL zu prüfen und mit free() gegen Memory Leaks aufzuräumen.',
        ),
        McOption(
          text: 'Der Stack ist viel größer als der Heap und fasst problemlos mehrere Gigabyte große Dateien.',
          explanation:
              'Genau umgekehrt! Der Stack ist nur wenige Megabyte klein (Gefahr: Stack Overflow), während der Heap den großen freien Arbeitsspeicher nutzt.',
        ),
        McOption(
          text: 'malloc() ist in <stdio.h> definiert und setzt den reservierten Speicher garantiert immer auf 0.',
          explanation:
              'Doppelt falsch: malloc() stammt aus <stdlib.h> und lässt den Speicher uninitialisiert (zufällige Alt-Bytes)!',
        ),
      ],
      correctIndex: 1,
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
    int a = 10;    // Variable a auf dem Stack
    int b = 20;    // Variable b auf dem Stack
    int *p = &a;   // Zeiger p zeigt zuerst auf a
    *p = *p + b;   // Addiert b (20) auf den Zielwert von p (a wird 30!)
    p = &b;        // Zeiger p wechselt das Ziel und zeigt jetzt auf b
    *p = 5;        // Schreibt 5 an das neue Ziel (b wird 5!)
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
        'Tipp 2: Danach wird p auf die Adresse von b umgebogen (p = &b), und *p = 5 setzt b auf 5!',
      ],
      sampleSolution: '30-5',
      explanation:
          'Solange p auf a zeigt, erhöht *p = *p + b die Variable a auf 30. Anschließend wechselt p mit p = &b das Ziel auf b und überschreibt b durch *p = 5 mit 5 -> Ausgabe: 30-5.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'c6_bug1',
      dayNumber: 6,
      title: 'Finde den Bug: Klassisches Memory Leak auf dem Heap!',
      instructions:
          'Dieses Programm reserviert dynamisch Speicher mit malloc(), setzt am Ende den Zeiger aber einfach auf NULL, OHNE den Heap-Speicher vorher freizugeben (der Speicher ist damit verloren -> Memory Leak!). Klicke auf Zeile 12 und füge vor bzw. stattdessen den korrekten Freigabe-Befehl ein!',
      buggyLines: [
        '#include <stdio.h>',
        '#include <stdlib.h>',
        '',
        'int main(void) {',
        '    int *port_ptr = malloc(sizeof(int)); // 4 Byte auf dem Heap holen',
        '    if (port_ptr == NULL) {',
        '        return 1; // Abbruch falls RAM voll',
        '    }',
        '    *port_ptr = 443; // Wert in den Heap schreiben',
        '    printf("HTTPS-Port: %d\\n", *port_ptr);',
        '',
        '    port_ptr = 0; // BUG: Speicher wurde nicht ans OS zurueckgegeben!',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 12,
      acceptedFixedLines: [
        'free(port_ptr);',
        'free(port_ptr); port_ptr = NULL;',
      ],
      fullFixedCode: '''#include <stdio.h>
#include <stdlib.h>

int main(void) {
    int *port_ptr = malloc(sizeof(int)); // 4 Byte auf dem Heap holen
    if (port_ptr == NULL) {
        return 1; // Abbruch falls RAM voll
    }
    *port_ptr = 443; // Wert in den Heap schreiben
    printf("HTTPS-Port: %d\\n", *port_ptr);

    // Richtig: Erst Heap-Speicher mit free() freigeben, danach Zeiger auf NULL setzen!
    free(port_ptr);
    port_ptr = NULL;
    return 0;
}''',
      hints: [
        'Tipp 1: Überschreibst du port_ptr zuerst mit 0/NULL, hast du die Adresse des Heap-Blocks verloren und kannst ihn nie wieder aufräumen!',
        'Tipp 2: Mit welcher Funktion aus <stdlib.h> gibt man malloc-Speicher frei? Schreibe: free(port_ptr);',
      ],
      explanation:
          'Jedes malloc() braucht sein passendes free(port_ptr);! Überschreibt man den einzigen Zeiger vorher mit 0 oder NULL, bleibt der Block als „Memory Leak“ im RAM liegen.',
      xp: 35,
    ),
    CodeLabExercise(
      id: 'c6_lab1',
      dayNumber: 6,
      title: 'Code-Labor: Sauberer Heap-Lebenszyklus mit malloc(), NULL-Check & free()',
      scenario:
          'Trainiere das wichtigste Profi-Muster in C direkt hier im Editor: Reserviere Platz für eine double-Messgröße auf dem Heap mit malloc(sizeof(double)), sichere gegen NULL ab, weise per Dereferenzierung einen Wert zu und räume am Ende sauber mit free() auf!',
      checkRules: [
        CodeCheckRule(
          requirementLabel: 'Header #include <stdlib.h> für malloc und free eingebunden lassen.',
          regExpPattern: r'#include\s*<\s*stdlib\.h\s*>',
          hintIfMissing: 'Achte darauf, dass #include <stdlib.h> oben im Code steht.',
        ),
        CodeCheckRule(
          requirementLabel: 'Speicher für ein double per malloc(sizeof(double)) reservieren.',
          regExpPattern: r'malloc\s*\(\s*sizeof\s*\(\s*double\s*\)\s*\)',
          hintIfMissing: 'Schreibe: double *temp_ptr = malloc(sizeof(double));',
        ),
        CodeCheckRule(
          requirementLabel: 'Sicherheitsprüfung if (temp_ptr == NULL) einbauen.',
          regExpPattern: r'if\s*\(\s*(temp_ptr\s*==\s*NULL|NULL\s*==\s*temp_ptr|!\s*temp_ptr)\s*\)',
          hintIfMissing: 'Prüfe direkt nach malloc: if (temp_ptr == NULL) { return 1; }',
        ),
        CodeCheckRule(
          requirementLabel: 'Wert über *temp_ptr = ... schreiben und am Ende mit free(temp_ptr); freigeben!',
          regExpPattern: r'\*\s*temp_ptr\s*=[\s\S]*free\s*\(\s*temp_ptr\s*\)\s*;',
          hintIfMissing: 'Weise z. B. *temp_ptr = 21.5; zu und rufe am Schluss free(temp_ptr); auf.',
        ),
      ],
      starterCode: '''#include <stdio.h>
#include <stdlib.h> // Stellt malloc() und free() bereit

int main(void) {
    // TODO 1: Reserviere 8 Byte auf dem Heap fuer double *temp_ptr mit malloc(sizeof(double)):
    double *temp_ptr = NULL;

    // TODO 2: Pruefe mit if (temp_ptr == NULL), ob genug RAM vorhanden war (sonst return 1;):


    // TODO 3: Schreibe per Dereferenzierung (*temp_ptr = 21.5;) einen Messwert in den Heap
    //         und gib ihn mit printf("%.1f", *temp_ptr) aus:


    // TODO 4: Gib den Heap-Speicher mit free(temp_ptr); wieder frei (kein Memory Leak!):


    return 0;
}''',
      simulatedTerminalOutput: '''Heap-Messwert gespeichert: 21.5 Grad Celsius
Heap-Speicher sauber mit free() freigegeben!

[Prozess beendet mit Exit-Code 0 | 0 Bytes Memory Leak]''',
      solutionCode: '''#include <stdio.h>
#include <stdlib.h> // Fuer malloc() und free()

int main(void) {
    // 1. Speicher fuer genau einen double-Wert (8 Byte) auf dem Heap reservieren
    double *temp_ptr = malloc(sizeof(double));

    // 2. Pflicht-Check: Hat malloc eine gueltige Adresse geliefert?
    if (temp_ptr == NULL) {
        printf("Fehler: Speicherreservierung fehlgeschlagen!\\n");
        return 1;
    }

    // 3. Wert ueber Dereferenzierung (*) in den Heap-Block schreiben und ausgeben
    *temp_ptr = 21.5;
    printf("Heap-Messwert gespeichert: %.1f Grad Celsius\\n", *temp_ptr);

    // 4. Speicher ordentlich ans Betriebssystem zurueckgeben & Zeiger auf NULL setzen
    free(temp_ptr);
    temp_ptr = NULL;
    printf("Heap-Speicher sauber mit free() freigegeben!\\n");

    return 0;
}''',
      solutionExplanation:
          'Exakt dieses Muster (malloc -> NULL-Check -> Arbeiten mit *ptr -> free -> ptr = NULL) unterscheidet sauberen, absturzsicheren Systemcode von wackeligem Anfängercode!',
      xp: 50,
    ),
  ],
);
