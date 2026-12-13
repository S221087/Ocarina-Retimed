# Ocarina Retimed

**by S221087** · Eine Mod für **The Legend of Zelda: Ocarina of Time** (Nintendo Switch 2, Spielversion 2.0.0)
auf dem PC mit [**Longshot 4**](https://git.magicbean.dev/MagicBeanDev/Longshot). 
**Alle 16 Sprachen des Spiels werden unterstützt:** Menü, Regeln und die geänderten Sätze erscheinen in der Sprache,
in der das Spiel läuft (Deutsch, Englisch, Französisch, Italienisch, Spanisch, Portugiesisch, Niederländisch, Polnisch,
Russisch, Japanisch, Koreanisch, Chinesisch).

> *A mod for Ocarina of Time (Switch 2, game version 2.0.0) running on Longshot 4: a save-file menu with three
> difficulty modes, a death counter that cannot be dodged, and many small changes. **All 16 languages of the game are
> supported**: the menu follows the game's language. It contains no game files; the installer builds everything from
> your own game dump. The installer and its notes are in German.*

![Spielstandauswahl mit drei Dateien](bilder/auswahl.jpg)

| Abenteurer | Held | Legende |
|---|---|---|
| ![Abenteurer](bilder/modus-abenteurer.jpg) | ![Held](bilder/modus-held.jpg) | ![Legende](bilder/modus-legende.jpg) |
| ![Rote Herzen](bilder/herzen-abenteurer.jpg) | ![Rot-blaue Herzen](bilder/herzen-held.jpg) | ![Blaue Herzen](bilder/herzen-legende.jpg) |

| ![Navi pflanzt einen Baum](bilder/navi.jpg) | ![Navi baut eine Achterbahn](bilder/navi-achterbahn.jpg) |
|:---:|:---:|

*Tipp: in der Spielstandauswahl einfach mal 30 Sekunden nichts drücken* 😉
## Was die Mod macht

- **Spielstandauswahl mit drei Dateien** wie früher, mit Foto, Ort, Herzen und Triforce. Und Navi wohnt dort.
- **Drei Modi** für ein neues Spiel:
  - **Abenteurer**: das Spiel, wie Nintendo es gemacht hat.
  - **Held**: doppelter Schaden, keine Herzen aus Gras, Krügen und Gegnern, Schlafen heilt nicht, weniger Hilfen,
    knappere Zeiten und Punkte in den Minispielen.
  - **Legende**: wie Held, mit vierfachem Schaden.
- **Game Over wird gezählt** und steht auf der Datei. Das Spiel beim Sterben zu schließen hilft nicht.
- **Ohne amiibo und Zelda Notes**, fünf Flaschen mittig im Inventar, Schlafen nur zu Hause und bei Impa.
- **Deutsche Stimmen** (wer deutsch spielt) so laut wie die englischen, gleichmäßiger Wind, nasse Schritte und Wasserspritzer im Regen.
- Die Mod steht in Longshots Liste als **ein Eintrag** und lässt sich dort ausschalten.

Alles im Einzelnen: `Unterlagen/Projektstand.md` im Paket.

## Was man braucht

- die **eigene NUP** des Spiels, Spielversion 2.0.0 (`[0400486024DEC000][v131072]` im Dateinamen)
- ein installiertes **Longshot 4.1.0 oder neuer**
- Windows 10 oder 11 (64 Bit), Internet beim ersten Einbau, etwa 25 GB freien Platz

**Das Paket enthält keine Spieldateien und kein Spiel.** Die geänderten Dateien entstehen beim Einbau auf dem
eigenen PC aus der eigenen NUP; die NUP wird dabei nur gelesen.

## Einbau

1. Unter [Releases](../../releases) die ZIP laden und in einen **kurzen Ordner** entpacken, zum Beispiel `C:\Retimed`.
2. **`Einbauen.cmd`** doppelt anklicken.
3. Im Fenster die eigene NUP wählen und mit **Ja** bestätigen.
4. Warten. Beim ersten Mal dauert es je nach PC eine Viertelstunde bis über eine Stunde, weil Longshot das Spiel
   für den eigenen PC baut.
5. Mit **`Spiel\Zelda starten.cmd`** spielen.

Das installierte Longshot und seine Spielstände bleiben unverändert; die Mod bekommt einen eigenen Ordner.
Hilfe bei Fehlern und alle Einzelheiten: `Einbau lesen.md` im Paket.

## Warum wird gebaut?

Die Spielstandauswahl, die Modi und die Game-Over-Zählung sind Änderungen an Longshot selbst. Im Paket liegt deshalb
der Quelltext von Longshot 4.1.0 mit den Änderungen der Mod, und Longshot baut daraus auf dem eigenen PC ein eigenes
Longshot (`Longshot.exe from-source`).

## Hinweise

- Sechs deutsche Sätze (unter anderem zwei von Darunia) bleiben so leise wie im Spiel: Sie lauter zu machen hieße,
  Aufnahmen des Spiels mitzuliefern.
- Der Heldenmodus baut auf der Mod „Hero Mode“ auf.
- Inoffizielles Fanprojekt, nicht mit Nintendo oder dem Longshot-Team verbunden. The Legend of Zelda und Ocarina of
  Time sind Marken von Nintendo.

## Lizenz

Longshot steht unter der [GNU General Public License, Version 3 oder später](LICENSE); die Änderungen der Mod daran
und der Einbau stehen unter derselben Lizenz. Der vollständige Quelltext liegt im Paket (`Quelltext/quelle.tar.gz`,
dazu der unveränderte von Longshot 4.1.0 und die Liste der geänderten Dateien). `libzstd.dll` ist Zstandard
(BSD-Lizenz, `Mod/Zstandard-Lizenz.txt`).
