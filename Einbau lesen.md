# Ocarina Retimed by S221087 für Longshot 4 – Einbau

Anleitung für den Menschen oder die KI, die diese Mod auf einem PC einrichtet. Die Mod ändert *The Legend of Zelda:
Ocarina of Time* (Switch 2, **Spielversion 2.0.0**) und läuft auf **Longshot 4** (gebaut und geprüft auf 4.1.0).

## Was man braucht

| Vom Besitzer des PCs | Aus diesem Paket |
|---|---|
| die eigene NUP des Spiels, Spielversion 2.0.0 (`[0400486024DEC000][v131072]` im Dateinamen) | alles andere |
| ein installiertes Longshot **4.1.0 oder neuer** (oder nur dessen `Longshot.exe`) | |
| Internet beim ersten Einbau (Longshot lädt dabei seine Bauwerkzeuge) | |
| etwa 25 GB freien Platz (rund 20 GB Zwischendateien von Longshot unter `%LOCALAPPDATA%\Longshot\cache`, 4 GB der Ordner `Spiel`), Windows 10 oder 11 | |

Python oder andere Programme braucht der Einbau nicht.

**Kurz:** Paket in einen kurzen Ordner entpacken (zum Beispiel `C:\Retimed`), `Einbauen.cmd` doppelt anklicken, im Fenster die eigene NUP wählen, warten, mit `Spiel\Zelda starten.cmd` spielen.

