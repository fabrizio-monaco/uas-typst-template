# AGENTS.md

Hinweise für KI-Assistenten (Claude Code, Codex, Copilot …) und für
Menschen, die die Vorlage betreuen.

## Worum es geht

Typst-Vorlage für wissenschaftliche Arbeiten (Haus-, Seminar- und
Abschlussarbeiten) an der Frankfurt University of Applied Sciences.

Die Nutzer/innen sind **Studierende ohne Programmierkenntnisse**. Für jede
Antwort und jede Änderung gilt deshalb:

- In einfachem Deutsch schreiben und Fachjargon erklären, außer die Person
  schreibt selbst technisch oder auf Englisch.
- Lieber eine Datei in `arbeit/` ändern, als neuen Code einzuführen.
- Fehlermeldungen in der Sprache der Studierenden formulieren: Was ist
  falsch, und wie wird es behoben?

## Aufbau und Zuständigkeiten (wichtigste Regel)

```
main.typ               VORLAGE  Hauptdatei: liest arbeit/*, ruft vorlage() auf
vorlage/standard.toml  VORLAGE  Standardwerte (Hochschule, Logo, Layout, Erklärungstext)
vorlage/vorlage.typ    VORLAGE  gesamtes Layout und die Prüfung von angaben.toml
vorlage/frauas-logo.svg VORLAGE
vorlage/CHANGELOG.md   VORLAGE  Änderungsprotokoll, Version auch in vorlage.typ
PDF-erstellen.cmd      VORLAGE  Doppelklick → <dateiname>.pdf (ruft vorlage/pdf-erstellen.ps1)
vorlage/pdf-erstellen.ps1 VORLAGE  nutzt typst.exe, sonst Kopie der von VS Code erzeugten main.pdf
README.md, AGENTS.md, CLAUDE.md, .vscode/, .gitignore, .gitattributes   VORLAGE
arbeit/                STUDIERENDE  alles, was zur eigenen Arbeit gehört
  angaben.toml         Titel, Autor/innen, Prüfer, Abkürzungen, Optionen
  text.typ             Fließtext (kann per #include weitere Dateien einbinden)
  literatur.bib        Quellen (BibTeX/BibLaTeX)
  anhang.typ           Anhang; leer bzw. nur Kommentare → kein Anhang
  kurzfassung.typ      Abstract; leer bzw. nur Kommentare → keins
  bilder/, schriften/  Bilder bzw. eigene Schriftdateien
  vorgaben.md          Notizen zu den Vorgaben des Prüfers (nicht im PDF)
privat/                NICHT IM REPO  lokale Notizen der Betreuung (per .git/info/exclude)
```

**`arbeit/` gehört den Studierenden. Vorlagen-Updates ändern dort nichts.**
Nur so lassen sich Updates ohne Merge-Konflikte übernehmen. Der Ordner
`arbeit/` im Vorlagen-Repository ist das Startbeispiel. Nach der
Veröffentlichung wird er nicht mehr verändert.

## Aufgabe A: Studierenden bei ihrer Arbeit helfen

- Ändere **nur Dateien in `arbeit/`**. Änderungen an `vorlage/` oder
  `main.typ` gehen beim nächsten Update verloren. Lässt sich ein Wunsch nur
  dort umsetzen, sag das und schlage vor, ihn der Vorlagen-Betreuung zu
  melden.
- **Erfinde niemals Quellen**, DOIs, Seitenzahlen oder Zitate. Trage in
  `literatur.bib` nur ein, was die Person liefert oder was du nachweislich
  geprüft hast. Fehlende Angaben kennzeichnest du mit `#todo[...]`.
- Zitierstil ist APA und verbindlich, ein Verstoß kann zu 0 Punkten führen.
  Kurzbeleg `@key` bzw. `@key[S. 45]`, im Satz
  `#cite(<key>, form: "prose")`. Literaturverzeichnisse nie von Hand
  schreiben.
- Neue Angaben gehören in `angaben.toml`. Welche Einträge erlaubt sind,
  steht in `_schema` in `vorlage/vorlage.typ`. Unbekannte Einträge
  erzeugen absichtlich einen Fehler.
- Gruppenarbeit: Jede Person braucht ein `[[autoren]]` mit `matrikel` und
  `kapitel`. Die Kapitelzuordnung ist Pflicht für die Erklärung.
