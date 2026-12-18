# Valhalla: a commented disassembly

Valhalla was published by Legend in 1983 for the 48K ZX Spectrum. The player
explores Midgard, Asgard and Hell, laid out as a 9x9 grid of locations. The
player types English commands, while 38 other characters (gods, giants and
monsters) act on their own. Each location has an animated picture.

The game is mostly a BASIC program. The machine code provides the line editor,
the word lookup and the parser, the text window, and a graphics interpreter that
draws the scenery and animates the characters. The line editor runs in an
interrupt routine, so that the player can type while the other characters act.

## What is in the release

- `html/valhalla/index.html`: the disassembly as a web site, built with
  SkoolKit. Start here.
- `valhalla.asm`: an assembler listing of the same code and data.
- `valhalla.ctl`: a SkoolKit control file.
- `source/`: everything needed to rebuild the above (see below).

The disassembly covers the loading screen, the BASIC program (one block per
BASIC line, with the listing), the BASIC variables (one block per variable), and
the machine code from 53350 to 65534 (the 12,185 bytes of the tape block; the
last byte of memory is included in the final block). Every block has a title and
a description, and every instruction has a comment. Hand-written pages cover:

- **Overview**: loading, how the BASIC program and the machine code work
  together, the memory map, input, text and random numbers.
- **BASIC listing**: the whole BASIC program on one page, every line with a
  comment, grouped by routine.
- **Characters**: who the 39 characters are (pictures, alignment, charisma,
  strength, bravery, brains, home, possessions) and how they behave, with and
  without the player: what they do on their own, who follows the player, and
  what alignment and hunger change. Built from the memory image and from logs of
  the simulator in `work/charobs/`.
- **Map**: the 81 locations, the regions and how they are decided, how each
  picture is drawn (with every location drawn by the game), the named halls and
  their owners, and the ways in and out of every location, checked in the
  simulator.
- **Objects**: the weight and value of each object and what its code makes it
  do, where every object starts, what moves objects, how food and wine are used
  up and grow back, what happens to thrown objects, and how rings and ringways
  work, checked in the simulator.
- **Fights and trading**: the formulas, with the odds worked out from the game's
  data and checked in the simulator.
- **Graphics commands**: the commands the BASIC program sends to the graphics
  interpreter, with the lines that send them.
- **Vocabulary**: every word the game understands, with its code.
- **Commands**: which BASIC line handles each verb and command.
- **Bugs** (five, among them: asking the same character twice almost always
  fails; putting an object in an open container at a full location stops the
  program; picking up money adds the wrong amount) and **Trivia**.
- **Pictures**: every character and object, every terrain type, the hall
  interiors, the buildings and the waving flag, drawn by running the game's own
  graphics code in the simulator.
- **Screens**: screens from the simulated games.

## How to read it

Open `html/valhalla/index.html` in a browser. The routine pages link to each
other; addresses in comments link to the code or data they name. The BASIC
lines are in the "Data" memory map (addresses 23755-44377), and the variables
follow (44378-52210).

## Building

