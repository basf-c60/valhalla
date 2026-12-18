"""Titles, descriptions and data layouts for the Valhalla disassembly."""
import html as _html
from symbols import GFX

def html(s):
    return _html.escape(s).replace('#', '&#35;')

NOT_STARTS = [55513]
EXTRA_STARTS = [59056, 59121, 59234, 56841, 54757, 54780, 54806, 54846, 54937, 54963, 54993, 55078, 55104, 55172, 55496, 55868]

T = {
    59234: ('Hall style 3: an arched ceiling', 'Reached from #R58867.'),
    59121: ('Hall style 2: rafters', 'Reached from #R58867.'),
    59056: ('Hall style 1: a vaulted ceiling', 'Reached from #R58867.'),
    56834: ('Switch the scatter routine to dots', 'The second half of #R56815, after the address at #R56832.'),
    56841: ('Clear the pixels of a rectangle', 'Used by #R57131. H and L give the row and column of the corner, D and E the height and width (in character cells).'),
    56456: ('Draw a ripple', 'Written into the CALL at 56364 by #R56377, so that #R56307 draws a short line with the ROM DRAW-LINE routine at each random position instead of plotting a dot.'),
    61249: ('Walk a character (continued)', 'Part of #R61071, after its two variables at #R61247.'),
    63649: ('Apply a pose pattern', 'The common end of #R63609, #R63619, #R63629 and #R63639. Picks the byte for the current pose from the table in BC, and merges it into the character record with the mask in A. It then discards its return address and jumps to 63578, so only the first matching pattern is applied.'),
    55414: ('Unreferenced routine', 'No instruction, table or BASIC line refers to this code. It recalls the last input line (#R54993). It then puts the cursor on the word whose number is the operand of the LD L,0 instruction at 55437, using the position stored in the token buffer. It shows that word in red with the second half of #R55496, and saves and restores the print system variables as the interrupt routine does. It may have been meant to let the BASIC program point at a word that it could not use. The last seven instructions of #R55496 are NOPs, perhaps where a call was removed.'),
    62747: ('Clear the ink of a cell', 'Reached only through the JP instruction that graphics command 12 (#R62670) writes into 62847 for the last fading step. Keeps the paper and brightness bits of the attribute and sets the ink to black.'),
    64333: ('Unreferenced position-saving code', 'Skipped by the JR at 64329, and not referred to anywhere else. It saves the drawing position like the code at 64323, then calls #R56981 and stores the result.'),
    57128: ('Unreferenced LD HL,0', 'An LD HL,0 instruction after the RET of #R57060 that nothing jumps to.'),
    23760: ('Scroll the text window buffer', 'Called by RANDOMIZE USR 23760 at line 5010 before a new line of text is stored. Copies characters 33-640 of n$ down by 32 characters, so the oldest line is lost and the last line is free for the new text. (n$ is the 20-line text window buffer, the first variable in the variables area.)'),
    23792: ('Save the game position', 'Called by RANDOMIZE USR 23792 at line 6050 ("save"). Saves the first 6378 bytes of the variables area to tape as a headerless block. While the ROM save routine runs, the low byte of the error return address on the machine stack is changed to 37. The address then points to 55845 instead of the error handler at #R55868. It is put back afterwards. See #LINK(Bugs#breaksave)(BREAK during save or load).'),
    23819: ('Load a saved game position', 'Called by RANDOMIZE USR 23819 at line 6255 ("load"). Loads 6378 bytes into the variables area, the reverse of #R23792, with the same change to the error return address.'),
    53363: ('Parse the tokenised command', 'Called by LET e=USR syntad at line 100. Reads the word codes stored in the token buffer at #R54113 by the ENTER handler (#R55172) and sorts them into the sentence slots at #R53350 (subject, verb, object, instrument, source, recipient, item exchanged, number). The BASIC program then copies these into s, v, b, im, so, c, ex and ca.'),
    53652: ('Fetch the next word from the token buffer', 'Used by #R53363. Each token buffer entry is five bytes long: the position of the word in the line, a flag, the word class, 0, and the word code. For a number (stored by #R55123), the class is 255 and the last two bytes hold its value. The routine skips entries of class 5 and entries whose code is 255. It stores the previous word code in #R53361, and sets the end-of-sentence flag at #R53362 when it reaches an empty entry.'),
    53684: ('Handle a number in the command', 'Used by #R53363. Stores the two-byte number in #R53358 and returns the word code 97 ("crown") so that "5" is read like "5 crowns".'),
    54413: ('Initialise the line editor and interrupts', 'Called by RANDOMIZE USR ioad at line 9800. Selects L mode with caps lock off, sets DF-SZ to 7 (a seven-line lower screen), and points the error return address at #R55868. It then switches to interrupt mode 2 with I=9, so that interrupts go through the vector in ROM at 2559, which points to #R65129.'),
    54454: ('Redraw the input line', 'Used by the interrupt routine (#R65129) and #R55496. Opens channel K (the lower screen), clears the line first if bit 0 of 53963 is set, and falls through to #R54477.'),
    54477: ('Print text in the lower screen', 'Moves the print position to line B of the lower screen with the ROM CL-SET routine and prints the characters whose address and count were pushed on the stack by the caller.'),
    54513: ('Toggle the cursor', 'Prints the five bytes at #R54556 (OVER 1, an underscore and OVER 0, as control codes) at the cursor position, so that printing them twice removes the cursor. The interrupt routine calls this every 16 frames after flipping bit 6 of the line editor flags, which makes the cursor flash.'),
    54561: ('Print B characters from HL', 'Used by #R54477 and #R54513.'),
    54571: ('Handle a keypress in the line editor', 'Called by the interrupt routine (#R65129) with the new key code from LAST-K. Control keys (EDIT, the cursor keys, DELETE and ENTER) go to their handlers. Letters, digits and a few punctuation marks are inserted at the cursor. Anything else makes a low beep.'),
    54727: ('Clear the current word buffer', 'Fills the 64 bytes at #R54049 with zero, copying from the zero byte at #R55282 with LDI one byte at a time.'),
    54749: ('Key SYMBOL SHIFT+S (NOT): back to interrupt mode 1', 'Also called from BASIC as brkad. If interrupt mode 2 is active (bit 7 of the line editor flags), switches to interrupt mode 1, which stops the line editor.'),
    54846: ('Key CAPS SHIFT+0 (DELETE): delete the character before the cursor', 'Also used by #R55496 to remove the colour codes it inserted.'),
    54886: ('Insert a character at the cursor', 'Used by #R54571 for normal keys and by #R55283.'),
    55019: ('Print the text window', 'Called by RANDOMIZE USR priad after each new line of text, and by the line editor when SYMBOL SHIFT+Z (:) is pressed. Points the view at the last five lines of the 20-line buffer n$, and prints those 160 characters in the lower screen.'),
    55123: ('Store a number in the token buffer', 'Used when a number has been read from the input line. Writes a five-byte entry: the position after the number in the line, the word count, 255 (the number marker) and the two-byte value.'),
    55283: ('Add a digit to the number being read', 'Multiplies the number at 53950 by 10 (#R55808) and adds the digit at HL.'),
    55607: ('Search the vocabulary for a word', 'Compares the word in #R54049 with every entry of d$ (11 bytes each, starting at VARS+654), and keeps the entry that matches the most letters. As it goes, it allows for a letter that is missing, extra or different; bits 3-5 of 53963 record which allowance has been used. When two entries match the same number of letters, the earlier one is kept. The entry number is the word code. It is returned in A if the number of letters matched differs from the length of the typed word by less than 3; otherwise A is 0. In the simulator, "look" (not a word the game knows) was read as "lock" (124), and "lok" as "Loki" (2), which comes before "lock".'),
    55808: ('Multiply the number being read by 10', 'Used by #R55283. Continues at 55825 with the end of the vocabulary search loop (#R55607).'),
    55914: ('Dither the top six rows of the picture', 'Sets D=6 rows and E=32 columns and falls through to #R55917.'),
    55917: ('Fill part of the picture with a dither pattern', 'Masks the display bytes from the start address in HL with alternating 01010101/10101010 patterns, for the number of rows in D. Used by the forest (#R57783) and a hall interior (#R59234).'),
    55966: ('Convert row and column into a display file address', 'Input: B is the row and C the column. Returns the display file address in DE.'),
    55988: ('Generate a random number', 'Advances the shift register at #R55984 (four bytes, with bit 7 of the fourth always 0, so 31 bits) by 16 steps, feeding back bits 3 and 6 of the fourth byte. Used by the scenery routines.'),
    56027: ('Scatter random strokes (six inline parameter bytes)', 'Called with six parameter bytes after the CALL instruction, which give the area and the stroke heights. Reads them by pointing the stack pointer at them. Uses the random number generator (#R55988) to place short vertical strokes, such as grass and reeds, across the area.'),
    56172: ('Make a left-filled pixel mask', 'Returns a byte in A in which bit 0 and every bit up to the highest set bit of the original A are set.'),
    56208: ('Plot a pixel, with the horizontal pixel mask set', 'Sets D=128 and falls through to #R56210.'),
    56210: ('Draw a vertical line down to row 127', 'Used by #R59234.'),
    56234: ('Plot a pixel', 'Converts the pixel position into a display file address and changes that pixel with the instructions at 56280-56282, which are set by #R56682 (XOR), #R56689 (OR) or #R56694 (AND).'),
    56286: ('Fill an area with random dots (six inline parameter bytes)', 'Like #R56027, reads six parameter bytes after the CALL instruction, then continues at #R56307.'),
    56307: ('Plot random dots in an area', 'Plots HL dots at random positions inside the area given by D, E, B and C, using the random number generator (#R55988). Used for textures in the scenery and for stippled walls (#R57421).'),
    56377: ('Draw a stretch of water', 'Draws random short lines (ripples) across an area with the ROM DRAW-LINE routine. Used by the plain and lake scenery.'),
    56525: ('Draw a random texture', 'Draws random short horizontal runs of pixels across an area.'),
    56594: ('Draw a sprite', 'Draws the eight-byte sprite at HL with its bottom left corner at the pixel position in BC (C=x, B=y counted up from the bottom of the screen). The last byte of the sprite is the bottom row. Each set bit is plotted with #R56234, so the drawing mode (#R56682, #R56689 or #R56694) decides whether pixels are set, flipped or cleared.'),
    56634: ('Fill the attributes of rows 6-16', 'Sets D=11 rows and E=32 columns and falls through to #R56637.'),
    56637: ('Fill attributes from row 6', 'Sets H=6 and L=0 and falls through to #R56640.'),
    56640: ('Fill a rectangle of attributes', 'Fills a rectangle of the attribute file with the colour in A. H and L give the row and column of the corner, D and E the height and width.'),
    56682: ('Select drawing mode: XOR', 'Writes 174 and 119 (XOR (HL): LD (HL),A) into the pixel-plotting instructions at 56282, so that drawing flips pixels.'),
    56689: ('Select drawing mode: OR', 'Writes 182 and 119 (OR (HL): LD (HL),A) into the pixel-plotting instructions at 56282, so that drawing sets pixels.'),
    56694: ('Select drawing mode: AND', 'Writes 166 and 0 (AND (HL): NOP) into the pixel-plotting instructions at 56282, so that drawing clears pixels outside the shape.'),
    56699: ('Fill between outlines', 'Works across the columns from H to L. In each column it goes down from row E to row 84, testing each pixel (#R56234 in AND mode). Every pixel that is already set switches the fill on or off, and while the fill is on, the pixels are set (OR mode). A gives the starting state. Used by the forest (#R57783) and two of the hall interiors.'),
    56793: ('Mirror a sprite', 'Reverses the bits of each byte so that a character can face the other way.'),
    56815: ('Switch the scatter routine between strokes and dots', 'Changes the CALL at 56152 used by #R56027 between #R56208 and #R56234.'),
    56885: ('Seed the scenery random number generator', 'Used by graphics command 1 (#R58051). Sets the four bytes at #R55984 from the two nibbles of the location number (B and C), so that each location always gets the same picture.'),
    56921: ('Clear the picture area', 'Fills the top 17 rows of the attribute file with 56 (black ink on white paper) and clears their pixels (#R57131).'),
    56932: ('Return to BASIC from the graphics interpreter', 'Restores the stack pointer saved by #R63407 and returns. Every graphics command handler jumps here when it has finished or when the command string is the wrong length.'),
    56944: ('Get the attribute address of a character cell', 'Returns in DE the attribute file address for row B, column C, and its contents in A.'),
    56962: ('Convert pixel coordinates to a character cell', 'Converts the pixel position in BC to a row and column.'),
    56981: ('Convert a character cell to pixel coordinates', 'Converts row B, column C into the pixel coordinates of the bottom left corner of the cell: C=8*column and B=168-8*row.'),
    56997: ('Mirror the left half of the picture', 'Copies the left 16 columns of each pixel row in the top third of the screen to the right 16 columns, reversing the bits, so that the hall interiors are symmetrical.'),
    57040: ('Draw a line (four inline parameter bytes)', 'Called with four bytes after the CALL instruction: the start and end coordinates. Plots the start point with the ROM PLOT-SUB routine and draws the line with the ROM DRAW-LINE routine, using a temporary ATTR-T. The hall interiors (#R58993) use it 24 times.'),
    57060: ('Draw a line from BC to HL', 'The second entry point of #R57040, for coordinates in registers.'),
    57131: ('Fill a rectangle of attributes and clear its pixels', 'Calls #R56640 and then clears the matching part of the display file.'),
    57152: ('Pick random scenery colours', 'Used by #R64523. Does nothing if bit 7 of the scenery flags is set; otherwise picks a random colour scheme (#R57163).'),
    57163: ('Choose the scenery colours', 'Sets the low bits of the scenery flags from B and the random number generator, and sets the three scenery colours at 57148-57150. Normally colour 3 is 48 or 56 (black ink on yellow or white paper), colour 2 is the same, and colour 1 is the other of the two. When bit 2 of the scenery flags is set (by graphics command 19, for Hell), colour 1 is 2 (red ink on black paper) and colour 2 is 6 or 7 (yellow or white ink on black). The bit is then reset.'),
    57312: ('Draw a building block character', 'Copies eight bytes of the building graphics at #R57232 (indexed by A) to the printer buffer at 23416. It can mirror them (bit 6 of A) or invert them (bit 7 of A). It then copies them to the character cell at row B, column C.'),
    57385: ('Work out the window area of a wall section', 'Used by #R57471 before it stipples or fills part of a wall.'),
    57411: ('Get the pixel position of a cell for stippling', 'Used by #R57421: converts the cell in BC to pixel coordinates (#R56981) and sets HL=36.'),
    57421: ('Stipple a character cell', 'Plots four random dots in the cell (#R56307).'),
    57436: ('Draw and colour a building block', 'Draws block A at row B, column C (#R57312), gives it scenery colour 1, stipples it (#R57421) if bit 4 of 57462 is set, and moves C to the next column.'),
    57463: ('Draw a building wall (three inline parameter bytes)', 'Reads the width (E), height (D) and position (B: column in bits 0-4, flags in bits 5-7) after the CALL instruction, and continues at #R57471.'),
    57471: ('Draw a building wall', 'The second entry point of #R57463. Draws the battlements along the top (block 71), the wall body (blocks 7, 8 and 9), and stipples parts of it.'),
    57644: ('Set up a building', 'Chooses the colours of the building and whether it has stippled walls.'),
    57670: ('Draw a row of battlements (two inline parameter bytes)', 'Reads two parameter bytes after the CALL instruction. The first holds the column (bits 0-4) and the width minus 1 (bits 5-7), and the second holds the row (bits 0-6). Draws two rows of battlement blocks (3 and 9). If bit 7 of the second byte is set, it draws another group of blocks (69, 4, 6 and 5) below them. It then stipples three cells.'),
    58051: ('Graphics command 1: draw the scenery for a location', 'Called by line 7011 with x$=CHR$ 1+CHR$ INT (h/16)+CHR$ (h-16*INT (h/16))+CHR$ te+CHR$ tb, where te is the terrain type of the location and tb the terrain of the location to the north (line 3770). Seeds the random number generator from the two nibbles of h (#R56885), clears the picture, and jumps to the routine for terrain te in the table at #R58192. On return (at 58124) it may add a band of colour. It then draws the far terrain for tb from the second half of the table. This is a skyline in the top six rows of the picture, which shows the terrain of the location to the north. It is drawn only when te is below 6 and tb is not below te.'),
    58226: ('Terrain 1: icy waste', 'Entry 1 in the terrain table at #R58192. Draws a cyan sky over white ice with blue and cyan lines (see the #LINK(Pictures)(pictures)).'),
    58285: ('Set the far-terrain colour', 'Sets A to 47 and falls through.'),
    58287: ('Fill the far-terrain attributes', 'Sets DE to 1568 and falls through to #R58290.'),
    58290: ('Fill attributes from the top left', 'Sets HL to 0 and jumps to #R56640.'),
    58296: ('Far terrain 1', 'Entry 9 in the table at #R58192, used for the skyline at the top of the picture when the location to the north has terrain 1.'),
    58309: ('Terrain 2: marsh', 'Entry 2 in the terrain table at #R58192. Draws green ground with dark stippling and small pools.'),
    58461: ('Far terrain 2', 'Entry 10 in the table at #R58192.'),
    58471: ('Terrain 3: plain', 'Entry 3 in the terrain table at #R58192. Draws green ground with scattered tufts (#R56377).'),
    58527: ('Far terrain 3', 'Entry 11 in the table at #R58192.'),
    58538: ('Terrain 4: lakes', 'Entry 4 in the terrain table at #R58192. Draws blue water with ripples (#R56377) beyond a green shore.'),
    58612: ('Far terrain 4', 'Entry 12 in the table at #R58192.'),
    58647: ('Terrain 6: mountains', 'Entry 6 in the terrain table at #R58192. Draws stippled grey mountains with a dark foot over green ground.'),
    58704: ('Far terrain 6', 'Entries 14-16 in the table at #R58192.'),
    58739: ('Far terrain 5', 'Entry 13 in the table at #R58192.'),
    58754: ('Terrain 7: cave', 'Entry 7 in the terrain table at #R58192. Draws jagged yellow rock walls under a black roof.'),
    58867: ('Terrain 8: inside a hall', 'Entry 8 in the terrain table at #R58192. The BASIC program uses terrain 8 for the inside of a hall, and line 3910 gives no terrain words for it. The routine picks one of four interiors with the random number generator: a ceiling beam (#R58993), a vaulted ceiling (#R59056), rafters (#R59121) or an arched ceiling (#R59234). See the #LINK(Pictures)(pictures).'),
    58993: ('Hall style 0: a ceiling beam', 'Used by #R58867. Draws the beam with inline line-drawing calls (#R57040), mirrors the picture (#R56997) and adds a random texture.'),
    61354: ('Check a character or object number', 'Returns to BASIC (#R56932) if B is 64 or more.'),
    61369: ('Find the record of a character', 'Searches the five-byte records at 59562 for the number in A. Stores the address of the record in #R61418, and the address of its sprite definition (from the table at 59348) in #R61416. Returns to BASIC if the number is not found.'),
    61420: ('Get the limb sprite set for a body type', 'Looks up entry A of the table at #R59332 and stores the address of the set at 57141 and the number of sprites in it at 57143.'),
    61465: ('Turn a character to face left or right', 'Mirrors the sprites of the character (#R56793) if its facing direction differs from C.'),
    61613: ('Choose which first-list sprites are shown', 'A character sprite definition has two lists. Each entry of the first list has an offset byte (bit 3 is set if the sprite is shown) and a sprite number in the sprite pool at #R60348. These sprites include the objects that a character holds. This routine sets bit 3 of each entry from the bits of the third byte of the character record.'),
    61644: ('Choose which limb positions are shown', 'The second list of a character sprite definition holds limb sprites from the set for the body type. Entries with bit 7 set are optional, and bit 6 says whether they are shown. This routine sets bit 6 from the bits of the fourth and fifth bytes of the character record.'),
    61708: ('Convert a sprite offset to screen coordinates', 'Adds the offset in A to the drawing position. Returns with the carry flag set if the result is off the picture.'),
    61756: ('Draw a sprite from the sprite pool', 'Draws sprite A of the pool at #R60348 (eight bytes each) at BC, keeping HL.'),
    61784: ('Draw a character', 'Draws the shown sprites of both lists of the character sprite definition at HL (#R61756 and #R61880). Interrupts are disabled while drawing.'),
    61880: ('Draw a limb sprite', 'Draws sprite A of the current limb set (whose address is at 57141) at BC, keeping HL.'),
    61906: ('Draw a character (with interrupts enabled)', 'Like #R61784, but for the sprite definition of the current character and without disabling interrupts.'),
    61977: ('Graphics command 2: place a character or object', 'Called by line 7050 (gp) with x$=CHR$ 2+CHR$ g+CHR$ x+CHR$ y+CHR$ d. A number below 63 is a character (#R61324); 63 and above are objects, drawn with their own sprite.'),
    62013: ('Move an object to the hand', 'Moves the sprite x coordinate 8 pixels left or right, depending on which way the character faces.'),
    62040: ('Find the sprite of an object', 'Some objects share a sprite: Felstrong (64) is drawn as an axe, Skalir (69) as a sword, Skornir (72) as a shield, Grimnir (82) as a helmet, Drapnir (78) as a ring and Ofnir (79) as a key. Returns to BASIC if the object has no sprite.'),
    62138: ('Set the sprite position', 'Reads the screen column and row from the command string.'),
    62167: ('Turn an object sprite to face left or right', 'Mirrors the object sprite (#R56793) and flips its facing bit if the facing differs from A.'),
    62189: ('Graphics commands 7 and 8: pick up or put down an object', 'Called by lines 7250-7320. (62189 is also the operand of the CALL at 63442 in the snapshot, left there by the last command before the game was saved.)'),
    62469: ('Graphics command 4: lay a character down', 'Called by line 7120 (glie) when a character dies. Finds the lying-down picture for the character\'s body type in the table at #R60484. Each picture has a header byte, with the number of sprites in bits 0-3 and the facing in bit 7, followed by the sprites. The routine mirrors the picture if the facing differs, and draws the sprites in a row, eight pixels apart, skipping any that would be off the picture.'),
    62641: ('Lying-down helpers', 'Small pieces of #R62469 that set the off-picture flag (bit 1 of #R62664), clear it again, and step the x coordinate.'),
    62670: ('Graphics command 12: fade a character', 'Not used by the BASIC program. Changes the colours of the character cells step by step (#R62754), patching a JP instruction into 62847 for the last step.'),
    62754: ('Fade the colours of a character one step', 'Used by graphics command 12 (#R62670). Moves the ink of each visible body part one step towards its paper (#R62837), then pauses.'),
    62837: ('Move the ink of a cell one step towards its paper', 'Uses the cell at the pixel position in BC.'),
    62878: ('Graphics command 3: move a character or object', 'Called by line 7101 (gm) with x$=CHR$ 3+CHR$ g+CHR$ x1+CHR$ x2+CHR$ y+CHR$ d. Characters walk (#R61071); objects slide (#R62900), for example when thrown.'),
    62900: ('Slide an object across the screen', 'Also used by graphics command 17 (#R63128).'),
    63069: ("Graphics command 16: set a character's walking speed", 'Not used by the BASIC program. Sets bits 6 and 7 of the fifth byte of the character record to 3 minus the parameter; #R61071 uses those bits to set the delay between steps.'),
    63128: ('Graphics command 17: fire a fireball or lightning bolt', 'Called by line 7750 (gfire), where w is 1 for lightning and 0 for a fireball. The sprite is taken from 63110 (a ball) or 63118, and moved with #R62900.'),
    63194: ('Graphics command 13: flash the colours of a character', 'Called by line 7550 (gemb), which line 122 uses on the player after "Mary is not amused...". Changes the ink of three character cells to magenta, blue and red in turn, with a pause after each, and then changes it back to black.'),
    63227: ('Set the ink of three cells and pause', 'Used by #R63194. Writes A into the ADD A,0 instruction at 63242, sets the ink of three cells, one above the other, and then waits.'),
    63262: ('Find a character and prepare it for drawing', 'Finds the character in the command string (#R61354, #R61369), turns it to face the right way (#R61465), and chooses its visible parts and objects (#R61613 and #R61644).'),
    63291: ('Graphics commands 9 and 10: arm down and arm out', 'Called by lines 7370 and 7420 (garmd and garmo).'),
    63407: ('Graphics interpreter', 'Called by LET x$=STR$ USR gi at line 15 (gx). DEST points at the contents of x$, and STRLEN holds its length. The first character of x$ is the command number (1-24), which selects a handler from the jump table at #R63453. The handler is called through the self-modifying CALL at #R63442, with HL pointing at the parameters and A holding the length of x$.'),
    63497: ('Graphics command 21: set the walking speed', 'Not used by the BASIC program. Writes the parameter into the operand of the ADD A,20 instruction at 61145, which sets the delay between the steps of a walking character.'),
    63502: ('Graphics command 22: return a random number', 'Not used by the BASIC program. Generates a random number (#R55988), discards its own return address and returns straight to BASIC with the value in BC, so USR gi returns it.'),
    63511: ('Graphics command 11: fighting pose', 'Called by line 1380 with a random pose from 1 to 3. Patches the operands at 63546 and 63579 according to the length of x$.'),
    63609: ('Fighting pose pattern 1', 'Used by #R63511 when the character record matches mask 82. Picks a byte from #R63616 by the pose number and merges it into the record (#R63649).'),
    63619: ('Fighting pose pattern 2', 'Used by #R63511 with mask 168 and the values at #R63626.'),
    63629: ('Fighting pose pattern 3', 'Used by #R63511 with mask 21 and the values at #R63636.'),
    63639: ('Fighting pose pattern 4', 'Used by #R63511 with mask 42 and the values at #R63646.'),
    63667: ('Graphics command 5: eating animation', 'Called by lines 7150 and 7170.'),
    63735: ('Graphics command 6: drinking animation', 'Called by lines 7200 and 7220.'),
    63764: ('Prepare a character for eating or drinking', 'Used by #R63667 and #R63735. Checks the length of x$ (5, or 3 for the short form), finds the character (#R63262) and sets its position.'),
    63812: ('Animate the arm and head', 'Mirrors the arm animation if needed (#R63858) and, unless bit 2 of the record is set, draws a head frame (#R63895).'),
    63848: ('Select the eating or drinking sequence', 'Copies the address of the sequence (set at 62666 by the caller) to 63990.'),
    63858: ('Turn an animation sequence to face left or right', 'Mirrors each frame of the sequence at 63990 (#R56793) if its facing differs from A.'),
    63895: ('Draw one frame of an animation sequence', 'Draws each sprite of the frame at HL at its offset (#R61708), skipping any that would be off the picture. Each entry is ten bytes: a frame byte (bits 0-3 are the frame number, and bit 4 is set on the last entry of the sequence), an offset, and an eight-byte sprite. Returns with HL pointing at the next frame.'),
    63938: ('Play an animation sequence', 'Draws each frame in XOR mode (#R63895), waits, and draws it again to remove it. It goes forwards to the end of the sequence and then backwards (#R63993) to the start, so that the movement is played out and then reversed.'),
    63993: ('Step back to the previous frame', 'Used by #R63938 when the direction flag at 63992 is 0: moves HL back ten bytes at a time to the first entry of the previous frame.'),
    64207: ('Graphics command 18: draw a building feature or door', 'Called by lines 1980, 7012, 7020, 7029, 7035 and 7037. The parameter byte holds a feature type in the high four bits and a column in the low four bits. The routine for the feature comes from the table at #R64241.'),
    64309: ('Feature 8: an open chest', 'A hall with a chest draws it shut (feature 9) when the player arrives. Opening or closing it makes line 1980 send two features, the old state and then the new one. The chest pictures are drawn in XOR mode, so the first of the two removes the old picture. Draws the sprites listed at 64271.'),
    64317: ('Feature 9: a shut chest', 'Draws the sprites listed at 64290 in XOR mode. See #R64309.'),
    64383: ('Put a flag on a tower', 'Draws a flagpole and remembers its position at 57146 for graphics command 20 (#R64459), unless the random number generator says the tower has no flag.'),
    64450: ('Graphics command 19: select the Hell colours', 'Sent by line 7010 before the scenery for locations 1-45 (Hell) and for locations 56, 57, 65, 66 and 81. Sets bit 2 of the scenery flags, which makes the next call to #R57163 choose red and yellow or white ink on black paper.'),
    64459: ('Graphics command 20: wave the flag', 'Sent at random by line 8110 in the main loop. If the picture has a flag (bit 6 of the scenery flags), redraws it with the other of the two flag sprites at 64434, so that it appears to flutter.'),
    64514: ('Feature 13: black sky', 'Fills the top eight rows of the attribute file with black (#R57131).'),
    64523: ('Feature 4: a low building', 'Draws a wall section of random width and height (#R57471) with random colours (#R57152), and may colour an area above it at random. Lines 7035 and 7037 can add a window (feature 10) and a door (feature 7).'),
    64582: ('Feature 0: a tower', 'Building features 0-3 are drawn from wall sections (#R57463) and rows of battlements (#R57670), and may get a flag (#R64383). They end by setting the column of the gate (64908) and drawing it with the portcullis code (#R64919). See the #LINK(Pictures)(pictures).'),
    64608: ('Feature 1: two towers joined by a wall', 'See #R64582.'),
    64652: ('Feature 2: a tower on a battlemented wall', 'See #R64582.'),
    64690: ('Feature 3: two towers and a gateway', 'See #R64582.'),
    64734: ('Feature 7: a door', 'Sent at random by line 7037 after feature 4. Draws one of two sprites from #R64782 and one of two from 60910, chosen at random, and colours the door.'),
    64798: ('Feature 11: a tall window', 'Sent by lines 7012 and 7029.'),
    64859: ('Feature 10: a small window', 'Sent by lines 7029 and 7035.'),
    64919: ('Feature 12: a portcullis', 'Draws one of three portcullis pictures (60942, 60979 or 61016), chosen by the scenery flags.'),
    64965: ('Feature 6: a shut cupboard', 'A hall with a cupboard draws it shut (feature 6) when the player arrives. When the cupboard is opened or closed, line 1980 sends the old state and then the new one. The cupboard pictures clear their area before drawing, so the second picture simply replaces the first.'),
    65031: ('Feature 5: an open cupboard', 'See #R64965.'),
    65086: ('Graphics command 14: build a character sprite', 'Called by line 6260 after a saved game has been loaded ("Please wait for characters to be re-created...").'),
    65129: ('Interrupt routine', 'Interrupt mode 2 with I=9 reads the vector 65129 from ROM addresses 2559 and 2560. The byte at 65129 is 255 (the second byte of the JR instruction at 65128). So the interrupt starts with RST 56, the standard ROM interrupt routine, which scans the keyboard and returns to 65130. The rest of the routine saves the print system variables and flashes the cursor every 16 frames. Unless a command is waiting, it passes a new keypress to the line editor (#R54571). It then redraws the input line and restores the system variables.'),
    54757: ('Key CAPS SHIFT+5: cursor left', 'Moves the cursor one character left unless it is at the start of the line, removing it from the screen while it moves.'),
    54780: ('Key CAPS SHIFT+8: cursor right', 'Moves the cursor one character right unless it is at the end of the line.'),
    54806: ('Key CAPS SHIFT+1 (EDIT): clear the input line', 'Saves the cursor position and line length so that the line can be recalled with CAPS SHIFT+2 (#R54993), then empties the line. Also used after the words of a line have been stored.'),
    54937: ('Key CAPS SHIFT+7: cursor up one screen line', 'Moves the cursor back 32 characters, or to the start of the line.'),
    54963: ('Key CAPS SHIFT+6: cursor down one screen line', 'Moves the cursor forward 32 characters, or to the end of the line.'),
    54993: ('Key CAPS SHIFT+2: recall the last line', 'Restores the line cleared by EDIT (#R54806) if bit 0 of the line editor flags shows that one was saved.'),
    55078: ('Key SYMBOL SHIFT+Q: scroll the text window back', 'Moves the view of the text window buffer back one line (32 characters), unless it is already at the first line, and prints it. This lets the player read up to 15 lines that have scrolled away.'),
    55104: ('Key SYMBOL SHIFT+A: scroll the text window forward', 'Moves the view forward one line, unless it already shows the last five lines, and prints it.'),
    55172: ('Key ENTER: look up the words of the input line', 'Does nothing if the line is empty or input is locked (bit 0 of fad). Otherwise it sets bit 1 of fad and clears the token buffer at #R54113. It then copies each word of the line in lower case into #R54049, and looks it up in the vocabulary (#R55607). Numbers are read digit by digit (#R55283). Each word found is stored as a five-byte entry in the token buffer. An unknown word is shown in red (#R55496).'),
    55496: ('Show an unknown word', 'Puts the cursor on the unknown word and inserts the control codes PAPER 0 and PAPER 2 around it. It redraws the input line, so that the word appears on a red background, and then deletes the control codes again. Clears bit 1 of fad so that the BASIC program waits for the corrected line.'),
    55868: ('Error handler', 'The error return address on the stack points here (it is set by #R54413). If the error is "L BREAK into program" (code 20) and interrupt mode 2 is active, the error is ignored, and the BASIC program carries on (ROM STMT-RET). Any other error switches back to interrupt mode 1 and goes to the ROM error report.'),
    57783: ('Terrain 5: forest', 'Entry 5 in the terrain table at #R58192 (the BASIC program calls terrain 5 "a forest"). Draws the ground, then a row of randomly sized trees (#R56699).'),
    61071: ('Walk a character', 'Reached from graphics command 3 (#R62878) when the character number is below 63. Moves the character one pixel at a time from x1 to x2 (eight pixels per position). For each step it copies the sprite definition to the printer buffer, draws it in XOR mode, advances the animation frames of the legs, waits, and draws it again to remove it. The delay is 20 times one more than bits 6 and 7 of the fifth byte of the character record, so some characters walk faster than others. The 20 is the operand of the ADD A,20 instruction at 61145, which graphics command 21 (#R63497) can change.'),
    61324: ('Place a character', 'Reached from graphics command 2 (#R61977) when the number is below 63 (a character, not an object).'),
}

