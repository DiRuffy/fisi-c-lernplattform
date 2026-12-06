import '../../models/course_models.dart';

final CourseDay chapter07 = CourseDay(
  dayNumber: 7,
  emoji: '📚',
  title: '7. Arrays und Strings',
  subtitle: '0-Index, Array-Pointer-Bezug, dynamische Heap-Arrays mit malloc & Strings mit \'\\0\'',
  fisiFocus: 'Feste Stack-Arrays vs. dynamische Heap-Arrays, Out-of-Bounds-Schutz & <string.h>',
  estimatedMinutes: 40,
  learningGoals: [
    'Statische Arrays auf dem Stack anlegen und sicher mit Index 0 bis n-1 in Schleifen durchlaufen.',
    'Die Brücke zu Kapitel 6 schlagen: Warum ein Array-Name wie ein Pointer wirkt – und wie man mit malloc(anzahl * sizeof(int)) dynamische Arrays auf dem Heap baut!',
    'Verstehen, dass C-Strings ganz normale char-Arrays mit einem unsichtbaren Stopp-Nullbyte \'\\0\' am Ende sind.',
    'Strings mithilfe von strlen() und strcmp(a, b) == 0 aus <string.h> fehlerfrei auswerten.',
  ],
  theorySections: [
    TheorySection(
      title: '7.1 Statische Stack-Arrays vs. Dynamische Heap-Arrays (malloc)',
      paragraphs: [
        'Ein Array speichert mehrere Elemente DESSELBEN Datentyps direkt hintereinander im RAM. Gezählt wird in C ausnahmslos ab Index 0! Ein Array int werte[4] besitzt also nur die Plätze 0, 1, 2 und 3.',
        'Und hier greift unser Wissen aus Kapitel 6 perfekt ineinander: Der Array-Name werte zeigt direkt auf das erste Element (&werte[0])! Deshalb kannst du mit malloc(anzahl * sizeof(int)) sogar auf dem Heap zur Laufzeit ein beliebig großes Array reservieren und ganz bequem mit der gewohnten Klammer-Schreibweise dyn_werte[i] benutzen!',
      ],
      codeExample: '''#include <stdio.h>
#include <stdlib.h> // Fuer dynamische Heap-Arrays mit malloc / free

int main(void) {
    // VARIANTE A: Festes Array auf dem Stack (4 * 4 = 16 Byte, automatisches Aufraeumen)
    int latenzen_ms[4] = {12, 8, 25, 15};

    // Elementanzahl bei lokalen Stack-Arrays berechnen (Gesamtbytes / Bytes pro Element):
    int anzahl = (int)(sizeof(latenzen_ms) / sizeof(latenzen_ms[0]));

    // Wichtig: Schleife startet bei 0 und laeuft mit < anzahl (stoppt bei Index 3!):
    for (int i = 0; i < anzahl; i++) {
        printf("Stack-Messung [%d]: %2d ms\\n", i, latenzen_ms[i]);
    }

    // VARIANTE B: Dynamisches Array auf dem Heap (Groesse erst zur Laufzeit bestimmt!)
    int n = 3; // Koennte auch per scanf vom Benutzer eingegeben werden!
    int *heap_liste = malloc(n * sizeof(int)); // Platz fuer n int-Werte auf dem Heap!

    if (heap_liste != NULL) {
        heap_liste[0] = 100; // Genau dieselbe [i]-Schreibweise wie beim normalen Array!
        heap_liste[1] = 200;
        heap_liste[2] = 300;
        printf("Heap-Element [1]: %d\\n", heap_liste[1]);

        free(heap_liste);  // Komplettes Heap-Array wieder freigeben!
        heap_liste = NULL; // Zeiger absichern
    }

    return 0;
}''',
      codeCaption: 'Direktvergleich: Statisches Array auf dem Stack vs. Dynamisches Array auf dem Heap',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Undefined Behaviour: Out-of-Bounds & sizeof bei Pointern!',
      calloutText:
          '1. Greifst du bei einem 4er-Array auf Index 4 zu, liest/überschreibst du fremden Speicher (Out-of-Bounds)!\n2. Den Trick sizeof(arr)/sizeof(arr[0]) kannst du NUR bei echten Stack-Arrays nutzen – bei int *heap_liste liefert sizeof(heap_liste) nur die Größe des Pointers selbst (8 Byte)!',
    ),
    TheorySection(
      title: '7.2 Strings in C: char-Arrays mit Geheimagent \'\\0\'',
      paragraphs: [
        'In C gibt es keinen eigenen Datentyp „string“! Eine Zeichenkette ist ein char-Array, dessen Ende durch das unsichtbare Nullbyte \'\\0\' (Zahlenwert 0) markiert wird.',
        'Deshalb benötigt das Wort "Admin" (5 sichtbare Buchstaben) im RAM mindestens 6 Bytes Platz! Für die Arbeit mit Strings bindest du <string.h> ein:',
      ],
      bulletPoints: [
        'strlen(text): Zählt die sichtbaren Zeichen OHNE das \'\\0\' am Ende.',
        'strcmp(a, b) == 0: Vergleicht zwei Strings Buchstabe für Buchstabe – gibt 0 zurück, wenn beide exakt gleich sind! (Niemals a == b nutzen, das vergleicht nur Adressen!)',
      ],
      codeExample: '''#include <stdio.h>
#include <string.h> // Stellt strlen() und strcmp() bereit

int main(void) {
    // 32 Bytes Puffer (reicht fuer bis zu 31 sichtbare Zeichen + 1 Nullbyte '\\0'):
    char host_name[32] = "srv_labor_01";

    // %s gibt Zeichen ab der Startadresse aus, bis es auf '\\0' trifft:
    printf("Host:   %s\\n", host_name);

    // strlen() zaehlt die sichtbaren Buchstaben (hier 12):
    printf("Laenge: %d Zeichen\\n", (int)strlen(host_name));

    // Inhaltsvergleich zweier Strings IMMER mit strcmp(...) == 0:
    if (strcmp(host_name, "srv_labor_01") == 0) {
        printf("Labor-Server erfolgreich identifiziert!\\n");
    }

    return 0;
}''',
      codeCaption: 'Sichere String-Verarbeitung mit Nullbyte-Reserve, strlen() und strcmp()',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: Immer +1 Byte für das Nullbyte \'\\0\' einplanen!',
      calloutText:
          'Soll ein char-Array maximal 10 sichtbare Zeichen speichern, deklariere mindestens char wort[11]; – sonst hat das lebenswichtige Stoppschild \'\\0\' keinen Platz mehr!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'c7_mc1',
      dayNumber: 7,
      title: 'Array-Grenzen & Speicherbedarf eines Strings',
      question:
          'Du speicherst char kurs[] = "Block125"; (8 sichtbare Zeichen). Welche Aussage über Indizes und Speichergröße stimmt?',
      options: [
        McOption(
          text: 'Das Array belegt 8 Bytes, und kurs[8] ist der Buchstabe \'5\'.',
          explanation:
              'Doppelt daneben: \'5\' liegt auf Index 7, und für das unsichtbare Nullbyte \'\\0\' wird noch ein 9. Byte benötigt!',
        ),
        McOption(
          text: 'strlen(kurs) liefert 8, aber sizeof(kurs) beträgt 9 Bytes, weil auf kurs[8] das abschließende Nullbyte \'\\0\' liegt.',
          explanation:
              'Meisterhaft! Die 8 sichtbaren Zeichen liegen auf Index 0..7, und auf Index 8 sitzt das Stoppzeichen \'\\0\'.',
        ),
        McOption(
          text: 'In C starten char-Arrays bei Index 1, int-Arrays aber bei Index 0.',
          explanation:
              'Falsch: Ausnahmslos ALLE Arrays in C starten bei Index 0!',
        ),
        McOption(
          text: 'Zwei char-Arrays vergleicht man inhaltlich mit if (kurs == "Block125").',
          explanation:
              'Vorsicht Falle: == vergleicht nur Speicheradressen! Für den Textvergleich nutzt man strcmp(kurs, "Block125") == 0.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'c7_mc2',
      dayNumber: 7,
      title: 'Dynamisches Array für n Ganzzahlen auf dem Heap',
      question:
          'Welcher Aufruf reserviert auf dem Heap exakt genug Speicherplatz für ein dynamisches Array mit int anzahl = 50; Elementen vom Typ int?',
      options: [
        McOption(
          text: 'int *arr = malloc(50);',
          explanation:
              'Gefährlich zu klein! malloc(50) reserviert nur 50 einzelne BYTES – für 50 ints à 4 Byte bräuchtest du aber 200 Bytes!',
        ),
        McOption(
          text: 'int *arr = malloc(anzahl * sizeof(int));',
          explanation:
              'Perfekt! anzahl * sizeof(int) berechnet plattformunabhängig exakt die benötigte Byte-Anzahl (z. B. 50 * 4 = 200 Bytes) auf dem Heap.',
        ),
        McOption(
          text: 'int *arr = free(anzahl * sizeof(int));',
          explanation:
              'Falsch: free() gibt Speicher wieder frei und reserviert keinen neuen.',
        ),
        McOption(
          text: 'int arr = malloc(sizeof(50));',
          explanation:
              'Falsch: sizeof(50) ist nur 4 Byte, und links fehlt obendrein der Pointer-Stern *!',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'c7_input1',
      dayNumber: 7,
      title: 'Output-Rätsel: Array-Rechnung & Pointer-Verwandtschaft',
      prompt:
          'Was gibt dieses Programm exakt auf der Konsole aus?',
      codeSnippet: '''#include <stdio.h>

int main(void) {
    int daten[4] = {5, 10, 15, 20}; // Index 0=5, 1=10, 2=15, 3=20
    daten[1] = daten[0] + daten[3]; // Ueberschreibt Index 1 mit 5 + 20
    printf("%d|%d", *daten, daten[1]); // *daten zeigt auf das erste Element [0]!
    return 0;
}''',
      placeholder: '...|...',
      acceptedAnswers: [
        '5|25',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: daten[0] ist 5 und daten[3] ist 20 -> daten[1] wird also zu 25.',
        'Tipp 2: Worauf zeigt der Array-Name *daten? Immer auf das allererste Element daten[0] (= 5)!',
      ],
      sampleSolution: '5|25',
      explanation:
          '*daten entspricht daten[0] (5), und daten[1] wurde zuvor aus 5 + 20 neu zu 25 berechnet -> Ausgabe: 5|25.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'c7_bug1',
      dayNumber: 7,
      title: 'Finde den Bug: Out-of-Bounds-Unfall am Array-Ende!',
      instructions:
          'Diese Schleife schießt im letzten Durchlauf um genau 1 Element über das Array-Ende hinaus ins Undefined Behaviour! Klicke auf die fehlerhafte Zeile und korrigiere die Bedingung.',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int main(void) {',
        '    int ports[3] = {22, 80, 443}; // Gueltige Indizes: 0, 1 und 2',
        '    for (int i = 0; i <= 3; i++) { // BUG: Laeuft auch noch fuer i == 3!',
        '        printf("Port: %d\\n", ports[i]);',
        '    }',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 5,
      acceptedFixedLines: [
        'for (int i = 0; i < 3; i++) {',
        'for (int i = 0; i < 3; i++) { // BUG: Laeuft auch noch fuer i == 3!',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    int ports[3] = {22, 80, 443}; // Gueltige Indizes: 0, 1 und 2
    // Richtig: Mit i < 3 stoppt die Schleife rechtzeitig nach Index 2!
    for (int i = 0; i < 3; i++) {
        printf("Port: %d\\n", ports[i]);
    }
    return 0;
}''',
      hints: [
        'Tipp 1: Ein Array mit 3 Plätzen hat NUR die Indizes 0, 1 und 2!',
        'Tipp 2: Ändere <= in < in Zeile 5: for (int i = 0; i < 3; i++) {',
      ],
      explanation:
          'Bei 0-basierten Arrays der Länge n lautet die Schleifenbedingung immer i < n (hier i < 3), damit bei Index 2 rechtzeitig gestoppt wird.',
      xp: 35,
    ),
    CodeLabExercise(
      id: 'c7_lab1',
      dayNumber: 7,
      title: 'Code-Labor: Messreihen-Auswertung & String-Prüfung mit strcmp()',
      scenario:
          'Kombiniere Arrays und C-Strings direkt im Editor: Prüfe mit strcmp(modus, "aktiv") == 0, ob die Auswertung aktiv ist, und summiere dann alle 5 Elemente des Arrays messwerte in einer sicheren for-Schleife (i < 5) auf!',
      checkRules: [
        CodeCheckRule(
          requirementLabel: 'String-Vergleich mit strcmp(modus, "aktiv") == 0 durchführen.',
          regExpPattern: r'strcmp\s*\(\s*modus\s*,\s*"aktiv"\s*\)\s*==\s*0',
          hintIfMissing: 'Nutze if (strcmp(modus, "aktiv") == 0) { ... }',
        ),
        CodeCheckRule(
          requirementLabel: 'Sichere for-Schleife von i = 0 bis i < 5 über das Array messwerte.',
          regExpPattern: r'for\s*\(\s*int\s+i\s*=\s*0\s*;\s*i\s*<\s*5\s*;\s*i\+\+\s*\)',
          hintIfMissing: 'Schreibe: for (int i = 0; i < 5; i++)',
        ),
        CodeCheckRule(
          requirementLabel: 'Array-Elemente messwerte[i] zur Variable summe addieren und Durchschnitt per (double)summe / 5 ausgeben.',
          regExpPattern: r'messwerte\s*\[\s*i\s*\][\s\S]*\(\s*double\s*\)\s*summe\s*/\s*5',
          hintIfMissing: 'Addiere summe += messwerte[i]; und berechne (double)summe / 5.',
        ),
      ],
      starterCode: '''#include <stdio.h>
#include <string.h> // Fuer strcmp()

int main(void) {
    int messwerte[5] = {18, 24, 31, 19, 28}; // 5 Messpunkte (Index 0..4)
    char modus[16] = "aktiv";                // String inkl. Platz fuer '\\0'
    int summe = 0;                           // Akkumulator mit 0 starten

    // TODO 1: Pruefe mit if (strcmp(modus, "aktiv") == 0):

        // TODO 2: Durchlaufe messwerte mit for (int i = 0; i < 5; i++)
        //         und addiere messwerte[i] auf summe!

        // TODO 3: Berechne double schnitt = (double)summe / 5; und gib ihn mit %.2f aus!


    return 0;
}''',
      simulatedTerminalOutput: '''Modus 'aktiv' erkannt!
Summe: 120 | Durchschnitt: 24.00

[Prozess beendet mit Exit-Code 0]''',
      solutionCode: '''#include <stdio.h>
#include <string.h> // Stellt strcmp() bereit

int main(void) {
    int messwerte[5] = {18, 24, 31, 19, 28}; // 5 Elemente auf dem Stack
    char modus[16] = "aktiv";                // Nullterminierter C-String
    int summe = 0;                           // Summe immer mit 0 initialisieren!

    // Strings inhaltlich vergleichen (0 bedeutet: 0 Unterschiede = gleich!)
    if (strcmp(modus, "aktiv") == 0) {
        printf("Modus '%s' erkannt!\\n", modus);

        // Sicher von Index 0 bis < 5 (also bis Index 4) durchlaufen
        for (int i = 0; i < 5; i++) {
            summe += messwerte[i]; // Aktuelles Element aufaddieren
        }

        // Expliziter Typecast verhindert Abschneiden von Nachkommastellen
        double schnitt = (double)summe / 5;
        printf("Summe: %d | Durchschnitt: %.2f\\n", summe, schnitt);
    }

    return 0;
}''',
      solutionExplanation:
          'Saubere Kombination aus Kapitel 2 ((double)-Cast), Kapitel 5 (for-Schleife) und Kapitel 7 (0-basierter Index mit < 5 sowie strcmp() == 0)!',
      xp: 50,
    ),
  ],
);
