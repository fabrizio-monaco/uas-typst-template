# Typst-Vorlage für Hausarbeiten an der Frankfurt UAS

Eine Vorlage für Haus-, Seminar- und Abschlussarbeiten an der Frankfurt
University of Applied Sciences. Um das Aussehen kümmert sich die Vorlage,
du schreibst nur deinen Text.

Automatisch erledigt werden:

- Titelblatt mit allen Gruppenmitgliedern und Matrikelnummern
- Inhalts-, Abbildungs-, Tabellen- und Abkürzungsverzeichnis
- Seitenzahlen: Titelblatt ohne, Verzeichnisse römisch, Text ab 1
- Zitate und Literaturverzeichnis nach APA
- Eigenständigkeitserklärung (bei Gruppenarbeit mit Kapitelzuordnung)

[Typst](https://typst.app) funktioniert ähnlich wie LaTeX, ist aber deutlich
einfacher: Du schreibst normalen Text mit ein paar Zeichen für die
Formatierung, und daraus entsteht ein PDF.

## 1. Installation

**Empfohlen: VS Code mit Tinymist.** Die Erweiterung Tinymist bringt Typst
gleich mit. Du musst also nichts weiter installieren.

1. [VS Code](https://code.visualstudio.com) installieren.
2. Diese Vorlage herunterladen oder klonen und in VS Code öffnen
   (*Datei → Ordner öffnen*).
3. Die Erweiterung **Tinymist** installieren. VS Code schlägt sie beim Öffnen
   automatisch vor.
4. `main.typ` öffnen, dann `Strg+Umschalt+P` → **Typst: Pin Main**. So weiß
   VS Code, dass `main.typ` die Hauptdatei ist.
5. `Strg+Umschalt+P` → **Typst Preview: Preview Opened File**. Rechts
   erscheint die Live-Vorschau.

Bei jedem Speichern entsteht `main.pdf`.

**Alternativ im Browser:** Auf [typst.app](https://typst.app) ein Projekt
anlegen und alle Dateien hochladen. Dort fehlt allerdings die Schrift
Calibri, du müsstest die Schriftdateien mit hochladen.

**Alternativ auf der Kommandozeile:**

```sh
winget install --id Typst.Typst   # Windows
brew install typst                # macOS

typst watch main.typ              # erzeugt main.pdf bei jeder Änderung
```

## 2. Loslegen

Du arbeitest nur im Ordner **`arbeit/`**. Alles andere gehört zur Vorlage
und kann später aktualisiert werden, ohne dass dein Text verloren geht.

| Datei | Inhalt |
| --- | --- |
| `arbeit/angaben.toml` | Titel, Namen, Matrikelnummern, Prüfer, Abkürzungen |
| `arbeit/text.typ` | dein Text |
| `arbeit/literatur.bib` | deine Quellen |
| `arbeit/anhang.typ` | Anhang (leer lassen = kein Anhang) |
| `arbeit/kurzfassung.typ` | Abstract (leer lassen = keins) |
| `arbeit/titelblatt.typ` | eigenes Titelblatt (leer lassen = Standard) |
| `arbeit/bilder/` | deine Abbildungen |

1. **`angaben.toml` ausfüllen.** Bei Gruppenarbeiten bekommt jede Person
   einen eigenen `[[autoren]]`-Block. Unter `kapitel` steht, wer welche
   Kapitel geschrieben hat.
2. **In `text.typ` schreiben.** Der Beispieltext zeigt alles Wichtige.
   Ersetze ihn einfach durch deinen eigenen.
3. **Quellen in `literatur.bib` eintragen** und im Text mit `@kürzel`
   zitieren.
4. **Abgeben:** `main.pdf` so umbenennen, wie es verlangt ist (z. B.
   `Nachname.pdf`).

## 3. Spickzettel

| Du schreibst | Ergebnis |
| --- | --- |
| `= Einleitung` | Kapitel „1 Einleitung“ |
| `== Problemstellung` | Unterkapitel „1.1 Problemstellung“ |
| eine leere Zeile | neuer Absatz |
| `*fett*`, `_kursiv_` | **fett**, *kursiv* |
| `- Punkt` / `+ Punkt` | Aufzählung / nummerierte Liste |
| `#footnote[Text]` | Fußnote |
| `@mustermann2024` | (Mustermann & Beispiel, 2024) |
| `@musterfrau2021[S. 45]` | (Musterfrau, 2021, S. 45) |
| `#cite(<musterfrau2021>, form: "prose")` | Musterfrau (2021) |
| `= Fazit <fazit>` … `@fazit` | Verweis „Kapitel 4“ |
| `#todo[noch prüfen]` | gelbe Markierung für offene Stellen |
| `// Notiz` | Kommentar, erscheint nicht im PDF |

Die Zeichen `# @ $ * _` haben eine Sonderbedeutung. Brauchst du sie als
normales Zeichen, setze einen Rückstrich davor: `\#`, `\@`, `\$`.

Mehr dazu im [Typst-Tutorial](https://typst.app/docs/tutorial/).

## 4. Quellen

Das Literaturverzeichnis enthält automatisch alle Quellen, die du im Text
zitierst. Am bequemsten sammelst du deine Quellen mit
[Zotero](https://www.zotero.org) und exportierst sie als BibTeX nach
`arbeit/literatur.bib`. Von Hand sieht ein Eintrag so aus:

```bibtex
@book{musterfrau2021,
  author    = {Musterfrau, Erika},
  title     = {Wissenschaftliches Arbeiten: Ein Leitfaden},
  edition   = {2},
  publisher = {Beispielverlag},
  year      = {2021},
}

@article{mustermann2024,
  author  = {Mustermann, Max and Beispiel, Bianca},
  title   = {Titel des Artikels},
  journal = {Name der Fachzeitschrift},
  volume  = {12},
  pages   = {102--118},
  year    = {2024},
  doi     = {10.0000/beispiel.2024.001},
}
```

Mehrere Personen werden mit `and` getrennt. Organisationen als Autor
schreibst du in doppelte Klammern: `{{Statistisches Bundesamt}}`.

## 5. Abbildungen und Tabellen

```typ
#abbildung(
  image("bilder/diagramm.png", width: 80%),
  [Titel der Abbildung],
  quelle: [Eigene Darstellung],
) <abb-diagramm>

#figure(
  table(columns: 2, [*A*], [*B*], [1], [2]),
  caption: [Titel der Tabelle],
) <tab-beispiel>

Siehe @abb-diagramm und @tab-beispiel.
```

## 6. Wenn etwas nicht klappt

- **„Problem in arbeit/angaben.toml“:** In der Meldung steht, was falsch
  ist. Meist fehlt ein Anführungszeichen, oder bei einer Zahl steht ein
  Komma statt eines Punkts (`1.5` statt `1,5`).
- **Zitate in `text.typ` werden rot markiert:** Führe in VS Code einmal
  *Typst: Pin Main* aus (siehe Installation, Schritt 4).
- **„key not found“:** Das Kürzel nach `@` gibt es in `literatur.bib`
  nicht. Prüfe die Schreibweise.

## 7. An dein Modul anpassen

- **Zitierstil:** In `angaben.toml` bei `zitierstil` eintragen: `"apa"`
  (Standard), `"harvard"`, `"ieee"`, `"chicago"`, `"chicago-fussnoten"`,
  `"mla"`, `"din-iso-690"` oder `"din-iso-690-numerisch"`. Hast du vom
  Prüfer eine `.csl`-Datei bekommen, lege sie in `arbeit/` und trage z. B.
  `zitierstil = "arbeit/meinstil.csl"` ein.
- **Andere Formvorgaben** (Schrift, Ränder, Zeilenabstand, Absatzabstand,
  Einzug, Seitenzahlen …): Die Standardwerte stehen in
  `vorlage/standard.toml`. Abweichungen für deine Arbeit trägst du in
  `arbeit/angaben.toml` ein, wie unten in der Datei beschrieben.
- **Anderes Titelblatt:** In `arbeit/titelblatt.typ` steht ein Beispiel.
  Entferne die `//` und passe es an.

## 8. Weitergeben und aktualisieren

- **Andere Hochschule oder anderer Fachbereich:** Name, Logo und
  Erklärungstext änderst du in `vorlage/standard.toml`.
- **Vorlage aktualisieren:** Die neue Version herunterladen und deinen
  Ordner `arbeit/` hineinkopieren. Wenn du mit Git arbeitest, holst du die
  neue Version per `git pull` aus dem Vorlagen-Repository. Updates ändern
  `arbeit/` nie, deshalb gibt es keine Konflikte.

---

Hinweise für KI-Assistenten und für die Betreuung der Vorlage stehen in
[AGENTS.md](AGENTS.md).