REGS = {
    55966: ['Input:B Row', 'Input:C Column', 'Output:DE Display file address'],
    56234: ['Input:B Pixel row (0-175, counted from the bottom)', 'Input:C Pixel column'],
    54561: ['Input:B Number of characters', 'Input:HL Address of the characters'],
    54571: ['Input:A Key code'],
    63407: ['Output:BC 0 (the value of USR gi)'],
}

from notes_comments import C as _HAND
COMMENTS = {
    63442: 'Call the command handler (the address is written by the instruction at 63433)',
    65128: 'Jump to 65129, whose byte (255) is also the RST 56 that starts the interrupt routine',
    54448: 'I=9: the interrupt vector is read from ROM address 2559',
}
COMMENTS.update(_HAND)

def group(a):
    if 53363 <= a < 55900:
        return 'Line editor subroutine'
    if 55900 <= a < 61146 or 63990 <= a < 65086:
        return 'Scenery drawing subroutine'
    return 'Character graphics subroutine'

def title_for(a, jt, callers):
    if a in T and T[a][0]:
        t, d = T[a]
    elif a in jt and jt[a][0] == 'gfx':
        t, d = f'Graphics command {jt[a][1]}: {GFX[jt[a][1]]}', ''
    elif a in jt and jt[a][0] == 't58194':
        t, d = f'Terrain drawing routine {jt[a][1]}', ''
    elif a in jt:
        t, d = f'Building feature drawing routine {jt[a][1]}', ''
    elif a in T or a in callers:
        t, d = f'{group(a)} at {a}', ''
    else:
        t, d = f'{group(a)} at {a} (continued)', ''
    if not d:
        cs = sorted(set(callers.get(a, [])))
        if cs:
            d = 'Used by the routines at ' + ', '.join(f'#R{c}' for c in cs[:8]) + ('.' if len(cs) <= 8 else ' and others.')
        elif a in jt:
            kind, n = jt[a]
            d = {'gfx': f'Entry {n} in the graphics command jump table at #R63453.',
                 't58194': f'Entry {n} in the terrain drawing table at #R58192.',
                 't64241': f'Entry {n} in the building feature table at #R64241.'}[kind]
        else:
            d = 'Reached by a jump from the previous routine.'
    return t, d

