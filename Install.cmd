@echo off
rem Ocarina Retimed by S221087 for Longshot 4: install. Details in "Install guide.md".
rem A double-click is enough: windows ask for what is missing. With options:
rem Install.cmd [-Nup <file.nup>] [-Longshot <Longshot.exe>] [-Target <folder>] [-Language <code>] [-Shader] [-NoQuestions]
title Ocarina Retimed by S221087 - Install
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Install.ps1" %*
echo.
pause
