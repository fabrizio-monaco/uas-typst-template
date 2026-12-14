// =============================================================================
//  Frankfurt University of Applied Sciences – Typst-Vorlage
//  für Hausarbeiten, Seminar-, Projekt-, Bachelor- und Masterarbeiten
//
//  !! Diese Datei gehört zur VORLAGE. Studierende bearbeiten sie nicht. !!
//  Standardwerte (Hochschule, Fachbereich, Layout): vorlage/standard.toml
//  Angaben zur eigenen Arbeit:                       arbeit/angaben.toml
//
//  Aufbau dieser Datei:
//    1. Beschriftungen (deutsch/englisch)
//    2. Titelblatt und Eigenständigkeitserklärung
//    3. uas-arbeit(...)  – das eigentliche Layout (alle Parameter typisiert)
//    4. vorlage(...)     – liest standard.toml + angaben.toml, prüft sie und ruft
//                          uas-arbeit auf (wird von main.typ benutzt)
//    5. Hilfsfunktionen für den Text (abbildung, todo)
//
//  Funktioniert mit Typst 0.14 und 0.15 (Windows, macOS, Linux, typst.app).
// =============================================================================

#let vorlagen-version = "1.1.0"

// -----------------------------------------------------------------------------
//  Sprachabhängige Beschriftungen
// -----------------------------------------------------------------------------
#let _beschriftungen = (
  de: (
    vorgelegt-von: "Vorgelegt von",
    name: "Name",
    matrikel: "Matr.-Nr.",
    kapitel: "Bearbeitete Kapitel",
    pruefer: "Prüfer/in",
    betreuer: "Betreuer/in",
    zweitpruefer: "Zweitprüfer/in",
    modul: "Modul",
    semester: "Semester",
    abgabe: "Abgabedatum",
    abstract: "Kurzfassung",
    inhalt: "Inhaltsverzeichnis",
    abbildungen: "Abbildungsverzeichnis",
    tabellen: "Tabellenverzeichnis",
    abkuerzungen: "Abkürzungsverzeichnis",
    literatur: "Literaturverzeichnis",
    anhang: "Anhang",
    erklaerung: "Eigenständigkeitserklärung",
    ort-datum: "Ort, Datum",
    unterschrift: "Unterschrift",
    erklaerung-einzel: [
      Hiermit erkläre ich, dass ich die vorliegende Arbeit selbstständig
      verfasst und keine anderen als die angegebenen Quellen und Hilfsmittel
      benutzt habe. Alle Stellen, die wörtlich oder sinngemäß aus
      veröffentlichten oder nicht veröffentlichten Quellen entnommen wurden,
      sind als solche kenntlich gemacht. Die Arbeit hat in gleicher oder
      ähnlicher Form noch keiner anderen Prüfungsbehörde vorgelegen.
    ],
    erklaerung-gruppe: [
      Hiermit erklären wir, dass wir die vorliegende Arbeit selbstständig
      verfasst und keine anderen als die angegebenen Quellen und Hilfsmittel
      benutzt haben. Alle Stellen, die wörtlich oder sinngemäß aus
      veröffentlichten oder nicht veröffentlichten Quellen entnommen wurden,
      sind als solche kenntlich gemacht. Die Arbeit hat in gleicher oder
      ähnlicher Form noch keiner anderen Prüfungsbehörde vorgelegen.
    ],
    anteile: [
      Die einzelnen Kapitel wurden von den Verfasserinnen und Verfassern wie
      folgt bearbeitet:
    ],
  ),
  en: (
    vorgelegt-von: "Submitted by",
    name: "Name",
    matrikel: "Student ID",
    kapitel: "Chapters written",
    pruefer: "Examiner",
    betreuer: "Supervisor",
    zweitpruefer: "Second examiner",
    modul: "Module",
    semester: "Semester",
    abgabe: "Submission date",
    abstract: "Abstract",
    inhalt: "Table of Contents",
    abbildungen: "List of Figures",
    tabellen: "List of Tables",
    abkuerzungen: "List of Abbreviations",
    literatur: "References",
    anhang: "Appendix",
    erklaerung: "Declaration of Authorship",
    ort-datum: "Place, date",
    unterschrift: "Signature",
    erklaerung-einzel: [
      I hereby declare that I have written this paper independently and have
      not used any sources or aids other than those indicated. All passages
      taken verbatim or in substance from published or unpublished sources
      are marked as such. This paper has not been submitted in the same or a
      similar form to any other examination board.
    ],
    erklaerung-gruppe: [
      We hereby declare that we have written this paper independently and have
      not used any sources or aids other than those indicated. All passages
      taken verbatim or in substance from published or unpublished sources
      are marked as such. This paper has not been submitted in the same or a
      similar form to any other examination board.
    ],
    anteile: [The individual chapters were written by the authors as follows:],
  ),
)

