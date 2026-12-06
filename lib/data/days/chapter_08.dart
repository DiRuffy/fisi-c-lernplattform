import '../../models/course_models.dart';

final CourseDay chapter08 = CourseDay(
  dayNumber: 8,
  emoji: '🏆',
  title: '8. Funktionen & Boss-Challenge',
  subtitle: 'Prozedurales Design in Perfektion: Prototypen, return, void & Call-by-Reference',
  fisiFocus: 'Saubere Modulbausteine schreiben, Werte per Pointer tauschen & Block-125-Meisterstück!',
  estimatedMinutes: 45,
  learningGoals: [
    'Verstehen, warum C „prozedural“ heißt: Große Aufgaben werden in kleine, übersichtliche Funktionen zerlegt.',
    'Funktionsdeklaration (Prototyp vor main) und Funktionsdefinition mit Parametern und return sauber aufbauen.',
    'Call-by-Value (Kopie auf dem Stack) gezielt von Call-by-Reference (Zeiger int *ptr übergeben!) unterscheiden.',
    'Alle 8 Kapitel der Übersicht „125 Grundlagen Programmieren mit C“ im großen Finale vereinen!',
  ],
  theorySections: [
    TheorySection(
      title: '8.1 Prozedurale Strukturierung: Deklaration, Parameter & return',
      paragraphs: [
        'C ist eine prozedurale Sprache: Statt hunderte Zeilen unübersichtlich in main() zu schreiben, zerlegst du dein Programm in wiederverwendbare Funktionen. Beim Aufruf legt C für die lokalen Variablen der Funktion kurzzeitig einen eigenen Rahmen („Stack Frame“) auf dem Stack an und räumt ihn beim Rücksprung sofort wieder ab!',
        'Jede Funktion nennt links ihren Rückgabetyp (z. B. int, double oder void für „kein Rückgabewert“). Steht die Funktion erst unterhalb von main(), machst du sie oben durch ihren Prototyp (Kopfzeile mit Semikolon) bekannt:',
      ],
      codeExample: '''#include <stdio.h>

// 1. Funktions-Prototypen (machen Namen & Typen schon vor main() bekannt):
double rechne_mb_in_gb(int daten_mb);
void zeige_banner(void);

int main(void) {
    zeige_banner(); // Aufruf einer void-Funktion (ohne Rueckgabewert)

    // Aufruf mit Argument 2560 -> der return-Wert landet in ergebnis_gb:
    double ergebnis_gb = rechne_mb_in_gb(2560);
    printf("2560 MiB entsprechen %.2f GiB\\n", ergebnis_gb);

    return 0;
}

// 2. Funktionsdefinitionen (der eigentliche ausfuehrbare Code):
double rechne_mb_in_gb(int daten_mb) {
    // Explicit Cast auf double und sofortige Rueckgabe per return:
    return (double)daten_mb / 1024.0;
}

void zeige_banner(void) {
    // void-Funktionen geben nur etwas aus und brauchen kein return <wert>;
    printf("=== Block 125 Funktions-Modul ===\\n");
}''',
      codeCaption: 'Prototypen, main() und Funktionsdefinitionen ausführlich kommentiert',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: Warum kommen Funktionen im Kurs erst in Kapitel 8?',
      calloutText:
          'Weil du jetzt Pointer (Kap. 6) und Arrays (Kap. 7) bereits im Griff hast! Damit verstehst du auf Anhieb, wie Funktionen echte Variablen über Zeiger verändern und Arrays verarbeiten können!',
    ),
    TheorySection(
      title: '8.2 Call-by-Value vs. Call-by-Reference (mit Pointern!)',
      paragraphs: [
        'Übergibst du einer Funktion eine normale Variable (nur_kopie(wert_1)), kopiert C lediglich den Zahlenwert auf den Stack der Funktion („Call-by-Value“). Das Original in main() bleibt unberührt!',
        'Möchtest du dagegen das Original verändern oder MEHRERE Ergebnisse aus einer Funktion herausholen (z. B. Werte tauschen oder Min & Max gleichzeitig berechnen), übergibst du mit & die Adresse an Pointer-Parameter („Call-by-Reference“):',
      ],
      codeExample: '''#include <stdio.h>

// Call-by-Value: Erhaelt nur eine lokale Kopie auf dem Stack
void nur_kopie(int x) {
    x = 999; // Aendert NUR die Kopie x - verschwindet am Funktionsende sofort!
}

// Call-by-Reference: Erhaelt zwei echte RAM-Adressen als Pointer!
void tausche_echt(int *links, int *rechts) {
    // Sicherheits-Check gegen NULL-Pointer (wie in Kapitel 6 gelernt!):
    if (links == NULL || rechts == NULL) {
        return;
    }
    int zwischenspeicher = *links; // Alten Wert von links retten
    *links = *rechts;              // Wert von rechts nach links schreiben
    *rechts = zwischenspeicher;    // Geretteten Wert nach rechts schreiben
}

int main(void) {
    int wert_1 = 10;
    int wert_2 = 50;

    nur_kopie(wert_1);               // Wirkungslos fuer wert_1 (bleibt 10)
    tausche_echt(&wert_1, &wert_2);  // Mit & uebergeben wir die echten Adressen!

    printf("Getauscht: wert_1 = %d, wert_2 = %d\\n", wert_1, wert_2);
    return 0;
}''',
      codeCaption: 'Direktvergleich zwischen Call-by-Value (Kopie) und Call-by-Reference (Pointer)',
      calloutType: CalloutType.fisiPraxis,
      calloutTitle: 'Wichtig: Niemals Zeiger auf lokale Stack-Variablen zurückgeben!',
      calloutText:
          'Gib aus einer Funktion NIEMALS return &lokale_variable; zurück – denn der Stack-Rahmen der Funktion stirbt sofort beim return! Soll neuer Speicher eine Funktion überleben, musst du ihn mit malloc() auf dem Heap anlegen!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'c8_mc1',
      dayNumber: 8,
      title: 'Call-by-Value vs. Pointer-Übergabe',
      question:
          'Was gibt das folgende Programm auf der Konsole aus?',
      codeSnippet: '''#include <stdio.h>

void setze_bonus(int kopie, int *echt) {
    kopie = 100; // Nur lokale Kopie auf dem Stack
    *echt = 100; // Greift ueber Adresse direkt auf das Original zu!
}

int main(void) {
    int a = 5;
    int b = 5;
    setze_bonus(a, &b); // a als Wert, b als Adresse (&b) uebergeben
    printf("%d und %d", a, b);
    return 0;
}''',
      options: [
        McOption(
          text: '100 und 100',
          explanation:
              'Aufgepasst: Der erste Parameter kopie wird nur per Call-by-Value kopiert – a in main() merkt davon nichts!',
        ),
        McOption(
          text: '5 und 100',
          explanation:
              'Genau! a wurde als Kopie übergeben und bleibt 5; von b wurde mit &b die Adresse übergeben, sodass *echt = 100 das Original b auf 100 setzt!',
        ),
        McOption(
          text: '5 und 5',
          explanation:
              'Falsch: Über den Zeiger int *echt wird das Original b direkt im Speicher verändert.',
        ),
        McOption(
          text: '100 und 5',
          explanation:
              'Genau umgekehrt: Nur der zweite Parameter ist ein Pointer!',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'c8_mc2',
      dayNumber: 8,
      title: 'Lebensdauer bei Funktionen: Stack vs. Heap',
      question:
          'Warum darf eine Funktion zwar problemlos einen Pointer aus malloc() zurückgeben, aber NIEMALS die Adresse einer normalen lokalen Variable (&lokal)?',
      options: [
        McOption(
          text: 'Weil lokale Variablen auf dem Stack liegen und sofort beim Verlassen der Funktion zerstört werden – Heap-Speicher aus malloc() hingegen bleibt gültig, bis free() aufgerufen wird!',
          explanation:
              'Volltreffer! Genau hier siehst du das perfekte Zusammenspiel aus Funktionen (Kap. 8) und Stack/Heap (Kap. 6).',
        ),
        McOption(
          text: 'Weil der &-Operator innerhalb von Funktionen syntaktisch verboten ist.',
          explanation:
              'Falsch: & ist in jeder Funktion erlaubt, nur das Zurückgeben einer sterbenden Stack-Adresse führt zu einem gefährlichen Dangling Pointer.',
        ),
        McOption(
          text: 'Weil Funktionen in C grundsätzlich keine Pointer als Rückgabetyp haben dürfen.',
          explanation:
              'Falsch: Selbst malloc() ist eine Funktion, die einen Pointer zurückgibt!',
        ),
        McOption(
          text: 'Weil lokale Variablen gar keine Speicheradresse besitzen.',
          explanation:
              'Falsch: Jede Variable auf dem Stack hat eine echte Adresse – sie wird nach dem return nur sofort wieder anderweitig wiederverwendet.',
        ),
      ],
      correctIndex: 0,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'c8_input1',
      dayNumber: 8,
      title: 'Code-Lückentext: Funktionsprototyp in snake_case',
      prompt:
          'Schreibe den passenden Funktionsprototyp (mit Semikolon am Ende!) für eine Funktion berechne_quadrat, die einen int wert annimmt und einen int zurückgibt:',
      codeSnippet: '''// Dein Funktions-Prototyp oberhalb von main() (mit Semikolon!):''',
      placeholder: 'int berechne_quadrat(...);',
      acceptedAnswers: [
        'int berechne_quadrat(int wert);',
        'int berechne_quadrat(int);',
      ],
      caseSensitive: true,
      normalizeCWhitespace: true,
      hints: [
        'Tipp 1: Schema: <Rueckgabetyp> <funktions_name>(<Parametertyp> <parameter_name>);',
        'Tipp 2: Rückgabetyp int, Name berechne_quadrat, Parameter int wert – und am Ende ein Semikolon!',
      ],
      sampleSolution: 'int berechne_quadrat(int wert);',
      explanation:
          'Der Prototyp informiert den Compiler vorab über Rückgabetyp (int), Name im sauberen snake_case (berechne_quadrat) und Parametertyp (int wert).',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'c8_bug1',
      dayNumber: 8,
      title: 'Finde den Bug: Funktion rechnet fleißig, vergisst aber die Rückgabe!',
      instructions:
          'Mit gcc -Wall hagelt es hier sofort „warning: control reaches end of non-void function“! Klicke auf die Zeile in der Funktion, in der das entscheidende Schlüsselwort fehlt, und ergänze es.',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'int verdreifache_wert(int basis) { // Verspricht einen int als Rueckgabe',
        '    basis * 3; // BUG: Rechnung verpufft ohne Rueckgabe!',
        '}',
        '',
        'int main(void) {',
        '    printf("3x 14 ist %d\\n", verdreifache_wert(14));',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 4,
      acceptedFixedLines: [
        'return basis * 3;',
        'return (basis * 3);',
        'return basis * 3; // BUG: Rechnung verpufft ohne Rueckgabe!',
      ],
      fullFixedCode: '''#include <stdio.h>

int verdreifache_wert(int basis) { // Verspricht einen int als Rueckgabe
    return basis * 3; // Richtig: Ergebnis mit return an main() zurueckliefern!
}

int main(void) {
    printf("3x 14 ist %d\\n", verdreifache_wert(14));
    return 0;
}''',
      hints: [
        'Tipp 1: Die Funktion verspricht im Kopf einen int zurückzugeben – in Zeile 4 steht aber nur eine lose Rechnung!',
        'Tipp 2: Schreibe return vor basis * 3; in Zeile 4!',
      ],
      explanation:
          'Ohne return verpufft das Ergebnis von basis * 3 und main() erhält einen undefinierten Zufallswert (Undefined Behaviour!).',
      xp: 35,
    ),
    CodeLabExercise(
      id: 'c8_lab1',
      dayNumber: 8,
      title: 'Boss-Labor Block 125: Sensor-Statistik-Funktion mit Array & Pointer!',
      scenario:
          'Das große Finale direkt hier im App-Editor! Vervollständige die Funktion werte_aus(...), die ein Array durchläuft und über zwei Pointer (*schnitt_out und *max_out) gleichzeitig Durchschnitt (mit (double)-Cast!) und Maximum berechnet, und rufe sie in main() mit &schnitt und &spitze auf!',
      checkRules: [
        CodeCheckRule(
          requirementLabel: 'In werte_aus() den Durchschnitt per *schnitt_out = (double)summe / laenge; über den Pointer schreiben.',
          regExpPattern: r'\*\s*schnitt_out\s*=\s*\(\s*double\s*\)\s*summe\s*/\s*laenge\s*;',
          hintIfMissing: 'Schreibe am Ende von werte_aus: *schnitt_out = (double)summe / laenge;',
        ),
        CodeCheckRule(
          requirementLabel: 'In main() die Funktion werte_aus(messwerte, ANZAHL_WERTE, &schnitt, &spitze); mit Adressoperator & aufrufen.',
          regExpPattern: r'werte_aus\s*\(\s*messwerte\s*,\s*(ANZAHL_WERTE|5)\s*,\s*&\s*schnitt\s*,\s*&\s*spitze\s*\)\s*;',
          hintIfMissing: 'Rufe auf: werte_aus(messwerte, ANZAHL_WERTE, &schnitt, &spitze);',
        ),
        CodeCheckRule(
          requirementLabel: 'Ergebnisse mit %.2f (Durchschnitt) und %4d oder %d (Maximum) in printf ausgeben.',
          regExpPattern: r'printf\s*\(\s*".*%\.2f.*"',
          hintIfMissing: 'Gib schnitt mit %.2f und spitze mit %4d per printf aus.',
        ),
      ],
      starterCode: '''#include <stdio.h>

// Berechnet Durchschnitt & Maximum eines Arrays und schreibt beides per Pointer zurueck:
void werte_aus(const int daten[], int laenge, double *schnitt_out, int *max_out) {
    // Sicherheits-Check gegen NULL-Pointer (Kapitel 6):
    if (schnitt_out == NULL || max_out == NULL || laenge <= 0) {
        return;
    }

    int summe = 0;       // Summe startet bei 0
    *max_out = daten[0]; // Erstes Array-Element als Start-Maximum merken

    // Alle Elemente von Index 0 bis < laenge durchlaufen (Kapitel 5 & 7):
    for (int i = 0; i < laenge; i++) {
        summe += daten[i];
        if (daten[i] > *max_out) {
            *max_out = daten[i]; // Neues Maximum direkt in Zieladresse speichern
        }
    }

    // TODO 1: Schreibe (double)summe / laenge in *schnitt_out!

}

int main(void) {
    const int ANZAHL_WERTE = 5;              // Konstante GROSS (Kapitel 2.1)
    int messwerte[5] = {12, 45, 23, 67, 38}; // Messreihe (Kapitel 7)
    double schnitt = 0.0;
    int spitze = 0;

    // TODO 2: Rufe werte_aus(messwerte, ANZAHL_WERTE, &schnitt, &spitze); auf!


    // TODO 3: Gib schnitt mit %.2f und spitze mit %4d per printf aus!


    return 0;
}''',
      simulatedTerminalOutput: '''=== Block 125 Sensor-Auswertung ===
Durchschnitt: 37.00 | Spitzenwert:   67

[Herzlichen Glueckwunsch! Block 125 erfolgreich im Code-Labor gemeistert!]''',
      solutionCode: '''#include <stdio.h>

// Berechnet Durchschnitt & Maximum eines Arrays via Call-by-Reference (Pointer)
void werte_aus(const int daten[], int laenge, double *schnitt_out, int *max_out) {
    // 1. Schutz vor NULL-Pointern und leerer Laenge
    if (schnitt_out == NULL || max_out == NULL || laenge <= 0) {
        return;
    }

    int summe = 0;       // Lokale Summenvariable auf dem Stack
    *max_out = daten[0]; // Startwert fuer Maximum setzen

    // 2. Array sicher von Index 0 bis laenge - 1 durchlaufen
    for (int i = 0; i < laenge; i++) {
        summe += daten[i];
        if (daten[i] > *max_out) {
            *max_out = daten[i]; // Direkt ueber Pointer aktualisieren
        }
    }

    // 3. Explicit Type Conversion (double) verhindert Ganzzahldivision!
    *schnitt_out = (double)summe / laenge;
}

int main(void) {
    const int ANZAHL_WERTE = 5;              // Konstante in GROSSBUCHSTABEN
    int messwerte[5] = {12, 45, 23, 67, 38}; // 5 Sensorwerte
    double schnitt = 0.0;                    // Zielvariable fuer Durchschnitt
    int spitze = 0;                          // Zielvariable fuer Maximum

    // Adressen &schnitt und &spitze uebergeben, damit werte_aus sie beschreiben kann:
    werte_aus(messwerte, ANZAHL_WERTE, &schnitt, &spitze);

    // Formatierte Ausgabe mit %.2f und Mindestbreite %4d (Kapitel 3.1):
    printf("=== Block 125 Sensor-Auswertung ===\\n");
    printf("Durchschnitt: %.2f | Spitzenwert: %4d\\n", schnitt, spitze);

    return 0;
}''',
      solutionExplanation:
          'Meisterstück! Hier arbeiten Konstanten, snake_case, Arrays, Schleifen, Verzweigungen, Typecasting, %-Formatierer und NULL-gesicherte Pointer-Parameter in einer einzigen sauberen C-Architektur zusammen!',
      xp: 50,
    ),
  ],
);
