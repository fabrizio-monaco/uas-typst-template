@echo off
rem Doppelklick erzeugt die Abgabe-PDF (Name aus arbeit\angaben.toml).
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0vorlage\pdf-erstellen.ps1" %*