VARS = {
    'n$()': 'The text window buffer: 640 characters, 20 lines of 32. New text is written to n$(609 TO) and printed by the machine code at priad (#R55019).',
    'd$()': 'The vocabulary and names of characters, objects and places: 255 entries of 11 characters. The first character of each entry is its length, then the word, then a flag.',
    'p$()': 'Properties: 100 entries of 3 characters. FN w and FN j (line 42) read the second and third characters. FN s reads the first, but it is used only by FN t, which is never called. For an object, p$(t,2) is its weight and p$(t,3) its value. For a character, p$(n,2) is the weight it is carrying, and p$(n,3) is its home, which line 4010 compares with the location. Line 1360 compares p$(n,1) with "9". If it is above "9", as it is for Gore, Raven, Nidhog and Nasher, the attacker steps next to the defender before a fight; the values 51 to 55 of the other characters do nothing. See the #LINK(Characters#p1)(Characters page).',
    'c$()': 'Character records: 39 entries of 20 characters, read by the functions defined at lines 38-62. Characters 1-12 are the objects carried: 1 is a weapon, 2 a shield, 3 a helmet, and 4-12 anything else. Character 13 is the location (FN l), 14 the position on screen (FN x), and 15-16 the money (FN m). Characters 17-19 hold six values in their nibbles (FN g, FN h, FN y, FN b, FN i, FN p), which decide how the characters behave. Character 20 is the strength (FN k), whose maximum is FN y*16+15 (FN s$).',
    'm$()': 'The map: 81 locations (a 9x9 grid) of 18 characters. Character 1 is the terrain (above 128 for a special location in s$), 2 the exits (one bit per direction, line 3760), 3 the ringway destination, 4-5 the money on the floor (FN q), 6-17 six objects with their positions, and 18 a building feature for graphics command 18. Locations 1-45 are Hell; the rest are Midgard and, in the right-hand columns, Asgard (line 3915).',
    'd()': 'The direction each character is facing.',
    'g$()': 'What is on screen: two rows of 32 positions, one for characters and one for objects.',
    's$()': 'Special locations (halls and buildings): 36 entries of 9 characters.',
    'o$': 'Twelve zero bytes, used to clear entries of g$.',
}

def basic_line1(w, a, L, emit_code):
    w(f'b {a} BASIC line 1 (machine code in a REM statement)')
    w(f'D {a} Line 1 is a REM statement whose text is machine code: #R23760, #R23792 and #R23819. The bytes 23779-23791 are the letter "x" (120), padding left over from typing the REM line.')
    w(f'B {a},4 Line number 1 and length {L}')
    w(f'B {a+4},1 REM token')
    emit_code(23760, 23779)
    w(f'b 23779 Padding in the REM line')
    w(f'D 23779 Thirteen "x" characters.')
    w(f'T 23779,13')
    emit_code(23792, 23819)
    emit_code(23819, 23856)
    w(f'b 23856 End of the REM line')
    w(f'D 23856 Two leftover bytes and the ENTER character that ends line 1.')
    w(f'B 23856,2')


