# Grundlagen Programmieren mit C – FiSi 10-Tage-Lernplattform

Interaktive, didaktisch strukturierte **Flutter Web App** für den 10-Tage-Intensivkurs **„Grundlagen Programmieren mit C (für Fachinformatiker Systemintegration / FiSi)“**.

## Features & Didaktik
- **10 vollständig ausgearbeitete Tagesmodule** (Tag 1: Einstieg & Compiler bis Tag 10: Zeiger/Pointer & FiSi-CLI-Abschlussprojekt).
- **50 interaktive Übungen** (5 pro Tag), die an jedem Tag alle **4 Pflicht-Aufgabentypen** abdecken:
  1. **Multiple-Choice-Fragen** mit didaktischer Begründung zu jeder einzelnen Antwortoption.
  2. **Deterministische Output- & Lückentext-Aufgaben** mit C-Whitespace-Normalisierung, gestuften Hinweisen und Musterlösung.
  3. **Syntaxfehler-Suche („Finde den Bug!“)** mit anklickbaren Code-Zeilen, Live-Korrekturfeld und Hervorhebung des reparierten Codes.
  4. **Online-IDE-Praxisaufgaben** mit direkter Integration von [online-ide.com](https://www.online-ide.com/), Starter-Code, Musterlösung und Fortschritts-Checkbox.
- **Spaced Repetition (Fehler-Training):** Falsch beantwortete Übungen landen automatisch im Wiederholungs-Trainer (+10 Bonus-XP beim Meistern).
- **Persistenz & Gamification:** Lokale Speicherung im Browser (`shared_preferences`) für Fortschritt, XP, Lern-Rang (*C-Azubi* bis *FiSi C-Profi*), Tages-Streak und Dark/Light-Theme.

## Projektstruktur (`lib/`)
```text
lib/
├── main.dart                         # Einstiegspunkt & Provider-Setup
├── theme/app_theme.dart              # Dark/Light Material-3 Entwickler-Theme & Monospace-Styles
├── models/course_models.dart         # Datenmodelle (CourseDay, TheorySection, Exercise-Typen)
├── utils/
│   ├── code_validator.dart           # Deterministische Antwort- & C-Code-Validierung
│   └── ide_launcher.dart             # Clipboard-Copy & Öffnen von https://www.online-ide.com/
├── providers/progress_provider.dart  # State Management & Browser-Persistenz (SharedPreferences)
├── data/
│   ├── curriculum_data.dart          # Zentrale Aggregation aller 10 Kurstage
│   └── days/day_01.dart .. day_10.dart # Fachinhalte & Aufgaben für Tag 1 bis Tag 10
├── widgets/
│   ├── c_code_block.dart             # Custom C-Syntax-Highlighter + Kopieren/Testen-Buttons
│   ├── theory_section_card.dart      # Micro-Learning-Karten & Merksatz-/Stolperfallen-Boxen
│   ├── top_progress_header.dart      # Fortschrittsleiste, Rang, Online-IDE-Button, Reset
│   ├── sidebar_navigation.dart       # Lernpfad-Übersicht (Tag 1 bis Tag 10)
│   └── exercises/                    # Interaktive Widgets für alle 4 Aufgabentypen
└── screens/
    ├── home_shell_screen.dart        # Responsives Layout (Desktop-Sidebar / Mobile-Drawer)
    ├── dashboard_view.dart           # Kurs-Übersicht & Gamification-Kennzahlen
    ├── day_module_view.dart          # Tagesmodul-Ansicht (Lernziele, Theorie, Übungen)
    └── review_view.dart              # Spaced-Repetition-Fehlertrainer
```

## Neue Übungen hinzufügen
Öffne einfach die gewünschte Tagesdatei unter `lib/data/days/day_XX.dart` und füge in der Liste `exercises: [...]` ein neues Objekt einer der vier Klassen (`MultipleChoiceExercise`, `ExactInputExercise`, `BugFinderExercise` oder `IdePracticeExercise`) mit einer eindeutigen `id` hinzu. Fortschrittsbalken, Gesamtaufgabenzahl und maximale XP passen sich automatisch an!

## Lokale Entwicklung & Web-Build
```bash
flutter pub get
flutter analyze
flutter test
flutter build web --release
```
