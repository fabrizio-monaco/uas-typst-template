# Vorlage für wissenschaftliche Arbeiten – Frankfurt UAS

Mit dieser Vorlage schreibst du deine **Hausarbeit, Seminararbeit oder
Abschlussarbeit** an der Frankfurt University of Applied Sciences. Um das
Aussehen kümmert sich die Vorlage. Du schreibst nur deinen Text.

Automatisch erledigt werden:

- Titelblatt mit Logo, allen Gruppenmitgliedern und Matrikelnummern
- Inhalts-, Abbildungs-, Tabellen- und Abkürzungsverzeichnis
- Seitenzahlen: Titelblatt ohne Zahl, Verzeichnisse römisch (I, II, …), Text ab 1
- Zitate und Literaturverzeichnis nach **APA**
- Eigenständigkeitserklärung mit Kapitelzuordnung bei Gruppenarbeiten
- Schrift Calibri 12 pt, Blocksatz, 1½-zeilig, Fußnoten 10 pt, Ränder nach Vorgabe

Die Vorlage nutzt [Typst](https://typst.app). Das ist ein modernes
Textsatz-Programm, ähnlich wie Word, nur dass du in einfachen Textdateien
schreibst. Programmieren musst du dafür nicht.

---

## Inhalt

1. [Einmalig einrichten](#1-einmalig-einrichten)
2. [Welche Dateien bearbeite ich?](#2-welche-dateien-bearbeite-ich)
3. [Schritt für Schritt zur fertigen Arbeit](#3-schritt-für-schritt-zur-fertigen-arbeit)
4. [Spickzettel: So schreibst du in Typst](#4-spickzettel-so-schreibst-du-in-typst)
5. [Zitieren nach APA und Quellen eintragen](#5-zitieren-nach-apa-und-quellen-eintragen)
6. [Abbildungen und Tabellen](#6-abbildungen-und-tabellen)
7. [Hilfe, es funktioniert nicht!](#7-hilfe-es-funktioniert-nicht)
8. [Die Vorlage aktualisieren](#8-die-vorlage-aktualisieren)
9. [Was die Vorlage einstellt](#9-was-die-vorlage-einstellt)

---

## 1. Einmalig einrichten

Es gibt zwei Wege. Wähle einen davon.

### Weg A: Auf deinem Computer mit VS Code (empfohlen)

1. **VS Code installieren:** https://code.visualstudio.com (kostenlos)
2. **Ordner öffnen:** In VS Code auf *Datei → Ordner öffnen…* gehen und
   diesen Vorlagen-Ordner auswählen. Wenn VS Code fragt, ob du den Autoren
   vertraust, mit *Ja* antworten.
3. **Erweiterung installieren:** Unten rechts erscheint die Frage, ob du die
   empfohlenen Erweiterungen installieren möchtest. Klicke auf
   *Installieren*. Erscheint die Frage nicht: links auf das Symbol mit den
   vier Quadraten (Erweiterungen) klicken, nach **Tinymist** suchen und
   installieren.
4. **Hauptdatei festlegen:** Öffne links die Datei `main.typ`. Drücke dann
   `Strg + Umschalt + P` (Mac: `Cmd + Umschalt + P`), tippe **Pin Main** ein
   und wähle *Typst: Pin Main*. Ab jetzt weiß VS Code, dass `main.typ` deine
   Arbeit ist, auch wenn du gerade eine andere Datei bearbeitest.
5. **Vorschau öffnen:** Drücke wieder `Strg + Umschalt + P`, tippe
   **Typst Preview** ein und wähle *Typst Preview: Preview Opened File*.
   Alternativ klickst du in `main.typ` oben rechts auf das Vorschau-Symbol.
   Rechts erscheint deine Arbeit und aktualisiert sich, während du tippst.

Beim Speichern entsteht automatisch die Datei `main.pdf`.

> **Windows:** Calibri und Times New Roman sind schon installiert, du musst
> nichts weiter tun. **Mac:** Dort fehlt Calibri, lies dazu
> `arbeit/schriften/LIESMICH.txt`.

> **Tipp für den Windows-Explorer:** Öffne die Dateien der Vorlage immer in
> VS Code und nicht per Doppelklick im Explorer. Windows weiß nicht, welches
> Programm `.typ`- und `.toml`-Dateien öffnen soll, und der Windows-Editor
> kann Umlaute beim Speichern verändern.

### Weg B: Im Browser auf typst.app (nichts installieren)

1. Konto anlegen auf https://typst.app (kostenlos).
2. *New Project → Empty document* wählen.
3. Links im Dateibereich alle Dateien und Ordner dieser Vorlage hochladen.
   Die Ordnerstruktur muss dabei erhalten bleiben (`vorlage/`, `arbeit/`, `main.typ`).
4. Damit die Schrift stimmt, zusätzlich die Calibri-Dateien hochladen
   (siehe `arbeit/schriften/LIESMICH.txt`).
5. `main.typ` öffnen. Die Vorschau erscheint rechts, das PDF lädst du über
   den Download-Knopf oben herunter.

---

## 2. Welche Dateien bearbeite ich?

**Du arbeitest nur im Ordner `arbeit/`.** Alles andere gehört zur Vorlage.
So kann die Vorlage später aktualisiert werden, ohne dass dein Text
verloren geht.

| Datei | Wofür | Bearbeiten? |
| --- | --- | --- |
| `arbeit/angaben.toml` | Titel, Namen, Matrikelnummern, Prüfer, Abkürzungen | ✏️ **ja** |
| `arbeit/text.typ` | dein eigentlicher Text | ✏️ **ja** |
| `arbeit/literatur.bib` | deine Quellen | ✏️ **ja** |
| `arbeit/anhang.typ` | Anhang (leer lassen = kein Anhang) | ✏️ ja, optional |
| `arbeit/kurzfassung.typ` | Kurzfassung/Abstract (leer lassen = keine) | ✏️ ja, optional |
| `arbeit/vorgaben.md` | deine Notizen zu den Vorgaben des Prüfers (nicht im PDF) | ✏️ ja, optional |
| `arbeit/bilder/` | deine Abbildungen | ✏️ ja |
| `main.typ` | Hauptdatei, nur zum Öffnen der Vorschau | 🔒 nein |
| `vorlage/` | das Layout und die Standardwerte (`standard.toml`) | 🔒 nein |
| `PDF-erstellen.cmd` | Doppelklick erzeugt die Abgabe-PDF | 🔒 nein (nur benutzen) |
| `README.md`, `AGENTS.md`, `.vscode/` | Anleitung und Einstellungen | 🔒 nein |

---

## 3. Schritt für Schritt zur fertigen Arbeit

**Schritt 1: Angaben eintragen.** Öffne `arbeit/angaben.toml` und trage
Titel, Modul, Namen und Matrikelnummern ein. Jede Zeile ist dort erklärt.
Wichtig:

- Text steht in `"Anführungszeichen"`.
- Bei Gruppenarbeiten bekommt jede Person einen eigenen `[[autoren]]`-Block.
- Bei `kapitel` steht, wer welche Kapitel geschrieben hat. Das kommt
  automatisch in die Eigenständigkeitserklärung.

**Schritt 2: Text schreiben.** Öffne `arbeit/text.typ`. Dort steht ein
Beispieltext, der alles Wichtige zeigt. Ersetze ihn nach und nach durch
deinen eigenen Text.

**Schritt 3: Quellen eintragen.** Trage jede Quelle in
`arbeit/literatur.bib` ein (siehe [Abschnitt 5](#5-zitieren-nach-apa-und-quellen-eintragen))
und zitiere sie im Text mit `@kürzel`.

**Schritt 4: Prüfen.** Schau in der Vorschau nach, ob alles stimmt. Gelb
markierte `TODO`-Stellen zeigen dir, was noch fehlt.

**Schritt 5: Abgeben.** Die Datei muss so heißen, wie es dein Prüfer
verlangt, z. B. `Nachname.pdf`. So geht's:

1. In `arbeit/angaben.toml` bei `dateiname` deinen Nachnamen eintragen.
2. In VS Code einmal speichern, damit `main.pdf` aktuell ist.
3. Im Windows-Explorer im Vorlagen-Ordner doppelt auf **`PDF-erstellen.cmd`**
   klicken. Es öffnet sich kurz ein schwarzes Fenster, danach liegt
   `Nachname.pdf` im Ordner, und der Explorer zeigt sie dir an.

Alternativ kannst du `main.pdf` auch einfach von Hand umbenennen. Bei
Gruppenarbeiten lädt eine Person die Datei hoch.

> Fragt Windows beim Doppelklick nach („Der Computer wurde durch Windows
> geschützt“), klicke auf *Weitere Informationen → Trotzdem ausführen*.
> Das Skript erzeugt nur die PDF-Datei.

---

## 4. Spickzettel: So schreibst du in Typst

| Du schreibst | Ergebnis |
| --- | --- |
| `= Einleitung` | Kapitel „1 Einleitung“ |
| `== Problemstellung` | Unterkapitel „1.1 Problemstellung“ |
| `=== Detail` | Unter-Unterkapitel „1.1.1 Detail“ |
| eine leere Zeile | neuer Absatz |
| `*wichtig*` | **wichtig** |
| `_Fachbegriff_` | *Fachbegriff* |
| `- Punkt` | Aufzählung mit Spiegelstrich |
| `+ Schritt` | nummerierte Aufzählung (1., 2., 3.) |
| `#footnote[Text]` | Fußnote |
| `@mustermann2024` | (Mustermann & Beispiel, 2024) |
| `= Fazit <fazit>` und später `@fazit` | Verweis „Kapitel 4“ |
| `#todo[noch prüfen]` | gelbe Markierung für offene Stellen |
| `// Notiz` | Kommentar, erscheint nicht im PDF |
| `#pagebreak()` | neue Seite |

**Sonderzeichen:** Die Zeichen `* _ # @ $ < >` haben in Typst eine
Bedeutung. Brauchst du sie als normales Zeichen im Text, setze einen
Rückstrich davor: `\*`, `\#`, `\@`, `\$`. Beispiel: `Preis: 20 \$`.

Mehr zur Typst-Schreibweise: https://typst.app/docs/tutorial/

---

## 5. Zitieren nach APA und Quellen eintragen

### Im Text zitieren

| Du schreibst | Ergebnis | Wann? |
| --- | --- | --- |
| `@mustermann2024` | (Mustermann & Beispiel, 2024) | sinngemäßes Zitat am Satzende |
| `@musterfrau2021[S. 45]` | (Musterfrau, 2021, S. 45) | wörtliches Zitat |
| `#cite(<musterfrau2021>, form: "prose")` | Musterfrau (2021) | Name ist Teil des Satzes |
| `@musterfrau2021 @mustermann2024` | (Musterfrau, 2021; Mustermann & Beispiel, 2024) | mehrere Quellen |

Das Literaturverzeichnis entsteht automatisch und enthält **genau die
Quellen, die du im Text zitierst**. Nicht zitierte Einträge in
`literatur.bib` erscheinen nicht.

### Quellen in `arbeit/literatur.bib` eintragen

**Am einfachsten:** Mit einem Literaturprogramm wie
[Zotero](https://www.zotero.org) (kostenlos) oder Citavi sammelst du deine
Quellen und exportierst sie als **BibTeX** in die Datei `literatur.bib`.

Von Hand sieht ein Eintrag so aus. Das Kürzel in der ersten Zeile
(`musterfrau2021`) benutzt du im Text als `@musterfrau2021`.

```bibtex
% Buch
@book{musterfrau2021,
  author    = {Musterfrau, Erika},
  title     = {Wissenschaftliches Arbeiten: Ein Leitfaden},
  edition   = {2},
  publisher = {Beispielverlag},
  year      = {2021},
}

% Artikel in einer Fachzeitschrift
@article{nachname2024,
  author  = {Nachname, Vorname and Zweitautorin, Vorname},
  title   = {Titel des Artikels},
  journal = {Name der Fachzeitschrift},
  volume  = {115},
  number  = {2},
  pages   = {102--118},
  year    = {2024},
  doi     = {10.0000/beispiel.2024.001},
}

% Kapitel in einem Sammelband
@incollection{kapitel2022,
  author    = {Nachname, Vorname},
  title     = {Titel des Kapitels},
  booktitle = {Titel des Sammelbands},
  editor    = {Herausgeber, Vorname},
  pages     = {45--67},
  publisher = {Springer},
  year      = {2022},
}

% Internetquelle
@online{verband2023,
  author  = {{Name der Organisation}},
  title   = {Titel der Webseite},
  url     = {https://example.org/},
  year    = {2023},
  urldate = {2026-12-14},
}
```

Tipps:

- Mehrere Personen werden mit `and` getrennt: `{Müller, Anna and Schmidt, Ben}`.
- Organisationen als Autor in **doppelte** Klammern setzen: `{{Statistisches Bundesamt}}`.
- Gibt es einen DOI, trage ihn ein. APA verlangt ihn.
- Prüfe dein Literaturverzeichnis am Ende trotzdem mit Blick auf die
  APA-Regeln. Die Ausgabe ist nur so gut wie die eingetragenen Daten.

---

## 6. Abbildungen und Tabellen

**Abbildung:** Lege das Bild (PNG, JPG oder SVG) in `arbeit/bilder/` und
schreibe in `text.typ`:

```typ
#abbildung(
  image("bilder/mein-diagramm.png", width: 80%, alt: "Kurze Beschreibung des Bildes"),
  [Titel der Abbildung],
  quelle: [Eigene Darstellung in Anlehnung an Musterfrau (2021)],
) <abb-diagramm>
```

- `width: 80%` legt die Breite fest.
- `alt` ist eine kurze Beschreibung für Menschen mit Sehbehinderung.
- `<abb-diagramm>` ist ein Namensschild, mit dem du im Text per
  `@abb-diagramm` auf „Abbildung 1“ verweist.

**Tabelle:**

```typ
#figure(
  table(
    columns: 3,
    table.header[*Spalte 1*][*Spalte 2*][*Spalte 3*],
    [A], [B], [C],
    [D], [E], [F],
  ),
  caption: [Titel der Tabelle],
) <tab-beispiel>
```

Die Zellen werden der Reihe nach von links nach rechts gefüllt.
Abbildungs- und Tabellenverzeichnis erscheinen automatisch, sobald es
mindestens eine Abbildung bzw. Tabelle gibt.

---

## 7. Hilfe, es funktioniert nicht!

**Die Vorschau zeigt einen Fehler mit „Problem in arbeit/angaben.toml“.**
In der Meldung steht, welcher Eintrag falsch ist und wie es richtig geht.
Häufige Ursachen:

- Ein Anführungszeichen fehlt: `titel = "Mein Titel` → `titel = "Mein Titel"`
- Komma statt Punkt bei Zahlen: `zeilenabstand = 1,5` → `zeilenabstand = 1.5`
- Ein Name links vom `=` wurde verändert, z. B. `titl` statt `titel`.

**Fehler „label does not exist“ oder „key not found in bibliography“.**
Das Kürzel hinter `@` gibt es nicht. Prüfe die Schreibweise in
`literatur.bib` (Groß- und Kleinschreibung zählt).

**In `text.typ` werden alle Zitate als Fehler angezeigt.** VS Code weiß
nicht, dass `main.typ` die Hauptdatei ist. Führe Schritt 4 aus
[Abschnitt 1](#weg-a-auf-deinem-computer-mit-vs-code-empfohlen) aus
(*Typst: Pin Main*).

**Die Schrift sieht anders aus als Calibri.** Calibri ist nicht
installiert. Unten in VS Code erscheint dann eine Warnung „unknown font
family“. Siehe `arbeit/schriften/LIESMICH.txt`.

**Ein Zeichen wird seltsam dargestellt oder verschwindet** (z. B. `@`,
`#`, `$`, `*`). Setze einen Rückstrich davor: `\@`, `\#`, `\$`, `\*`.

**Ich brauche eine andere Seitenzahl-Position, Schrift oder andere
Ränder.** Ganz unten in `arbeit/angaben.toml` stehen die Einstellungen
`[optionen]` und `[layout]` als Kommentar. Entferne das `#` vor der
Abschnittszeile (z. B. `[layout]`) und vor der Zeile, die du ändern willst.

---

## 8. Die Vorlage aktualisieren

Deine eigenen Dateien liegen alle in `arbeit/`. Eine neue Vorlagen-Version
ändert diesen Ordner nie. Deshalb ist ein Update einfach:

**Ohne Git:**

1. Die neue Version der Vorlage herunterladen und entpacken.
2. Den Ordner `arbeit/` aus deiner bisherigen Arbeit in die neue Vorlage
   kopieren und den dort vorhandenen Beispielordner `arbeit/` ersetzen.
3. Fertig. Was sich geändert hat, steht in `vorlage/CHANGELOG.md`.

**Mit Git** (falls du die Vorlage per Git bezogen hast). Einmalig die
Vorlage als Quelle eintragen:

```sh
git remote add vorlage <Adresse des Vorlagen-Repositorys>
```

Danach bei jedem Update:

```sh
git pull vorlage main
```

Da die Vorlage nie Dateien in `arbeit/` ändert, gibt es dabei keine Konflikte.

---

## 9. Was die Vorlage einstellt

Die Standardwerte stehen in `vorlage/standard.toml`. Jeder Wert lässt sich
für die eigene Arbeit in `arbeit/angaben.toml` überschreiben.

| Vorgabe | Standard in der Vorlage |
| --- | --- |
| Schriftart | Calibri (alternativ Times New Roman, Aptos) |
| Schriftgröße | Text 12 pt, Fußnoten 10 pt, Titel 20 pt |
| Ausrichtung | Blocksatz |
| Zeilenabstand | Text 1½-zeilig, Fußnoten einzeilig |
| Seitenränder | links 3 cm, rechts 2 cm, oben 3 cm, unten 3 cm |
| Titelblatt | ohne Seitenzahl |
| Verzeichnisse | römische Seitenzahlen (I, II, …) |
| Textteil | arabische Seitenzahlen ab 1, Kapitel 1, 1.1, 1.1.1 |
| Literaturverzeichnis, Anhang, Erklärung | römisch weitergezählt (änderbar: `nachspann-roemisch = false`) |
| Zitierstil | APA |

Die Zeilenabstände entsprechen Word: einzeilig bedeutet 1,2-fache
Schriftgröße von Zeile zu Zeile, 1½-zeilig also 21,6 pt bei 12 pt Schrift.

### Für eine andere Hochschule oder einen anderen Fachbereich anpassen

Alle Standardwerte stehen in **`vorlage/standard.toml`**: Name der
Hochschule, Logo, Schrift, Ränder, Seitenzahlen und auf Wunsch ein eigener
Text für die Eigenständigkeitserklärung. Ein anderes Logo legst du in den
Ordner `vorlage/` und trägst den Dateinamen bei `logo-datei` ein.
Programmieren musst du dafür nicht.

---

*Für Betreuende der Vorlage und für KI-Assistenten: siehe [AGENTS.md](AGENTS.md).*