**Im Paket sind keine Spieldateien.** Die Dateien der Mod entstehen beim Einbau auf dem eigenen PC aus der eigenen NUP (siehe 

## Warum gebaut wird

Bei Longshot 4 reicht es nicht, Dateien in einen Mod-Ordner zu legen. Die Spielstandauswahl mit Navi, die drei Modi
(Abenteurer, Held, Legende), die Game-Over-Zählung, die lauteren deutschen Stimmen und einiges mehr sind Änderungen am
Programm selbst. Deshalb liegt hier der **ganze Quelltext von Longshot 4.1.0 mit unseren Änderungen**, und Longshot baut
daraus auf diesem PC ein eigenes Longshot (das kann Longshot 4 von sich aus: `Longshot.exe from-source`). Fertige Programme
sind absichtlich nicht im Paket: Longshot baut das Spiel für den Prozessor des jeweiligen PCs.

Dazu kommt der Mod-Ordner `OcarinaRetimed` mit den geänderten Spieldateien. Auch er liegt nicht fertig im Paket,
denn er besteht aus Dateien des Spiels: `Mod\Mod.bbm` enthält nur das, was die Mod an jeder Datei ändert (knapp 3 MB
für 205 Dateien). Der Einbau liest jede Datei des Spiels aus der eigenen NUP, trägt die Änderung ein, prüft das Ergebnis
gegen eine Prüfsumme und schreibt es in den Mod-Ordner (`Mod\ModBauen.cs`, von der PowerShell beim Einbau übersetzt;
`Mod\libzstd.dll` packt und entpackt; `Mod\Inhalt.txt` nennt die Dateien). Passt die NUP nicht zur Spielversion 2.0.0,
bricht der Einbau hier nach etwa einer Minute mit einer Meldung ab.

Das installierte Longshot des Besitzers wird dabei **nicht verändert**. Es entsteht ein eigener Ordner (`Spiel`) mit
eigenem Profil; seine bisherigen Longshot-Spielstände und Einstellungen bleiben, wo sie sind.

## Regeln (nie verletzen)

1. **Die NUP wird nie geschrieben**, verschoben oder umbenannt. Nur lesen. Das gebaute Spiel liest seine Daten aus der
   NUP an ihrem Ort: Wird sie später verschoben, den Einbau noch einmal laufen lassen.
2. **Nie einbauen oder bauen, während das Spiel läuft.**
3. **Spielstände des Besitzers nie ändern oder löschen.** Sie liegen in `Spiel\profile\saves`.
4. Lizenzbedingungen (zum Beispiel NVIDIA für DLSS) nimmt nur der Besitzer selbst an.

## Einbau

1. Das Paket in einen **kurzen Pfad** entpacken (zum Beispiel nach `C:\Retimed`), nicht tief in Unterordner: Die längsten
   Dateipfade im Paket haben 172 Zeichen, und Windows lässt beim Entpacken stillschweigend oder mit einer Meldung
   Dateien weg, deren ganzer Pfad über 260 Zeichen kommt. Der Ordner, in den entpackt wird, sollte also höchstens etwa
   60 Zeichen lang sein. Der Einbau prüft als Erstes jede Datei gegen `Paket-SHA256.txt` und sagt, wenn etwas fehlt.
2. `Einbauen.cmd` starten (Doppelklick). Ohne Angaben nimmt es die einzige `*.nup` neben oder über dem Paketordner
   (sonst fragt ein Auswahlfenster nach der NUP), die neueste Version, die der Longshot-Launcher installiert hat
   (`%LOCALAPPDATA%\Longshot\data\versions\<Version>\Longshot.exe`; sonst fragt ein Fenster nach der `Longshot.exe`),
   und baut nach `Spiel` im Paketordner. Vor dem Start zeigt ein Fenster, was geschieht: Ja = einbauen, Nein = anderen
   Zielordner wählen, Abbrechen = nichts tun. Mit Angaben (für eine KI der bessere Weg, ohne Fenster und ohne das
   `pause` der CMD):

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File Einbauen.ps1 -Nup "<Pfad>\<Name>.nup" -Longshot "<Pfad>\Longshot.exe" -Ziel "<Ordner>" -OhneFragen
   ```

   `-ExecutionPolicy Bypass` gilt nur für diesen einen Aufruf und ändert keine Einstellung des PCs. `-Shader` lässt die
   Shader gleich mit vorbereiten (sonst macht es das Spiel beim ersten Start). `-Sprache` ist `de`, wenn nichts
   anderes angegeben wird; die Mod ist deutsch (Texte der Auswahl, Stimmen).
3. Warten. Der erste Durchgang dauert je nach PC und Leitung eine Viertelstunde bis über eine Stunde (im Hintergrund
   laufen lassen), ein späterer mit den Zwischendateien vom ersten Mal etwa zehn Minuten; das
   Skript zeigt alle 20 Sekunden die letzte Zeile des Protokolls. Protokolle: `Spiel\Einbau-Protokolle`.
4. Mit `Spiel\Zelda starten.cmd` starten.

**Erwartet:** „Start“ im Titelbild öffnet die Auswahl mit drei Dateien;
auf einer leeren Datei öffnet A die Wahl Abenteurer, Held, Legende. Nach 30 Sekunden ohne Eingabe blendet der Rahmen
aus und Navi fliegt los. Nach der Wahl startet Longshot einmal neu und lädt das Abenteuer.

## Was das Skript tut (zum Nachmachen von Hand)

```text
[BBMod]::Bauen(<NUP>, Mod\Mod.bbm, Mod\libzstd.dll, <Ziel>\Einbau-Zwischen\Mod)   (aus Mod\ModBauen.cs, mit Add-Type)
        → der Mod-Ordner, aus der NUP erzeugt und Datei für Datei geprüft
<Longshot.exe 4.1+> from-source --archive Quelltext\quelle.tar.gz --commit 73526462ec8e38f7a9a5abdb7300331e9cf8d5dc
                 --out <Ziel> --name 4.1.0-bb --output text
        → <Ziel>\Longshot.exe (unser Longshot). Vorher <Ziel>\source.json löschen, sonst gilt der Stand als gebaut.
<Ziel>\Einbau-Zwischen\Mod  →  <Ziel>\profile\mods\OcarinaRetimed   (robocopy /MIR; lange Pfade), Zwischenordner löschen
<Ziel>\profile\profile.json anlegen, wenn es fehlt:
        {"v": 1, "name": "Default", "game": "<NUP>", "language": "de", "prepare_shaders": false, "mods_recorded": 1,
         "mods": [{"id": "local/OcarinaRetimed", "path": "mods/OcarinaRetimed", "on": true, "copied": true}]}
<Ziel>\Longshot.exe build --profile <Ziel>\profile --game <NUP> --language de --upscaler none
                 --prepare-shaders off --output text
        → <Ziel>\builds\default (das Spiel)
<Ziel>\Longshot.exe ohne Angaben startet das Spiel mit <Ziel>\profile.
```

`Longshot.exe` ist ein Fensterprogramm: aus PowerShell mit `Start-Process -Wait -RedirectStandardOutput <Datei>`
starten, sonst sieht man seine Ausgabe nicht. Seine Zwischendateien legt Longshot unter
`%LOCALAPPDATA%\Longshot\cache` ab (mehrere GB; das ist Longshots eigener Ort).

## Wo was liegt (nach dem Einbau)

| Ort | Was |
|---|---|
| `Spiel\Longshot.exe` | unser Longshot: startet, baut bei Bedarf nach |
| `Spiel\builds\default` | das gebaute Spiel |
| `Spiel\profile\mods\OcarinaRetimed` | der Mod-Ordner: `romfs` (für alle Modi) und die Teile `Held`, `Legende`, `Auswahl`, `Start` |
| `Spiel\profile\saves\Abenteuer\Datei-1` bis `Datei-3` | die drei Spielstände der Mod (je eine Karte `Abenteuer.dat` und der Ordner `Spiel`) |
| `Spiel\profile\saves\save` | Longshots eigene Speicherliste (nur benutzt, wenn der Mod aus ist) |
| `Spiel\profile\settings` | die Einstellungen (im Spiel mit F1) |

## Der Mod lässt sich ausschalten

In Longshots Mod-Liste steht **ein** Mod, „OcarinaRetimed“. Aus (wirkt ab dem nächsten Start): normales Longshot 4
ohne Auswahl, ohne Modi, mit Longshots eigener Speicherliste. An: die ganze Mod. Die Spielstände beider Seiten bleiben
getrennt liegen. Die Teile `Held`, `Legende`, `Auswahl`, `Start` im Mod-Ordner schaltet das Programm selbst je nach
gewähltem Modus zu; daran nichts umsortieren oder umbenennen.

## Einstellungen

Das Paket bringt keine Einstellungen mit; Longshot wählt beim ersten Start seine Voreinstellungen für diesen PC.
Auflösung, HDR, Ton und Steuerung im Spiel mit **F1** einstellen. DLSS und andere Hochskalierer sind beim Einbau aus
(`--upscaler none`); wer sie will, richtet sie nach Longshots eigener Anleitung ein (Lizenz!).

## Die Mod erneuern (neues Paket)

Neues Paket entpacken, `Einbauen.cmd` mit **demselben Ziel** noch einmal laufen lassen (`-Ziel`, wenn es nicht der
Ordner `Spiel` im neuen Paket ist). Das Profil bleibt: Spielstände und Einstellungen werden nicht angefasst, nur
`Longshot.exe`, das Spiel und der Mod-Ordner werden erneuert. Mit den Zwischendateien vom ersten Mal geht das in
Minuten.

## Neuere Longshot-Version

- **Als Bauprogramm** taugt Longshot 4.1.0 und neuer (geprüft mit dem Bauprogramm der Veröffentlichung 4.1.0): Es
  baut das Longshot **dieses Pakets** (Stand 4.1.0 plus Mod). Was dabei herauskommt, ist also immer 4.1.0 mit Mod,
  auch wenn eine neuere Version baut. Ein älteres Bauprogramm lehnt der Einbau ab. Lehnt eine neuere Version das
  Bauen ab, die 4.1.0 von `https://git.magicbean.dev/MagicBeanDev/Longshot/releases` nehmen (nur mit Erlaubnis des
  Besitzers laden).