def var_body(w, a, size, full, kind, mem):
    if kind in ('number', 'FOR-NEXT control variable'):
        w(f'B {a},{size}')
    elif kind == 'character array':
        dims = mem[a + 3]
        hdr = 4 + 2 * dims
        w(f'B {a},{hdr} Name, length and dimensions')
        body = size - hdr
        rec = mem[a + 4 + 2 * (dims - 1)] + 256 * mem[a + 5 + 2 * (dims - 1)]
        nrec = mem[a + 4] + 256 * mem[a + 5]
        labels = record_labels(full, nrec, mem) if dims == 2 else None
        if body > 0 and labels:
            p = a + hdr
            for i in range(nrec):
                w(f'B {p},{rec},{min(rec, 16)} {labels(i + 1, p)}')
                p += rec
            if p < a + size:
                w(f'B {p},{a+size-p},16')
        elif body > 0:
            w(f'B {a+hdr},{body},{min(rec, 16) or 16}')
    else:
        w(f'B {a},3 Name and length')
        if size > 3:
            w(f'B {a+3},{size-3},16')

def _word(mem, code):
    base = 45024 + 8 + (code - 1) * 11
    ln = mem[base]
    if 0 < ln < 11:
        w = ''.join(chr(c) for c in mem[base + 1:base + 1 + ln])
        if all(32 <= ord(c) < 127 for c in w):
            return w.strip()
    return ''

TERRAIN = {1: 'an icy waste', 2: 'a marsh', 3: 'a plain', 4: 'an area of lakes', 5: 'a forest', 6: 'the mountains', 7: 'a cave', 8: 'inside a hall'}

def record_labels(full, nrec, mem):
    if full == 'd$()':
        return lambda i, p: f'Entry {i}: ' + (f'"{_word(mem, i)}"' if _word(mem, i) else 'blank') + f' (class {mem[p + 10]})'
    if full == 'c$()':
        return lambda i, p: f'Character {i}: {_word(mem, i)}'
    if full == 'p$()':
        def lab(i, p):
            w = _word(mem, i)
            return f'Properties of {i}' + (f' ({w})' if w else '')
        return lab
    if full == 'm$()':
        sb = 50756 + 8
        def lab(h, p):
            te = mem[p]
            realm = 'Hell' if h <= 45 else ('Asgard' if (h - 1) % 9 > 4 else 'Midgard')
            if te > 128:
                sp = te - 128
                s = mem[sb + (sp - 1) * 9: sb + sp * 9]
                name = _word(mem, s[1]) if s[1] else ''
                tt = s[0]
                return f'Location {h}: special location {sp}' + (f' ({name})' if name else '') + f', {TERRAIN.get(tt, "terrain " + str(tt))}, {realm}'
            return f'Location {h}: {TERRAIN.get(te or 3, "terrain " + str(te))}, {realm}'
        return lab
    if full == 's$()':
        return lambda i, p: f'Special location {i}' + (f': {_word(mem, mem[p + 1])}' if mem[p + 1] and _word(mem, mem[p + 1]) else '')
    if full == 'g$()':
        return None
    return None

def inline_comment(callop, p, n, mem):
    v = [mem[x] for x in range(p, p + n)]
    tgt = int(callop.split()[-1])
    if tgt == 57040:
        return f'Line from x={v[0]}, y={v[1]} to x={v[2]}, y={v[3]}'
    if tgt in (56027, 56286):
        return f'Parameters: L={v[0]}, H={v[1]}, C={v[2]}, B={v[3]}, E={v[4]}, D={v[5]}'
    if tgt == 57463:
        return f'Wall section: E={v[0]}, D={v[1]}, B={v[2]}'
    if tgt == 57670:
        return f'Tower: C={v[0]}, B={v[1]}'
    return 'Parameters: ' + ','.join(str(x) for x in v)

def gap_title(b, end, mem):
    seg = mem[b:end]
    if all(x == 0 for x in seg):
        return 'Unused', f'{end - b} zero bytes.'
    return f'Data block at {b}', 'Not executed in any of the test games and not reached by static tracing.'

def gap_body(b, end, mem):
    return [f'B {b},{end-b},16']

def _bytes(step):
    def body(b, end, mem):
        return [f'B {b},{end-b},{step}']
    return body

def _words(n):
    def body(b, end, mem):
        out = [f'W {b},{2*n},2']
        if end - b > 2 * n:
            out.append(f'B {b+2*n},{end-b-2*n},16')
        return out
    return body

def _gfx_table(b, end, mem):
    out = []
    for i in range(22):
        a = mem[b + 2 * i] + 256 * mem[b + 2 * i + 1]
        out.append(f'W {b+2*i},2 Command {i+1}: #R{a}' if a >= 53350 else f'W {b+2*i},2 Command {i+1}')
    out.append(f'B {b+44},{end-b-44},16 Leftover bytes (also read as commands 23 and 24)')
    return out

def _parse_slots(b, end, mem):
    return [f'B {b},1 Subject', f'B {b+1},1 Verb', f'B {b+2},1 Object', f'B {b+3},1 Instrument ("with")',
            f'B {b+4},1 Source ("from")', f'B {b+5},1 Recipient ("to")', f'B {b+6},1 Item exchanged ("for")',
            f'B {b+7},1 Special command word', f'W {b+8},2 Number', f'B {b+10},1 Special command number',
            f'B {b+11},1 Previous word code', f'B {b+12},1 End-of-sentence flag']

def _editor(b, end, mem):
    out = []
    a = b
    names = {53715: (224, 'Unused (leftover text and zeros)'), 53939: (1, 'Input flags (fad)'), 53940: (1, 'Line editor flags'),
             53941: (1, 'Cursor position'), 53942: (1, 'Line length'), 53943: (1, 'Word count flag'),
             53944: (2, 'Saved stack pointer'), 53946: (1, 'Saved cursor position'), 53947: (1, 'Saved line length'),
             53948: (2, 'Display file address of the bottom text line'), 53950: (2, 'Number being read'),
             53952: (2, 'Token buffer pointer'), 53954: (5, 'Workspace for the word search'), 53959: (2, 'Word length counter'),
             53961: (2, 'Address of the text window buffer (n$)'), 53963: (7, 'Workspace for the word search'),
             53970: (11, 'Saved system variables'), 53981: (68, 'Input line buffer'), 54049: (64, 'Current word buffer'),
             54113: (300, 'Token buffer (five bytes per word)')}
    while a < end:
        n, t = names.get(a, (None, None))
        if n is None:
            nxt = min([k for k in names if k > a] + [end])
            out.append(f'B {a},{nxt-a},16')
            a = nxt
            continue
        out.append(f'B {a},{min(n, end-a)},16 {t}')
        a += n
    return out

DATA = {
    53350: ('b', 'Parser results', 'Written by #R53363 and read by line 110 of the BASIC program (rad=53350).', _parse_slots),
    53715: ('b', 'Line editor and parser workspace', 'Variables used by the line editor, the interrupt routine and the word lookup, followed by the input line, the current word and the token buffer. fad=53939 and tokad=54113 in the BASIC program.', _editor),
    57232: ('b', 'Building block graphics', 'Ten eight-byte building blocks, drawn by #R57312 (which can also mirror or invert them). #HTML[<br>]#UDGARRAY10,56,4(57232-57304-8)(building_blocks)', _bytes(8)),
    58192: ('b', 'Terrain drawing routine table', 'Sixteen addresses after an unused word, indexed by terrain type.', lambda b, e, m: [f'W {b},2 Unused', f'W {b+2},32,2', f'B {b+34},{e-b-34},16'] if e - b > 34 else [f'W {b},2 Unused', f'W {b+2},{e-b-2},2']),
    59332: ('b', 'Limb sprite tables and sprites', 'Fifteen addresses of sprite data, followed by the sprites used to build the characters.', _words(15)),
    63453: ('b', 'Graphics command jump table', 'Used by #R63407. Twenty-two addresses for commands 1 to 22.', _gfx_table),
    64241: ('b', 'Building feature drawing routine table', 'Fifteen addresses used by #R64207, followed by data.', _words(15)),
    65116: ('t', 'Author credit', 'The text "Jas.Learmont" just before the interrupt routine.', lambda b, e, m: [f'T {b},12', f'B {b+12},{e-b-12}'] if e - b > 12 else [f'T {b},{e-b}']),
}


def _named(items):
    """items: list of (offset, length, comment, step)."""
    def body(b, end, mem):
        out = []
        a = b
        for off, n, c, step in items:
            if a < b + off:
                out.append(f'B {a},{b+off-a},16')
            out.append(f'B {b+off},{n}{"," + str(step) if step else ""} {c}')
            a = b + off + n
        if a < end:
            out.append(f'B {a},{end-a},16')
        return out
    return body

def _words_body(n, comments=None):
    def body(b, end, mem):
        out = []
        for i in range(n):
            c = comments[i] if comments else ''
            out.append(f'W {b+2*i},2 {c}'.rstrip())
        if end > b + 2 * n:
            out.append(f'B {b+2*n},{end-b-2*n},16')
        return out
    return body

