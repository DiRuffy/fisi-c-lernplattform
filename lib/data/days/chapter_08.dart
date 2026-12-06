import '../../models/course_models.dart';

final CourseDay chapter08 = CourseDay(
  dayNumber: 8,
  emoji: '🏆',
  title: '8. Funktionen & Boss-Challenge',
  subtitle: 'Prozedurales Design in Perfektion: Prototypen, return, void & Call-by-Reference',
  fisiFocus: 'Saubere Modulbausteine schreiben, Werte per Pointer tauschen & Block-125-Meisterprojekt!',
  estimatedMinutes: 45,
  learningGoals: [
    'Verstehen, warum C „prozedural“ heißt: Große Aufgaben werden in kleine, übersichtliche Funktionen zerlegt.',
    'Funktionsdeklaration (Prototyp vor main) und Funktionsdefinition mit Parametern und return sauber aufbauen.',
    'Call-by-Value (Kopie übergeben) gezielt von Call-by-Reference (Zeiger int *ptr übergeben!) unterscheiden.',
    'Alle 8 Kapitel der Übersicht „125 Grundlagen Programmieren mit C“ im großen Finale vereinen!',
  ],
  theorySections: [
    TheorySection(
      title: '8.1 Prozedurale Strukturierung: Deklaration, Parameter & return',
      paragraphs: [
        'Erinnerst du dich an Kapitel 1? C ist eine prozedurale Sprache! Statt 500 Zeilen Spaghetticode in main() zu quetschen, baust du wiederverwendbare Funktionen mit klarer Aufgabe.',
        'Jede Funktion nennt vorne ihren Rückgabetyp (z. B. int, double oder void für „gibt nichts zurück“). Steht eine Funktion unterhalb von main(), kündigst du sie oben mit ihrem Prototyp (Kopfzeile + Semikolon) an:',
      ],
      codeExample: '''#include <stdio.h>

// Funktions-Prototyp (macht die Signatur vorab bekannt)
double rechne_mb_in_gb(int daten_mb);
void zeige_banner(void);

int main(void) {
    zeige_banner();
    double ergebnis_gb = rechne_mb_in_gb(2560);
    printf("2560 MiB entsprechen %.2f GiB\\n", ergebnis_gb);
    return 0;
}

double rechne_mb_in_gb(int daten_mb) {
    return (double)daten_mb / 1024.0;
}

void zeige_banner(void) {
    printf("=== Block 125 Funktions-Modul ===\\n");
}''',
      codeCaption: 'Aufgeräumtes Hauptprogramm dank sauberer Hilfsfunktionen',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: Warum steht Funktionen in unserem Kurs auf Platz 8?',
      calloutText:
          'Weil du jetzt bereits Pointer (Kap. 6) und Arrays (Kap. 7) kennst! Dadurch verstehst du sofort, wie Funktionen in C nicht nur Kopien erhalten, sondern echte Variablen und Arrays im Speicher bearbeiten können!',
    ),
    TheorySection(
      title: '8.2 Das große Zusammenspiel: Call-by-Value vs. Call-by-Reference (Pointer!)',
      paragraphs: [
        'Übergibst du einer Funktion eine normale Zahl (erhoehe(punkte)), bekommt die Funktion nur eine KOPIE („Call-by-Value“). Das Original in main() ändert sich keinen Millimeter!',
        'Willst du dagegen das Original verändern oder gleich MEHRERE Ergebnisse liefern (z. B. beim Tauschen zweier Zahlen!), übergibst du mit & die Adresse an einen Pointer-Parameter („Call-by-Reference“):',
      ],
      codeExample: '''#include <stdio.h>

void nur_kopie(int x) {
    x = 999; // Aendert nur die lokale Kopie!
}

void tausche_echt(int *links, int *rechts) {
    int zwischenspeicher = *links;
    *links = *rechts;
    *rechts = zwischenspeicher;
}

int main(void) {
    int wert_1 = 10;
    int wert_2 = 50;

    nur_kopie(wert_1); // wert_1 bleibt 10!
    tausche_echt(&wert_1, &wert_2);

    printf("Getauscht: wert_1 = %d, wert_2 = %d\\n", wert_1, wert_2);
    return 0;
}''',
      codeCaption: 'Kopie bleibt wirkungslos vs. echter Werttausch über Zeiger-Parameter',
      calloutType: CalloutType.fisiPraxis,
      calloutTitle: 'Praxis-Tipp: Arrays in Funktionen sind automatisch Zeiger!',
      calloutText:
          'Übergibst du ein Array an eine Funktion wie berechne_summe(int werte[], int laenge), wird NICHT das ganze Array kopiert, sondern nur die Startadresse! Übergib deshalb bei Arrays immer die Elementanzahl laenge als zweiten Parameter mit.',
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
    kopie = 100;
    *echt = 100;
}

int main(void) {
    int a = 5;
    int b = 5;
    setze_bonus(a, &b);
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
      title: 'Rückgabetyp void richtig verstehen',
      question:
          'Wann deklariert man eine C-Funktion mit dem Rückgabetyp void (z. B. void drucke_status(int code))?',
      options: [
        McOption(
          text: 'Wenn die Funktion eine Kommazahl mit besonders hoher Genauigkeit zurückgibt.',
          explanation:
              'Falsch: Dafür nutzt man double.',
        ),
        McOption(
          text: 'Wenn die Funktion zwar eine Aufgabe erledigt (z. B. Ausgabe über printf oder Änderung per Pointer), aber selbst keinen Rückgabewert an den Aufrufer liefert.',
          explanation:
              'Richtig! void bedeutet „leer / kein Wert“ – die Funktion benötigt daher auch kein return <wert>;.',
        ),
        McOption(
          text: 'Wenn die Funktion versteckt vor dem Compiler bleiben soll.',
          explanation:
              'Falsch: Jede Funktion wird ganz normal vom Compiler geprüft und übersetzt.',
        ),
        McOption(
          text: 'Nur für die Funktion main(), sonst nirgends.',
          explanation:
              'Im Gegenteil: main() hat standardkonform den Rückgabetyp int (int main(void)), während eigene Ausgabefunktionen sehr oft void als Rückgabetyp nutzen!',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'c8_input1',
      dayNumber: 8,
      title: 'Code-Lückentext: Funktionsprototyp in snake_case',
      prompt:
          'Schreibe den passenden Funktionsprototyp (mit Semikolon am Ende!) für eine Funktion berechne_quadrat, die einen int wert annimmt und einen int zurückgibt:',
      codeSnippet: '''// Prototyp oberhalb von main():''',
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
        'int verdreifache_wert(int basis) {',
        '    basis * 3;',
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
      ],
      fullFixedCode: '''#include <stdio.h>

int verdreifache_wert(int basis) {
    return basis * 3;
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
    IdePracticeExercise(
      id: 'c8_ide1',
      dayNumber: 8,
      title: 'Boss-Challenge Block 125: Das interaktive Sensor-Analyse-Cockpit',
      scenario:
          'Finale! Vereine alle 8 Themen der Übersicht „125 Grundlagen Programmieren mit C“ in einem kompakten Meisterstück: Konstante in GROSSBUCHSTABEN, Variablen in snake_case, Array, Pointer-Auswertung in einer eigenen Funktion, Typecast auf double, formatierte Ausgabe (%4d, %.2f) und ein Menü mit do-while + switch!',
      requirements: [
        'Definiere const int ANZAHL_WERTE = 5; und ein Array int messwerte[5] = {12, 45, 23, 67, 38};.',
        'Schreibe eine Funktion void werte_aus(const int daten[], int laenge, double *schnitt_out, int *max_out), die per Pointer Durchschnitt (mit (double)-Cast!) und Maximum berechnet.',
        'Baue in main() ein kleines do-while-Menü mit switch: [1] Alle Werte mit %4d auflisten, [2] Statistik berechnen & mit %.2f anzeigen, [3] Einen Messwert per scanf neu eingeben, [0] Beenden.',
      ],
      starterCode: '''#include <stdio.h>

void werte_aus(const int daten[], int laenge, double *schnitt_out, int *max_out) {
    if (schnitt_out == NULL || max_out == NULL || laenge <= 0) {
        return;
    }
    // TODO 1: Summe & Maximum in for-Schleife ermitteln,
    //         dann *schnitt_out = (double)summe / laenge; setzen!
}

int main(void) {
    const int ANZAHL_WERTE = 5;
    int messwerte[5] = {12, 45, 23, 67, 38};
    int menue_wahl = -1;

    do {
        printf("\\n=== Block 125 Sensor-Cockpit ===\\n");
        printf("[1] Messreihe anzeigen  [2] Statistik  [3] Wert aendern  [0] Ende -> ");
        if (scanf("%i", &menue_wahl) != 1) break;

        // TODO 2: switch (menue_wahl) fuer 1, 2, 3 und 0 implementieren

    } while (menue_wahl != 0);

    return 0;
}''',
      solutionCode: '''#include <stdio.h>

void werte_aus(const int daten[], int laenge, double *schnitt_out, int *max_out) {
    if (schnitt_out == NULL || max_out == NULL || laenge <= 0) {
        return;
    }

    int summe = 0;
    *max_out = daten[0];

    for (int i = 0; i < laenge; i++) {
        summe += daten[i];
        if (daten[i] > *max_out) {
            *max_out = daten[i];
        }
    }
    *schnitt_out = (double)summe / laenge;
}

int main(void) {
    const int ANZAHL_WERTE = 5;
    int messwerte[5] = {12, 45, 23, 67, 38};
    int menue_wahl = -1;

    do {
        printf("\\n=== Block 125 Sensor-Cockpit ===\\n");
        printf("[1] Messreihe anzeigen  [2] Statistik  [3] Wert aendern  [0] Ende -> ");
        if (scanf("%i", &menue_wahl) != 1) {
            break;
        }

        switch (menue_wahl) {
            case 1:
                for (int i = 0; i < ANZAHL_WERTE; i++) {
                    printf("Sensor [%d]: %4d Einheiten\\n", i, messwerte[i]);
                }
                break;

            case 2: {
                double schnitt = 0.0;
                int spitze = 0;
                werte_aus(messwerte, ANZAHL_WERTE, &schnitt, &spitze);
                printf("Durchschnitt: %.2f | Maximum: %4d\\n", schnitt, spitze);
                break;
            }

            case 3: {
                int idx = 0;
                int neuer_wert = 0;
                printf("Welchen Index aendern (0 bis 4)? ");
                scanf("%i", &idx);
                if (idx >= 0 && idx < ANZAHL_WERTE) {
                    printf("Neuer Messwert: ");
                    scanf("%i", &neuer_wert);
                    messwerte[idx] = neuer_wert;
                    printf("Gespeichert!\\n");
                } else {
                    printf("Stopp: Index ausserhalb des Arrays!\\n");
                }
                break;
            }

            case 0:
                printf("Block 125 erfolgreich gemeistert! Bis bald!\\n");
                break;

            default:
                printf("Bitte 0, 1, 2 oder 3 waehlen.\\n");
                break;
        }
    } while (menue_wahl != 0);

    return 0;
}''',
      solutionExplanation:
          'Stark! In diesen ~65 Zeilen steckt das komplette Fundament aus Block 125: sauberes snake_case, Typecasting, %4d/%.2f, scanf mit &, Verzweigungen mit Bereichsschutz, Schleifen, Arrays, NULL-gesicherte Pointer und eine modulare Funktion!',
      xp: 50,
    ),
  ],
);
