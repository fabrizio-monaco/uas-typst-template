# Änderungen an der Vorlage

Die Versionsnummer steht auch in `vorlage/vorlage.typ` (`vorlagen-version`).
Schema: MAJOR.MINOR.PATCH. MAJOR wird nur erhöht, wenn Studierende
etwas in ihrem Ordner `arbeit/` ändern müssen, und das soll möglichst nie
passieren.

## 2.1.0 – 2026-12-14

- Neu: `vorlage/standard.toml` mit allen Standardwerten (Hochschule, Logo,
  Layout, Optionen, eigener Text der Erklärung). `arbeit/angaben.toml`
  überschreibt einzelne Werte. Damit lässt sich die Vorlage ohne
  Programmierung für andere Fachbereiche oder Hochschulen anpassen.
- Neue Einträge: `hochschule.logo-datei`, `hochschule.logo-breite`,
  `erklaerung.text`.
- Beispiele anonymisiert: erfundene Quellen und Platzhalter statt echter Namen.

## 2.0.0 – 2026-12-14

- Vorlage und eigene Arbeit getrennt: `vorlage/` gehört der Vorlage,
  `arbeit/` gehört den Studierenden.
- Alle Angaben stehen jetzt in `arbeit/angaben.toml`. Tippfehler und falsche
  Werte werden mit verständlichen deutschen Fehlermeldungen gemeldet.
- Kurzfassung und Anhang entfallen automatisch, wenn ihre Dateien leer sind.
- VS-Code-Einstellungen für Tinymist: PDF beim Speichern, Schriftordner.
- Windows: `PDF-erstellen.cmd` (Doppelklick) ersetzt das Makefile und
  erzeugt `<dateiname>.pdf`. `.gitattributes` regelt die Zeilenenden.
  Getestet mit Typst 0.14 (Windows) und 0.15 (Linux).

## 1.0.0 – 2026-12-14

- Erste Version: Titelblatt, römische/arabische Seitenzählung, APA,
  Eigenständigkeitserklärung mit Kapitelzuordnung, PDF/UA-1-tauglich.
