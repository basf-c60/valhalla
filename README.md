
# Valhalla (ZX Spectrum, 1983): a commented disassembly

A complete, annotated disassembly of **Valhalla**, the adventure in Norse myth published by Legend in 1983 for the 48K ZX Spectrum. Every routine and every BASIC line is explained, the rules of the game are worked out from the code, and each claim has been checked by running the game in a simulator.

![Valheim, as the game draws it](images/screens/valheim.png)

Valhalla was one of the first games in which the other characters live their own lives. While the player types, 38 gods, giants and monsters wander the 81 locations of Midgard, Asgard and Hell. They fight, trade, eat, steal and follow the player around, and each location is drawn as an animated picture. Most of the game is a BASIC program. Machine code runs the line editor (inside an interrupt routine, so that typing never stops the world), the word lookup and parser, the scrolling text window, and a graphics interpreter that draws the scenery and animates the characters.

## At a glance

| | |
|---|---|
| Blocks titled and described | 917 |
| Instruction comments | 4,418 |
| BASIC lines explained | 537 (all of them) |
| Bugs found in the original | 8 |
| Trivia entries | 33 |
| Rebuild | byte-identical, checked with SkoolKit and with sjasmplus |

## Reading it

The disassembly is a static web site built with [SkoolKit](https://skoolkit.ca) 10.2. Open [`index.html`]([index.html](https://basf-c60.github.io/valhalla)) in a browser after cloning or downloading the repository. If GitHub Pages is turned on for the repository, the same file can be read online.

The site has:

- **Overview**: loading, how the BASIC program and the machine code share the work, the memory map, input, text and random numbers.
- **The BASIC program**: all 537 lines on one page, each with a note on what it does, grouped by routine.
- **Characters**: the 39 characters (the player and 38 others), their qualities as stored in the data, and how they behave: who follows the player, who fights, who gives, what hunger and alignment change, with the odds behind each rule.
- **Map**: the 81 locations, how the region and the picture of each are decided, who owns each hall, and the 45 special exits that need an object or a character.
- **Objects**: what each object is good for, where it starts, what uses objects up, how food and wine grow back, and how rings and ringways work.
- **Fights and trading**: the formulas and the odds worked out from the data.
- **Graphics commands, Vocabulary, Commands**: the graphics interpreter's command set, every word the parser knows, and the BASIC line that handles each verb.
- **Pictures**: every character, object, terrain and building, drawn by running the game's own graphics code, with recorded animations.
- **Bugs and Trivia**: faults and curiosities, each confirmed in the simulator or traced in the code.
- **Browse the code**: every routine with its purpose, inputs and outputs, and a comment on each instruction.

![The 81 locations, with their regions, owners and special exits](images/pictures/map.png)

## Some findings

- **The quest order is not enforced.** The instructions say the six special objects can only be found in order, but nothing in the exits or the chests requires it. A search over the map shows that Felstrong can be reached first, and the route to it was walked with typed commands in the simulator.
- **Characters do not starve on purpose.** The instructions explain that characters who die of hunger beside food are escaping a tricky situation. The program never reads a character's strength when it chooses what to do; eating is a matter of chance, and food in a character's own pocket is never eaten.
- **Wine is as good as a sword.** The weapon bonus in a fight depends only on the code of the object named, so "hit Idun with wine" adds as much as a sword.
- **A named object put in a full chest is copied**, while an ordinary object in the same place stops the program with an error. The printed hint to recover with GO TO 6800 does not work after that crash.
- **Asking the same character twice almost always fails**, and **picking up money adds the wrong amount**.

The full list is on the Bugs and Trivia pages.

## Repository layout

```
html/valhalla/    the disassembly as a web site (start at index.html)
valhalla.asm      an assembler listing of the machine code and data
valhalla.ctl      a SkoolKit control file
source/           everything needed to rebuild the above
  build.py        writes game.skool and game.ctl from the notes and data files
  notes*.py       routine titles, descriptions and instruction comments
  game*.ref       the hand-written and generated pages
  tools/          the build, the checks, the simulator drivers and the page generators
  tools/strategies/  scripted play used to test the rules in the simulator
  work/           logs of the simulator runs that the pages are built from
  README.md       the detailed notes on the build, the tools and the method
```

## Building

The tape image is not included; a copy of the original Valhalla TZX file is needed.

Requirements: Python 3.8 or later, SkoolKit 10.2, numpy and Pillow. [sjasmplus](https://github.com/z00m128/sjasmplus) is optional and is used for the second assembler check.

```sh
pip install skoolkit==10.2 numpy pillow
cd source
tools/setup.sh /path/to/Valhalla.tzx          # recreates work/ from the tape
SJASMPLUS=/path/to/sjasmplus tools/package.sh   # builds and checks the release
```

`package.sh` regenerates the skool file, builds the HTML and the assembler listing, and checks that:

- `skool2bin.py` rebuilds the loaded memory byte for byte;
- sjasmplus assembles the listing to the same bytes;
- the HTML build reports no errors, no broken links and no images without alt text.

The MD5 of the rebuilt machine code (53350 to 65535, 12,186 bytes) is `c7d22372cda23eeffce979cf3f098670`.

## How it was made

The tape was loaded into a snapshot and the game was played in SkoolKit's simulator with scripted keypresses, recording every executed address. Branches were then followed without running the code to find what play missed, and the remaining code was separated from data by hand. Titles, descriptions and nearly all instruction comments were written from reading the code.

The rules of the game were then tested by driving the running game from Python (`source/tools/drive.py`): a strategy reads the game's state between typed commands and can set up any situation. Chances were counted exactly over every seed of the Spectrum ROM's random number generator. Save and load were tested with a recorded tape signal, and printing with a simulated ZX Printer. The logs of these runs are in `source/work/`, and the pages that state a measured figure compute it from those logs at build time.

What the tests did not cover is stated on each page, under "Limits of these tests". In short, everything was run in a simulator and not on a real Spectrum.

## Copyright

Valhalla is copyright 1983 Legend. This disassembly is an independent study for research and preservation. The tape image is not included.
