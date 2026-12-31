@echo off
rem Startet das Einrichtungsskript in sichtbarer Konsole, die offen bleibt.
powershell -NoExit -ExecutionPolicy Bypass -File "%~dp0vscode-einrichten.ps1"