Requirements: Python 3.8 or later, SkoolKit 10.2 (`pip install skoolkit`), and
numpy and Pillow (`pip install numpy pillow`), which the Characters and Map
pages and the pictures need. sjasmplus (https://github.com/z00m128/sjasmplus) is
optional; it is used for the second assembler check. The tape image is not
included, so a copy of the original Valhalla TZX file is needed.

    cd source
    tools/setup.sh /path/to/Valhalla.tzx     # recreates work/ from the tape
    SJASMPLUS=/path/to/sjasmplus tools/package.sh

`package.sh` regenerates `game.ctl` and `game.skool` with `build.py`, builds the
HTML with `skool2html.py`, writes the assembler listing and the control file,
and checks that:

- `skool2bin.py` rebuilds the loaded memory byte for byte;
- sjasmplus assembles the listing to the same bytes;
- the HTML build reports no errors and has no broken links.

The MD5 of the rebuilt machine code (53350-65535, 12,186 bytes: the tape block and
the last byte of memory, which is 0) is
`c7d22372cda23eeffce979cf3f098670`.

## Repository layout

    source/
      build.py          writes game.ctl and game.skool from the data files below
      notes.py          routine titles and descriptions, data block layouts
      notes_comments.py hand-written instruction comments for the main routines
      symbols.py        names of memory locations and graphics commands
      game.ref          the hand-written pages and HTML settings
      game-vocab.ref    generated: vocabulary table, front page and counts
      game-rules.ref    generated by tools/rules.py: fight and trading tables
      game-characters.ref  generated by tools/charpage.py: the Characters page
      game-places.ref   generated by tools/mappage.py: the Map page
      game-objects.ref  generated by tools/objpage.py: the Objects page
      work/charobs/     logs of the simulator runs behind the Characters page
      work/mapobs_*.txt logs of the simulator runs behind the Map page
      work/objobs/      logs of the simulator runs behind the Objects page and the later checks (tools/strategies/s_objects.py, s_scatter.py,
                        s_cthrow.py, s_summon.py, s_blocked.py and s_exitplay.py; later s_invariant.py, s_saveload.py, s_print.py,
                        s_pause.py, s_quest.py, s_felstrong.py, s_chestask.py, s_trade2.py, s_allgive.py, s_askexit.py, s_picpresent.py, s_exitplay2.py,
                        s_exit25.py, s_recover.py, s_refill.py, s_hungerfood.py and s_defeat.py)
      skoolkit.css      SkoolKit 10.2's default stylesheet
      valhalla.css      the reading theme loaded after it (light, or dark when the system asks)
      valhalla.js       fills the site bar with links (the same script as the Mugsy disassembly)
      images/screens/   screenshots from the simulator
      images/locations/ every location as the game draws it (tools/strategies/s_mapwalk.py)
      tools/
        setup.sh        recreate work/ from the tape image
        package.sh      build and check the release
        play.py         play the game in SkoolKit's C simulator with scripted keys
        drive.py        interactive scripted play: a strategy (tools/strategies/) reads the game state between commands; it can also record
                        the tape signal of "save" and play it back to "load", simulate a ZX printer, and call a hook on every frame
        paperplay.py    replay the printed walkthrough as a path through the map data
        seedcount.py    exact chances from the ROM random number generator (all 65,536 seeds)
        characters.py   the 39 characters read from the memory image, and the exact follow chances
        charpage.py     writes the Characters page from the data and from work/charobs/
        charobs.py      reads the logs of characters left alone and checks them against the rules
        passcheck.py    checks recorded passes of the idle loop against the outcome worked out from their seeds
        crowdcheck.py   checks recorded departures from crowds against the leaver worked out from the seed
        mappage.py      writes the Map page from the data and from the logs work/mapobs_*.txt
        objpage.py      writes the Objects page from the data and from the logs in work/objobs/
        questorder.py   searches the order in which the quest objects can be reached (places, objects carried, objects reached)
        exitplan.py     plans typed-command routes to special exits (used to pick the routes in s_exitplay.py)
        codemap.py      combine executed addresses with static branch following
        analyse.py      find routine entry points and callers
        commenter.py    rule-based instruction comments
        linkify.py      turn bare addresses in comments into links
        checklinks.py   check every link in the HTML
        copycheck.py    copy-editing checks on the documentation's prose
        snap2bin.py     write a snapshot's RAM as a binary file
        render.py       draw the scenery pictures with the game's graphics interpreter
        render_features.py draw building features 4-13 (cropped and enlarged)
        render_characters.py draw every character and object
        render_anim.py  record the walking, eating and fireball animations
      work/
        map.txt         every address executed in the simulated games
        seeds.txt       extra entry points (jump table targets and unreachable code)
        cmds/           the command scripts used for the simulated games

## How the work was done

The tape was loaded into a snapshot with `tap2sna.py`. The game was then played
in SkoolKit's C simulator (`tools/play.py`) with scripted keypresses over
several sessions, using the verbs and the line editor keys. Every executed
address was recorded, and the union is in `work/map.txt`. Some of the scripts
are in `work/cmds/`; others were not kept. Branches were then followed, without
running the code, from the executed addresses and from the entries of the three
jump tables. This allowed for the five routines that read parameter bytes placed
after the CALL instruction. Unreached code was separated by hand from data.

Titles, descriptions and nearly all of the instruction comments were written
from reading the code (`notes.py` and `notes_comments.py`). The remaining few
hundred instructions are mostly single steps, such as RLCA or INC HL inside a
commented group. Their comments come from rules in `tools/commenter.py`, which
name the registers, memory locations, routines and self-modifying operands, and
the comparison before each conditional jump. The build also describes colour
parameters and the length checks at the start of each graphics command. The
pictures on the Pictures page were drawn by calling the game's graphics
interpreter in the simulator (`tools/render.py`). This also served to check the
names given to the terrain types and building features. Claims on the Bugs and
Trivia pages were checked against the code and, where marked, in the simulator.

## Limitations

- The comments produced by rules (a few hundred single steps) describe what
  the instruction does rather than why.
- Some data layouts (the body definitions, the hand positions and the
  animation frames) are described only as far as the code that reads them.
- The BASIC program has a comment on every line (the BASIC listing page), but
  the comments describe each line rather than every path through it.

## Copyright

Valhalla is copyright 1983 Legend. This disassembly is an independent study
for research and preservation; the tape image is not included.
