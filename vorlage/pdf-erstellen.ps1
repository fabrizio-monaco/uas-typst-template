# Erzeugt die Abgabe-PDF mit dem Dateinamen aus arbeit/angaben.toml.
# Wird von "PDF-erstellen.cmd" im Hauptordner aufgerufen (Doppelklick).
# Hinweis: Nur ASCII-Zeichen in dieser Datei (Windows PowerShell 5.1).
param([switch]$OhnePause)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

function Ende($code) {
    if (-not $OhnePause) { Write-Host ''; Read-Host 'Zum Schliessen Enter druecken' | Out-Null }
    exit $code
}

# Dateinamen aus angaben.toml lesen
$name = $null
$treffer = Select-String -Path 'arbeit\angaben.toml' -Pattern '^\s*dateiname\s*=\s*"([^"]*)"' -Encoding UTF8 |
    Select-Object -First 1
if ($treffer) { $name = $treffer.Matches[0].Groups[1].Value.Trim() }
if (-not $name) {
    Write-Host 'In arbeit\angaben.toml fehlt der Eintrag  dateiname = "Nachname"' -ForegroundColor Yellow
    $name = 'Arbeit'
}
if ($name -eq 'Nachname') {
    Write-Host 'Hinweis: In arbeit\angaben.toml steht noch dateiname = "Nachname".' -ForegroundColor Yellow
    Write-Host '         Trage dort deinen eigenen Nachnamen ein.' -ForegroundColor Yellow
}
$ziel = "$name.pdf"

$typst = Get-Command typst -ErrorAction SilentlyContinue
if ($typst) {
    Write-Host "Erzeuge $ziel ..."
    & $typst.Source compile main.typ $ziel
    if ($LASTEXITCODE -ne 0) {
        Write-Host ''
        Write-Host 'Es gab einen Fehler (siehe oben). Tipps stehen in README.md, Abschnitt 7.' -ForegroundColor Red
        Ende 1
    }
}
elseif (Test-Path 'main.pdf') {
    # Typst ist nicht installiert: die von VS Code erzeugte main.pdf verwenden
    Copy-Item 'main.pdf' $ziel -Force
    $zeit = (Get-Item 'main.pdf').LastWriteTime.ToString('dd.MM.yyyy HH:mm')
    Write-Host "main.pdf (Stand $zeit) wurde als $ziel kopiert."
    Write-Host 'Tipp: Speichere vorher in VS Code, damit main.pdf aktuell ist.'
}
else {
    Write-Host 'Es gibt noch keine PDF.' -ForegroundColor Yellow
    Write-Host 'Oeffne die Arbeit in VS Code und speichere einmal (dabei entsteht main.pdf),'
    Write-Host 'und starte dieses Skript danach erneut.'
    Ende 1
}

Write-Host ''
Write-Host "Fertig: $ziel" -ForegroundColor Green
if (-not $OhnePause) { Start-Process explorer.exe "/select,`"$root\$ziel`"" }
Ende 0
