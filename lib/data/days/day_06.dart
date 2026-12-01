import '../../models/course_models.dart';

final CourseDay day06 = CourseDay(
  dayNumber: 6,
  title: 'Funktionen, Parameter & Scope',
  subtitle: 'Sauberer, wiederverwendbarer Code nach dem DRY-Prinzip (Don’t Repeat Yourself)',
  fisiFocus: 'Wiederverwendbare Prüf- und Umrechnungsfunktionen (Bytes → GiB, Port-Check, Temperatur-Check)',
  estimatedMinutes: 50,
  learningGoals: [
    'Funktionsdeklaration (Prototyp) und Funktionsdefinition klar voneinander abgrenzen.',
    'Funktionen mit passenden Parametertypen und Rückgabewerten (oder void ohne Rückgabe) entwickeln.',
    'Das Prinzip „Call-by-Value“ in C sowie den Gültigkeitsbereich (lokaler vs. globaler Scope) durchschauen.',
    'Große main()-Programme in kleine, testbare Hilfsfunktionen zerlegen.',
  ],
  theorySections: [
    TheorySection(
      title: '1. Deklaration (Prototyp) vs. Definition & Rückgabewerte',
      paragraphs: [
        'C liest Quellcode streng von oben nach unten. Wenn du eine eigene Funktion erst UNTERHALB von main() ausprogrammierst, musst du sie OBERHALB von main() durch ihren Funktionsprototyp (Kopfzeile mit Semikolon) bekannt machen.',
        'Jede Funktion gibt vor ihrem Namen ihren Rückgabetyp an (z. B. int, double, bool). Gibt eine Funktion keinen Wert zurück (z. B. reine Konsolenausgabe), lautet der Typ void.',
      ],
      codeExample: '''#include <stdio.h>
#include <stdbool.h>

// Funktionsdeklaration (Prototyp)
double mibZuGib(int mib);
void druckeTrennlinie(void);

int main(void) {
    druckeTrennlinie();
    double ramGib = mibZuGib(16384);
    printf("Arbeitsspeicher: %.2f GiB\\n", ramGib);
    druckeTrennlinie();
    return 0;
}

// Funktionsdefinitionen
double mibZuGib(int mib) {
    return (double)mib / 1024.0;
}

void druckeTrennlinie(void) {
    printf("--------------------------------\\n");
}''',
      codeCaption: 'Saubere Trennung aus Prototypen oben, main() in der Mitte und Definitionen unten',
      calloutType: CalloutType.merksatz,
      calloutTitle: 'Merksatz: return beendet die Funktion sofort',
      calloutText:
          'Sobald in einer Funktion eine return-Anweisung ausgeführt wird, springt das Programm mit dem berechneten Wert unmittelbar zurück zum Aufrufer. Code, der direkt hinter einem unbedingten return steht, wird niemals erreicht („Unreachable Code“).',
    ),
    TheorySection(
      title: '2. Call-by-Value & Lokaler vs. Globaler Scope',
      paragraphs: [
        'In C werden normale Variablen per „Call-by-Value“ an Funktionen übergeben: Die Funktion erhält nur eine KOPIE des Wertes in einer eigenen lokalen Variable! Änderst du den Parameter in der Funktion, bleibt das Original in main() völlig unverändert.',
        'Variablen, die innerhalb von geschweiften Klammern { ... } angelegt werden, haben lokalen Scope – sie existieren nur dort und werden beim Verlassen der Funktion automatisch aus dem Stack-Speicher gelöscht.',
      ],
      codeExample: '''#include <stdio.h>

void setzeAufNull(int portKopie) {
    portKopie = 0; // Aendert NUR die lokale Kopie!
}

int main(void) {
    int dienstPort = 443;
    setzeAufNull(dienstPort);
    printf("Port in main bleibt: %d\\n", dienstPort); // Gibt weiterhin 443 aus!
    return 0;
}''',
      codeCaption: 'Demonstration von Call-by-Value: Das Original in main() bleibt geschützt',
      calloutType: CalloutType.fisiPraxis,
      calloutTitle: 'FiSi-Praxisbezug: Vermeide globale Variablen!',
      calloutText:
          'Globale Variablen (außerhalb aller Funktionen) können von überall unkontrolliert überschrieben werden und machen Fehlersuche in größeren Netzwerk-Daemons zur Qual. Übergib Werte sauber als Parameter und liefere Ergebnisse per return zurück!',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      id: 'd6_mc1',
      dayNumber: 6,
      title: 'Call-by-Value verstehen',
      question:
          'Was gibt das folgende Programm auf der Konsole aus?',
      codeSnippet: '''#include <stdio.h>

void verdoppeln(int x) {
    x = x * 2;
}

int main(void) {
    int zahl = 10;
    verdoppeln(zahl);
    printf("%d", zahl);
    return 0;
}''',
      options: [
        McOption(
          text: '20',
          explanation:
              'Vorsicht! verdoppeln() erhält per Call-by-Value nur eine Kopie des Wertes 10 und gibt nichts per return zurück.',
        ),
        McOption(
          text: '10',
          explanation:
              'Richtig! Da C Argumente standardmäßig per Call-by-Value kopiert, ändert x = x * 2 nur die lokale Kopie x. zahl in main() bleibt 10.',
        ),
        McOption(
          text: '0',
          explanation:
              'Falsch: zahl wurde mit 10 initialisiert und durch den Funktionsaufruf nicht überschrieben.',
        ),
        McOption(
          text: 'Compilerfehler, weil void-Funktionen keine Parameter haben dürfen.',
          explanation:
              'Falsch: void vorne bedeutet lediglich „kein Rückgabewert“ – Parameter in der Klammer sind problemlos erlaubt.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    MultipleChoiceExercise(
      id: 'd6_mc2',
      dayNumber: 6,
      title: 'Wozu dient ein Funktionsprototyp?',
      question:
          'Warum schreibt man in C häufig einen Funktionsprototyp wie int istPortGueltig(int port); vor main()?',
      options: [
        McOption(
          text: 'Damit die Funktion zur Laufzeit automatisch in einem eigenen CPU-Thread startet.',
          explanation:
              'Falsch: Ein Prototyp hat nichts mit Multithreading zu tun.',
        ),
        McOption(
          text: 'Damit der Compiler schon beim Lesen von main() den Funktionsnamen, die Parametertypen und den Rückgabetyp prüfen kann, auch wenn die Definition erst weiter unten folgt.',
          explanation:
              'Exakt! Der Prototyp informiert den Compiler vorab über die exakte Signatur der Funktion.',
        ),
        McOption(
          text: 'Weil man sich durch den Prototyp die eigentliche Programmierung der Funktion komplett spart.',
          explanation:
              'Falsch: Ohne dazugehörige Funktionsdefinition würde der Linker mit „undefined reference“ abbrechen.',
        ),
        McOption(
          text: 'Damit lokale Variablen der Funktion dauerhaft auf der Festplatte gespeichert werden.',
          explanation:
              'Falsch: Lokale Variablen liegen flüchtig auf dem Stack im RAM.',
        ),
      ],
      correctIndex: 1,
      xp: 25,
    ),
    ExactInputExercise(
      id: 'd6_input1',
      dayNumber: 6,
      title: 'Lückentext: Funktionskopf (Prototyp) formulieren',
      prompt:
          'Schreibe den korrekten Funktionsprototyp (inkl. Semikolon am Ende) für eine Funktion namens berechneNettohosts, die einen Parameter int praefix entgegennimmt und einen int zurückgibt:',
      codeSnippet: '''// Dein Funktionsprototyp oberhalb von main():''',
      placeholder: 'int berechneNettohosts(...);',
      acceptedAnswers: [
        'int berechneNettohosts(int praefix);',
        'int berechneNettohosts(int);',
      ],
      caseSensitive: true,
      normalizeCWhitespace: true,
      hints: [
        'Tipp 1: Aufbau eines Prototyps: <Rueckgabetyp> <Funktionsname>(<Parametertyp> <Parametername>);',
        'Tipp 2: Rückgabetyp ist int, Name ist berechneNettohosts, Parameter ist int praefix – abgeschlossen mit Semikolon (;).',
      ],
      sampleSolution: 'int berechneNettohosts(int praefix);',
      explanation:
          'Ein Funktionsprototyp besteht aus Rückgabetyp (int), Funktionsname (berechneNettohosts), Parameterliste (int praefix) und einem abschließenden Semikolon anstelle eines {}-Blocks.',
      xp: 30,
    ),
    BugFinderExercise(
      id: 'd6_bug1',
      dayNumber: 6,
      title: 'Finde den Bug: Vergessener Rückgabewert trotz double-Signatur',
      instructions:
          'Die Funktion soll Grad Celsius in Fahrenheit umrechnen und zurückgeben, liefert in main() aber Müllwerte bzw. erzeugt eine Compiler-Warnung. Klicke auf die fehlerhafte Zeile in der Funktion und ergänze das fehlende Schlüsselwort!',
      buggyLines: [
        '#include <stdio.h>',
        '',
        'double celsiusZuFahrenheit(double celsius) {',
        '    (celsius * 1.8) + 32.0;',
        '}',
        '',
        'int main(void) {',
        '    printf("Serverraum: %.1f F\\n", celsiusZuFahrenheit(22.0));',
        '    return 0;',
        '}',
      ],
      buggyLineNumber: 4,
      acceptedFixedLines: [
        'return (celsius * 1.8) + 32.0;',
        'return celsius * 1.8 + 32.0;',
      ],
      fullFixedCode: '''#include <stdio.h>

double celsiusZuFahrenheit(double celsius) {
    return (celsius * 1.8) + 32.0;
}

int main(void) {
    printf("Serverraum: %.1f F\\n", celsiusZuFahrenheit(22.0));
    return 0;
}''',
      hints: [
        'Tipp 1: In Zeile 4 wird die Formel zwar berechnet, das Ergebnis danach aber sofort verworfen!',
        'Tipp 2: Setze das Schlüsselwort return vor den Ausdruck in Zeile 4.',
      ],
      explanation:
          'Jede Nicht-void-Funktion muss ihr Ergebnis explizit mit dem Schlüsselwort return an den Aufrufer zurückgeben. Ohne return ist der Rückgabewert in C undefiniert!',
      xp: 35,
    ),
    IdePracticeExercise(
      id: 'd6_ide1',
      dayNumber: 6,
      title: 'Praxisaufgabe: Modulares Server-SLA-Rechner-Modul',
      scenario:
          'In Service-Level-Agreements (SLAs) wird die Verfügbarkeit in Prozent gemessen (z. B. 99.9 %). Schreibe zwei saubere C-Funktionen zur Auswertung der monatlichen Ausfallminuten (ein Monat = 43.200 Minuten).',
      requirements: [
        'Schreibe eine Funktion double berechneVerfuegbarkeit(int ausfallMinuten), die den Prozentsatz nach der Formel ((43200.0 - ausfallMinuten) / 43200.0) * 100.0 berechnet und per return zurückgibt.',
        'Schreibe eine zweite Funktion bool slaErfuellt(double verfuegbarkeit, double zielSla) (mit <stdbool.h>), die true zurückgibt, wenn verfuegbarkeit >= zielSla ist.',
        'Rufe beide Funktionen in main() für z. B. 30 Ausfallminuten und ein SLA-Ziel von 99.9 % auf und gib das Ergebnis mit 3 Nachkommastellen (%.3f %%) aus.',
      ],
      starterCode: '''#include <stdio.h>
#include <stdbool.h>

// TODO 1: Funktion double berechneVerfuegbarkeit(int ausfallMinuten)

// TODO 2: Funktion bool slaErfuellt(double verfuegbarkeit, double zielSla)

int main(void) {
    int ausfallMinuten = 30;
    double zielSla = 99.900;

    // TODO 3: Funktionen aufrufen und Bericht ausgeben

    return 0;
}''',
      solutionCode: '''#include <stdio.h>
#include <stdbool.h>

double berechneVerfuegbarkeit(int ausfallMinuten) {
    return ((43200.0 - ausfallMinuten) / 43200.0) * 100.0;
}

bool slaErfuellt(double verfuegbarkeit, double zielSla) {
    return verfuegbarkeit >= zielSla;
}

int main(void) {
    int ausfallMinuten = 30;
    double zielSla = 99.900;

    double erreicht = berechneVerfuegbarkeit(ausfallMinuten);
    printf("Ausfallzeit:     %d Minuten\\n", ausfallMinuten);
    printf("Verfuegbarkeit:  %.3f %% (Ziel: %.3f %%)\\n", erreicht, zielSla);

    if (slaErfuellt(erreicht, zielSla)) {
        printf("SLA-Status:      [ERFUELLT]\\n");
    } else {
        printf("SLA-Status:      [VERLETZT - Vertragsstrafe pruefen!]\\n");
    }

    return 0;
}''',
      solutionExplanation:
          'Durch Auslagerung der Berechnungs- und Prüflogik in zwei klar benannte Funktionen bleibt main() schlank, gut lesbar und jede Funktion kann für beliebige Server wiederverwendet werden.',
      xp: 50,
    ),
  ],
);