DATA.update({
    54556: ('b', 'The cursor', 'Printed by #R54513: OVER 1, an underscore (95) and OVER 0. Because it is printed with OVER 1, printing it a second time removes it.', _named([(0, 5, 'OVER 1, "_", OVER 0', 0)])),
    54726: ('b', 'Unused byte', 'One zero byte between two routines.', _bytes(16)),
    55282: ('b', 'Zero byte', 'Used by #R54727 and #R55172 as the source when clearing buffers.', _bytes(16)),
    55903: ('b', 'Leftover bytes', 'A copy of 54558-54568: the last three bytes of the cursor codes at #R54556 and the first eight bytes of #R54561. Nothing refers to them.', _bytes(16)),
    55984: ('b', 'Scenery random number generator', 'Four bytes of shift register state, seeded by #R56885 from the location and advanced by #R55988.', _named([(0, 1, 'Byte 1', 0), (1, 1, 'Byte 2', 0), (2, 1, 'Byte 3', 0), (3, 1, 'Byte 4', 0)])),
    56170: ('b', 'Stroke position', 'Used by #R56027: the row and column of the current stroke.', _named([(0, 1, 'Row', 0), (1, 1, 'Column', 0)])),
    56453: ('b', 'Saved registers for drawing water', "Used by #R56377 to keep HL' and ATTR-T.", _named([(0, 2, "Saved HL'", 0), (2, 1, 'Saved ATTR-T', 0)])),
    56832: ('w', 'Address of the stroke routine', 'Used by #R56815 to tell whether the scatter routine is drawing strokes (#R56208) or dots.', _words_body(1, ['#R56208'])),
    56940: ('b', 'Saved stack pointers', '', _named([(0, 2, 'Stack pointer saved by #R63407', 0), (2, 2, 'Stack pointer saved by the inline parameter readers', 0)])),
    57038: ('b', 'Saved ATTR-T', 'Used by #R57060.', _bytes(16)),
    57141: ('b', 'Drawing variables', 'Used by the character and scenery drawing routines.', _named([(0, 2, 'Address of the current limb sprite set', 0), (2, 1, 'Number of sprites in the set', 0), (3, 1, 'Drawing x coordinate', 0), (4, 1, 'Drawing y coordinate', 0), (5, 2, 'Flag position', 0), (7, 1, 'Scenery colour 1', 0), (8, 1, 'Scenery colour 2', 0), (9, 1, 'Scenery colour 3', 0), (10, 1, 'Scenery flags (bit 2: Hell colours; bit 6: the picture has a flag; bit 7: building colours chosen)', 0)])),
    57458: ('b', 'Building variables', 'Used by #R57471.', _named([(0, 2, 'Width and height', 0), (2, 2, 'Position', 0), (4, 1, 'Stipple flag', 0)])),
    57642: ('b', 'Building column', 'The column of the current building feature, set by #R64207.', _bytes(16)),
    61247: ('b', 'Walking variables', 'Used by #R61071.', _named([(0, 1, 'Steps left', 0), (1, 1, 'Facing direction', 0)])),
    61366: ('b', 'Character variables', '', _named([(0, 1, 'Current character or object number', 0), (1, 2, 'Saved parameter pointer', 0)])),
    61416: ('b', 'Current character pointers', 'Set by #R61369.', _named([(0, 2, 'Address of the sprite definition', 0), (2, 2, 'Address of the record', 0)])),
    62035: ('b', 'Current object pointers', 'Set by #R62040.', _named([(0, 2, 'Address of the entry in the object table', 0), (2, 2, 'Address of the sprite', 0), (4, 1, 'Facing direction', 0)])),
    62136: ('b', 'Sprite position', 'Set by #R62138.', _named([(0, 1, 'x coordinate', 0), (1, 1, 'y coordinate', 0)])),
    62188: ('b', 'Graphics command flags', 'IX points here in several command handlers. Bit 0 is set for "put down" (command 8) and for arm commands; bit 1 controls redrawing.', _bytes(16)),
    62664: ('b', 'Lying-down variables', 'Used by #R62469.', _named([(0, 1, 'Flags', 0), (1, 1, 'Rows left', 0), (2, 2, 'Position', 0), (4, 2, 'Sprite address', 0)])),
    62875: ('b', 'Saved address', 'Used by #R62837.', _bytes(16)),
    63110: ('b', 'Fireball and lightning sprites', 'Used by #R63128: two eight-byte sprites (a ball for a fireball, then the lightning bolt) and two variables. #HTML[<br>]#UDGARRAY2,56,4(63110-63118-8)(fireball_lightning)', _named([(0, 8, 'Fireball', 0), (8, 8, 'Lightning bolt', 0), (16, 1, 'Object entry', 0), (17, 1, 'Saved delay', 0)])),
    63193: ('b', 'Move command flag', 'Set to 1 by #R62878 for a moving object and 0 by #R63128.', _bytes(16)),
    63260: ('b', 'Blush position', 'Used by #R63194.', _bytes(16)),
    63616: ('b', 'Fighting pose 1 values', 'Used by #R63609.', _bytes(16)),
    63626: ('b', 'Fighting pose 2 values', 'Used by #R63619.', _bytes(16)),
    63636: ('b', 'Fighting pose 3 values', 'Used by #R63629.', _bytes(16)),
    63646: ('b', 'Fighting pose 4 values', 'Used by #R63639.', _bytes(16)),
    63733: ('b', 'Food and wine', 'The object codes used by the eating and drinking animations: 96 (food) and 70 (wine).', _named([(0, 1, 'Food', 0), (1, 1, 'Wine', 0)])),
    63753: ('b', 'Arm animation sequence', 'Used by #R63812.', _bytes(16)),
    63845: ('b', 'Eating and drinking variables', '', _named([(0, 2, 'Parameter pointer', 0), (2, 1, 'Flags', 0)])),
    63990: ('b', 'Animation variables', '', _named([(0, 2, 'Address of the animation sequence', 0), (2, 1, 'Direction flag', 0)])),
    64025: ('b', 'Eating and drinking animation frames', 'The eating sequence starts at 64025 and the drinking sequence at 64106 (see #R63667 and #R63735).', _named([(0, 81, 'Eating', 16), (81, 101, 'Drinking', 16)])),
    64381: ('b', 'Saved drawing position', 'Used by #R64317.', _bytes(16)),
    64434: ('b', 'Flag sprites', 'The two positions of the waving flag used by #R64459. #HTML[<br>]#UDGARRAY2,56,4(64434-64442-8)(flags)', _named([(0, 8, 'Flag 1', 0), (8, 8, 'Flag 2', 0)])),
    64782: ('b', 'Feature 7 sprites', 'Used by #R64734.', _bytes(8)),
    65313: ('b', 'Unused memory and the UDG area', 'Zeros and leftover bytes up to the end of memory, including the user-defined graphics area from 65368. The game does not use UDGs.', _bytes(16)),
    59332: ('b', 'Limb sprite set addresses', 'Eight addresses used by #R61420; each set ends where the next begins, and the last address marks the end of the sets.', _words_body(8)),
    59348: ('b', 'Character body definition addresses', 'Seven addresses used by #R61369 (indexed by the body type in a character record).', _words_body(7)),
    59362: ('b', 'Character body definitions', 'Seven definitions, at 59362, 59406, 59435, 59480, 59509, 59530 and 59546, that list the sprites of each body type: a header, the first list (fixed sprites from the pool at #R60348) and the second list (limb sprites).', _bytes(16)),
    59562: ('b', 'Character graphics records', 'Five bytes for each of the 39 characters, searched by #R61369, followed by a zero byte. A record holds the character number, the body type and facing, the first-list sprites shown, the limb positions, and the walking speed (bits 6 and 7 of the fifth byte). The zero byte at the end is also the first byte of the first limb sprite set, which starts at 59757.', lambda b, e, m: [f'B {b+5*i},5 Character {m[b+5*i]}' for i in range(39)] + [f'B {b+195},1 End marker'] + ([f'B {b+196},{e-b-196},16'] if e > b + 196 else [])),
    59758: ('b', 'Limb sprites', 'Eight-byte sprites for the limbs of each body type. The sets start at the addresses in #R59332; the first set starts at 59757, so the sprites below are taken from there. #HTML[<br>]#UDGARRAY22,56,3(59757-60277-8)(limb_sprites)', _bytes(8)),
    60286: ('b', 'Hand position table', 'Seven addresses used by #R62189 when a character picks up or puts down an object.', _words_body(7)),
    60300: ('b', 'Sprite pool index', 'One byte per sprite in the pool at #R60348: bits 1-7 identify the sprite (for an object, twice its code minus 62) and bit 0 holds its facing. Searched by #R62040.', _bytes(16)),
    60348: ('b', 'Sprite pool', 'Eight-byte sprites for the objects and the fixed parts of the characters, in the same order as the index at #R60300. #HTML[<br>]#UDGARRAY17,56,3(60348-60476-8)(sprite_pool)', _bytes(8)),
    60484: ('b', 'Lying-down sprites', 'Used by #R62469.', _bytes(8)),
    60635: ('b', 'Building feature sprites', 'Used by the building feature routines (#R64798, #R64859, #R64919, #R64965, #R65031 and #R64734).', _bytes(8)),
})

BASIC_NOTES = {
    10: 'A credit: LEGEND, 1983, and what may be a date (021083).',
    15: 'The graphics subroutine (gx): x$ holds a graphics command, which the machine code at gi (#R63407) carries out. See the #LINK(GraphicsCommands)(graphics commands page).',
    30: 'Lines 30-64 define the functions used throughout the program. FN w$ gives a word from d$, FN t$ a name with "the", and FN a$ a name with "a", "an" or "some". The others read the fields of the character records c$, the object properties p$ and the map m$.',
    100: 'The parser (synt): USR syntad (#R53363) sorts the typed words into the parser results, and a special command (class 7 word) such as "save" or "list" goes to line sc*50-700.',
    110: 'Copies the parser results into s (subject), v (verb), b (object), im (instrument), so (source), c (recipient), ex (item exchanged) and ca (number).',
    120: 'Error 4 from the parser means a rude word: Mary arrives and is not amused.',
    200: 'A character asks another to do something (rf).',
    600: 'Lines 600-630 move a character one step left or right; "l" and "r" come here through lines 5900 and 5950.',
    1055: 'The verb "go" (code 101). Each verb is handled from line 50*v-4000 (see the #LINK(BasicCommands)(commands page)).',
    2900: 'The reply to a sentence that the verb handler cannot use (ver).',
    3110: 'bput: character n takes object t, if it can carry the weight and has a free hand or slot.',
    3152: 'bget: character n gives up object t.',
    3210: 'mput: object t is put on the floor at position x. If the location already has six objects, line 5300 sends Klepto.',
    3260: 'mget: object t is taken from the floor.',
    3287: 'mfi: find the nearest object t on the floor.',
    3320: 'blist: list what a character carries ("list").',
    3355: 'csa: add m to the strength of character n, up to its maximum.',
    3380: 'css: take m from the strength of character n.',
    3410: 'moba: give character n some money. This line adds n instead of m (see the bug "Picking up money adds the wrong amount").',
    3455: 'mobs: take m crowns from character n.',
    3510: 'moma: put m crowns on the floor of the location.',
    3555: 'moms: take m crowns from the floor of the location.',
    3760: 'mprop: read the terrain, exits and ringway of location h, and the details of a special location (a hall or building) from s$.',
    3810: 'mnex: the location next to h in direction dir. It checks only that the number is from 1 to 81 (error 14 otherwise). So moving east from the east edge gives the first location of the next row. The exits are checked separately, at line 3860.',
    3860: 'cango: can character n go in direction dir?',
    3902: 'mdesc: describe the location ("You are in ...").',
    3980: 'de: print error message e from the DATA statements at lines 9901-9918.',
    4010: 'Lines 4000-4620 are the actions of the other characters. Line 4010 may bring a character into the location. Lines 4030-4057 choose one of the characters present, an object on the floor, an object that the character carries, and two other characters.',
    4070: 'Picks one of six actions at random with GO TO 4000+FN r(6)*100. The actions are: leave (4105); pick up, drink or eat an object on the floor (4205); drop an object (4310); attack someone or throw something at them (4410); give an object away (4510); or step left or right (4610).',
    4205: 'Klepto (character 24) never picks up an axe (63, "?") or a sword (67, "C").',
    5007: 'np and pr: print x$ in the text window, breaking it into lines of 32 characters (lines 5010-5021).',
    5105: 'nloc: the player arrives at a new location. Draws the scenery (gter), places the objects and characters, and prints the description.',
    5300: 'Klepto steals an object when there is no room for it on the floor.',
    5450: 'dov: carry out verb v for character s, by GO TO 50*v-4000 (line 5455).',
    5610: 'die: character n dies; its objects are scattered over the map.',
    5705: 'dep: character n leaves the location.',
    5750: 'arr: character n arrives at the location.',
    6020: '"pause".',
    6050: '"save" (#R23792).',
    6255: '"load" (#R23819); the character pictures are then rebuilt with graphics command 14.',
    7010: 'gter: draw the scenery for location h (graphics commands 19, 1 and 18).',
    7050: 'Lines 7050-7820 build the graphics command strings for the machine code (gp, gm, glie, geat, gdrink, gget, gdrop, garmd, garmo, gemb, gfire, gturn).',
    8100: 'The main loop (mx=8000): up to ten actions by the other characters, a random flag wave (graphics command 20), and arrivals and departures (line 5500). All of this stops as soon as PEEK fad shows that the player has pressed ENTER.',
    8320: 'The player\'s command: parse it (synt), then carry it out (line 8420).',
    8401: 'Warns the player when its strength drops into a lower band, and kills it when the strength reaches 0 ("of hunger").',
    9800: 'The program starts here (the tape was saved with LINE 9800). It sets up the screen, calls ioad (#R54413) to start the line editor, prints the text window and describes the first location.',
    9901: 'Lines 9901-9918 are the error messages printed by line 3980, one DATA statement per error number.',
}

