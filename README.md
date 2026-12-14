# Ocarina Retimed

**English** · [Deutsch](README.de.md)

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

### In all modes

- **File select with three files** like in the old days. Each file shows a picture of where you are, the place, the
  number of Game Overs, the mode, your hearts in the mode's colour and the Triforce (silver after Ganon, golden if
  you got there without a single Game Over). A new game opens the choice **Adventurer, Hero, Legend** with the rules
  of each mode. Deleting a file asks twice, in red.
- **Navi lives in the file select.** She sits on the chosen file and follows your choice. Leave the menu alone for
  30 seconds and it falls asleep: Navi takes off and plays – about a hundred little acts, from loops and drawings in
  fairy dust (Triforce, ocarina, Master Sword …) to big numbers such as a roller coaster, a Ferris wheel, a
  steamboat, a hot-air balloon, a lighthouse, a campfire and a birthday cake. She shows every act once per round and
  remembers where she was, even after a restart. Any key wakes the menu up again without changing anything.
- **Game Overs are counted** per file and cannot be dodged: closing the game while Link is dying is counted on the
  next start. A fairy in a bottle still saves you without a count.
- **Three modes**: Adventurer is the game as Nintendo made it; Hero and Legend are described below. The hearts at the
  top left show the mode: red, pink, blue.
- **No amiibo and no Zelda Notes**: their option lines, the amiibo item, the owl's gift and the "ZELDA NOTES" choice
  in the shops are gone. The inventory has its five bottles in the middle instead.
- **Sleeping only at home** in Kokiri Forest and in Impa's house. The other beds are gone.
- **The Hall of Fallen Foes without the green swirl**: you still get there through Navi at the bed; only the green
  swirl above the beds is gone. In Hero and Legend the owl on Hyrule Field no longer announces the hall, and going
  in does not heal you; in Adventurer both are as Nintendo made them.
- **Steady wind**, no random storms (the Lost Woods stay original). Nintendo gives every area its own wind range,
  from a lowest to a highest value; the mod keeps each area at its own lowest value. The wind is not switched off:
  it is never zero, grass, leaves and cloth keep moving, and the areas still differ, some with more wind and some
  with less. But the game has no regular rain either, only in a few events, so why stormy wind? It only made
  everything restless. Without it the world simply feels calmer and nicer.
- **Rain you can hear and see**: wet footsteps on every ground, growing with how wet Link's soles are, and small
  splashes when walking, running, jumping and landing with wet soles. Boris and the boy at the graveyard get wet
  footprints, splashes and wet steps too.
- **Saria's song** no longer shows the green note effect in the Lost Woods and at the Gorons; the fog and the louder
  music stay.
- **German voices** (for those who play in German): every line as loud as its English counterpart; Darunia a little
  louder.
- **After choosing a file** Longshot restarts once behind a black screen with the small Triforce and loads the
  adventure. The mouse pointer stays hidden until you really move the mouse.
- The mod is **one entry** in Longshot's mod list and can be switched off there; you then have plain Longshot with
  its own save list, and both sets of save files stay apart.
- **Everything else is Nintendo's**: fog, weather, plants, view distance, quest messages, cutscene skip.

### Only in Hero and Legend

- **Double damage** in Hero, **quadruple damage** in Legend.
- **No hearts to find**: heart drops become green rupees, and so do the hearts lying around, in pots, in grass and in
  furniture. Buying hearts works as in the original; two hearts in Saria's room and the ones in the water inside the
  Deku Tree stay.
- **Sleeping restores neither hearts nor magic**, and Navi no longer advises a rest or praises it afterwards.
- **No seeds for Business Scrubs**: the seeds that summon them become blue rupees (slingshot ammunition stays).
- **No fairy thoughts in dungeons**: the fairy's hints and the healing by song are gone at the dungeon spots,
  including the Royal Family's Tomb.
- **The sixth Great Fairy is gone**: a rock closes her fountain. Hints, the map and the tapestry speak of five
  fairies, and no fairy counts her remaining sisters.
- **Fewer on-screen hints**: the A button's hint (Speak, Open, Take …) stays; of the other button hints only those
  for riding and fishing. No hints from the Threads of Time.
- **Tighter time and score limits**: the Zoras' diving game (5 scales in 30 instead of 40 seconds, later 10 in 60
  instead of 80), Boris' race (53 seconds instead of a minute), Malon's obstacle course (35 instead of 40 seconds),
  Biggoron's trading errands (clearly less time) and horseback archery (1200 instead of 750 points for the Piece of
  Heart, 1600 instead of 1400 for the quiver). The characters' sentences name the new numbers in every language.
- **Low health without the alarm**: no warning beep and no red flashing of Link; the hearts still blink, with a blue
  ring instead of a red one.
- **No sun hint at Lake Hylia**: the glow that shows where to shoot is invisible; shooting the sun works as always,
  and the sign there speaks of "the first light".
- **No purple flames at the Big Poes' fences** on Hyrule Field; the lanterns stay.
- **The enemies of the last three tower rooms come back** after you leave the castle.

Every detail (in German): `Docs (German)/Projektstand.md` in the package.

## What you need

- your **own NUP** of the game, game version 2.0.0 (`[0400486024DEC000][v131072]` in the file name)
- an installed **Longshot 4.1.0 or newer**
- Windows 10 or 11 (64-bit), internet for the first install, about 25 GB of free space

**The package contains no game files and no game.** The changed files are made on your own PC from your own NUP
during the install; the NUP is only read.

## Install

1. Download the ZIP from [Releases](../../releases) and unpack it into a **short folder**, for example `C:\Retimed`.
2. Double-click **`Install.cmd`**.
3. Choose your NUP in the window and confirm with **Yes**.
4. Wait. The first time takes from a quarter of an hour to more than an hour, depending on the PC, because Longshot
   builds the game for your PC.
5. Play with **`Game\Start Zelda.cmd`**.

The game takes the language of your Windows, and you can change it later in Longshot's menu. Your installed Longshot
and its save files stay untouched; the mod gets a folder of its own. Help with errors and every detail:
[`Install guide.md`](Install%20guide.md), also in the package.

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
installer are under the same license. The complete source code is in the package (`Source/source.tar.gz`, with
the unchanged source of Longshot 4.1.0 and the list of changed files). `libzstd.dll` is Zstandard (BSD license,
`Mod/Zstandard-License.txt`).
