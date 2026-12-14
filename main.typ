// ============================================================================
//  HAUPTDATEI – bitte NICHT bearbeiten.
//
//  Diese Datei öffnest du nur, um die Vorschau zu starten oder das PDF zu
//  erzeugen. Deine eigenen Dateien liegen alle im Ordner "arbeit":
//
//    arbeit/angaben.toml    Titel, Namen, Prüfer, Abkürzungen …
//    arbeit/text.typ        dein Text
//    arbeit/literatur.bib   deine Quellen
//    arbeit/anhang.typ      Anhang (optional)
//    arbeit/kurzfassung.typ Kurzfassung/Abstract (optional)
//    arbeit/titelblatt.typ  eigenes Titelblatt (optional)
//    arbeit/bilder/         deine Abbildungen
// ============================================================================

#import "vorlage/vorlage.typ": vorlage

#show: vorlage.with(
  angaben: toml("arbeit/angaben.toml"),
  titelblatt: include "arbeit/titelblatt.typ",
  kurzfassung: include "arbeit/kurzfassung.typ",
  anhang: include "arbeit/anhang.typ",
  literatur: bibliography("arbeit/literatur.bib"),
)

#include "arbeit/text.typ"