BASIC_NOTES.update({
    32: 'FN t$(x): the name of object or character x with "the" in front (money gets its amount instead, and a plural "s").',
    35: 'FN a$(x$): the name with "a", "an" or "some" in front ("some" for food, wine and lightning).',
    36: 'FN b$(n): the name of object or character n with an indefinite article.',
    37: 'FN h$(n) and FN i$(n): the name of n followed by "have" or "has", and by "are" or "is" (the player takes the plural form).',
    38: 'FN a is true if character n holds object t in any of its carrying slots.',
    39: 'FN v is true if object t is on the floor of location h.',
    42: 'More small functions: FN r(x) is a random whole number from 1 to x, and FN s, FN w, FN j, FN t and FN l read fields of the object and character records.',
    50: 'FN m(n) is the money held by character n, and further functions read the fields of the character record (position, facing, strength and speed).',
    57: 'FN q(h): the amount of money on the floor of location h.',
    59: 'FN o() is true when the command is missing an object or has an unwanted extra part, and FN z() when any of the extra parts is present. FN f(x,y) is the distance between characters x and y, scaled by co.',
    62: 'FN k(n): the strength of character n.',
    63: 'FN s$(n): a one-character code for the maximum strength of character n.',
    64: 'FN v$(n,x$): the name of n followed by the verb x$ with "es" or "s" added when n is not the player.',
    115: 'Any error other than 4 prints "what?".',
    122: 'The rude-word reaction: Mary arrives and the player is shown the "not amused" scene, with the characters moved and sound played, and the player is then sent to a new location.',
    125: 'End of the subroutine.',
    210: 'The character asks the other character for the action: the sentence is built from "ask" and its name and printed by line rp2.',
    215: 'The character that was asked is remembered in la.',
    610: 'Moves a character one place to the left (the new position x2 is j-1) and redraws it with gm.',
    620: 'Looks for a free place to the right of the character, and fails with e=1 if there is none.',
    630: 'Jumps to line 610.',
    1057: 'An extra part to the command, or a target above ln, gives the verb error.',
    1060: 'If the target is a character, that character must be in the same location, or error 6 results.',
    1062: 'Maps the target codes for the compass words onto the direction codes.',
    1063: 'Calls rf, the request test (line 200: another character may refuse; the player never does), and returns if that failed.',
    1065: 'Directions are the codes nn to nw; anything else is handled from line 1080.',
    1067: 'Checks that the way is open (cango, line 3860).',
    1070: 'Finds the next location (mnex).',
    1077: 'Moves the player to the next location if the player is the one moving; otherwise the character departs.',
    1078: 'Another character departs towards the next location (dep).',
    1080: 'Walking towards a character or an object rather than a direction.',
    1082: 'Finds the nearest such object on the floor (mfi).',
    1086: 'Works out the step to take and the free place beside the target.',
    1095: 'Draws the move (gm) and updates the position.',
    1102: 'Only the player may offer: any other character is sent to the reply routine.',
    1103: 'Swaps the object and the recipient if they were typed in the other order.',
    1104: 'An instrument or a source is not valid with "offer".',
    1107: 'Without an object the sentence is not understood.',
    1109: 'When a trade is already under way, the player must keep dealing with the same character.',
    1110: 'The player must also keep to the same item for the trade.',
    1120: 'Starting a new trade needs a recipient.',
    1122: 'Money cannot be bought.',
    1126: 'Only objects can be bought, from characters.',
    1127: 'The seller must be in the same location.',
    1128: 'The seller must hold the item.',
    1129: 'The price is the value of the item raised by the distance factor; a random check can make the seller refuse.',
    1130: 'Works out the value of what the player offered, using the amount when money is offered.',
    1131: 'Nothing was offered.',
    1132: 'The offer is lower than the price, so the seller says it is not enough.',
    1135: 'The offer is accepted: the offered item goes to the seller through verb 115 ("give").',
    1140: 'The bought item goes to the player; if that fails the first transfer is reversed.',
    1145: 'End of the subroutine.',
    1201: 'The verbs "get" and "take" share this code; the graphics routine is gget.',
    1202: 'A container that is shut cannot be reached.',
    1203: 'The container is no longer the source.',
    1204: 'Wrong sentence structure gives the verb error.',
    1205: 'A character cannot be picked up.',
    1206: 'Calls rf and returns if that failed.',
    1209: 'Money is handled from line 1231.',
    1210: 'Finds the nearest such object (mfi).',
    1212: 'If another character stands on the object, the character is pushed aside.',
    1213: 'Works out where the player must stand to reach the object.',
    1214: 'Draws the walk to the object.',
    1216: 'If the player is already at the object, goes to line 1240.',
    1220: 'Turns to face the object if needed.',
    1222: 'When the object is in a container, the position is that of the container.',
    1225: 'Takes the object off the floor (mget) and gives it to the player (bput), undoing the first step if that fails.',
    1226: 'Draws the player again.',
    1227: 'Returns the player to the new position.',
    1228: 'End of the subroutine.',
    1231: 'Picks up money from the floor (moms) and adds it to the player (moba).',
    1240: 'The player is already beside the object.',
    1241: 'Takes the object off the floor and gives it to the player.',
    1242: 'Redraws the player.',
    1243: 'Builds the graphics command for the player and draws it.',
    1244: 'Restores the container contents.',
    1247: 'The graphics command for picking up (command 7).',
    1249: 'The graphics command for eating (6) or drinking (5).',
    1351: 'The fight verbs "hit", "attack" and "kill" share this code: only a character can be the target.',
    1352: 'The target must be a character.',
    1353: 'The target must be in the same location.',
    1354: 'An instrument that the attacker does not hold gives error 3.',
    1355: 'Calls rf and returns if that failed.',
    1356: 'When the target is the player, there is a random chance that the target turns.',
    1360: 'Worked out only for characters that are alive and have weapons.',
    1362: 'Computes the attack strength of the attacker and the defence strength of the defender, using the strength field and the weapon bonuses.',
    1363: 'Adds a bonus for a shield.',
    1364: 'Adds a bonus for a helmet.',
    1365: 'A dead character takes no part.',
    1366: 'The attacker adds the bonus to its attack.',
    1367: 'The defender adds the bonus to its defence.',
    1370: 'Several rounds of blows are drawn, and the winner is the one with the higher total.',
    1372: 'A small difference gives a draw: both lose some strength and the message "The fight is drawn." is printed.',
    1374: 'A moderate win: the loser survives, the winner loses a little strength and the message names the winner and "defeat".',
    1376: 'A big win kills the loser, with the message naming the winner and "kill".',
    1380: 'Draws one blow of the fight with graphics command 11.',
    1390: 'End of the subroutine.',
    1402: 'Verb "drop": the sentence must have only an object.',
    1403: 'Calls rf and returns if that failed.',
    1405: 'Money is handled from line 1430.',
    1410: 'Takes the object from the character (bget).',
    1411: 'The y position is the ground.',
    1412: 'Works out the place for the object and turns the character if it is too near an edge.',
    1413: 'If the place is free, the object is dropped there.',
    1414: 'Otherwise moves along the row.',
    1415: 'Looks for a free place, bouncing off the edges.',
    1416: 'A place is free when nothing stands there and the place before is free.',
    1417: 'Walks the character aside to make room.',
    1418: 'Draws the drop (gdrop) and places the object on the floor (mput).',
    1430: 'Puts money on the floor (mobs takes it from the character).',
    1435: 'Adds the money to the floor (moma).',
    1452: 'Verb "throw": first tries to treat "throw X at Y" as a fight with a missile.',
    1454: 'End of the subroutine.',
    1455: 'The sentence needs an object and a target, and no extras.',
    1460: 'Takes the object from the thrower.',
    1462: 'The target character must be present.',
    1463: 'Calls rf.',
    1464: 'The target position.',
    1465: 'An object target is found on the floor.',
    1471: 'Turns the thrower to face the target.',
    1472: 'The damage depends on the object thrown (axes, swords, lightning and fireballs have different values).',
    1473: 'A character target loses strength (css).',
    1475: 'Lightning (B) and fireball (W) go to the fire routine.',
    1482: 'A target that is too close cannot be thrown at.',
    1484: 'The object flies and lands (gdrop).',
    1486: 'Looks for a free place beyond the target.',
    1487: 'Moves along, bouncing off the edges.',
    1488: 'A place with something in the way is skipped.',
    1495: 'Moves the target aside, and the object lands.',
    1505: 'Verb "jump": the sentence must have no other parts.',
    1510: 'The character must hold the object with code U.',
    1512: 'Calls rf.',
    1515: 'There must be a ringway in this location.',
    1520: 'Moves through the ringway like a normal move (line 1077).',
    1605: 'Verb "put": needs an object and a container, and no extras.',
    1610: 'The container must have one of the two container codes (68 and 73).',
    1612: 'Characters and money cannot be put in a container.',
    1613: 'A shut container cannot be used.',
    1615: 'Calls rf.',
    1616: 'The character must hold the object.',
    1617: 'Walks to the container.',
    1620: 'Puts the object in the container.',
    1625: 'Takes the object off the character and draws the action.',
    1705: 'Verb "drink": the object defaults to wine (F).',
    1707: 'Only wine can be drunk.',
    1708: 'Calls rf.',
    1710: 'If the character has the wine, it is drunk (gdrink).',
    1715: 'Otherwise it is fetched from a container first.',
    1752: 'Verb "give": the object and the recipient may be typed in either order.',
    1755: 'Needs an object and a character as recipient.',
    1757: 'Calls rf.',
    1760: 'The giver must hold the object (money excepted).',
    1765: 'The recipient must be present.',
    1770: 'Finds the places for the exchange.',
    1786: 'The giver drops the object.',
    1790: 'The recipient takes it; if that fails, the giver takes it back.',
    1795: 'End of the subroutine.',
    1805: 'Verb "buy": only the player can buy.',
    1807: 'Needs an object and a source.',
    1810: 'Sets up the trade: item, payment and seller.',
    1820: 'The seller defaults to the nearest character.',
    1824: 'Calls rf.',
    1825: 'Only the player may buy.',
    1827: 'The seller must be present.',
    1828: 'The seller must hold the item.',
    1829: 'Sets up the sale with the seller as the owner.',
    1830: 'The price is the value reduced by the distance factor.',
    1856: 'Verb "sell": the object and the buyer may be typed in either order.',
    1858: 'Checks the parts of the sentence.',
    1860: 'When the player sells, the sale is run as a purchase by the buyer.',
    1865: 'Only the player can be the buyer.',
    1867: 'Calls rf.',
    1870: 'Sets up the trade.',
    1905: 'Verb "eat": the object defaults to food (the pound sign).',
    1907: 'Only food can be eaten.',
    1908: 'Calls rf.',
    1910: 'If the character has the food, it is eaten (geat).',
    1915: 'Otherwise it is fetched from a container first.',
    1920: 'End of the subroutine.',
    1955: 'Verb "open": the instrument is the object P, which the character must hold.',
    1960: 'The instrument is cleared before the sentence is checked.',
    1965: 'Only an object with one of the two container codes (68 and 73) can be opened.',
    1966: 'It must be the container of this location.',
    1967: 'It must not be open already.',
    1968: 'Calls rf.',
    1969: 'The character must be strong enough (strength against 35 minus the speed, times 6).',
    1970: 'Marks the container as open and finds it.',
    1980: 'Draws the container open or shut with graphics command 18 and plays a short beep.',
    2002: 'Verb "summon": needs a character as the object, and nothing else.',
    2004: 'Only the player may summon.',
    2005: 'Nobody is there to hear if the list of characters is empty (nobody else is on screen) or too long (more than 6).',
    2010: 'Builds the reply "You summon X." (rep, line 5050). There is no request test, so the call is never refused. The summoned character arrives if it is elsewhere.',
    2015: 'End of the subroutine.',
    2102: 'Verbs "close" and "shut": only the instrument P is allowed.',
    2105: 'The instrument is cleared before the sentence is checked.',
    2115: 'Only an object with one of the two container codes (68 and 73) can be shut.',
    2116: 'It must be the container of this location.',
    2117: 'It must not be shut already.',
    2118: 'Calls rf.',
    2120: 'Marks the container as shut and redraws it.',
    2125: 'End of the subroutine.',
    2150: 'Verb "unlock": handled by the "open" code.',
    2200: 'Verb "lock": handled by the "shut" code.',
})

BASIC_NOTES.update({
    32: 'FN t$(x): the word for x with "the" in front when x is an object whose word starts with a lower-case letter. For money (mt), the word is the amount ca, a space, and "crown" with "s" added.',
    35: 'FN a$(x$): the word with "a", "an" or "some" in front ("some" for food, wine and lightning).',
    42: 'FN r(x) is a random whole number from 1 to x. FN s, FN w and FN j read the first, second and third fields of a p$ record, and FN t calls FN s. FN l reads the location field of a character record, and FN x its position on the screen. FN t is never called, so FN s is never used.',
    50: 'FN m(n) is the money held by character n (a two-byte number in fields 15 and 16 of its record). The other functions on this line read further fields of the character record.',
    59: 'FN o is true when the object is missing, or when an instrument, source, recipient or exchange item is present. FN z is true when any of those parts, or the object, is present. FN f is the difference between the high nibbles of field 17 of characters x and y, divided by co.',
    63: 'FN s$(n): a one-character string built from the high nibble of field 18 of the record, times 16, plus 15.',
    64: 'FN v$ gives the name of n and the verb x$, with "es" added to "go" and "s" to any verb when n is not the player.',
    122: 'The "not amused" scene: the player is moved (gm), an arm is raised and lowered (garmo, garmd) with a beep, the embarrassment effect (gemb) is drawn and the player is then moved again.',
    210: 'The character asks another to act: "ask" or "asks" and the other character\'s name are printed (rp2). After a pause, the request is refused if a random test fails, if the player repeats a request to the same character, or if the difference between the two characters is too big. A refusal sets la, prints the refusal (rp2-5) and ends through csa with m=k4.',
    610: 'Sets the new position (j-1) in the character record and redraws the character with gm.',
    620: 'Looks for a free place to the right of the character, failing with e=1 if there is none.',
    1062: 'Adds 48 to a target code in the range 40 to 47 (CODE "(" to CODE "/").',
    1129: 'The price is the value of the item, raised by a factor that grows with f (see FN f). A random test can make the seller refuse, and a refusal is more likely when f is larger.',
    1226: 'Redraws object t at x.',
    1227: 'Carries out the graphics routine for the verb (gr).',
    1249: 'The graphics command for eating (5) or drinking (6).',
    1356: 'When the attacker is the player (ll=1), the action is announced (rep prints the sentence, such as "You attack Loki."). Then, at random, a field of the attacker record is changed by a small step.',
    1360: 'Prepares the fight with gap, which puts the two fighters two places apart, facing each other. The attacker then steps next to the defender (line 4600) if either fighter has an empty weapon slot (a zero first byte in its c$ record) or a p$ record above "9" (Gore, Raven, Nidhog and Nasher). The step changes only the picture.',
    1362: 'The attack strength sa and the defence strength sd are each the strength of the character, plus 40 if w is not 0, and another 40 if w is above 66. For the attacker, w is the instrument. For the defender, it is the first byte of its record.',
    1363: 'The weaker side (x) gets y increased by ww when the second byte of its record is not 0.',
    1364: 'It gets a further 2*ww when the third byte of its record is not 0.',
    1365: 'A zero first byte skips the bonus.',
    1366: 'The attacker adds the bonus to its attack strength.',
    1367: 'The defender adds the bonus to its defending strength.',
    1370: 'Draws one or two rounds of blows (line 1380) for each fighter, chosen at random. The winner is then w and the loser d.',
    1372: 'If sa and sd differ by less than z0, the fight is drawn: both lose ww strength and "The fight is drawn." is printed.',
    1374: 'When the loser is not the player and the difference is small, the winner loses ww and the loser loses twice ww. The message says that the winner defeats the loser, and the loser is sent away (line 4110).',
    1376: 'Otherwise the winner loses ww, the message says that the winner kills the loser, and the loser dies (line 5615).',
    1412: 'Works out the place in front of the character. A place too near the edge makes the character turn (gturn) and try again.',
    1413: 'If that place holds no object, it is used (line 1418).',
    1414: 'Otherwise the search moves along the floor.',
    1415: 'Moves along the floor, bouncing off the ends.',
    1416: 'Skips places that already hold an object or a character.',
    1417: 'Walks the character to the place beside the free one.',
    1452: 'Verb "throw": runs the throw (line 1455). If it hit a character, that character hits back. It becomes the attacker, the thrower becomes the target, and the fight starts at line 1350.',
    1486: 'Looks along the floor for a place for the object to land.',
    1487: 'Moves along, bouncing off the ends.',
    1488: 'Skips places that are already occupied.',
    1495: 'Moves the thrown object to the free place with gm and a beep, redraws it and puts it on the floor (mput).',
    1760: 'The giver must hold the object, unless it is money.',
    1770: 'Calls gap with the recipient as the object (b is kept in b2 meanwhile).',
    1805: 'When the buyer is not the player, jump to line 1820.',
    1807: 'The player needs an object and a seller; anything else gives the verb error.',
    1810: 'Sets up the trade (item, payment, seller) and joins the trade code at line 1125.',
    1820: 'A character that buys defaults to the player as the seller (so=1).',
    1825: 'Any seller other than the player goes to the reply routine.',
    1827: 'The buyer must be present.',
    1828: 'The player must hold the item.',
    1829: 'Sets up the trade the other way round: the character pays money (vt=mt) for the item (pt=b).',
    1830: 'The price is the value of the item, reduced by a factor that grows with f.',
    1860: 'When the player sells, the command becomes a purchase by the buyer, with the player as the seller (line 1820).',
    1865: 'Only the player may be the seller.',
    1969: 'The strength of the character must be at least (35-sp)*6 to open it; otherwise the message says it is not strong enough.',
    2005: 'The message "Sorry.." is printed if the list a$ of characters on the map is empty or longer than k6.',
})

