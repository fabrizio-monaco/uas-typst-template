#import "/vorlage/vorlage.typ": abbildung, todo // ← diese Zeile bitte stehen lassen

// ============================================================================
//  DEIN TEXT
//
//  Hier schreibst du deine Arbeit. Der Beispieltext unten zeigt alles, was du
//  brauchst. Ersetze ihn nach und nach durch deinen eigenen Text.
//
//  Spickzettel (ausführlich in README.md):
//    = Kapitel                 == Unterkapitel        === Unter-Unterkapitel
//    *fett*   _kursiv_         Leerzeile = neuer Absatz
//    - Aufzählung              + nummerierte Aufzählung
//    @quelle                   → (Autor, Jahr)
//    @quelle[S. 45]            → (Autor, Jahr, S. 45)
//    #footnote[Text]           → Fußnote
//    // Kommentar             → erscheint nicht im PDF
//
//  Titelblatt, Verzeichnisse, Literaturverzeichnis und Erklärung erzeugt die
//  Vorlage automatisch – darum musst du dich nicht kümmern.
// ============================================================================


= Einleitung <einleitung>

== Problemstellung

So zitierst du nach APA: Eine sinngemäße Übernahme (Paraphrase) belegst du
mit dem Kurzbeleg am Satzende @mustermann2024. Bei einem wörtlichen Zitat
kommt die Seitenzahl dazu: „Wissenschaftliches Arbeiten folgt Regeln“
@musterfrau2021[S. 45]. Steht der Name im Satz, schreibt man:
#cite(<musterfrau2021>, form: "prose") zeigt, dass … Mehrere Quellen auf
einmal: @musterfrau2021 @mustermann2024.

Das Kürzel hinter dem \@ (zum Beispiel `mustermann2024`) steht in der Datei
`literatur.bib`. Das Literaturverzeichnis am Ende entsteht automatisch und
enthält genau die Quellen, die du im Text zitierst.

Fußnoten setzt du so.#footnote[Dies ist eine Fußnote. Sie wird automatisch
nummeriert und unten auf der Seite ausgegeben.]

== Zielsetzung und Aufbau

Auf Kapitel verweist du mit ihrem Namensschild: @grundlagen erläutert die
Grundlagen, die Ergebnisse folgen in @ergebnisse. Die Nummern passen sich
automatisch an, wenn du Kapitel verschiebst.

#todo[Hier fehlt noch die Forschungsfrage.] So markierst du offene Stellen,
die du später noch bearbeiten willst.

#lorem(120)


= Theoretische Grundlagen <grundlagen>

#lorem(80)

== Aufzählungen

Eine einfache Aufzählung:

- erster Punkt
- zweiter Punkt
- dritter Punkt

Eine nummerierte Aufzählung:

+ Problem beschreiben
+ Literatur auswerten
+ Ergebnisse diskutieren

== Abbildungen

Abbildungen legst du in den Ordner `bilder` und bindest sie so ein:

#abbildung(
  image("bilder/beispiel-diagramm.svg", width: 70%, alt: "Balkendiagramm mit steigenden Werten von 2022 bis 2025"),
  [Entwicklung einer Beispielkennzahl 2022–2025],
  quelle: [Eigene Darstellung in Anlehnung an Mustermann und Beispiel (2024)],
) <abb-beispiel>

Im Text verweist du auf die Abbildung mit @abb-beispiel. Sie erscheint
automatisch im Abbildungsverzeichnis.

== Tabellen

#figure(
  table(
    columns: 3,
    table.header[*Gruppe*][*Beschreibung*][*Anteil*],
    [A], [Erste Beispielgruppe], [45 %],
    [B], [Zweite Beispielgruppe], [35 %],
    [C], [Dritte Beispielgruppe], [20 %],
  ),
  caption: [Beispieltabelle mit erfundenen Werten],
) <tab-beispiel>

@tab-beispiel zeigt eine Tabelle. #lorem(60)


= Ergebnisse und Diskussion <ergebnisse>

#lorem(150)

== Diskussion

#lorem(120)


= Fazit

#lorem(100)


// ----------------------------------------------------------------------------
//  TIPP für lange Arbeiten: Kapitel in eigene Dateien auslagern
//  Lege z. B. die Datei kapitel/02-grundlagen.typ an und schreibe hier:
//    #include "kapitel/02-grundlagen.typ"
// ----------------------------------------------------------------------------
