// EIGENES TITELBLATT (optional)
//
// Solange diese Datei leer ist (nur Zeilen mit // am Anfang), wird das
// Standard-Titelblatt mit den Angaben aus angaben.toml verwendet.
//
// Verlangt dein Modul ein anderes Titelblatt, entferne die // vor dem
// Beispiel unten und passe es an. Die Angaben aus angaben.toml kannst du
// mit a.titel, a.modul, a.abgabedatum usw. einsetzen.

// #let a = toml("angaben.toml")
//
// #align(center)[
//   #image("/vorlage/frauas-logo.svg", width: 5cm)
//   #v(2cm)
//   #text(size: 20pt, weight: "bold", a.titel)
//   #v(1cm)
//   #a.art im Modul #a.modul \
//   #a.semester
//   #v(1fr)
//   #for autor in a.autoren [
//     #autor.name (#autor.matrikel) \
//   ]
//   #v(1cm)
//   Abgabe: #a.abgabedatum
// ]