BASIC_NOTES[1356] = 'When the attacker is the player (ll=1), the action is announced (rep prints the sentence, such as "You attack Loki."). Then, by a random chance, the high nibble of field 17 of the attacker\'s record moves by one: up if FN g(b) is below k8, and down otherwise.'

BASIC_NOTES.update({
    3112: 'Works out which carrying slot the object needs: 1 for a weapon (codes 63, 64, 67 and 69), 2 for a shield (65 and 72), 3 for a helmet (82 and 83). Other objects get 0 and are placed in line 3120.',
    3114: 'A free slot of that kind lets the object be taken (line 3130).',
    3116: 'Error 7: the character already has a weapon, shield or helmet.',
    3120: 'Looks for a free ordinary slot (4 upwards); if there is none, error 2 (no room to carry).',
    3130: 'Stores the object in the slot and adds its weight to the weight of the character.',
    3154: 'If the slot already holds the object, it is released at line 3170.',
    3156: 'Otherwise error 3: the character has no such object.',
    3160: 'Searches the ordinary slots for the object; error 3 if it is not found.',
    3170: 'Empties the slot and subtracts the weight of the object.',
    3220: 'Stores the object code and its position in the floor slot j.',
    3280: 'Clears the floor slot j.',
    3288: 'The position of the floor slot. An object in an open container takes the position of the container, and the flag in is set when it is inside one.',
    3290: 'Keeps the nearest object found so far.',
    3295: 'Error 6 if no such object is on the floor.',
    3321: 'Adds the name of each carried object to the list, starting a new text line when the text is longer than ln.',
    3330: 'Then the money.',
    3340: 'The amount in crowns, with "and" before it when objects were listed.',
    3341: 'No objects and no money: "and no money" is added.',
    3342: 'Nothing at all: the word "nothing".',
    3344: 'Ends the list with a full stop and prints it.',
    3360: 'Stores the new strength q in the record.',
    3385: 'Jumps to line 3360.',
    3420: 'Stores the money as a two-byte value (fields 15 and 16).',
    3460: 'The money left after paying m. If it is not negative, it is stored.',
    3465: 'The player is short of money: error 9.',
    3470: 'Any other character refuses.',
    3520: 'Stores the money on the floor (fields 4 and 5 of the location record).',
    3560: 'The money left on the floor after taking m. If it would be negative, error 13.',
    3570: 'Otherwise stores it (line 3520).',
    3610: 'Stores the new location h and position x in the character record.',
    3762: 'An unset terrain becomes terrain 3.',
    3765: 'A terrain code above 128 marks a special location (a hall or a building): its number sp is the code minus 128, and its record in s$ supplies the terrain te, the conditions o1 and o2 and further bytes.',
    3770: 'The far terrain tb comes from the location to the north (h+mb), looked up in s$ if it is above 128. In the top row it stays 3.',
    3771: 'Terrain 8 is shown as 6.',
    3772: 'An unset far terrain becomes 3.',
    3830: 'End of the subroutine.',
    3865: 'Outside special locations, a direction without an exit gives error 14 ("the way ... is blocked").',
    3870: 'A needed object o1 must be held by the character.',
    3872: 'A needed character o1 must be present.',
    3873: 'A forbidden object o2 must not be held.',
    3874: 'A forbidden character o2 must not be present.',
    3879: 'End of the subroutine.',
    3905: 'The name of a special location, with " hall" added after a name that ends in an apostrophe, and ", which is in ".',
    3910: 'The terrain name.',
    3915: 'The region: Hell for locations up to 45; above that, Asgard for the four columns on the right, and Midgard for the rest.',
    3922: 'Prints the sentence.',
    3990: 'End of the subroutine.',
    4020: 'No characters on the map: return.',
    4030: 'Clears the parse variables, then picks a random acting character (s), a random object on the floor (b) and a random object held by the character (t).',
    4035: 'The floor object must be an ordinary object (the name starts with a lower-case letter).',
    4040: 'Picks two other characters (n1 and n2) at random, trying three times.',
    4045: 'A random chance that n1 is the player.',
    4050: 'Puts the nearer of the two in n1.',
    4055: 'The flag f is set by the strength of the character, with a one in ten chance of reversing it.',
    4057: 'The flag can also make the character act on its own account (iv=0).',
    4060: 'Stops as soon as the player presses ENTER (PEEK fad).',
    4105: 'A random chance that the character does nothing.',
    4110: 'Picks a random new location that is not the present one.',
    4115: 'The character leaves (dep).',
    4210: 'No object on the floor: do something else (line 4600).',
    4220: 'The verb is "get", or "drink" for wine, or "eat" for food.',
    4222: 'Food is eaten.',
    4223: 'The player is not told when the actor is the player.',
    4225: 'Performs the verb.',
    4230: 'Repeats the action.',
    4310: 'The character drops an object it holds, unless it holds none.',
    4320: 'The verb is "drop".',
    4330: 'Repeats the action.',
    4410: 'The target is the second character (n2); if it is too close, or is the one acting, line 4600 moves the character instead.',
    4415: 'The verb is "attack"; for a character other than the actor it goes straight to the verb.',
    4420: 'With no object, or at random, a plain attack.',
    4430: 'Otherwise the character throws the object at the target.',
    4510: 'The recipient is the first character (n1); the character must hold something and be near enough.',
    4520: 'The verb is "give".',
    4530: 'Performs it.',
    4610: 'Moves the character one step left or right, depending on its facing, and the other way if that fails.',
    4620: 'End of the subroutine.',
})

BASIC_NOTES.update({
    3288: 'The position of floor slot j. An object inside the open container (position con) counts as being at the container, and the flag in is set when such an object is the nearest so far.',
    3770: 'The far terrain tb comes from the location to the north (h+mb), looked up in s$ if it is above 128. In the top row it stays 3.',
    3771: 'Far terrain 8 is replaced by 6.',
    3860: 'cango: can character n go in direction dir? An exit in the map array c is always open.',
    3865: 'Otherwise the way is open only through a special location. With none, or when its exit array k has no exit that way, the error is 14 ("the way ... is blocked").',
    3870: 'A special exit may need an object o1, which the character must hold.',
    3872: 'Or a character o1, who must be present.',
    3873: 'It may forbid an object o2: the character must not hold it.',
    3874: 'Or forbid a character o2, who must not be present.',
    3905: 'The name of a special location, with " hall" added when the second last letter of the name is an apostrophe, and then ", which is in ".',
    4050: 'Puts the character with the smaller f into n1.',
    4055: 'The flag f is set when FN i(s) is above 7, with a one in ten chance of reversing it.',
    4057: 'If f is set, there is a random chance of choosing another character from a$ as ll, which clears iv and f.',
    4223: 'Clears ep when the actor is ll.',
    4310: 'When f is set, or the character holds nothing, it moves instead (line 4600).',
    4410: 'The target is n2. If f is below 7, or the target is ll, line 4600 moves the character instead.',
    4415: 'The verb is "attack"; when the actor is not ll, it goes straight to the verb routine.',
    4420: 'With no object, or by chance, a plain attack: the action is announced (rep) and then carried out (dov).',
    4510: 'The recipient is n1. The character must hold something, and f must not exceed 3.',
})

