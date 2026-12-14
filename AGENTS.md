# AGENTS.md

Typst-Vorlage für wissenschaftliche Arbeiten an der Frankfurt UAS. Die
Nutzer/innen sind Studierende, technisch interessiert, aber keine
Programmierer/innen. Antworte deshalb in einfachem Deutsch und halte
Lösungen klein: lieber eine Zeile in `arbeit/` als neuer Code.

## Aufbau

```
main.typ                Hauptdatei, bindet arbeit/* ein          (Vorlage)
vorlage/vorlage.typ     Layout + Prüfung der TOML-Angaben        (Vorlage)
vorlage/standard.toml   Standardwerte: Hochschule, Logo, Layout  (Vorlage)
vorlage/frauas-logo.svg                                          (Vorlage)
arbeit/                 alles, was zur eigenen Arbeit gehört      (Studierende)
  angaben.toml          Titel, Autor/innen, Prüfer, Abkürzungen; überschreibt standard.toml
  text.typ              Fließtext
  literatur.bib         Quellen
  anhang.typ, kurzfassung.typ   optional, leer = entfällt
  titelblatt.typ        optional, ersetzt das Standard-Titelblatt
  bilder/
```

**Die wichtigste Regel:** `arbeit/` gehört den Studierenden. Änderungen an
der Vorlage berühren diesen Ordner nie, dann bleiben Updates frei von
Konflikten.

## Wenn du Studierenden hilfst

- Ändere nur Dateien in `arbeit/`.
- Erfinde niemals Quellen, DOIs, Seitenzahlen oder Zitate. Wo Angaben
  fehlen, setze `#todo[...]`.
- Der Zitierstil steht in `angaben.toml` (`zitierstil`, Standard APA). Zitiere mit `@key`, `@key[S. 45]` oder
  `#cite(<key>, form: "prose")`. Schreib das Literaturverzeichnis nie von
  Hand.
- Weichen die Formvorgaben ab, überschreibe die Werte in
  `arbeit/angaben.toml`, nicht in `vorlage/standard.toml`.

## Wenn du die Vorlage weiterentwickelst

- Ändere nichts in `arbeit/`, auch nicht den Beispieltext.
- Kein Over-Engineering: keine Hilfsskripte, keine Build-Tools. Typst und
  VS Code mit Tinymist reichen.
- Keine echten Namen von Lehrenden, auch nicht in Beispielen oder Commits.
  Beispiele nutzen Platzhalter (Mustermann, Musterfrau, example.org).
- Ein neuer Eintrag in den TOML-Dateien ist immer optional. Ergänze ihn in
  `_schema`, gib ihm einen Standardwert in `standard.toml` und einen
  Rückfallwert im Code. Benenne nie bestehende Einträge um.
- Fehlermeldungen schreibst du über `_fehler(...)`, auf Deutsch, mit dem,
  was falsch ist, und wie es richtig geht.
- Erhöhe `vorlagen-version` in `vorlage/vorlage.typ` und ergänze
  `vorlage/CHANGELOG.md`.
- Die Vorlage muss mit Typst 0.14 und 0.15 laufen, denn Tinymist und
  `typst.exe` können unterschiedliche Versionen haben. Die meisten Nutzer
  arbeiten unter Windows.

Prüfen nach Änderungen:

```sh
typst compile main.typ test.pdf                       # ohne Fehler/Warnungen
typst compile main.typ "seite-{0p}.png" --ppi 60      # Seiten ansehen
```

Schau dir dabei an:

- Titelblatt
- Seitenzahlen: römisch im Vorspann, ab 1 im Text
- Inhaltsverzeichnis
- APA-Ausgabe
- Erklärung