- Bilder: `#abbildung(image("bilder/x.png", width: 80%, alt: "…"), [Titel], quelle: […])`.
  Der Pfad gilt relativ zu `arbeit/text.typ`.
- Vorgaben des Prüfers (Umfang, Abgabeformat …) stehen, falls ausgefüllt,
  in `arbeit/vorgaben.md`. Weise darauf hin, wenn der Text deutlich davon
  abweicht.
- Weichen Layout-Vorgaben vom Standard ab, überschreibe sie in
  `arbeit/angaben.toml` (Abschnitte `[layout]`/`[optionen]`) und nicht in
  `vorlage/standard.toml`.
- Inhaltliche Mitarbeit am Text: Die Arbeit ist eine Prüfungsleistung.
  Formuliere Vorschläge so, dass die Person sie selbst verantwortet, und
  erinnere bei Bedarf an `erklaerung.zusatz` in `angaben.toml`, falls die
  Prüfungsordnung eine Erklärung zur Nutzung von KI-Werkzeugen verlangt.

## Aufgabe B: Die Vorlage weiterentwickeln

Regeln:

1. **Keine Änderungen in `arbeit/`.** Auch nicht am Beispieltext, denn das
   würde bei allen Nutzer/innen Konflikte erzeugen.
2. **Keine echten Namen von Lehrenden** (Prüfer/innen, Betreuer/innen) im
   Repository, auch nicht in Beispielen, Tests oder Commit-Nachrichten.
   Beispiele nutzen Platzhalter („Prof. Dr. Vorname Nachname“) und
   erfundene Quellen (Mustermann, Musterfrau, example.org).
3. **Standardwerte gehören in `vorlage/standard.toml`** und nicht fest in
   den Code. Ein neuer Eintrag wird in `_schema` ergänzt, bekommt einen
   Standardwert in `standard.toml` und zusätzlich einen Rückfallwert im
   Code (`d.at(k, default: …)`), falls eine ältere `standard.toml` ihn
   nicht enthält.
4. **`angaben.toml` bleibt abwärtskompatibel.** Neue Einträge immer
   optional und mit Standardwert (`d.at("x", default: …)`) und in
   `_schema` ergänzen. Einträge nie umbenennen oder entfernen. Bei
   Umbenennungen den alten Namen weiter akzeptieren.
5. `main.typ` darf sich ändern, darf aber nur Dateien einbinden, die es im
   Beispiel-`arbeit/` schon gibt. Neue Pflichtdateien würden bestehende
   Arbeiten kaputt machen.
6. Fehlermeldungen über `_fehler(...)` in verständlichem Deutsch: Was ist
   falsch, und wie sieht es richtig aus?
7. Nach jeder Änderung `vorlagen-version` in `vorlage/vorlage.typ` erhöhen
   und `vorlage/CHANGELOG.md` ergänzen. MAJOR nur erhöhen, wenn Studierende
   etwas in `arbeit/` ändern müssen. Das soll möglichst vermieden werden.
8. Wird die Bedienung anders, `README.md` anpassen. Die README richtet sich
   an Nicht-Techniker: Schritt für Schritt, mit Beispielen, ohne Jargon.

Architektur von `vorlage/vorlage.typ`:

- `uas-arbeit(...)`: das Layout mit typisierten Parametern (Längen,
  Inhalte, Alignment). Sie ist auch direkt nutzbar, ohne TOML.
- `vorlage(standard:, angaben:, kurzfassung:, anhang:, literatur:, body)`:
  prüft beide TOML-Dateien auf unbekannte Einträge, legt `angaben` über
  `standard` (Abschnitte werden zusammengeführt, Listen ersetzt), wandelt
  die Werte um (Zahl → pt/cm, `""` → `none`, TOML-Datum →
  Text) und ruft `uas-arbeit` auf.
- Seitenzählung: Titelblatt ohne Zahl, danach `"I"` ab 1, Textteil `"1"`
  ab 1. Der Nachspann zählt per `<uas-vorspann-ende>`-Metadatum römisch
  weiter (`nachspann-roemisch`).
- Zeilenabstand: `top-edge: 0.8em`, `bottom-edge: -0.2em` (Zeilenbox
  genau 1em), `leading = faktor * 1.2em - 1em`. Das bildet Words
  „einfach/1,5-fach“ nach.