BASIC_NOTES.update({
    2005: 'The message "Sorry.." is printed if no character other than the player is present (a$ is empty) or if more than k6 are.',
    4020: 'No other character is present: return.',
    5010: 'A text shorter than the window width is printed at once. The machine code at 23760 (the first byte after the REM token) is called, and the text is copied into n$ at position 609 and printed (line 5020).',
    5014: 'A longer text is broken at the last space within the width.',
    5016: 'Prints the first part and then the rest (which goes through pr again).',
    5020: 'Shows the text window with priad, and sends the line to the printer if the printer flag pf is set.',
    5021: 'Reseeds the random number generator and returns.',
    5030: 'Prints an empty line.',
    5040: 'The sentence "<name> refuses to <verb>" is built from line 5045; e=1 signals the failure.',
    5050: 'The sentence "<name> <verb>s" for a character that does something (FN v$).',
    5053: 'Adds the parts of the command to the sentence, each with a preposition: the object, "with" the instrument, "from" the source, "to" the recipient, and "for" the exchanged item.',
    5054: 'The verb "put" uses "in" instead of "to".',
    5060: 'Appends one part, with a preposition when y$ is not empty.',
    5110: 'Goes through the six floor slots of the location.',
    5112: 'While the counter fo is below ln, an empty slot may be filled at random with a new object: food (a pound sign, code 96) or wine (F, code 70).',
    5113: 'An object inside the container is skipped.',
    5114: 'An occupied floor position gets a new random position.',
    5116: 'The first object with container code 68 or 73 becomes the container of the location (ct, at position cx). It is put into the floor row, but it is not drawn here.',
    5118: 'Draws the object at a random facing.',
    5120: 'Goes through the characters that are in this location.',
    5121: 'A character on an occupied position gets a new random position.',
    5122: 'Characters other than the player have field bs+8 set from FN s$.',
    5125: 'Draws the character.',
    5130: 'Unless ENTER was pressed, prints the list of what is here (line 6200).',
    5135: 'Only location 80 (code P) goes on to line 5140.',
    5140: 'In that location every character that is elsewhere arrives (arr), one after another.',
    5142: 'Each one prints "<name> congratulates you."',
    5150: 'Leaves the screen with lf.',
    5405: 'Clears the parser variables s, v, b, im, so, c, ex, ca, qu and sc.',
    5455: 'Takes strength off the character (css, m=k5) and then jumps to the verb routine at 50*v-4000.',
    5500: 'Builds the list a$ of the characters present (excluding the player), unless it exists already.',
    5505: 'Stops when ENTER was pressed.',
    5512: 'Returns at random, or when two to four characters are present.',
    5515: 'With fewer than three present, someone arrives (line 5524).',
    5517: 'With five or more present, one of them leaves: p is a random number from 3 to 13.',
    5518: 'Picks one of the characters present at random (up to eight tries), subject to the tests FN p(n)<p and FN g(n)>p.',
    5519: 'The location of the chosen character.',
    5520: 'Picks a random direction and the neighbouring location in that direction (mnex, line 3810), and tries again until that location number is from 1 to 81. The exits of the location are not checked. So the character can leave through a wall, and from the east or west edge it comes out on the next row.',
    5521: 'A character that is here departs (dep).',
    5522: 'A character whose destination is here arrives (arr).',
    5523: 'Otherwise the character is moved to the new location without being shown.',
    5524: 'Stops when ENTER was pressed.',
    5525: 'Tries up to nine random characters, looking for one that is not here.',
    5526: 'That character arrives (arr).',
    6030: 'When ENTER is pressed, the game parses the line again.',
    6040: 'Otherwise it keeps waiting.',
    6100: 'Lists what the player carries (blist for character 1).',
    6200: 'The command "who": a=1 selects the row of characters in the floor array.',
    6210: 'Builds a line of text with the name of each character under its position, using line 6230.',
    6220: 'Prints the line.',
    6221: 'For objects (a=2), if the location has an open container, its contents are listed.',
    6225: 'If nothing was listed, "There is nothing here." is printed.',
    6226: 'Leaves the screen with lf.',
    6230: 'Builds the name with an arrow in front of it, moving it left if it would run off the end of the line.',
    6232: 'A name that would overlap the previous one starts a new line.',
    6235: 'Puts the name at its place in the line.',
    6290: 'After a load, the game redraws the current location.',
    6300: 'Turns the printer flag on ("print").',
    6350: 'Turns the printer flag off ("noprint").',
    6400: 'Copies the screen to the printer ("copy").',
    6450: 'The command "what": the same listing as "who" for the row of objects (a=2).',
    6500: 'Describes the location, then lists the exits.',
    6510: 'Builds "You can go ..." from the open exits of the location.',
    6516: 'Mentions a ringway if there is one.',
    6550: 'With a random chance, "Sorry.." is printed instead of a hint.',
    6555: 'Special locations with conditions give the hint below; otherwise line 6571 is used.',
    6560: 'Starts the hint with "You need" and an object, or the help of a character (o1).',
    6561: 'Adds "you must not have ..." for a forbidden object, or "... must not be present" for a forbidden character (o2).',
    6562: 'Adds "if you wish to go ".',
    6564: 'Lists the directions in which the special location has exits.',
    6567: 'No exits: "there is no obvious way out".',
    6568: 'One exit: just its name.',
    6569: 'Several exits: the last is introduced with "or".',
    6570: 'Prints the sentence.',
    6571: 'May name one of the characters present (blist).',
    6575: 'Describes the place where the ringway leads.',
    6610: 'Prints the condition of character n, for example "you are feeling very strong".',
    6630: 'The ratio of the strength of the character to its maximum: " strong", or " weak" when it is below one half.',
    6632: 'Adds " very" when the ratio is above three quarters or below one quarter.',
    7011: 'Graphics command 1 for the terrain: the two nibbles of h, then te and tb.',
    7012: 'For terrain 8 (a hall), draws a few extra features (command 18, type 11).',
    7015: 'Draws the feature recorded in field 18 of the location, and then those of a special location.',
    7018: 'The special location has four feature bytes (6 to 9).',
    7020: 'Draws one feature (graphics command 18).',
    7021: 'Nothing more for a missing feature or one above "O".',
    7022: 'Works out how many decorations the feature has.',
    7023: 'The feature type 4 is handled at line 7035.',
    7024: 'Chooses each decoration at random.',
    7029: 'Draws the decoration with graphics command 18.',
    7035: 'Adds random decorations to the feature (command 18).',
    7100: 'gm: character or object g moves from x1 to x2 (graphics command 3), and the floor arrays are updated.',
    7101: 'Draws the move, and for a character stores its new facing.',
    7102: 'Moves the entry in the floor array from x1 to x2.',
    7120: 'glie: graphics command 4, lay the character down.',
    7150: 'geat: graphics command 5, eating, then the food counter fo goes down and the strength goes up (line 7160).',
    7160: 'The counter fo goes down by z, and the strength goes up by ww*z.',
    7170: 'geatp: the same for food that was in a container.',
    7200: 'gdrink: graphics command 6, drinking, then the counter fo goes down by 1 and the strength goes up by ww (line 7210).',
    7220: 'gdrinkp: the same for wine that was in a container.',
    7250: 'gget: graphics command 7, picking up object t.',
    7270: 'ggetp: the same for an object that was in a container.',
    7300: 'gdrop: graphics command 8, putting object t down.',
    7320: 'Records the object on the floor row and draws it.',
    7370: 'Graphics command 9 for character g at x.',
    7420: 'Graphics command 10 for character g at x.',
    7550: 'gemb: graphics command 13, the colour change for the embarrassed character at x.',
    7750: 'gfire: graphics command 17 for a fireball or lightning from x1 to x2.',
    7820: 'gturn: the character is drawn, its facing is reversed, and it is drawn again.',
    8110: 'A random chance of graphics command 20 (the flag wave).',
    8120: 'Calls the arrivals and departures (line 5500), and loops back to the main loop unless ENTER was pressed.',
    8330: 'The word "me" as an object means the player.',
    8335: 'The same for the recipient.',
    8337: 'A command whose subject is also its object, source or recipient gives "what?".',
    8403: 'An object word typed alone means "go" towards it (101), or "offer" (102) in a trade (neg=1).',
    8405: 'No verb: nothing happens.',
    8406: 'The player carries on at line 8420.',
    8407: 'A subject that is not a character gives the verb error.',
    8410: 'A character that is not here: error 6.',
    8420: 'The player acts.',
    9902: 'Error 2: no room to carry the object.',
    9903: 'Error 3: does not have the object.',
    9904: 'Error 4: the Klepto message.',
    9905: 'Error 5: not a container.',
    9906: 'Error 6: the character or object is not here.',
    9907: 'Error 7: already has a weapon, shield or helmet.',
    9909: 'Error 9: only so many crowns.',
    9910: 'Error 10: no money.',
    9912: 'Error 12: no money here.',
    9913: 'Error 13: only so many crowns on the floor.',
    9914: 'Error 14: the way is blocked.',
    9917: 'Error 17: cannot do that.',
    9918: 'Error 18: not strong enough.',
})

BASIC_NOTES.update({
    5140: 'In that location the characters from 2 to lc-z that are elsewhere arrive (arr), one after another.',
    5515: 'With none or one present, someone arrives (line 5524).',
    6555: 'Sets the flag he. With no special location, or with both conditions o1 and o2 set, the hint is skipped (line 6571).',
    6571: 'May list what a random character present carries (blist).',
    6610: 'Prints the condition of character n, for example "... feeling very strong".',
    7011: 'Graphics command 1 for the terrain: the two nibbles of h, then te and tb.',
    7270: 'The variant of gget used when the object comes out of a container.',
})

BASIC_NOTES.update({
    1087: 'Starts the search for a free place just past the first step.',
    1088: 'Moves one place further; at either end of the row the direction is reversed.',
    1089: 'Keeps going while a character stands in the place.',
    1090: 'The free place found becomes the destination x2.',
    1105: 'The object typed is the offered item (pt). With no trade under way (neg=0), line 1120 starts one.',
    1115: 'A trade is already under way: jump to the price test at line 1130.',
    1121: 'Without an exchange item this is a plain gift, handled by the "give" code at line 1750.',
    1232: 'Gives the money to the player (moba).',
    3135: 'End of bput.',
    3175: 'End of bget.',
    3296: 'End of mfi.',
    3322: 'Adds the name and a comma. When the text is longer than ln, it is printed and a new line is started.',
    3775: 'End of mprop.',
    5045: 'Builds "<name> refuses to <verb>" (f=0).',
    5055: 'Adds the recipient with its preposition, then the exchanged item with "for", and prints the sentence.',
    5065: 'End of the subroutine.',
    5205: 'efi: finds an entry place for an arriving character. The target y moves up by one, and the entry place x starts at the left edge, or at the right edge when y is above 16.',
    5210: 'Skips places that are occupied or within two places of the target.',
    5215: 'Steps back one place; d is the facing of the entering character.',
    5305: 'Klepto looks for a floor slot to take from. The slot must hold neither the container nor a named object; if no slot qualifies, the last slot is used. The new object is kept in z$ meanwhile.',
    5306: 'The new object is put in that slot. An object that was in a container is put at the container position.',
    5309: 'Klepto (character 24) is made ready to walk to the object. If he is elsewhere, he enters first (efi).',
    5310: 'Prints the Klepto message (error 4), then he walks to the object, picks it up (gget) and goes back.',
    5312: 'Drops the object (gdropo) and reseeds the random number generator.',
    5315: 'Picks a random direction and repeats while the way is blocked or leads back to the same location.',
    5316: 'The new location must have a free floor slot; if not, another direction is tried.',
    5317: 'A random position that is not already taken by an object in the container slots.',
    5320: 'Puts the object in the new location, moves Klepto there (mo) and restores h.',
    5456: 'End of dov.',
    5502: 'Collects the character numbers above 1 from the character row of the floor array into a$.',
    5510: 'Next position.',
    5615: 'For each ordinary carrying slot (4 to bs) that holds an object:',
    5616: 'Picks a random location other than this one.',
    5617: 'It must have a free floor slot (k).',
    5618: 'Takes the object off the character (line 3170) and puts it in that slot at a random position.',
    5619: 'Next slot.',
    5620: 'Clears the list a$ and plays the four beeps of the death jingle.',
    5621: 'The player returns at location 30, 39 or 21, chosen at random and never the current one.',
    5622: 'Any other character goes to a random location.',
    5625: 'Draws the body: the character, then lying down (glie), and a pause of ww*3 frames.',
    5630: 'Restores the strength (csa with m=ww*ww) and stores the new location. For the player, the game then moves there (nloc).',
    5640: 'Another character: the body is drawn again.',
    5655: 'gap: brings a fighter and its target to the right distance. When they are exactly two places apart, with the place between them free, nothing moves (line 5690).',
    5660: 'Starts looking for a place beside the defender, on the side it faces.',
    5665: 'Bounces off the ends of the row.',
    5670: 'Skips places that are occupied.',
    5675: 'Moves the defender, then the attacker (two places further along), and stores their new positions.',
    5690: 'Turns the attacker to face the defender if needed.',
    5692: 'Turns the defender to face the attacker if needed.',
    5694: 'End of gap.',
    5755: 'Adds the arriving character to the list a$.',
    5760: 'Prints " arrives.", draws the character at the entry place, moves it into position (gm), and stores its location and place.',
    5900: 'The command "l": jumps to line 600.',
    5950: 'The command "r": jumps to line 620.',
    6222: 'Lists the objects whose position is the container (position con).',
    6223: 'Nothing in the container: ", nothing".',
    6224: 'Prints "In the <container>" and the list.',
    6260: 'For each character g, sends graphics command 14 and fits its weapon, shield and helmet (ggeto).',
    6265: 'Prints the name of each character in the text window as it is done.',
    6515: 'Finishes the exits sentence (line 6567).',
    6517: 'End of the subroutine.',
    6563: 'When no object or character is needed, the hint starts "You can go ".',
    6565: 'If any direction was listed, finishes the list (line 6568).',
    6566: 'Continues at line 6571.',
    6595: 'End of the subroutine.',
    6635: 'End of the subroutine.',
    6999: 'End of the subroutine.',
    7025: 'Skips some decoration numbers for feature types 1 and 3.',
    7026: 'For type 2, y is 0 and decorations 2 and 3 are skipped.',
    7027: 'For type 3, y is 1 except for decorations 3 and 7, where it is 0.',
    7028: 'For type 1, decoration 5 has y=0.',
    7030: 'Next decoration.',
    7037: 'A one in four chance of one more decoration (command 18).',
    7039: 'End of the subroutine.',
    7210: 'The counter fo goes down by 1 and the strength goes up by ww (csa).',
    7350: 'End of gdrop.',
    7400: 'End of the arm routine.',
    7470: 'End of the arm routine.',
    8402: 'Remembers the strength in lq. A player with no strength dies of hunger (die).',
    8430: 'Back to the main loop.',
})

# Address tables with a comment for each entry (added in the release review)
DATA[58192] = DATA[58192][:3] + (_words_body(17, ['Unused', 'Terrain 1 (icy waste): #R58226', 'Terrain 2 (marsh): #R58309', 'Terrain 3 (plain): #R58471', 'Terrain 4 (lakes): #R58538', 'Terrain 5 (forest): #R57783', 'Terrain 6 (mountains): #R58647', 'Terrain 7 (cave): #R58754', 'Terrain 8 (hall): #R58867', 'Far terrain 1 (icy waste): #R58296', 'Far terrain 2 (marsh): #R58461', 'Far terrain 3 (plain): #R58527', 'Far terrain 4 (lakes): #R58612', 'Far terrain 5 (forest): #R58739', 'Far terrain 6 (mountains): #R58704', 'Far terrain 7 (cave): #R58704 (the mountains skyline)', 'Far terrain 8 (hall): #R58704 (the mountains skyline)']),)
DATA[64241] = ('b', 'Building feature drawing routine table', 'Fifteen addresses used by #R64207, followed by the sprite lists of the two chest features (#R64309 and #R64317). Each list gives the sprites to draw from the sprite pool at #R60348.', lambda b, e, m: _words_body(15, ['Feature 0: #R64582 (a tower)', 'Feature 1: #R64608 (two towers joined by a wall)', 'Feature 2: #R64652 (a tower on a battlemented wall)', 'Feature 3: #R64690 (two towers and a gateway)', 'Feature 4: #R64523 (a low building)', 'Feature 5: #R65031 (an open cupboard)', 'Feature 6: #R64965 (a shut cupboard)', 'Feature 7: #R64734 (a door)', 'Feature 8: #R64309 (an open chest)', 'Feature 9: #R64317 (a shut chest)', 'Feature 10: #R64859 (a small window)', 'Feature 11: #R64798 (a tall window)', 'Feature 12: #R64919 (a portcullis)', 'Feature 13: #R64514 (black sky)', 'Feature 14: #R64450 (graphics command 19, the Hell colours; no feature uses it)'])(b, b + 30, m) + [f'B {b+30},19,10 Sprite list for the open chest (feature 8)', f'B {b+49},19,10 Sprite list for the shut chest (feature 9)'])
DATA[57232] = DATA[57232][:3] + (lambda b, e, m: [f'B {b+8*i},8 Block {i}' for i in range(10)],)
