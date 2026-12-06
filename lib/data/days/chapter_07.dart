import '../../models/course_models.dart';

final CourseDay chapter07 = CourseDay(
  dayNumber: 7,
  emoji: '📚',
  title: '7. Arrays und Strings',
  subtitle: 'Zusammenhängende Speicherblöcke, 0-Index, Array-Pointer-Geheimnis & das Nullbyte \'\\0\'',
  fisiFocus: 'Messreihen verarbeiten, Out-of-Bounds-Gefahren meistern & Texte sicher mit <string.h> prüfen',
  estimatedMinutes: 40,
  learningGoals: [
    'Arrays als zusammenhängende Ketten gleichen Datentyps verstehen und sicher mit Index 0 bis n-1 ansprechen.',
    'Erkennen, warum wir in Kapitel 6 erst Pointer gelernt haben: Der Array-Name zeigt direkt auf das erste Element (&werte[0])!',
    'Verstehen, dass C-Strings ganz normale char-Arrays mit einem unsichtbaren Nullbyte \'\\0\' am Ende sind.',
    'Wichtige String-Helfer aus <string.h> wie strlen() und strcmp(a, b) == 0 sicher anwenden.',
  ],
  theorySections: [
    TheorySection(
      title: '7.1 Arrays: Reihenhäuser im RAM & der Zusammenhang mit Pointern',
      paragraphs: [
        'Statt messwert_1, messwert_2, ... messwert_50 einzeln anzulegen, reserviert int messwerte[5]; fünf int-Zimmer direkt Wand an Wand im Speicher!',
        'Gezählt wird in C IMMER ab Index 0! Bei 5 Elementen heißen die Plätze also 0, 1, 2, 3 und 4. Und jetzt zahlt sich Kapitel 6 aus: Der nackte Array-Name messwerte ist intern nichts anderes als ein Zeiger auf das allererste Element (&messwerte[0])!',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int latenzen_ms[4] = {12, 8, 25, 15};
    int anzahl = (int)(sizeof(latenzen_ms) / sizeof(latenzen_ms[0]));

    for (int i = 0; i < anzahl; i++) {
        printf("Messung [%d]: %2d ms\\n", i, latenzen_ms[i]);
    }

    // Aha-Moment aus Kapitel 6 (Pointer & Array):
    printf("Erstes Element per Index:   %d\\n", latenzen_ms[0]);
    printf("Erstes Element per Pointer: %d\\n", *latenzen_ms);
    return 0;
}''',
      codeCaption: 'Sicherer Array-Durchlauf mit i < anzahl & die Verwandtschaft zu Pointern',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Undefined Behaviour: Niemals über Index n-1 hinausschießen!',
      calloutText:
          'C prüft Array-Grenzen NICHT! Greifst du bei int latenzen_ms[4] auf latenzen_ms[4] zu, liest oder überschreibst du fremden Nachbarspeicher – der berühmteste Auslöser für Abstürze und Sicherheitslücken!',
    ),
    TheorySection(
      title: '7.2 Strings in C: char-Arrays mit Geheimagent \'\\0\'',
      paragraphs: [
        'Überraschung: In C gibt es gar keinen eingebauten Basis-Datentyp „string“! Eine Zeichenkette ist schlicht ein char-Array, an dessen Ende ein spezielles Stoppschild steht: das Nullbyte \'\\0\' (Zahlenwert 0).',
        'Deshalb belegt das Wort "C-Kurs" (6 sichtbare Zeichen) im Speicher 7 Bytes! Und weil Array-Namen Adressen sind, funktioniert bei scanf("%s", name) das Einlesen sogar OHNE zusätzliches & – noch sicherer ist für Texte aber fgets()!',
      ],
      bulletPoints: [
        'strlen(text) aus <string.h>: Zählt die sichtbaren Zeichen OHNE das \'\\0\' am Ende.',
        'strcmp(a, b) == 0: Vergleicht zwei Strings inhaltlich – liefert 0 bei exakter Gleichheit! (Niemals a == b schreiben, das vergleicht nur Adressen!)',
      ],
      codeExample: '''#include <stdio.h>
#include <string.h>

int main(void) {
    char host_name[32] = "srv_labor_01"; // Genug Platz inkl. '\\0'!

    printf("Host:   %s\\n", host_name);
    printf("Laenge: %d Zeichen\\n", (int)strlen(host_name));

    if (strcmp(host_name, "srv_labor_01") == 0) {
        printf("Labor-Server erfolgreich identifiziert!\\n");
    }
    return 0;
}''',
      codeCaption: 'C-Strings verarbeiten und mit strcmp(...) == 0 inhaltlich vergleichen',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: Immer +1 Byte Reserve für das Nullbyte \'\\0\'!',
      calloutText:
          'Soll ein char-Array ein Wort mit maximal 10 Buchstaben speichern, deklariere mindestens char wort[11]; – sonst hat das abschließende \'\\0\' keinen Platz mehr!',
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
      title: 'Array-Länge dynamisch berechnen',
      question:
          'Wie berechnet man in C robust die Anzahl der Elemente eines lokalen Arrays int werte[12];?',
      options: [
        McOption(
          text: 'sizeof(werte)',
          explanation:
              'Vorsicht: sizeof(werte) liefert die Gesamt-BYTES (12 * 4 = 48 Bytes), nicht die Elementanzahl 12!',
        ),
        McOption(
          text: 'strlen(werte)',
          explanation:
              'Falsch: strlen() funktioniert nur für nullterminierte char-Strings, niemals für int-Arrays!',
        ),
        McOption(
          text: 'sizeof(werte) / sizeof(werte[0])',
          explanation:
              'Genau richtig! Gesamtgröße in Bytes (48) geteilt durch die Größe eines einzelnen Elements (4) ergibt exakt 12 Elemente.',
        ),
        McOption(
          text: '&werte[0]',
          explanation:
              'Falsch: Das ist lediglich die Startadresse des ersten Elements im Speicher.',
        ),
      ],
      correctIndex: 2,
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
    int daten[4] = {5, 10, 15, 20};
    daten[1] = daten[0] + daten[3];
    printf("%d|%d", *daten, daten[1]);
    return 0;
}''',
      placeholder: '...- oder ...|...',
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
        '    int ports[3] = {22, 80, 443};',
        '    for (int i = 0; i <= 3; i++) {',
        '        printf("Port: %d\\n", ports[i]);',
        '    }',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 5,
      acceptedFixedLines: [
        'for (int i = 0; i < 3; i++) {',
      ],
      fullFixedCode: '''#include <stdio.h>

int main(void) {
    int ports[3] = {22, 80, 443};
    for (int i = 0; i < 3; i++) {
        printf("Port: %d\\n", ports[i]);
    }
    return 0;
}''',
      hints: [
        'Tipp 1: Ein Array mit 3 Plätzen hat NUR die Indizes 0, 1 und 2!',
        'Tipp 2: Mit i <= 3 greift die Schleife am Ende auf ports[3] zu! Ändere <= in <.',
      ],
      explanation:
          'Bei 0-basierten Arrays der Länge n lautet die Schleifenbedingung immer i < n (hier i < 3), damit bei Index 2 rechtzeitig gestoppt wird.',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'c7_ide1',
      dayNumber: 7,
      title: 'Online-IDE Challenge: Messreihen-Auswerter & Kommando-Check',
      scenario:
          'Kombiniere Zahlen-Arrays und C-Strings: Berechne Durchschnitt und Höchstwert eines 5er-Messwert-Arrays und prüfe per strcmp(), ob der Benutzer den Befehl "report" eingibt!',
      requirements: [
        'Lege int messwerte[5] = {18, 24, 31, 19, 28}; an und berechne Summe, Maximum sowie den genauen double-Durchschnitt ((double)summe / 5).',
        'Lies ein Befehlswort in char befehl[20]; ein (z. B. scanf("%19s", befehl);).',
        'Gib den Bericht nur dann aus, wenn strcmp(befehl, "report") == 0 erfüllt ist, sonst gib einen freundlichen Hinweis aus!',
      ],
      starterCode: '''#include <stdio.h>
#include <string.h>

int main(void) {
    int messwerte[5] = {18, 24, 31, 19, 28};
    char befehl[20];

    printf("Befehl eingeben ('report' fuer Auswertung): ");
    scanf("%19s", befehl); // %19s schuetzt das 20er-Array vor Ueberlauf!

    // TODO 1: Pruefe mit strcmp(befehl, "report") == 0
    // TODO 2: Berechne Summe, Maximum & double-Schnitt in einer for-Schleife

    return 0;
}''',
      solutionCode: '''#include <stdio.h>
#include <string.h>

int main(void) {
    int messwerte[5] = {18, 24, 31, 19, 28};
    char befehl[20];

    printf("Befehl eingeben ('report' fuer Auswertung): ");
    scanf("%19s", befehl);

    if (strcmp(befehl, "report") == 0) {
        int summe = 0;
        int max_wert = messwerte[0];

        for (int i = 0; i < 5; i++) {
            summe += messwerte[i];
            if (messwerte[i] > max_wert) {
                max_wert = messwerte[i];
            }
        }

        double schnitt = (double)summe / 5;
        printf("=== Messbericht ===\\n");
        printf("Durchschnitt: %.2f | Spitzenwert: %d\\n", schnitt, max_wert);
    } else {
        printf("Unbekannter Befehl '%s' (Laenge: %d). Tipp: 'report' eingeben!\\n",
               befehl, (int)strlen(befehl));
    }
    return 0;
}''',
      solutionExplanation:
          'Beachte den Profi-Trick scanf("%19s", befehl): Die 19 begrenzt die Eingabe auf maximal 19 Zeichen, sodass das 20. Byte garantiert für das \'\\0\' frei bleibt!',
      xp: 50,
    ),
  ],
);