// -----------------------------------------------------------------------------
//  Hilfsfunktionen
// -----------------------------------------------------------------------------

// Ein Verzeichnis (Abbildungen/Tabellen) nur ausgeben, wenn es Einträge gibt.
#let _verzeichnis-falls-vorhanden(ziel, titel) = context {
  if query(ziel).len() > 0 {
    heading(numbering: none, titel)
    outline(title: none, target: ziel)
  }
}

// Abkürzungsverzeichnis als zweispaltige Tabelle.
#let _abkuerzungsverzeichnis(abkuerzungen, titel) = {
  heading(numbering: none, titel)
  grid(
    columns: (auto, 1fr),
    column-gutter: 1.5em,
    row-gutter: 0.9em,
    ..abkuerzungen
      .pairs()
      .sorted(key: p => lower(p.first()))
      .map(((kurz, lang)) => (strong(kurz), lang))
      .flatten(),
  )
}

// Prüft, ob Inhalt leer ist (z. B. eine Datei, die nur Kommentare enthält).
#let _ist-leer(c) = {
  if c == none { return true }
  if type(c) == str { return c.trim() == "" }
  if type(c) != content { return false }
  let f = c.func()
  if f == text { return c.text.trim() == "" }
  if f in (parbreak, linebreak) or c == [ ] { return true }
  if c.has("children") { return c.children.all(_ist-leer) }
  if f == [].func() { return true }
  false
}

// Feld als Text, auch wenn als String oder Inhalt übergeben.
#let _als-inhalt(x) = if type(x) == str { [#x] } else { x }

