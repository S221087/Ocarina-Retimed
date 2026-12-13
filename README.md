# Ocarina Retimed

**by S221087** · A mod for **The Legend of Zelda: Ocarina of Time** (Nintendo Switch 2, game version 2.0.0)
on PC with [**Longshot 4**](https://git.magicbean.dev/MagicBeanDev/Longshot).

**All 16 languages of the game are supported:** the menu, the rules and the changed sentences appear in the language
the game runs in (English, German, French, Italian, Spanish, Portuguese, Dutch, Polish, Russian, Japanese, Korean,
Chinese).

![File select with three files](bilder/auswahl.jpg)

| Adventurer | Hero | Legend |
|---|---|---|
| ![Adventurer](bilder/modus-abenteurer.jpg) | ![Hero](bilder/modus-held.jpg) | ![Legend](bilder/modus-legende.jpg) |
| ![Red hearts](bilder/herzen-abenteurer.jpg) | ![Pink hearts](bilder/herzen-held.jpg) | ![Blue hearts](bilder/herzen-legende.jpg) |

| ![Navi grows a tree](bilder/navi.jpg) | ![Navi builds a roller coaster](bilder/navi-achterbahn.jpg) |
|:---:|:---:|

*Tip: on the file select screen, just press nothing for 30 seconds* 😉

## What the mod does

- **File select with three files** like in the old days, with a picture, the place, hearts and the Triforce. And Navi
  lives there.
- **Three modes** for a new game:
  - **Adventurer**: the game as Nintendo made it.
  - **Hero**: double damage, no hearts from grass, pots and enemies, sleeping does not heal, fewer hints, tighter
    time and score limits in the mini-games.
  - **Legend**: like Hero, with quadruple damage.
- **Game Overs are counted** and shown on the file. Closing the game while dying does not help.
- **No amiibo and no Zelda Notes**, five bottles in the middle of the inventory, sleeping only at home and at Impa's.
- **German voices** (for those who play in German) as loud as the English ones, steadier wind, wet footsteps and
  splashes in the rain.
- The mod is **one entry** in Longshot's mod list and can be switched off there.

All details (in German): `Unterlagen/Projektstand.md` in the package.

## What you need

- your **own NUP** of the game, game version 2.0.0 (`[0400486024DEC000][v131072]` in the file name)
- an installed **Longshot 4.1.0 or newer**
- Windows 10 or 11 (64-bit), internet for the first install, about 25 GB of free space

**The package contains no game files and no game.** The changed files are made on your own PC from your own NUP
during the install; the NUP is only read.

## Install

1. Download the ZIP from [Releases](../../releases) and unpack it into a **short folder**, for example `C:\Retimed`.
2. Double-click **`Einbauen.cmd`** ("install").
3. Choose your NUP in the window and confirm with **Ja** (Yes).
4. Wait. The first time takes from a quarter of an hour to more than an hour, depending on the PC, because Longshot
   builds the game for your PC.
5. Play with **`Spiel\Zelda starten.cmd`** ("start Zelda").

The installer's own windows and its notes are in German; the game takes the language of your Windows, and you can
change it later in Longshot's menu. Your installed Longshot and its save files stay untouched; the mod gets a folder
of its own. Help with errors and every detail (in German): `Einbau lesen.md` in the package.

## Why does it build?

The file select, the modes and the Game Over counter are changes to Longshot itself. So the package holds the source
code of Longshot 4.1.0 with the mod's changes, and Longshot builds its own Longshot from it on your PC
(`Longshot.exe from-source`).

## Notes

- Six German voice lines (two of Darunia's among them) stay as quiet as in the game: making them louder would mean
  shipping recordings from the game.
- The Hero mode builds on the mod "Hero Mode".
- Unofficial fan project, not affiliated with Nintendo or the Longshot team. The Legend of Zelda and Ocarina of Time
  are trademarks of Nintendo.

## License

Longshot is under the [GNU General Public License, version 3 or later](LICENSE); the mod's changes to it and the
installer are under the same license. The complete source code is in the package (`Quelltext/quelle.tar.gz`, with
the unchanged source of Longshot 4.1.0 and the list of changed files). `libzstd.dll` is Zstandard (BSD license,
`Mod/Zstandard-Lizenz.txt`).
