@echo off
rem Ocarina Retimed by S221087 fuer Longshot 4: Einbau. Einzelheiten in "Einbau lesen.md".
rem Doppelklick genuegt: Fenster fragen nach dem, was fehlt. Mit Angaben:
rem Einbauen.cmd [-Nup <Datei.nup>] [-Longshot <Longshot.exe>] [-Ziel <Ordner>] [-Shader] [-OhneFragen]
title Ocarina Retimed by S221087 - Einbau
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Einbauen.ps1" %*
echo.
pause
