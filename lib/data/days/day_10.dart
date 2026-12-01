import '../../models/course_models.dart';

final CourseDay day10 = CourseDay(
  dayNumber: 10,
  title: 'Zeiger-Grundlagen (Pointer) & FiSi-Abschlussprojekt',
  subtitle: 'Speicheradressen (&), Dereferenzierung (*), NULL-Sicherheit & komplettes CLI-Tool',
  fisiFocus: 'Direkter RAM-Zugriff, Call-by-Reference für Systemfunktionen & komplettes FiSi-Health-CLI-Tool',
  estimatedMinutes: 60,
  learningGoals: [
    'Das Zusammenspiel aus Adressoperator (&) und Dereferenzierungsoperator (*) anschaulich erklären.',
    'Zeigervariablen (z. B. int *ptr = &port;) sauber initialisieren und vor der Nutzung gegen NULL absichern.',
    'Mithilfe von Zeigern (Call-by-Reference) Originalvariablen aus einer Funktion heraus verändern bzw. mehrere Ergebnisse liefern.',
    'Alle Konzepte der Tage 1–10 in einem vollständigen FiSi-CLI-Praxisprojekt zusammenführen.',
  ],
  theorySections: [
    TheorySection(
      title: '1. Was ist ein Zeiger (Pointer)? Hausnummern im Arbeitsspeicher!',
      paragraphs: [
        'Jedes Byte im RAM besitzt eine eindeutige numerische Speicheradresse (wie eine Hausnummer, z. B. 0x7ffee4b2a8fc). Ein Zeiger (Pointer) ist einfach eine Variable, die keinen normalen Zahlenwert speichert, sondern genau eine solche Speicheradresse!',
        'Du kennst Zeiger sogar schon seit Tag 2: Bei scanf("%d", &port) hast du mit &port einen Zeiger auf port übergeben! Zwei Operatoren musst du auseinanderhalten:',
      ],
      bulletPoints: [
        '&var (Adressoperator): „Gib mir die Speicheradresse, unter der var im RAM wohnt.“',
        'int *ptr (bei der Deklaration): „ptr ist eine Zeigervariable auf einen int-Wert.“',
        '*ptr (Dereferenzierung im Code): „Folge der Adresse in ptr und lies/ändere den dort gespeicherten Wert!“',
      ],
      codeExample: '''#include <stdio.h>

int main(void) {
    int port = 80;
    int *ptr = &port; // ptr speichert jetzt die RAM-Adresse von port

    printf("Adresse im RAM: %p\\n", (void *)ptr);
    printf("Wert ueber *ptr: %d\\n", *ptr); // 80

    *ptr = 443; // Aendert den Wert an der Zieladresse -> port ist jetzt 443!
    printf("Neuer Wert von port: %d\\n", port);
    return 0;
}''',
      codeCaption: 'Zeigerdeklaration, Adressausgabe mit %p und gezielte Wertänderung über *ptr',
      calloutType: CalloutType.stolperfalle,
      calloutTitle: 'Achtung Stolperfalle: NULL-Pointer niemals dereferenzieren!',
      calloutText:
          'Wenn ein Zeiger noch auf kein gültiges Ziel zeigt, initialisiere ihn IMMER mit NULL (int *ptr = NULL;). Prüfe vor jedem Zugriff if (ptr != NULL) – das Dereferenzieren eines NULL-Zeigers (*ptr) führt sofort zum Programmabsturz (Segmentation Fault)!',
    ),
    TheorySection(
      title: '2. Call-by-Reference: Mehrere Werte aus einer Funktion zurückgeben',
      paragraphs: [
        'An Tag 6 hast du gelernt, dass eine C-Funktion mit return nur EINEN einzigen Wert zurückgeben kann und Parameter nur kopiert werden.',
        'Mit Zeigern löst du dieses Problem elegant: Du übergibst die Adressen deiner Ergebnis-Variablen (&min, &max) an die Funktion, und die Funktion schreibt ihre Ergebnisse direkt über *min und *max in die Originale hinein!',
      ],
      codeExample: '''#include <stdio.h>

void analysierePorts(const int liste[], int n, int *minOut, int *maxOut) {
    if (minOut == NULL || maxOut == NULL || n <= 0) {
        return; // Sicherheitspruefung gegen NULL-Pointer!
    }
    *minOut = liste[0];
    *maxOut = liste[0];
    for (int i = 1; i < n; i++) {
        if (liste[i] < *minOut) *minOut = liste[i];
        if (liste[i] > *maxOut) *maxOut = liste[i];
    }
}

int main(void) {
    int aktivePorts[4] = {443, 22, 8443, 53};
    int kleinster = 0;
    int groesster = 0;

    analysierePorts(aktivePorts, 4, &kleinster, &groesster);
    printf("Kleinster Port: %d | Groesster Port: %d\\n", kleinster, groesster);
    return 0;
}''',
      codeCaption: 'Praxis-Muster aus der Systemprogrammierung: Zwei Ausgabeparameter via Pointer',
      calloutType: CalloutType.fisiPraxis,
      calloutTitle: 'FiSi-Praxisbezug: Linux-Syscalls & C-APIs verstehen',
      calloutText:
          'Fast alle Systemfunktionen unter Linux und Windows (z. B. getaddrinfo für DNS-Auflösung oder stat() für Dateiinfos) geben per return nur einen Fehlercode (0 = OK) zurück und schreiben die eigentlichen Daten über übergebene Pointer in deine Variablen!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'd10_mc1',
      dayNumber: 10,
      title: 'Operatoren & und * sicher unterscheiden',
      question:
          'Gegeben sei int fehler = 5; und int *p = &fehler;. Welcher Ausdruck liefert den Zahlenwert 5 (und NICHT die Speicheradresse)?',
      options: [
        McOption(
          text: 'p',
          explanation:
              'Falsch: p allein enthält die Speicheradresse von fehler, nicht den Wert 5.',
        ),
        McOption(
          text: '&p',
          explanation:
              'Falsch: &p liefert die Speicheradresse der Zeigervariable p selbst (Adresse eines Zeigers).',
        ),
        McOption(
          text: '*p',
          explanation:
              'Richtig! Der Dereferenzierungsoperator *p folgt der gespeicherten Adresse zum Ziel und liest dort den int-Wert 5 aus.',
        ),
        McOption(
          text: '&fehler',
          explanation:
              'Falsch: &fehler liefert die Speicheradresse von fehler im Arbeitsspeicher.',
        ),
      ],
      correctIndex: 2,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'd10_mc2',
      dayNumber: 10,
      title: 'Bedeutung und Nutzen von NULL',
      question:
          'Warum initialisiert man ungenutzte Zeiger in C konsequent mit int *ptr = NULL;?',
      options: [
        McOption(
          text: 'Weil NULL automatisch 1024 Bytes neuen Arbeitsspeicher reserviert.',
          explanation:
              'Falsch: NULL reserviert keinen Zielspeicher, sondern markiert explizit „zeigt aktuell nirgendwohin“.',
        ),
        McOption(
          text: 'Damit der Zeiger definiert „ungültig / leer“ ist und Funktionen dies vor einem Zugriff zuverlässig mit if (ptr != NULL) prüfen können, statt zufälligen RAM zu überschreiben.',
          explanation:
              'Exakt! Ein uninitialisierter („wilder“) Zeiger lässt sich nicht von einer gültigen Adresse unterscheiden; gegen NULL hingegen kann jede Funktion sauber prüfen.',
        ),
        McOption(
          text: 'Weil NULL den Wert der Zielvariable automatisch auf 0 zurücksetzt.',
          explanation:
              'Falsch: ptr = NULL ändert nur das Ziel des Zeigers selbst, kein bestehendes int-Objekt.',
        ),
        McOption(
          text: 'Weil C ohne = NULL gar nicht kompiliert.',
          explanation:
              'Falsch: Der Compiler lässt uninitialisierte Zeiger syntaktisch durch – genau deshalb ist Disziplin beim Initialisieren so wichtig!',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'd10_input1',
      dayNumber: 10,
      title: 'Output bestimmen: Werttausch (Swap) über Zeiger',
      prompt:
          'Was gibt das folgende C-Programm nach dem Aufruf von tausche(&a, &b) exakt auf der Konsole aus?',
      codeSnippet: '''#include <stdio.h>

void tausche(int *x, int *y) {
    int temp = *x;
    *x = *y;
    *y = temp;
}

int main(void) {
    int a = 80;
    int b = 443;
    tausche(&a, &b);
    printf("a=%d, b=%d", a, b);
    return 0;
}''',
      placeholder: 'Exakte Ausgabe eingeben...',
      acceptedAnswers: [
        'a=443, b=80',
      ],
      caseSensitive: true,
      normalizeCWhitespace: false,
      hints: [
        'Tipp 1: tausche() erhält über &a und &b direkten Zugriff auf die Originale in main().',
        'Tipp 2: temp merkt sich 80, *x (also a) wird auf 443 gesetzt, und *y (also b) erhält temp (80).',
      ],
      sampleSolution: 'a=443, b=80',
      explanation:
          'Durch Call-by-Reference mit int *x und int *y vertauscht die Funktion direkt die Speicherinhalte von a und b in main(). Danach ist a=443 und b=80.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'd10_bug1',
      dayNumber: 10,
      title: 'Finde den Bug: Segmentation Fault durch NULL-Dereferenzierung',
      instructions:
          'In Zeile 9 stürzt das Programm ab, weil die Sicherheitsprüfung in Zeile 4 genau verkehrt herum formuliert wurde! Klicke auf Zeile 4 und korrigiere die NULL-Prüfung!',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'void resetZaehler(int *zaehlerPtr) {',
        '    if (zaehlerPtr != NULL) {',
        '        return;',
        '    }',
        '    *zaehlerPtr = 0;',
        '}',
        '',
        'int main(void) {',
        '    resetZaehler(NULL);',
        '    printf("Sicherheitstest abgeschlossen.\\n");',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 4,
      acceptedFixedLines: [
        'if (zaehlerPtr == NULL) {',
        'if (NULL == zaehlerPtr) {',
        'if (!zaehlerPtr) {',
      ],
      fullFixedCode: '''#include <stdio.h>

void resetZaehler(int *zaehlerPtr) {
    if (zaehlerPtr == NULL) {
        return;
    }
    *zaehlerPtr = 0;
}

int main(void) {
    resetZaehler(NULL);
    printf("Sicherheitstest abgeschlossen.\\n");
    return 0;
}''',
      hints: [
        'Tipp 1: Wann soll die Funktion sofort mit return; abbrechen? Wenn der Zeiger GÜLTIG ist (!= NULL) oder wenn er LEER ist (== NULL)?',
        'Tipp 2: Der Guard muss abbrechen, falls zaehlerPtr == NULL ist!',
      ],
      explanation:
          'Die Guard-Clause in Zeile 4 muss bei einem ungültigen Zeiger (zaehlerPtr == NULL) vorzeitig mit return abbrechen, damit Zeile 7 (*zaehlerPtr = 0;) nur für echte, gültige Speicheradressen ausgeführt wird.',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'd10_ide1',
      dayNumber: 10,
      title: 'Abschluss-Praxisprojekt: FiSi Server- & Port-Health-CLI-Tool',
      scenario:
          'Herzlichen Glückwunsch zu Tag 10! Im großen Abschlussprojekt kombinierst du Variablen, Schleifen, Verzweigungen, Funktionen, Arrays, Strings und Zeiger zu einem echten interaktiven Diagnose-CLI-Tool für Systemintegratoren!',
      requirements: [
        'Verwalte ein Array bekannter Server-Ports int ports[5] = {22, 53, 80, 443, 3306}; und ein Array gemessener Antwortzeiten double latenzen[5] = {4.2, 11.8, 18.5, 21.0, 92.4};.',
        'Implementiere eine Funktion void berechneStatistik(const double werte[], int n, double *schnittOut, double *maxOut, int *warnungenOut), die per Pointer Durchschnitt, Maximum und Anzahl der Warnungen (> 50.0 ms) berechnet (inkl. NULL-Check!).',
        'Implementiere ein interaktives Menü (do-while oder Befehlsabfrage): [1] Alle Dienste & Latenzen listen, [2] Health-Statistik über Pointer-Funktion anzeigen, [3] Einzelnen Port suchen, [0] Programm sauber beenden.',
        'Teste alle Menüpunkte live in der Online-IDE!',
      ],
      starterCode: '''#include <stdio.h>
#include <string.h>

#define ANZAHL_DIENSTE 5

// TODO 1: Implementiere berechneStatistik mit Pointer-Ausgabeparametern (inkl. NULL-Pruefung!)
void berechneStatistik(const double werte[], int n,
                       double *schnittOut, double *maxOut, int *warnungenOut) {
    if (schnittOut == NULL || maxOut == NULL || warnungenOut == NULL || n <= 0) {
        return;
    }
    // Deine Auswertungslogik hier...
}

const char* dienstNameFuerPort(int port) {
    switch (port) {
        case 22:   return "SSH";
        case 53:   return "DNS";
        case 80:   return "HTTP";
        case 443:  return "HTTPS";
        case 3306: return "MySQL";
        default:   return "Unbekannt";
    }
}

int main(void) {
    int ports[ANZAHL_DIENSTE] = {22, 53, 80, 443, 3306};
    double latenzen[ANZAHL_DIENSTE] = {4.2, 11.8, 18.5, 21.0, 92.4};
    int wahl = -1;

    do {
        printf("\\n=== FiSi Health-Monitor CLI ===\\n");
        printf("[1] Dienst-Tabelle anzeigen\\n");
        printf("[2] Latenz-Statistik berechnen (Pointer)\\n");
        printf("[3] Port in Ueberwachung suchen\\n");
        printf("[0] Beenden\\n");
        printf("Auswahl: ");
        if (scanf("%d", &wahl) != 1) break;

        // TODO 2: switch(wahl) fuer Menuepunkte 1, 2, 3 und 0 ausprogrammieren

    } while (wahl != 0);

    return 0;
}''',
      solutionCode: '''#include <stdio.h>
#include <stdbool.h>

#define ANZAHL_DIENSTE 5

void berechneStatistik(const double werte[], int n,
                       double *schnittOut, double *maxOut, int *warnungenOut) {
    if (schnittOut == NULL || maxOut == NULL || warnungenOut == NULL || n <= 0) {
        return;
    }

    double summe = 0.0;
    *maxOut = werte[0];
    *warnungenOut = 0;

    for (int i = 0; i < n; i++) {
        summe += werte[i];
        if (werte[i] > *maxOut) {
            *maxOut = werte[i];
        }
        if (werte[i] > 50.0) {
            (*warnungenOut)++;
        }
    }
    *schnittOut = summe / n;
}

const char* dienstNameFuerPort(int port) {
    switch (port) {
        case 22:   return "SSH";
        case 53:   return "DNS";
        case 80:   return "HTTP";
        case 443:  return "HTTPS";
        case 3306: return "MySQL";
        default:   return "Unbekannt";
    }
}

int main(void) {
    int ports[ANZAHL_DIENSTE] = {22, 53, 80, 443, 3306};
    double latenzen[ANZAHL_DIENSTE] = {4.2, 11.8, 18.5, 21.0, 92.4};
    int wahl = -1;

    do {
        printf("\\n=== FiSi Health-Monitor CLI ===\\n");
        printf("[1] Dienst-Tabelle anzeigen\\n");
        printf("[2] Latenz-Statistik berechnen (Pointer)\\n");
        printf("[3] Port in Ueberwachung suchen\\n");
        printf("[0] Beenden\\n");
        printf("Auswahl: ");
        if (scanf("%d", &wahl) != 1) {
            break;
        }

        switch (wahl) {
            case 1:
                printf("\\nPort  | Dienst    | Latenz    | Status\\n");
                printf("------------------------------------------\\n");
                for (int i = 0; i < ANZAHL_DIENSTE; i++) {
                    const char *status = (latenzen[i] > 50.0) ? "WARNING" : "OK";
                    printf("%-5d | %-9s | %6.1f ms | [%s]\\n",
                           ports[i], dienstNameFuerPort(ports[i]), latenzen[i], status);
                }
                break;

            case 2: {
                double schnitt = 0.0;
                double maximum = 0.0;
                int warnungen = 0;
                berechneStatistik(latenzen, ANZAHL_DIENSTE, &schnitt, &maximum, &warnungen);
                printf("\\n--- Gesamt-Statistik ---\\n");
                printf("Durchschnitt: %.2f ms\\n", schnitt);
                printf("Peak-Latenz:  %.2f ms\\n", maximum);
                printf("Warnungen:    %d Dienst(e) > 50 ms\\n", warnungen);
                break;
            }

            case 3: {
                int suchPort = 0;
                bool gefunden = false;
                printf("Gesuchten Port eingeben: ");
                scanf("%d", &suchPort);
                for (int i = 0; i < ANZAHL_DIENSTE; i++) {
                    if (ports[i] == suchPort) {
                        printf("Gefunden: Port %d (%s) antwortet in %.1f ms.\\n",
                               suchPort, dienstNameFuerPort(suchPort), latenzen[i]);
                        gefunden = true;
                        break;
                    }
                }
                if (!gefunden) {
                    printf("Port %d wird aktuell nicht ueberwacht.\\n", suchPort);
                }
                break;
            }

            case 0:
                printf("Monitor sauber beendet. Auf Wiedersehen!\\n");
                break;

            default:
                printf("Ungueltige Auswahl! Bitte 0 bis 3 eingeben.\\n");
                break;
        }
    } while (wahl != 0);

    return 0;
}''',
      solutionExplanation:
          'Dieses Abschlussprojekt vereint alle Bausteine des 10-Tage-Kurses: #define-Konstanten, Arrays, formatierte Tabellenausgabe, switch/case, Suchschleife mit break und eine NULL-gesicherte Statistikfunktion mit drei Pointer-Ausgabeparametern.',
      xp: 50,
    ),
  ],
);