- `_ist-leer()` erkennt Dateien, die nur aus Kommentaren bestehen, damit
  optionale Teile entfallen.

## Zielplattform: Windows (nativ, ohne WSL)

Die Studierenden arbeiten unter **Windows** mit VS Code und Tinymist,
manche auch auf typst.app oder einem Mac. Daraus folgt:

- Es gibt kein `make`, `sed` oder `bash`. Hilfsskripte schreibst du als
  `.cmd` (Starter) plus PowerShell-Skript (`.ps1`, Windows PowerShell 5.1).
  Die `.ps1` darf **nur ASCII-Zeichen** enthalten (ae/oe/ue), denn PS 5.1
  liest Dateien ohne BOM als ANSI. Für `.cmd` und `.ps1` sorgt
  `.gitattributes` für CRLF-Zeilenenden.
- Calibri und Times New Roman sind unter Windows installiert. Auf
  Mac/Linux/typst.app kommen sie aus `arbeit/schriften/`, das VS Code über
  `tinymist.fontPaths` einbindet.
- Dateien können CRLF-Zeilenenden und UTF-8 mit BOM haben (Windows-Editor).
  Beides ist getestet und funktioniert.
- Ordnerpfade mit Leerzeichen und Umlauten (z. B. unter OneDrive) müssen
  funktionieren.
- **Typst-Version:** Tinymist bringt seine eigene Version mit, per winget
  installierte `typst.exe` sind oft älter. Die Vorlage muss mit **Typst
  0.14 und 0.15** funktionieren. Neue Typst-Funktionen nur nutzen, wenn
  0.14 sie schon kennt.

## Typst-Hinweise

- Pfade immer mit `/`, Backslashes sind seit 0.15 verboten. Absolute Pfade
  (`"/vorlage/…"`) beziehen sich auf das Projektverzeichnis, weil
  `main.typ` dort liegt.
- Bildpfade lösen relativ zu der Datei auf, in der `image()` steht. Darum
  übergibt `abbildung()` ein fertiges `image(...)` und keinen Pfad.
- `typst query` heißt seit 0.15 `typst eval`. Entfernt wurden `path` (jetzt
  `curve`), `pattern` (jetzt `tiling`) und `pdf.embed` (jetzt
  `pdf.attach`).
- PDF/UA-1: Outline-Einträge dürfen nicht in `strong()` o. Ä. gehüllt
  werden (TOCI-Fehler), deshalb dort `set text(weight: "bold")`. Bilder
  brauchen `alt`.
- `show page` wird nicht unterstützt (Warnung seit 0.15).

## Prüfen nach Änderungen

In PowerShell im Projektordner (unter Windows wird Calibri automatisch
gefunden; unter Linux/WSL `--font-path` auf einen Ordner mit Calibri setzen):

```powershell
typst compile main.typ test.pdf                      # muss ohne Warnung laufen
typst compile --pdf-standard ua-1 main.typ test.pdf  # barrierefrei (PDF/UA-1)
typst compile main.typ "$env:TEMP\seite-{0p}.png" --ppi 60   # Seiten als Bilder
.\PDF-erstellen.cmd -OhnePause                       # Abgabe-Skript testen
```

Die PNGs ansehen und vor allem auf Folgendes achten:

- Titelblatt
- Seitenzahlen: I/II im Vorspann, 1 … im Text, römisch im Nachspann
- Inhaltsverzeichnis
- APA-Ausgabe „(Musterfrau, 2021, S. 45)“
- Fußnoten 10 pt
- Erklärung mit Kapiteltabelle

Kompilieren muss ohne Warnungen gehen, abgesehen von fehlenden Schriften
auf Systemen ohne Calibri.

Für Änderungen an der TOML-Prüfung `angaben.toml` in einer Kopie gezielt
kaputt machen (Tippfehler im Namen, `"1,5"` statt `1.5`, `"ja"` statt
`true`, `[autoren]` statt `[[autoren]]`) und die Fehlermeldung lesen.

## Verteilung

Studierende sollen das Repository **forken oder klonen**, nicht über
GitHubs „Use this template“ kopieren. Sonst fehlt die gemeinsame
Git-Historie, und `git pull vorlage main` erzeugt beim ersten Mal
Konflikte. Ohne Git: neue Version herunterladen und den eigenen Ordner
`arbeit/` hineinkopieren (README, Abschnitt 8).