// -----------------------------------------------------------------------------
//  Titelblatt
// -----------------------------------------------------------------------------
#let _titelblatt(
  l,
  logo,
  hochschule,
  fachbereich,
  studiengang,
  art,
  modul,
  titel,
  untertitel,
  autoren,
  pruefer,
  betreuer,
  zweitpruefer,
  semester,
  datum,
  titel-groesse,
) = {
  set par(justify: false, leading: 0.5em, spacing: 0.8em)

  // Kopf: Logo
  if logo != none { box(logo) }

  v(1.2cm)
  {
    set text(size: 13pt)
    if hochschule != none [#hochschule \ ]
    if fachbereich != none [#fachbereich \ ]
    if studiengang != none [#studiengang]
  }

  v(1fr)

  // Art der Arbeit und Titel
  align(center, {
    if art != none { text(size: 14pt, upper(art)) }
    if modul != none {
      v(0.3em)
      text(size: 12pt)[#l.modul: #modul]
    }
    v(1.2cm)
    block(text(size: titel-groesse, weight: "bold", hyphenate: false, titel))
    if untertitel != none {
      v(0.4em)
      text(size: titel-groesse * 0.7, untertitel)
    }
  })

  v(1fr)

  // Angaben zu Prüfung und Semester
  let angaben = ()
  if pruefer != none { angaben.push((l.pruefer, _als-inhalt(pruefer))) }
  if betreuer != none { angaben.push((l.betreuer, _als-inhalt(betreuer))) }
  if zweitpruefer != none { angaben.push((l.zweitpruefer, _als-inhalt(zweitpruefer))) }
  if semester != none { angaben.push((l.semester, _als-inhalt(semester))) }
  if datum != none { angaben.push((l.abgabe, _als-inhalt(datum))) }

  grid(
    columns: (auto, 1fr),
    column-gutter: 1.5em,
    row-gutter: 0.7em,
    ..angaben.map(((k, v)) => ([#k:], v)).flatten(),
  )

  v(1cm)

  // Verfasser/innen mit Matrikelnummer (Pflicht bei Gruppenarbeiten)
  text(weight: "bold")[#l.vorgelegt-von:]
  v(0.2em)
  let hat-mail = autoren.any(a => "email" in a)
  table(
    columns: if hat-mail { (1fr, auto, auto) } else { (1fr, auto) },
    stroke: none,
    inset: (x: 0pt, y: 0.35em),
    column-gutter: 1.5em,
    table.header(
      text(weight: "bold", l.name),
      text(weight: "bold", l.matrikel),
      ..if hat-mail { (text(weight: "bold", "E-Mail"),) },
    ),
    table.hline(stroke: 0.5pt),
    ..autoren
      .map(a => (
        _als-inhalt(a.name),
        _als-inhalt(a.at("matrikel", default: "")),
        ..if hat-mail { (_als-inhalt(a.at("email", default: "")),) },
      ))
      .flatten(),
  )
}

// -----------------------------------------------------------------------------
//  Eigenständigkeitserklärung (inkl. Kapitelzuordnung bei Gruppenarbeiten)
// -----------------------------------------------------------------------------
#let _erklaerung(l, autoren, ort, datum-erklaerung, zusatz, eigener-text) = {
  heading(numbering: none, l.erklaerung)

  if eigener-text != auto { eigener-text } else if autoren.len() > 1 { l.erklaerung-gruppe } else {
    l.erklaerung-einzel
  }

  if not _ist-leer(zusatz) { parbreak(); zusatz }

  // Kapitelzuordnung bei Gruppenarbeiten (sobald jemand Kapitel angibt)
  if autoren.len() > 1 and autoren.any(a => "kapitel" in a) {
    parbreak()
    l.anteile
    table(
      columns: (1fr, auto, 1.4fr),
      stroke: (x, y) => if y == 0 { (bottom: 0.5pt) },
      inset: (x: 0.3em, y: 0.45em),
      align: left,
      table.header(strong(l.name), strong(l.matrikel), strong(l.kapitel)),
      ..autoren
        .map(a => (
          _als-inhalt(a.name),
          _als-inhalt(a.at("matrikel", default: "")),
          _als-inhalt(a.at("kapitel", default: "")),
        ))
        .flatten(),
    )
  }

  v(1.5cm)

  // Unterschriftenfelder: je Autor/in "Ort, Datum" und "Unterschrift"
  let ort-datum = if ort != none and datum-erklaerung != none [#ort, #datum-erklaerung] else []
  let feld(eintrag, beschriftung) = {
    block(height: 1.4em, width: 100%, align(bottom, eintrag))
    v(0.3em)
    line(length: 100%, stroke: 0.5pt)
    v(0.2em)
    text(size: 10pt, beschriftung)
  }
  set par(justify: false, leading: 0.4em, spacing: 0pt)
  grid(
    columns: (1fr, 1fr),
    column-gutter: 1.5cm,
    row-gutter: 1.4cm,
    ..autoren
      .map(a => (
        feld(ort-datum, l.ort-datum),
        feld([], [#l.unterschrift (#_als-inhalt(a.name))]),
      ))
      .flatten(),
  )
}

// -----------------------------------------------------------------------------
//  Hauptfunktion
// -----------------------------------------------------------------------------
#let uas-arbeit(
  // --- Inhaltliche Angaben -------------------------------------------------
  titel: [Titel der Arbeit],
  untertitel: none,
  art: "Hausarbeit", // z. B. "Hausarbeit", "Seminararbeit", "Bachelorarbeit"
  modul: none,
  // Liste von Dictionaries: (name:, matrikel:, email: (opt.), kapitel: (opt.))
  autoren: ((name: "Vorname Nachname", matrikel: "1234567"),),
  pruefer: none,
  betreuer: none,
  zweitpruefer: none,
  hochschule: "Frankfurt University of Applied Sciences",
  fachbereich: none,
  studiengang: none,
  semester: none,
  datum: none, // Abgabedatum auf dem Titelblatt
  ort: "Frankfurt am Main",
  datum-erklaerung: auto, // auto = wie `datum`
  logo: image("frauas-logo.svg", width: 6cm, alt: "Logo der Frankfurt University of Applied Sciences"),
  schlagworte: (),
  sprache: "de",
  // --- Vorspann / Nachspann -----------------------------------------------
  abstract: none,
  titelblatt: none, // eigenes Titelblatt (Inhalt); none/leer = Standard
  inhaltsverzeichnis: true,
  inhaltsverzeichnis-tiefe: 3,
  abbildungsverzeichnis: true, // nur, wenn Abbildungen vorhanden
  tabellenverzeichnis: true, // nur, wenn Tabellen vorhanden
  abkuerzungen: (:), // (KI: "Künstliche Intelligenz", …)
  literatur: none, // bibliography("literatur.bib")
  zitierstil: "apa",
  anhang: none,
  erklaerung: true,
  erklaerung-zusatz: none, // z. B. Erklärung zur Nutzung von KI-Werkzeugen
  erklaerung-text: auto, // auto = Standardtext; sonst eigener Inhalt
  // Seitenzahlen von Literaturverzeichnis, Anhang und Erklärung:
  //   true  = römisch, fortlaufend nach dem Vorspann ("Verzeichnisse römisch")
  //   false = arabisch, fortlaufend nach dem Textteil
  nachspann-roemisch: true,
  // --- Layout ---------------------------------------------------------------
  papier: "a4",
  raender: (left: 3cm, right: 2cm, top: 3cm, bottom: 3cm),
  // Vorgabe: Calibri, alternativ Times New Roman oder Aptos. Libertinus Serif
  // ist in Typst eingebaut und dient nur als Rückfall, falls Calibri fehlt.
  schriftart: ("Calibri", "Libertinus Serif"),
  schriftgroesse: 12pt,
  fussnoten-groesse: 10pt,
  titel-groesse: 20pt,
  zeilenabstand: 1.5, // wie in Word: 1 = einzeilig, 1.5 = anderthalbzeilig
  fussnoten-zeilenabstand: 1.0,
  absatzabstand: auto, // zusätzlicher Abstand zwischen Absätzen; auto = 6pt
  blocksatz: true,
  einzug: 0pt, // Erstzeileneinzug
  kapitel-neue-seite: false, // Hauptkapitel jeweils auf neuer Seite
  seitenzahl-ausrichtung: center,
  body,
) = {
  let l = _beschriftungen.at(sprache, default: _beschriftungen.de)
  let datum-erklaerung = if datum-erklaerung == auto { datum } else { datum-erklaerung }

  // Zeilenabstand wie in Word nachbilden: Eine Zeile ist genau 1em hoch
  // (top-edge/bottom-edge), "einzeilig" entspricht ca. 1.2em Grundlinienabstand.
  let leading-fuer(faktor) = faktor * 1.2em - 1em
  let leading = leading-fuer(zeilenabstand)
  // Absatzabstand = Zeilenabstand + zusätzlicher Abstand (wie "Abstand nach" in Word)
  let absatzabstand = leading + if absatzabstand == auto { 6pt } else { absatzabstand }

  // ---------------------------------------------------------------------------
  //  Dokument-Metadaten (PDF)
  // ---------------------------------------------------------------------------
  set document(
    title: titel,
    author: autoren.map(a => if type(a.name) == str { a.name } else { "" }).filter(n => n != ""),
    keywords: schlagworte,
  )

  // ---------------------------------------------------------------------------
  //  Grundlayout
  // ---------------------------------------------------------------------------
  set page(paper: papier, margin: raender, numbering: none, number-align: seitenzahl-ausrichtung)

  set text(
    font: schriftart,
    size: schriftgroesse,
    lang: sprache,
    region: if sprache == "de" { "DE" } else { none },
    top-edge: 0.8em,
    bottom-edge: -0.2em,
    hyphenate: true,
  )

  set par(
    justify: blocksatz,
    leading: leading,
    spacing: absatzabstand,
    first-line-indent: einzug,
  )

  // Fußnoten: 10 pt, einzeilig
  set footnote.entry(separator: line(length: 30%, stroke: 0.5pt), gap: 0.5em, clearance: 1em)
  show footnote.entry: it => {
    set text(size: fussnoten-groesse)
    set par(leading: leading-fuer(fussnoten-zeilenabstand), spacing: 0.5em)
    it
  }

  // ---------------------------------------------------------------------------
  //  Überschriften
  // ---------------------------------------------------------------------------
  set heading(numbering: "1.1", supplement: if sprache == "de" [Kapitel] else [Section])
  show heading: set text(weight: "bold", hyphenate: false)
  show heading: set par(justify: false, leading: leading-fuer(1.0))
  show heading: set block(above: 1.6em, below: 1em)
  show heading.where(level: 1): set text(size: schriftgroesse + 4pt)
  show heading.where(level: 2): set text(size: schriftgroesse + 2pt)
  show heading.where(level: 3): set text(size: schriftgroesse)
  show heading.where(level: 1): set block(above: 2em, below: 1.2em)
  show heading: it => {
    // Abstand zwischen Nummer und Text
    if it.numbering != none {
      block(counter(heading).display(it.numbering) + h(0.8em) + it.body)
    } else {
      it
    }
  }

  // ---------------------------------------------------------------------------
  //  Abbildungen, Tabellen, Listen, Code
  // ---------------------------------------------------------------------------
  show figure: set block(breakable: false, above: 1.5em, below: 1.5em)
  show figure.caption: set text(size: schriftgroesse - 1pt)
  show figure.caption: set par(leading: leading-fuer(1.0), justify: false)
  // APA: Nummer und Titel über der Abbildung/Tabelle, Quelle darunter
  set figure.caption(position: top)
  set table(stroke: 0.5pt, inset: (x: 0.5em, y: 0.4em), align: left)
  show table: set par(justify: false, leading: leading-fuer(1.0))
  show table: set text(size: schriftgroesse - 1pt)

  set list(indent: 0.8em)
  set enum(indent: 0.8em)
  show raw: set text(font: "DejaVu Sans Mono", size: 0.9em)
  show raw.where(block: true): block.with(fill: luma(245), inset: 0.8em, radius: 2pt, width: 100%)

  // Verweise und Links
  show link: it => {
    if type(it.dest) == str { set text(hyphenate: true); it } else { it }
  }

  // ---------------------------------------------------------------------------
  //  Verzeichnisse
  // ---------------------------------------------------------------------------
  set outline(indent: auto)
  set outline.entry(fill: repeat([.], gap: 0.3em))
  show outline.entry: set block(spacing: 0.75em)
  show outline.entry.where(level: 1): it => {
    if it.element.func() == heading {
      set block(above: 1.2em)
      set text(weight: "bold")
      it
    } else { it }
  }

  // Literaturverzeichnis (APA, Sprache folgt `sprache`)
  set bibliography(style: zitierstil, title: none)
  show bibliography: set par(justify: false, leading: leading-fuer(1.0), spacing: 1em)

  // ===========================================================================
  //  1. Titelblatt – ohne Seitenzahl
  // ===========================================================================
  if not _ist-leer(titelblatt) { titelblatt } else { _titelblatt(
    l,
    logo,
    hochschule,
    fachbereich,
    studiengang,
    art,
    modul,
    titel,
    untertitel,
    autoren,
    pruefer,
    betreuer,
    zweitpruefer,
    semester,
    datum,
    titel-groesse,
  ) }

  // ===========================================================================
  //  2. Vorspann – römische Seitenzahlen
  // ===========================================================================
  set page(numbering: "I")
  counter(page).update(1)

  if not _ist-leer(abstract) {
    heading(numbering: none, outlined: false, l.abstract)
    abstract
    pagebreak(weak: true)
  }

  if inhaltsverzeichnis {
    heading(numbering: none, outlined: false, l.inhalt)
    outline(title: none, depth: inhaltsverzeichnis-tiefe)
    pagebreak(weak: true)
  }

  // Abbildungs-, Tabellen- und Abkürzungsverzeichnis auf einer gemeinsamen
  // Seitenfolge (jeweils nur, wenn Einträge existieren)
  {
    if abbildungsverzeichnis {
      _verzeichnis-falls-vorhanden(figure.where(kind: image), l.abbildungen)
    }
    if tabellenverzeichnis {
      _verzeichnis-falls-vorhanden(figure.where(kind: table), l.tabellen)
    }
    if abkuerzungen.len() > 0 {
      _abkuerzungsverzeichnis(abkuerzungen, l.abkuerzungen)
    }
  }
  [#metadata("vorspann-ende") <uas-vorspann-ende>]

  // ===========================================================================
  //  3. Textteil – arabische Seitenzahlen ab 1
  // ===========================================================================
  set page(numbering: "1")
  counter(page).update(1)

  {
    show heading.where(level: 1): it => {
      if kapitel-neue-seite { pagebreak(weak: true) }
      it
    }
    body
  }

  // ===========================================================================
  //  4. Nachspann – Literaturverzeichnis, Anhang, Erklärung
  // ===========================================================================
  set page(numbering: if nachspann-roemisch { "I" } else { "1" })
  if nachspann-roemisch {
    // Römische Zählung des Vorspanns fortsetzen
    context {
      let ende = query(<uas-vorspann-ende>).first().location()
      counter(page).update(counter(page).at(ende).first() + 1)
    }
  }

  if not _ist-leer(literatur) {
    heading(numbering: none, l.literatur)
    literatur
  }

  if not _ist-leer(anhang) {
    pagebreak(weak: true)
    heading(numbering: none, l.anhang)
    counter(heading).update(0)
    set heading(numbering: "A.1")
    anhang
  }

  if erklaerung {
    pagebreak(weak: true)
    _erklaerung(l, autoren, ort, datum-erklaerung, erklaerung-zusatz, erklaerung-text)
  }
}

// =============================================================================
//  vorlage(...) – liest arbeit/angaben.toml und erzeugt die Arbeit
//
//  Ziel: Studierende sollen nie Typst-Code anfassen müssen. Deshalb wird
//  angaben.toml hier gründlich geprüft. Jeder Fehler erzeugt eine deutsche
//  Meldung, die sagt, WAS falsch ist und WIE man es behebt.
//
//  Für Wartende: Neue Einträge in angaben.toml immer OPTIONAL machen (mit
//  Standardwert), sonst müssten alle Studierenden ihre Datei ändern.
// =============================================================================

#let _datei = "arbeit/angaben.toml"
#let _datei-standard = "vorlage/standard.toml"

// Erlaubte Einträge je Abschnitt – Tippfehler werden so sofort erkannt.
#let _schema = (
  "": ("art", "titel", "untertitel", "modul", "semester", "abgabedatum", "ort", "sprache", "zitierstil",
    "hochschule", "pruefung", "autoren", "abkuerzungen", "erklaerung", "optionen", "layout"),
  hochschule: ("name", "fachbereich", "studiengang", "logo", "logo-datei", "logo-breite"),
  pruefung: ("pruefer", "betreuer", "zweitpruefer"),
  autoren: ("name", "matrikel", "email", "kapitel"),
  erklaerung: ("anzeigen", "datum", "zusatz", "text"),
  optionen: ("kapitel-neue-seite", "nachspann-roemisch", "inhaltsverzeichnis-tiefe", "seitenzahl"),
  layout: ("schriftart", "schriftgroesse", "fussnoten-groesse", "titel-groesse", "zeilenabstand",
    "blocksatz", "absatzabstand", "einzug", "rand-links", "rand-rechts", "rand-oben", "rand-unten"),
)

#let _fehler(text, datei: _datei) = panic("\n\n>>> Problem in " + datei + ": " + text + "\n")

#let _pruefe-abschnitt(dict, abschnitt, datei: _datei) = {
  let erlaubt = _schema.at(abschnitt)
  let wo = if abschnitt == "" { "" } else { " im Abschnitt [" + abschnitt + "]" }
  for k in dict.keys() {
    if k not in erlaubt {
      _fehler(
        "Den Eintrag \"" + k + "\"" + wo + " kenne ich nicht. Bitte die Schreibweise prüfen. "
          + "Erlaubt sind: " + erlaubt.join(", ") + ".",
        datei: datei,
      )
    }
  }
}

// Liest einen Texteintrag. Leerer Text ("") bedeutet: weglassen.
#let _text(d, k, sprache: "de", pflicht: false) = {
  let v = d.at(k, default: none)
  if type(v) == datetime {
    v = if sprache == "de" { v.display("[day].[month].[year]") } else {
      v.display("[month repr:long] [day padding:none], [year]")
    }
  } else if type(v) in (int, float) {
    v = str(v)
  } else if v != none and type(v) != str {
    _fehler("\"" + k + "\" muss ein Text in Anführungszeichen sein, z. B. " + k + " = \"...\".")
  }
  if v != none and v.trim() == "" { v = none }
  if pflicht and v == none { _fehler("Bitte \"" + k + "\" ausfüllen – dieser Eintrag ist Pflicht.") }
  v
}

#let _wahrheitswert(d, k, standard) = {
  let v = d.at(k, default: standard)
  if type(v) != bool {
    _fehler("\"" + k + "\" muss true oder false sein (klein geschrieben, OHNE Anführungszeichen).")
  }
  v
}

#let _zahl(d, k, standard) = {
  let v = d.at(k, default: standard)
  if type(v) not in (int, float) {
    _fehler("\"" + k + "\" muss eine Zahl sein, OHNE Anführungszeichen und mit Punkt statt Komma, z. B. " + k + " = 1.5")
  }
  v
}

#let _abschnitt(d, k) = {
  let v = d.at(k, default: (:))
  if type(v) != dictionary {
    _fehler("\"" + k + "\" muss ein Abschnitt sein, der mit [" + k + "] in einer eigenen Zeile beginnt.")
  }
  _pruefe-abschnitt(v, k)
  v
}

// Zitierstile mit einfachen Namen → in Typst eingebaute CSL-Stile.
#let _zitierstile = (
  apa: "apa",
  harvard: "harvard-cite-them-right",
  ieee: "ieee",
  chicago: "chicago-author-date",
  chicago-fussnoten: "chicago-notes",
  mla: "mla",
  din-iso-690: "iso-690-author-date",
  din-iso-690-numerisch: "iso-690-numeric",
)

// Prüft eine TOML-Datei auf unbekannte Einträge (alle Abschnitte).
#let _pruefe-datei(d, datei) = {
  _pruefe-abschnitt(d, "", datei: datei)
  for (k, v) in d {
    if type(v) == dictionary and k in _schema and k != "abkuerzungen" {
      _pruefe-abschnitt(v, k, datei: datei)
    }
  }
}

// Legt `oben` über `basis`: Abschnitte werden zusammengeführt, einzelne
// Einträge und Listen (z. B. [[autoren]]) ersetzt.
#let _verschmelze(basis, oben) = {
  let r = basis
  for (k, v) in oben {
    let alt = r.at(k, default: none)
    if type(v) == dictionary and type(alt) == dictionary { r.insert(k, _verschmelze(alt, v)) } else {
      r.insert(k, v)
    }
  }
  r
}

/// Erzeugt die Arbeit. Aufruf siehe main.typ.
///   titelblatt: eigenes Titelblatt (arbeit/titelblatt.typ), leer = Standard
///   standard: Standardwerte der Vorlage (vorlage/standard.toml)
///   angaben:  Angaben zur Arbeit (arbeit/angaben.toml), überschreiben standard
#let vorlage(
  standard: toml("standard.toml"),
  angaben: (:),
  titelblatt: none,
  kurzfassung: none,
  anhang: none,
  literatur: none,
  body,
) = {
  _pruefe-datei(standard, _datei-standard)
  _pruefe-datei(angaben, _datei)
  let a = _verschmelze(standard, angaben)

  let sprache = _text(a, "sprache")
  if sprache == none { sprache = "de" }
  if sprache not in ("de", "en") {
    _fehler("\"sprache\" muss \"de\" (Deutsch) oder \"en\" (Englisch) sein.")
  }
  let t(d, k, pflicht: false) = _text(d, k, sprache: sprache, pflicht: pflicht)

  let hochschule = _abschnitt(a, "hochschule")
  let pruefung = _abschnitt(a, "pruefung")
  let erklaerung = _abschnitt(a, "erklaerung")
  let optionen = _abschnitt(a, "optionen")
  let layout = _abschnitt(a, "layout")

  // Autorinnen und Autoren
  let autoren = a.at("autoren", default: ())
  if type(autoren) == dictionary {
    _fehler("Autor/innen bitte mit [[autoren]] (zwei eckige Klammern) eintragen, nicht mit [autoren].")
  }
  if autoren.len() == 0 {
    _fehler("Es fehlt mindestens ein Abschnitt [[autoren]] mit name = \"...\" und matrikel = \"...\".")
  }
  autoren = autoren.map(au => {
    _pruefe-abschnitt(au, "autoren")
    let x = (name: t(au, "name", pflicht: true))
    for k in ("matrikel", "email", "kapitel") {
      let v = t(au, k)
      if v != none { x.insert(k, v) }
    }
    x
  })

  // Abkürzungen
  let abk = a.at("abkuerzungen", default: (:))
  if type(abk) != dictionary {
    _fehler("Abkürzungen bitte im Abschnitt [abkuerzungen] eintragen, je Zeile: ABK = \"Bedeutung\".")
  }
  for (k, v) in abk {
    if type(v) != str { _fehler("Die Bedeutung der Abkürzung \"" + k + "\" muss in Anführungszeichen stehen.") }
  }

  // Seitenzahl-Position
  let seitenzahl = t(optionen, "seitenzahl")
  let seitenzahl-ausrichtung = if seitenzahl in (none, "mitte") { center } else if seitenzahl == "rechts" {
    right
  } else if seitenzahl == "links" { left } else {
    _fehler("\"seitenzahl\" muss \"mitte\", \"rechts\" oder \"links\" sein.")
  }

  // Schriftart: Text oder Liste von Texten; Libertinus Serif als Rückfall
  let schrift = layout.at("schriftart", default: "Calibri")
  if type(schrift) == str { schrift = (schrift,) }
  if type(schrift) != array or schrift.any(x => type(x) != str) {
    _fehler("\"schriftart\" muss ein Text sein, z. B. schriftart = \"Times New Roman\".")
  }
  if "Libertinus Serif" not in schrift { schrift.push("Libertinus Serif") }

  // Logo: Datei liegt im Ordner vorlage/ (Pfad relativ zu dieser Datei)
  let logo-datei = t(hochschule, "logo-datei")
  let hochschul-name = t(hochschule, "name")
  let logo = if not _wahrheitswert(hochschule, "logo", true) or logo-datei == none { none } else {
    image(
      logo-datei,
      width: _zahl(hochschule, "logo-breite", 6) * 1cm,
      alt: "Logo" + if hochschul-name != none { " der " + hochschul-name } else { "" },
    )
  }
  let zusatz = t(erklaerung, "zusatz")

  // Zitierstil: Name aus _zitierstile oder eigene .csl-Datei (Pfad ab Projektordner)
  let stil = t(a, "zitierstil")
  stil = if stil == none { "apa" } else if stil.ends-with(".csl") { "/" + stil.trim("/", at: start) } else if (
    stil in _zitierstile
  ) { _zitierstile.at(stil) } else {
    _fehler(
      "Den Zitierstil \"" + stil + "\" kenne ich nicht. Möglich sind: " + _zitierstile.keys().join(", ")
        + " – oder eine eigene .csl-Datei, z. B. zitierstil = \"arbeit/meinstil.csl\".",
    )
  }

  // Eigener Erklärungstext: Leerzeilen trennen Absätze
  let erklaerung-text = t(erklaerung, "text")
  erklaerung-text = if erklaerung-text == none { auto } else {
    erklaerung-text.split(regex("\\n\\s*\\n")).map(x => [#x.trim()]).join(parbreak())
  }

  let ergebnis = uas-arbeit.with(
    titel: t(a, "titel", pflicht: true),
    untertitel: t(a, "untertitel"),
    art: t(a, "art"),
    modul: t(a, "modul"),
    autoren: autoren,
    pruefer: t(pruefung, "pruefer"),
    betreuer: t(pruefung, "betreuer"),
    zweitpruefer: t(pruefung, "zweitpruefer"),
    hochschule: hochschul-name,
    logo: logo,
    fachbereich: t(hochschule, "fachbereich"),
    studiengang: t(hochschule, "studiengang"),
    semester: t(a, "semester"),
    datum: t(a, "abgabedatum"),
    ort: t(a, "ort"),
    datum-erklaerung: if t(erklaerung, "datum") == none { auto } else { t(erklaerung, "datum") },
    sprache: sprache,
    abstract: kurzfassung,
    titelblatt: titelblatt,
    zitierstil: stil,
    inhaltsverzeichnis-tiefe: _zahl(optionen, "inhaltsverzeichnis-tiefe", 3),
    abkuerzungen: abk,
    literatur: literatur,
    anhang: anhang,
    erklaerung: _wahrheitswert(erklaerung, "anzeigen", true),
    erklaerung-zusatz: if zusatz == none { none } else [#zusatz],
    erklaerung-text: erklaerung-text,
    nachspann-roemisch: _wahrheitswert(optionen, "nachspann-roemisch", true),
    kapitel-neue-seite: _wahrheitswert(optionen, "kapitel-neue-seite", false),
    seitenzahl-ausrichtung: seitenzahl-ausrichtung,
    schriftart: schrift,
    schriftgroesse: _zahl(layout, "schriftgroesse", 12) * 1pt,
    fussnoten-groesse: _zahl(layout, "fussnoten-groesse", 10) * 1pt,
    titel-groesse: _zahl(layout, "titel-groesse", 20) * 1pt,
    zeilenabstand: _zahl(layout, "zeilenabstand", 1.5),
    blocksatz: _wahrheitswert(layout, "blocksatz", true),
    absatzabstand: _zahl(layout, "absatzabstand", 6) * 1pt,
    einzug: _zahl(layout, "einzug", 0) * 1cm,
    raender: (
      left: _zahl(layout, "rand-links", 3) * 1cm,
      right: _zahl(layout, "rand-rechts", 2) * 1cm,
      top: _zahl(layout, "rand-oben", 3) * 1cm,
      bottom: _zahl(layout, "rand-unten", 3) * 1cm,
    ),
  )
  ergebnis(body)
}

// -----------------------------------------------------------------------------
//  Komfortfunktionen für den Text
// -----------------------------------------------------------------------------

// Abbildung mit Quellenangabe unter der Abbildung (APA: Titel oben, Quelle unten).
//   #abbildung(image("bilder/foo.png", width: 80%, alt: "…"), [Titel], quelle: [Eigene Darstellung])
// Das Bild wird mit image(…) in der eigenen Datei erzeugt, damit relative
// Pfade von dort aus aufgelöst werden.
#let abbildung(bild, beschriftung, quelle: none, ..args) = figure(
  {
    bild
    if quelle != none {
      v(0.3em)
      text(size: 0.85em)[Quelle: #quelle]
    }
  },
  caption: beschriftung,
  kind: image,
  ..args,
)

// Platzhalter für noch offene Stellen; erscheint auffällig im PDF.
#let todo(body) = box(fill: rgb("#fff3a0"), inset: (x: 2pt), outset: (y: 2pt), text(fill: rgb("#a00000"), [*TODO:* #body]))
