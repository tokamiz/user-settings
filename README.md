# User Settings

## User Settings App mit persistenter Speicherung

Erstelle eine umfassende Flutter-App für **Benutzereinstellungen**, die verschiedene Einstellungstypen verwaltet und **persistent mit SharedPreferences** speichert.

**Funktionale Anforderungen:**
- **Theme-Modi**: System (folgt Telefon-Einstellung), Hell, Dunkel
- **Benutzername** (TextField mit Speicher-Button)
- **Benachrichtigungen aktiviert** (Switch)
- **Lieblings-Kategorie** (DropdownButton mit mehreren Optionen)
- **Schriftgröße** (Slider von 12.0 bis 24.0)
- **Persistente Speicherung** aller Einstellungen mit SharedPreferences
- **Automatisches Laden** beim App-Start
- **Zurücksetzen-Funktion** für alle Einstellungen


- **App-Grundstruktur und Theme-System:**
- Neue Flutter-App mit einem Haupt-Screen erstellen
- `MaterialApp` mit `theme`, `darkTheme` und `themeMode` konfigurieren
- Theme-Auswahl UI (RadioButtons oder DropdownButton)
- State Management für Theme-Modus implementieren


- **Benutzereinstellungen UI erstellen:**
- TextField für Benutzername mit Speicher-Button
- Switch für Benachrichtigungen
- DropdownButton für Lieblings-Kategorie (z.B. "Sport", "Musik", "Filme", "Gaming")
- Slider für Schriftgröße (12.0 bis 24.0)
- Übersichtliches Layout mit Labels und aktuellen Werten


- **SharedPreferences Integration:**
- SharedPreferences Dependency zur `pubspec.yaml` hinzufügen
- Funktionen zum Speichern aller Einstellungstypen
- Funktionen zum Laden aller Einstellungen beim App-Start
- Sofortiges Speichern bei jeder Einstellungsänderung


- **Erweiterte Funktionen:**
- "Alle Einstellungen zurücksetzen"-Button implementieren
- Standardwerte für alle Einstellungen definieren
- SharedPreferences komplett löschen oder auf Default-Werte setzen
- Visuelle Bestätigung nach dem Zurücksetzen


## Abgabe

Pushe deine Lösung in dieses Repository und warte auf Feedback im Feedback PR.