- **Die Mod auf eine neuere Longshot-Version heben** (damit deren Neuerungen dabei sind): unsere Änderungen in den
  neuen Quelltext übertragen. Dafür liegen bei: `Quelltext\original-4.1.0.tar.gz` (der unveränderte Quelltext, auf dem
  wir stehen), `Quelltext\Aenderungen.txt` (welche Dateien neu oder geändert sind), `Werkzeuge\quellumzug.py` (überträgt
  unsere Änderungen auf den neuen Quelltext und nennt die Stellen, die von Hand zu lösen sind; braucht Python) und
  `Unterlagen\Longshot-4-Umzug.md` (wo welche Änderung sitzt und warum; der Abschnitt „Update auf 4.1.0“ beschreibt den
  ganzen Ablauf an einem echten Beispiel). Unsere Stellen im Quelltext tragen den Vermerk `(own)`. Das neue Archiv
  packt `Werkzeuge\quellarchiv.py` in der Form, die `from-source --archive` verlangt; `--commit` ist dann der Stand der
  neuen Version. Danach alles prüfen, was unter „Prüfen“ steht.
- In 4.1.0 selbst ließ sich der Quelltext unter Windows nicht bauen (ein Fehler von Longshot, gleich danach behoben).
  Diese Korrektur von Longshot steckt schon in `quelle.tar.gz` (Vermerk „own: Longshot's own fix … taken ahead“); eine
  neuere Longshot-Version bringt sie selbst mit.
- Übernimmt eine neuere Version selbst etwas, das die Mod auch hat, und beides stört sich: lieber Longshots Teil
  ausschalten, als etwas halb oder doppelt zu zeigen. Im Zweifel den Besitzer fragen.

## Prüfen

1. Start wie oben unter „Erwartet“.
2. In allen drei Modi ein neues Spiel beginnen können; in Held und Legende sind die Herzen blau umrandet bzw. blau.
3. Schaden aus derselben Fallhöhe: Abenteurer −2, Held −4, Legende −8 Viertelherzen (bei 12 m).
4. Stirbt Link, steigt „Game Over“ auf der Karte der Datei um eins; auch wenn das Spiel beim Sterben geschlossen wird
   (dann zählt der nächste Start nach).
5. Messwerkzeuge für unsichtbare Läufe liegen in `Werkzeuge` (`messlauf4.py`, `stimmtest4.py`; sie brauchen Python
   und eigene Teststände, die nicht im Paket sind: nie die echten Spielstände dafür nehmen). Wie sie benutzt werden
   und welche Werte herauskommen sollen: `Unterlagen\Longshot-4-Umzug.md`, Abschnitte „Messläufe 4.0.0“ und „Update
   auf 4.1.0“ (dort die Messläufe mit 4.1.0).

## Was die Mod ändert

Sechs deutsche Sätze, die die Mod sonst lauter macht (zwei von Darunia sind im Spiel deutlich leiser als die übrigen),
bleiben in dieser veröffentlichten Fassung so laut wie im Spiel: Ihr Unterschied zur Datei des Spiels wäre die ganze
Aufnahme, und Aufnahmen des Spiels liegen nicht im Paket. Alle anderen Stimmen macht das Programm selbst lauter.

Der Heldenmodus baut auf der Mod  Diese Datei beschreibt die Fassung für Longshot 3.2.0; der Inhalt
der Mod ist derselbe, nur die Orte sind in Longshot 4 andere (dort genannte Ordner wie `Longshot-Spiel\mods\…` und die
Erzeuger-Skripte gehören zur alten Fassung und sind nicht in diesem Paket). Was beim Umzug auf Longshot 4 anders
wurde, steht in `Unterlagen\Longshot-4-Umzug.md`.

## Häufige Fallen

| Was | Ursache | Abhilfe |
|---|---|---|
| 
| „Kein installiertes Longshot gefunden“ | Longshot liegt woanders (tragbare Fassung) | `-Longshot <Pfad zur Longshot.exe>` angeben |
| „Longshot 4.1 oder neuer wird als Bauprogramm gebraucht“ | installiert ist noch 4.0.x | im Longshot-Launcher aktualisieren oder `-Longshot` auf eine neuere `Longshot.exe` |
| Bau von Longshot bricht ab | kein Internet beim ersten Mal, zu wenig Platz, Virenschutz sperrt | Protokoll `Einbau-Protokolle\longshot.log` lesen, Ursache beheben, noch einmal starten (es macht dort weiter) |
| Spiel stoppt mit `nup_moved` | die NUP wurde verschoben | Einbau mit der neuen Stelle noch einmal laufen lassen |
| „Start“ öffnet keine Auswahl mit drei Dateien | der Mod ist in Longshots Liste aus, oder `profile.json` nennt ihn nicht | Mod einschalten; Eintrag siehe „Was das Skript tut“ |
| Held/Legende wie Abenteurer | Teile im Mod-Ordner umbenannt oder verschoben | Mod-Ordner aus dem Paket neu einspielen (Einbau noch einmal) |
| Ruckeln in den ersten Minuten | Shader werden beim ersten Start vorbereitet | abwarten, oder Einbau mit `-Shader` |
