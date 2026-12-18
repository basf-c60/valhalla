@ 16384 start
@ 16384 org
@ 16384 set-handle-unsupported-macros=1
b 16384 Loading screen
D 16384 The screen loaded from the "vlogo" block. #HTML[<br>]#SCR2(loading)
B 16384,6144,32 Display file
B 22528,768,32 Attribute file
i 23296
@ 23755 org
b 23755 BASIC line 1 (machine code in a REM statement)
D 23755 Line 1 is a REM statement whose text is machine code: #R23760, #R23792 and #R23819. The bytes 23779-23791 are the letter "x" (120), padding left over from typing the REM line.
B 23755,4,4 Line number 1 and length 99
B 23759,1,1 REM token
c 23760 Scroll the text window buffer
D 23760 Called by RANDOMIZE USR 23760 at line #LINK(BasicListing#l5010)(5010) before a new line of text is stored. Copies characters 33-640 of n$ down by 32 characters, so the oldest line is lost and the last line is free for the new text. (n$ is the 20-line text window buffer, the first variable in the variables area.)
C 23760,3 HL=VARS, the start of the variables area
C 23763,3 n$ is the first variable; its text starts 6 bytes in
C 23766,1 HL=address of n$(1)
C 23767,1 DE=address of n$(1)
C 23768,1 DE=address of n$(1)
C 23769,3 BC=32: one line of the text window
C 23772,1 HL=address of n$(33)
C 23773,3 BC=608 characters (19 lines of 32)
C 23776,2 Move text rows 2-20 up into rows 1-19
C 23778,1 Return to BASIC
b 23779 Padding in the REM line
D 23779 Thirteen "x" characters.
T 23779,13,13
c 23792 Save the game position
D 23792 Called by RANDOMIZE USR 23792 at line #LINK(BasicListing#l6050)(6050) ("save"). Saves the first 6378 bytes of the variables area to tape as a headerless block. While the ROM save routine runs, the low byte of the error return address on the machine stack is changed to 37. The address then points to #R55845 instead of the error handler at #R55868. It is put back afterwards. See #LINK(Bugs#breaksave)(BREAK during save or load).
C 23792,3 HL=address of the error return address on the stack
C 23795,1 DE=the error return address (normally #R55868)
C 23796,1 Point HL at the high byte
C 23797,1 D=high byte
C 23798,1 Point HL at the low byte
C 23799,2 Change its low byte to 37 (see the bug note in the description)
C 23801,4 Keep the original address at 65530
C 23805,2 A=255: a data block (no header)
C 23807,4 IX=VARS: save from the start of the variables
C 23811,3 DE=6378 bytes
C 23814,3 Save the block with the ROM SA-BYTES routine
C 23817,2 Restore the error return address and return
c 23819 Load a saved game position
D 23819 Called by RANDOMIZE USR 23819 at line #LINK(BasicListing#l6255)(6255) ("load"). Loads 6378 bytes into the variables area, the reverse of #R23792, with the same change to the error return address.
C 23819,3 HL=address of the error return address on the stack
C 23822,1 DE=the error return address (normally #R55868)
C 23823,1 Point HL at the high byte
C 23824,1 D=high byte
C 23825,1 Point HL at the low byte
C 23826,2 Change its low byte to 37, as in #R23792
C 23828,4 Keep the original address at 65530
C 23832,1 Set the carry flag: LOAD rather than VERIFY
C 23833,2 A=255: a data block (no header)
C 23835,4 IX=VARS: load over the variables
C 23839,3 DE=6378 bytes
C 23842,3 Load the block with the ROM LD-BYTES routine
N 23845 This entry point is used by the routine at #R23792.
C 23845,4 Pick up the original error return address
C 23849,3 HL=address of the error return address on the stack
C 23852,1 Put the original address back
C 23853,1 Point HL at the high byte
C 23854,1 Put the high byte back
C 23855,1 Return to BASIC
b 23856 End of the REM line
D 23856 Two leftover bytes and the ENTER character that ends line 1.
B 23856,2,2
b 23858 BASIC line 10
D 23858 #HTML[<code>10 REM LEGEND © 1983 021083</code>]
D 23858 A credit: LEGEND, 1983, and what may be a date (021083).
B 23858,4,4 Line number 10 and length 22
B 23862,22,16,6
b 23884 BASIC line 15
D 23884 #HTML[<code>15 LET x$=STR$ USR gi: RETURN </code>]
D 23884 The graphics subroutine (gx): x$ holds a graphics command, which the machine code at gi (#R63407) carries out. See the #LINK(GraphicsCommands)(graphics commands page).
B 23884,4,4 Line number 15 and length 11
B 23888,11,11
b 23899 BASIC line 30
D 23899 #HTML[<code>30 DEF FN w$(n)=d$(n,z TO CODE d$(n)+l): DEF FN n$(x,y)=CHR$ (x*l6+y): DEF FN d$(x)=VAL$ &quot;CHR$ INT (x/256)+CHR$ (x-INT (x/256)*256)&quot;: DEF FN u(x$)=INT (CODE x$/l6): DEF FN n(x$)=CODE x$-(INT (CODE x$/l6))*l6</code>]
D 23899 Lines #LINK(BasicListing#l30)(30)-#LINK(BasicListing#l64)(64) define the functions used throughout the program. FN w$ gives a word from d$, FN t$ a name with "the", and FN a$ a name with "a", "an" or "some". The others read the fields of the character records c$, the object properties p$ and the map m$.
B 23899,4,4 Line number 30 and length 160
B 23903,160,16
b 24063 BASIC line 32
D 24063 #HTML[<code>32 DEF FN t$(x)=(&quot;the &quot; AND (d$(x,z)&gt;&quot;Z&quot; AND x&gt;lc AND x&lt;&gt;mt))+((STR$ ca+&quot; &quot;) AND x=mt)+FN w$(x)+(&quot;s&quot; AND x=mt)</code>]
D 24063 FN t$(x): the word for x with "the" in front when x is an object whose word starts with a lower-case letter. For money (mt), the word is the amount ca, a space, and "crown" with "s" added.
B 24063,4,4 Line number 32 and length 81
B 24067,81,16*5,1
b 24148 BASIC line 35
D 24148 #HTML[<code>35 DEF FN a$(x$)=(&quot;some&quot; AND (x$=&quot;food&quot; OR x$=&quot;wine&quot; OR x$=&quot;lightning&quot;))+(&quot;a&quot; AND (x$&lt;&gt;&quot;food&quot; AND x$&lt;&gt;&quot;wine&quot; AND x$&lt;&gt;&quot;lightning&quot; AND x$&gt;&quot;Z&quot; AND x$&lt;&gt;&quot;you&quot;))+(&quot;n&quot; AND (x$(l)=&quot;a&quot; OR x$(l)=&quot;e&quot; OR x$(l)=&quot;i&quot; OR x$(l)=&quot;o&quot;))+(&quot; &quot; AND (x$&gt;&quot;Z&quot; AND x$&lt;&gt;&quot;you&quot;))+x$</code>]
D 24148 FN a$(x$): the word with "a", "an" or "some" in front ("some" for food, wine and lightning).
B 24148,4,4 Line number 35 and length 194
B 24152,194,16*12,2
b 24346 BASIC line 36
D 24346 #HTML[<code>36 DEF FN b$(n)=FN a$(FN w$(n))</code>]
D 24346 FN b$(n): the name of object or character n with an indefinite article.
B 24346,4,4 Line number 36 and length 25
B 24350,25,16,9
b 24375 BASIC line 37
D 24375 #HTML[<code>37 DEF FN h$(n)=FN w$(n)+(&quot; have&quot; AND n=l)+(&quot; has&quot; AND n&gt;l): DEF FN i$(n)=FN w$(n)+(&quot; are&quot; AND n=l)+(&quot; is&quot; AND n&gt;l)</code>]
D 24375 FN h$(n) and FN i$(n): the name of n followed by "have" or "has", and by "are" or "is" (the player takes the plural form).
B 24375,4,4 Line number 37 and length 92
B 24379,92,16*5,12
b 24471 BASIC line 38
D 24471 #HTML[<code>38 DEF FN a(n,t)=CODE c$(n,l)=t OR CODE c$(n,z)=t OR CODE c$(n,k3)=t OR CODE c$(n,k4)=t OR CODE c$(n,k5)=t OR CODE c$(n,k6)=t OR CODE c$(n,k7)=t OR CODE c$(n,k8)=t OR CODE c$(n,k9)=t OR CODE c$(n,l0)=t OR CODE c$(n,l1)=t OR CODE c$(n,l2)=t</code>]
D 24471 FN a is true if character n holds object t in any of its carrying slots.
B 24471,4,4 Line number 38 and length 162
B 24475,162,16*10,2
b 24637 BASIC line 39
D 24637 #HTML[<code>39 DEF FN v(h,t)=m$(h,k6)=CHR$ t OR m$(h,k8)=CHR$ t OR m$(h,l0)=CHR$ t OR m$(h,l2)=CHR$ t OR m$(h,l4)=CHR$ t OR m$(h,l6)=CHR$ t</code>]
D 24637 FN v is true if object t is on the floor of location h.
B 24637,4,4 Line number 39 and length 92
B 24641,92,16*5,12
b 24733 BASIC line 42
D 24733 #HTML[<code>42 DEF FN r(x)=INT (RND*x)+l: DEF FN s(n)=CODE p$(n): DEF FN w(n)=CODE p$(n,z): DEF FN j(n)=CODE p$(n,k3): DEF FN t(n)=FN s(n): DEF FN l(n)=CODE c$(n,l3): DEF FN x(n)=CODE c$(n,l4)</code>]
D 24733 FN r(x) is a random whole number from 1 to x. FN s, FN w and FN j read the first, second and third fields of a p$ record, and FN t calls FN s. FN l reads the location field of a character record, and FN x its position on the screen. FN t is never called, so FN s is never used.
B 24733,4,4 Line number 42 and length 145
B 24737,145,16*9,1
b 24882 BASIC line 50
D 24882 #HTML[<code>50 DEF FN m(n)=VAL &quot;CODE c$(n,15)*256+CODE c$(n,16)&quot;: DEF FN g(n)=FN u(c$(n,l7)): DEF FN h(n)=FN n(c$(n,l7)): DEF FN y(n)=FN u(c$(n,l8)): DEF FN b(n)=FN n(c$(n,l8)): DEF FN i(n)=FN u(c$(n,l9)): DEF FN p(n)=FN n(c$(n,l9))</code>]
D 24882 FN m(n) is the money held by character n (a two-byte number in fields 15 and 16 of its record). The other functions on this line read further fields of the character record.
B 24882,4,4 Line number 50 and length 189
B 24886,189,16*11,13
b 25075 BASIC line 57
D 25075 #HTML[<code>57 DEF FN q(h)=VAL &quot;CODE m$(h,4)*256+CODE m$(h,5)&quot;</code>]
D 25075 FN q(h): the amount of money on the floor of location h.
B 25075,4,4 Line number 57 and length 37
B 25079,37,16*2,5
b 25116 BASIC line 59
D 25116 #HTML[<code>59 DEF FN o()=NOT b OR im OR so OR c OR ex: DEF FN f(x,y)=ABS (FN g(x)-FN g(y))/co: DEF FN z()=b OR im OR so OR c OR ex</code>]
D 25116 FN o is true when the object is missing, or when an instrument, source, recipient or exchange item is present. FN z is true when any of those parts, or the object, is present. FN f is the difference between the high nibbles of field 17 of characters x and y, divided by co.
B 25116,4,4 Line number 59 and length 75
B 25120,75,16*4,11
b 25195 BASIC line 62
D 25195 #HTML[<code>62 DEF FN k(n)=CODE c$(n,z0)</code>]
D 25195 FN k(n): the strength of character n.
B 25195,4,4 Line number 62 and length 22
B 25199,22,16,6
b 25221 BASIC line 63
D 25221 #HTML[<code>63 DEF FN s$(n)=CHR$ (FN y(n)*l6+l5)</code>]
D 25221 FN s$(n): a one-character string built from the high nibble of field 18 of the record, times 16, plus 15.
B 25221,4,4 Line number 63 and length 28
B 25225,28,16,12
b 25253 BASIC line 64
D 25253 #HTML[<code>64 DEF FN v$(n,x$)=FN w$(n)+&quot; &quot;+x$+(&quot;e&quot; AND (x$=&quot;go&quot; AND n&gt;l))+(&quot;s&quot; AND n&gt;l)</code>]
D 25253 FN v$ gives the name of n and the verb x$, with "es" added to "go" and "s" to any verb when n is not the player.
B 25253,4,4 Line number 64 and length 66
B 25257,66,16*4,2
b 25323 BASIC line 100
D 25323 #HTML[<code>100 LET e=USR syntad: POKE fad,o: LET sc=PEEK (rad+l0): IF sc THEN LET n=l: GO TO VAL &quot;sc*50-700&quot;</code>]
D 25323 The parser (synt): USR syntad (#R53363) sorts the typed words into the parser results, and a special command (class 7 word) such as "save" or "list" goes to line sc*50-700.
B 25323,4,4 Line number 100 and length 55
B 25327,55,16*3,7
b 25382 BASIC line 110
D 25382 #HTML[<code>110 IF NOT e THEN LET s=PEEK rad: LET v=PEEK (rad+l): LET b=PEEK (rad+z): LET im=PEEK (rad+k3): LET so=PEEK (rad+k4): LET c=PEEK (rad+k5): LET ex=PEEK (rad+k6): LET ca=PEEK (rad+k8)+256*PEEK (rad+k9): LET e=s=b OR s=c OR s=so: IF NOT e THEN RETURN </code>]
D 25382 Copies the parser results into s (subject), v (verb), b (object), im (instrument), so (source), c (recipient), ex (item exchanged) and ca (number).
B 25382,4,4 Line number 110 and length 147
B 25386,147,16*9,3
b 25533 BASIC line 115
D 25533 #HTML[<code>115 IF e&lt;&gt;k4 THEN LET x$=&quot;what?&quot;: GO TO pr</code>]
D 25533 Any error other than 4 prints "what?".
B 25533,4,4 Line number 115 and length 22
B 25537,22,16,6
b 25559 BASIC line 120
D 25559 #HTML[<code>120 LET n=VAL &quot;23&quot;: LET x$=&quot;Mary is not amused...&quot;: GO SUB pr: LET g=n: LET x=FN x(n): LET y=FN x(l): LET d=x&lt;y: LET x2=y-d+NOT d: IF h&lt;&gt;FN l(n) THEN GO SUB efi: LET x2=y-d+NOT d: LET y=o: GO SUB gp</code>]
D 25559 Error 4 from the parser means a rude word: Mary arrives and is not amused.
B 25559,4,4 Line number 120 and length 116
B 25563,116,16*7,4
b 25679 BASIC line 122
D 25679 #HTML[<code>122 LET y=o: LET x1=x: GO SUB gm: LET x=x2: GO SUB garmo: BEEP l/l0,-l0: GO SUB garmd: LET t=x: LET g=l: LET x=FN x(l): GO SUB gemb: LET x2=x1: LET x1=t: LET g=n: GO SUB gm: LET d=NOT d: IF h&lt;&gt;FN l(n) THEN LET x=x2: GO SUB gp</code>]
D 25679 The "not amused" scene: the player is moved (gm), an arm is raised and lowered (garmo, garmd) with a beep, the embarrassment effect (gemb) is drawn and the player is then moved again.
B 25679,4,4 Line number 122 and length 117
B 25683,117,16*7,5
b 25800 BASIC line 125
D 25800 #HTML[<code>125 RETURN </code>]
D 25800 End of the subroutine.
B 25800,4,4 Line number 125 and length 2
B 25804,2,2
b 25806 BASIC line 200
D 25806 #HTML[<code>200 LET e=o: IF iv OR s=ll THEN LET iv=l: RETURN </code>]
D 25806 A character asks another to do something (rf).
B 25806,4,4 Line number 200 and length 22
B 25810,22,16,6
b 25832 BASIC line 210
D 25832 #HTML[<code>210 LET n1=s: LET s=ll: LET x$=&quot;ask&quot;+(&quot;s&quot; AND s&gt;l)+&quot; &quot;+FN w$(n1): GO SUB rp2: LET s=n1: LET iv=l: PAUSE ww: IF RND&lt;l/k3 OR (ll=l AND (s=la AND RND&gt;l/k8)) OR FN f(ll,s)-FN h(ll)/z&gt;z THEN LET la=s: GO SUB rp2-k5: LET m=k4: GO TO csa</code>]
D 25832 The character asks another to act: "ask" or "asks" and the other character's name are printed (rp2). After a pause, the request is refused if a random test fails, if the player repeats a request to the same character, or if the difference between the two characters is too big. A refusal sets la, prints the refusal (rp2-5) and ends through csa with m=k4.
B 25832,4,4 Line number 210 and length 139
B 25836,139,16*8,11
b 25975 BASIC line 215
D 25975 #HTML[<code>215 LET la=s: RETURN </code>]
D 25975 The character that was asked is remembered in la.
B 25975,4,4 Line number 215 and length 8
B 25979,8,8
b 25987 BASIC line 600
D 25987 #HTML[<code>600 LET e=o: LET g=n: LET x1=FN x(g): FOR j=x1 TO l STEP -l: IF CODE g$(l,j) THEN NEXT j: LET e=l: RETURN </code>]
D 25987 Lines #LINK(BasicListing#l600)(600)-#LINK(BasicListing#l630)(630) move a character one step left or right; "l" and "r" come here through lines #LINK(BasicListing#l5900)(5900) and #LINK(BasicListing#l5950)(5950).
B 25987,4,4 Line number 600 and length 51
B 25991,51,16*3,3
b 26042 BASIC line 610
D 26042 #HTML[<code>610 LET x2=j-l: LET y=o: LET c$(g,l4)=CHR$ x2: GO TO gm</code>]
D 26042 Sets the new position (j-1) in the character record and redraws the character with gm.
B 26042,4,4 Line number 610 and length 31
B 26046,31,16,15
b 26077 BASIC line 620
D 26077 #HTML[<code>620 LET e=o: LET g=n: LET x1=FN x(g): FOR j=x1+z TO ww: IF CODE g$(l,j) THEN NEXT j: LET e=l: RETURN </code>]
D 26077 Looks for a free place to the right of the character, failing with e=1 if there is none.
B 26077,4,4 Line number 620 and length 51
B 26081,51,16*3,3
b 26132 BASIC line 630
D 26132 #HTML[<code>630 GO TO VAL &quot;610&quot;</code>]
D 26132 Jumps to line #LINK(BasicListing#l610)(610).
B 26132,4,4 Line number 630 and length 8
B 26136,8,8
b 26144 BASIC line 1055
D 26144 #HTML[<code>1055 IF c AND NOT t THEN LET t=c: LET b=t: LET c=o</code>]
D 26144 The verb "go" (code 101). Each verb is handled from line #LINK(BasicListing#l50)(50)*v-4000 (see the #LINK(BasicCommands)(commands page)).
B 26144,4,4 Line number 1055 and length 21
B 26148,21,16,5
b 26169 BASIC line 1057
D 26169 #HTML[<code>1057 IF FN o() OR t&gt;ln THEN GO TO ver</code>]
D 26169 An extra part to the command, or a target above ln, gives the verb error.
B 26169,4,4 Line number 1057 and length 16
B 26173,16,16
b 26189 BASIC line 1060
D 26189 #HTML[<code>1060 LET c=t: LET b=o: IF t&lt;=lc THEN IF FN l(t)&lt;&gt;h THEN LET e=k6: GO TO de</code>]
D 26189 If the target is a character, that character must be in the same location, or error 6 results.
B 26189,4,4 Line number 1060 and length 35
B 26193,35,16*2,3
b 26228 BASIC line 1062
D 26228 #HTML[<code>1062 IF c&gt;=CODE &quot;(&quot; AND c&lt;=CODE &quot;/&quot; THEN LET c=c+CODE &quot;0&quot;: LET t=c</code>]
D 26228 Adds 48 to a target code in the range 40 to 47 (CODE "(" to CODE "/").
B 26228,4,4 Line number 1062 and length 30
B 26232,30,16,14
b 26262 BASIC line 1063
D 26262 #HTML[<code>1063 GO SUB rf: IF e THEN RETURN </code>]
D 26262 Calls rf, the request test (line #LINK(BasicListing#l200)(200): another character may refuse; the player never does), and returns if that failed.
B 26262,4,4 Line number 1063 and length 9
B 26266,9,9
b 26275 BASIC line 1065
D 26275 #HTML[<code>1065 IF t&lt;nn OR t&gt;nw THEN GO TO 1080</code>]
D 26275 Directions are the codes nn to nw; anything else is handled from line #LINK(BasicListing#l1080)(1080).
B 26275,4,4 Line number 1065 and length 23
B 26279,23,16,7
b 26302 BASIC line 1067
D 26302 #HTML[<code>1067 LET dir=t: GO SUB cango: IF e THEN RETURN </code>]
D 26302 Checks that the way is open (cango, line #LINK(BasicListing#l3860)(3860)).
B 26302,4,4 Line number 1067 and length 19
B 26306,19,16,3
b 26325 BASIC line 1070
D 26325 #HTML[<code>1070 GO SUB mnex: IF e THEN RETURN </code>]
D 26325 Finds the next location (mnex).
B 26325,4,4 Line number 1070 and length 11
B 26329,11,11
b 26340 BASIC line 1077
D 26340 #HTML[<code>1077 GO SUB rep: IF s=l THEN LET ph=h: LET h=nx: GO SUB nloc: LET e=l: RETURN </code>]
D 26340 Moves the player to the next location if the player is the one moving; otherwise the character departs.
B 26340,4,4 Line number 1077 and length 35
B 26344,35,16*2,3
b 26379 BASIC line 1078
D 26379 #HTML[<code>1078 LET e=l: GO TO dep</code>]
D 26379 Another character departs towards the next location (dep).
B 26379,4,4 Line number 1078 and length 10
B 26383,10,10
b 26393 BASIC line 1080
D 26393 #HTML[<code>1080 LET x1=FN x(n): LET y=l: IF t&lt;=lc THEN LET x=FN x(t): GO TO 1086</code>]
D 26393 Walking towards a character or an object rather than a direction.
B 26393,4,4 Line number 1080 and length 42
B 26397,42,16*2,10
b 26439 BASIC line 1082
D 26439 #HTML[<code>1082 GO SUB mfi: IF e THEN RETURN </code>]
D 26439 Finds the nearest such object on the floor (mfi).
B 26439,4,4 Line number 1082 and length 10
B 26443,10,10
b 26453 BASIC line 1086
D 26453 #HTML[<code>1086 LET d1=x1&gt;x: LET d1=d1-NOT d1: LET x2=x+d1: LET p=CODE g$(l,x2+l): IF p=n OR NOT p THEN GO TO 1095</code>]
D 26453 Works out the step to take and the free place beside the target.
B 26453,4,4 Line number 1086 and length 64
B 26457,64,16
b 26521 BASIC line 1087
D 26521 #HTML[<code>1087 LET w=x2+l</code>]
D 26521 Starts the search for a free place just past the first step.
B 26521,4,4 Line number 1087 and length 8
B 26525,8,8
b 26533 BASIC line 1088
D 26533 #HTML[<code>1088 LET w=w+d1: IF w&lt;l OR w&gt;ww THEN LET d1=-d1: LET w=w+d1+d1</code>]
D 26533 Moves one place further; at either end of the row the direction is reversed.
B 26533,4,4 Line number 1088 and length 37
B 26537,37,16*2,5
b 26574 BASIC line 1089
D 26574 #HTML[<code>1089 IF CODE g$(l,w) THEN GO TO VAL &quot;1088&quot;</code>]
D 26574 Keeps going while a character stands in the place.
B 26574,4,4 Line number 1089 and length 19
B 26578,19,16,3
b 26597 BASIC line 1090
D 26597 #HTML[<code>1090 LET x2=w-l</code>]
D 26597 The free place found becomes the destination x2.
B 26597,4,4 Line number 1090 and length 8
B 26601,8,8
b 26609 BASIC line 1095
D 26609 #HTML[<code>1095 LET y=o: GO SUB gm: LET x=x2: GO TO mo</code>]
D 26609 Draws the move (gm) and updates the position.
B 26609,4,4 Line number 1095 and length 19
B 26613,19,16,3
b 26632 BASIC line 1102
D 26632 #HTML[<code>1102 IF s&gt;l THEN GO TO rp2-k5</code>]
D 26632 Only the player may offer: any other character is sent to the reply routine.
B 26632,4,4 Line number 1102 and length 13
B 26636,13,13
b 26649 BASIC line 1103
D 26649 #HTML[<code>1103 IF b&lt;=lc AND c&gt;lc THEN LET t=c: LET c=b: LET b=t</code>]
D 26649 Swaps the object and the recipient if they were typed in the other order.
B 26649,4,4 Line number 1103 and length 26
B 26653,26,16,10
b 26679 BASIC line 1104
D 26679 #HTML[<code>1104 IF im OR so THEN GO TO ver</code>]
D 26679 An instrument or a source is not valid with "offer".
B 26679,4,4 Line number 1104 and length 12
B 26683,12,12
b 26695 BASIC line 1105
D 26695 #HTML[<code>1105 LET pt=b: IF NOT neg THEN GO TO VAL &quot;1120&quot;</code>]
D 26695 The object typed is the offered item (pt). With no trade under way (neg=0), line #LINK(BasicListing#l1120)(1120) starts one.
B 26695,4,4 Line number 1105 and length 21
B 26699,21,16,5
b 26720 BASIC line 1107
D 26720 #HTML[<code>1107 IF NOT b THEN GO TO ver</code>]
D 26720 Without an object the sentence is not understood.
B 26720,4,4 Line number 1107 and length 9
B 26724,9,9
b 26733 BASIC line 1109
D 26733 #HTML[<code>1109 IF c AND c&lt;&gt;ven THEN LET e=l: LET x$=&quot;You are dealing with &quot;+FN w$(ven)+&quot;, not &quot;+FN w$(c)+&quot;.&quot;: GO TO pr</code>]
D 26733 When a trade is already under way, the player must keep dealing with the same character.
B 26733,4,4 Line number 1109 and length 75
B 26737,75,16*4,11
b 26812 BASIC line 1110
D 26812 #HTML[<code>1110 IF ex AND ex&lt;&gt;vt THEN LET e=l: LET x$=&quot;You are trying to buy &quot;+FN t$(vt)+&quot;, not &quot;+FN t$(ex)+&quot;.&quot;: GO TO pr</code>]
D 26812 The player must also keep to the same item for the trade.
B 26812,4,4 Line number 1110 and length 77
B 26816,77,16*4,13
b 26893 BASIC line 1115
D 26893 #HTML[<code>1115 GO TO VAL &quot;1130&quot;</code>]
D 26893 A trade is already under way: jump to the price test at line #LINK(BasicListing#l1130)(1130).
B 26893,4,4 Line number 1115 and length 9
B 26897,9,9
b 26906 BASIC line 1120
D 26906 #HTML[<code>1120 IF NOT c THEN GO TO ver</code>]
D 26906 Starting a new trade needs a recipient.
B 26906,4,4 Line number 1120 and length 9
B 26910,9,9
b 26919 BASIC line 1121
D 26919 #HTML[<code>1121 IF NOT ex THEN GO TO VAL &quot;1750&quot;</code>]
D 26919 Without an exchange item this is a plain gift, handled by the "give" code at line #LINK(BasicListing#l1752)(1750).
B 26919,4,4 Line number 1121 and length 14
B 26923,14,14
b 26937 BASIC line 1122
D 26937 #HTML[<code>1122 LET ven=c: LET vt=ex: IF vt=mt THEN LET e=l: LET x$=&quot;You can&&#35;x27;t buy money.&quot;: GO TO pr</code>]
D 26937 Money cannot be bought.
B 26937,4,4 Line number 1122 and length 57
B 26941,57,16*3,9
b 26998 BASIC line 1126
D 26998 #HTML[<code>1126 IF ven&gt;lc OR vt&lt;=lc THEN LET x$=&quot;Don&&#35;x27;t be silly.&quot;: LET e=l: GO TO pr</code>]
D 26998 Only objects can be bought, from characters.
B 26998,4,4 Line number 1126 and length 45
B 27002,45,16*2,13
b 27047 BASIC line 1127
D 27047 #HTML[<code>1127 IF FN l(ven)&lt;&gt;h THEN LET t=ven: LET e=k6: GO TO de</code>]
D 27047 The seller must be in the same location.
B 27047,4,4 Line number 1127 and length 28
B 27051,28,16,12
b 27079 BASIC line 1128
D 27079 #HTML[<code>1128 IF NOT FN a(ven,vt) THEN LET n=ven: LET t=vt: LET e=k3: GO TO de</code>]
D 27079 The seller must hold the item.
B 27079,4,4 Line number 1128 and length 36
B 27083,36,16*2,4
b 27119 BASIC line 1129
D 27119 #HTML[<code>1129 LET la=ven: LET f=FN f(l,ven): LET vtv=FN j(vt)*(l+f/ww): IF RND*f&gt;k9 THEN LET e=l: LET neg=o: LET x$=FN w$(ven)+&quot; refuses to sell.&quot;: GO TO pr</code>]
D 27119 The price is the value of the item, raised by a factor that grows with f (see FN f). A random test can make the seller refuse, and a refusal is more likely when f is larger.
B 27119,4,4 Line number 1129 and length 99
B 27123,99,16*6,3
b 27222 BASIC line 1130
D 27222 #HTML[<code>1130 LET neg=l: LET ptv=o: IF pt THEN LET ptv=FN j(pt): IF pt=mt THEN LET ptv=ca</code>]
D 27222 Works out the value of what the player offered, using the amount when money is offered.
B 27222,4,4 Line number 1130 and length 45
B 27226,45,16*2,13
b 27271 BASIC line 1131
D 27271 #HTML[<code>1131 IF NOT pt THEN LET x$=&quot;You must offer something.&quot;: LET e=l: GO TO pr</code>]
D 27271 Nothing was offered.
B 27271,4,4 Line number 1131 and length 46
B 27275,46,16*2,14
b 27321 BASIC line 1132
D 27321 #HTML[<code>1132 IF ptv&lt;vtv THEN LET e=l: LET x$=FN w$(ven)+&quot; says: &quot;+FN t$(pt)+&quot; is not enough&quot;: GO TO np</code>]
D 27321 The offer is lower than the price, so the seller says it is not enough.
B 27321,4,4 Line number 1132 and length 66
B 27325,66,16*4,2
b 27391 BASIC line 1135
D 27391 #HTML[<code>1135 LET x$=FN w$(ven)+&quot; accepts.&quot;: LET neg=o: GO SUB pr: GO SUB v0: LET s=l: LET b=pt: LET c=ven: LET ca=ptv: LET v=CODE &quot;s&quot;: GO SUB dov: IF e THEN RETURN </code>]
D 27391 The offer is accepted: the offered item goes to the seller through verb 115 ("give").
B 27391,4,4 Line number 1135 and length 84
B 27395,84,16*5,4
b 27479 BASIC line 1140
D 27479 #HTML[<code>1140 LET v=CODE &quot;s&quot;: LET s=ven: LET b=vt: LET ca=vtv: LET c=l: GO SUB dov: IF e THEN LET ep=o: LET v=CODE &quot;s&quot;: LET s=ven: LET c=l: LET b=pt: LET ca=ptv: GO SUB dov: LET ep=l: RETURN </code>]
D 27479 The bought item goes to the player; if that fails the first transfer is reversed.
B 27479,4,4 Line number 1140 and length 95
B 27483,95,16*5,15
b 27578 BASIC line 1145
D 27578 #HTML[<code>1145 RETURN </code>]
D 27578 End of the subroutine.
B 27578,4,4 Line number 1145 and length 2
B 27582,2,2
b 27584 BASIC line 1201
D 27584 #HTML[<code>1201 LET v$=&quot;get&quot;: LET gr=gget</code>]
D 27584 The verbs "get" and "take" share this code; the graphics routine is gget.
B 27584,4,4 Line number 1201 and length 19
B 27588,19,16,3
b 27607 BASIC line 1202
D 27607 #HTML[<code>1202 IF so AND so=ct THEN IF NOT op THEN LET e=l: LET x$=FN t$(ct)+&quot; is shut&quot;: GO TO np</code>]
D 27607 A container that is shut cannot be reached.
B 27607,4,4 Line number 1202 and length 47
B 27611,47,16*2,15
b 27658 BASIC line 1203
D 27658 #HTML[<code>1203 IF so=ct THEN LET so=o</code>]
D 27658 The container is no longer the source.
B 27658,4,4 Line number 1203 and length 13
B 27662,13,13
b 27675 BASIC line 1204
D 27675 #HTML[<code>1204 IF FN o() THEN GO TO ver</code>]
D 27675 Wrong sentence structure gives the verb error.
B 27675,4,4 Line number 1204 and length 11
B 27679,11,11
b 27690 BASIC line 1205
D 27690 #HTML[<code>1205 IF t&lt;=lc THEN LET e=l7: GO TO de</code>]
D 27690 A character cannot be picked up.
B 27690,4,4 Line number 1205 and length 16
B 27694,16,16
b 27710 BASIC line 1206
D 27710 #HTML[<code>1206 GO SUB rf: IF e THEN RETURN </code>]
D 27710 Calls rf and returns if that failed.
B 27710,4,4 Line number 1206 and length 9
B 27714,9,9
b 27723 BASIC line 1209
D 27723 #HTML[<code>1209 IF t=mt THEN GO TO VAL &quot;1231&quot;</code>]
D 27723 Money is handled from line #LINK(BasicListing#l1231)(1231).
B 27723,4,4 Line number 1209 and length 15
B 27727,15,15
b 27742 BASIC line 1210
D 27742 #HTML[<code>1210 GO SUB mfi: IF e THEN RETURN </code>]
D 27742 Finds the nearest such object (mfi).
B 27742,4,4 Line number 1210 and length 10
B 27746,10,10
b 27756 BASIC line 1212
D 27756 #HTML[<code>1212 LET n1=n: LET n=CODE g$(l,x+l): IF n AND n&lt;&gt;n1 THEN GO SUB VAL &quot;600&quot;: IF e THEN GO SUB VAL &quot;620&quot;</code>]
D 27756 If another character stands on the object, the character is pushed aside.
B 27756,4,4 Line number 1212 and length 47
B 27760,47,16*2,15
b 27807 BASIC line 1213
D 27807 #HTML[<code>1213 LET n=n1: LET g=n: LET w=x: LET x1=FN x(n): LET d1=(x1&lt;w)-(x1&gt;w): LET x2=w-d1: IF d&gt;l AND CODE g$(l,x2+l) THEN LET x2=w</code>]
D 27807 Works out where the player must stand to reach the object.
B 27807,4,4 Line number 1213 and length 76
B 27811,76,16*4,12
b 27887 BASIC line 1214
D 27887 #HTML[<code>1214 LET y=o: GO SUB gm: LET x=x2: GO SUB mo</code>]
D 27887 Draws the walk to the object.
B 27887,4,4 Line number 1214 and length 19
B 27891,19,16,3
b 27910 BASIC line 1216
D 27910 #HTML[<code>1216 IF x=w THEN GO TO VAL &quot;1240&quot;</code>]
D 27910 If the player is already at the object, goes to line #LINK(BasicListing#l1240)(1240).
B 27910,4,4 Line number 1216 and length 14
B 27914,14,14
b 27928 BASIC line 1220
D 27928 #HTML[<code>1220 IF (x&lt;w)&lt;&gt;d(n) THEN GO SUB gturn</code>]
D 27928 Turns to face the object if needed.
B 27928,4,4 Line number 1220 and length 19
B 27932,19,16,3
b 27951 BASIC line 1222
D 27951 #HTML[<code>1222 LET x=w: IF in THEN LET x=con</code>]
D 27951 When the object is in a container, the position is that of the container.
B 27951,4,4 Line number 1222 and length 16
B 27955,16,16
b 27971 BASIC line 1225
D 27971 #HTML[<code>1225 GO SUB mget: IF v$=&quot;get&quot; THEN GO SUB bput: IF e THEN GO SUB mput: LET e=l: RETURN </code>]
D 27971 Takes the object off the floor (mget) and gives it to the player (bput), undoing the first step if that fails.
B 27971,4,4 Line number 1225 and length 38
B 27975,38,16*2,6
b 28013 BASIC line 1226
D 28013 #HTML[<code>1226 LET x=w: LET y=o: IF in THEN LET z$=g$(z,x+l): LET g=t: LET d=o: GO SUB gp</code>]
D 28013 Redraws object t at x.
B 28013,4,4 Line number 1226 and length 42
B 28017,42,16*2,10
b 28059 BASIC line 1227
D 28059 #HTML[<code>1227 LET x=x2: LET g=n: GO SUB gr: IF in THEN LET g$(z,w+l)=z$</code>]
D 28059 Carries out the graphics routine for the verb (gr).
B 28059,4,4 Line number 1227 and length 33
B 28063,33,16*2,1
b 28096 BASIC line 1228
D 28096 #HTML[<code>1228 RETURN </code>]
D 28096 End of the subroutine.
B 28096,4,4 Line number 1228 and length 2
B 28100,2,2
b 28102 BASIC line 1231
D 28102 #HTML[<code>1231 LET m=ca: GO SUB moms: IF e THEN RETURN </code>]
D 28102 Picks up money from the floor (moms) and adds it to the player (moba).
B 28102,4,4 Line number 1231 and length 17
B 28106,17,16,1
b 28123 BASIC line 1232
D 28123 #HTML[<code>1232 GO TO moba</code>]
D 28123 Gives the money to the player (moba).
B 28123,4,4 Line number 1232 and length 6
B 28127,6,6
b 28133 BASIC line 1240
D 28133 #HTML[<code>1240 IF in THEN LET x=con</code>]
D 28133 The player is already beside the object.
B 28133,4,4 Line number 1240 and length 11
B 28137,11,11
b 28148 BASIC line 1241
D 28148 #HTML[<code>1241 GO SUB mget: IF v$=&quot;get&quot; THEN GO SUB bput: IF e THEN GO SUB mput: LET e=l: RETURN </code>]
D 28148 Takes the object off the floor and gives it to the player.
B 28148,4,4 Line number 1241 and length 38
B 28152,38,16*2,6
b 28190 BASIC line 1242
D 28190 #HTML[<code>1242 LET x=w: LET y=o: LET g=t: IF in THEN LET z$=g$(z,x+l): LET g=t: LET d=o: GO SUB gp</code>]
D 28190 Redraws the player.
B 28190,4,4 Line number 1242 and length 47
B 28194,47,16*2,15
b 28241 BASIC line 1243
D 28241 #HTML[<code>1243 LET p=x+d(n)-NOT d(n): LET p=p+(p&lt;o)*ww: LET d=CODE g$(z,x+l,z): GO SUB gp: LET x$=CHR$ z+CHR$ g+CHR$ p+CHR$ o+CHR$ d: GO SUB gx</code>]
D 28241 Builds the graphics command for the player and draws it.
B 28241,4,4 Line number 1243 and length 73
B 28245,73,16*4,9
b 28318 BASIC line 1244
D 28318 #HTML[<code>1244 IF in THEN LET g$(z,x+l)=z$</code>]
D 28318 Restores the container contents.
B 28318,4,4 Line number 1244 and length 18
B 28322,18,16,2
b 28340 BASIC line 1247
D 28340 #HTML[<code>1247 IF v$=&quot;get&quot; THEN LET x$=CHR$ k7+CHR$ n+CHR$ t+CHR$ x+CHR$ o+CHR$ d: GO TO gx</code>]
D 28340 The graphics command for picking up (command 7).
B 28340,4,4 Line number 1247 and length 37
B 28344,37,16*2,5
b 28381 BASIC line 1249
D 28381 #HTML[<code>1249 LET x$=CHR$ (k6-(v$=&quot;eat&quot;))+CHR$ n+CHR$ x+CHR$ o+CHR$ d: GO TO gx</code>]
D 28381 The graphics command for eating (5) or drinking (6).
B 28381,4,4 Line number 1249 and length 37
B 28385,37,16*2,5
b 28422 BASIC line 1351
D 28422 #HTML[<code>1351 IF NOT b OR so OR c OR ex THEN GO TO ver</code>]
D 28422 The fight verbs "hit", "attack" and "kill" share this code: only a character can be the target.
B 28422,4,4 Line number 1351 and length 17
B 28426,17,16,1
b 28443 BASIC line 1352
D 28443 #HTML[<code>1352 IF b&gt;lc THEN GO TO ver</code>]
D 28443 The target must be a character.
B 28443,4,4 Line number 1352 and length 11
B 28447,11,11
b 28458 BASIC line 1353
D 28458 #HTML[<code>1353 IF FN l(b)&lt;&gt;h THEN LET t=b: LET e=k6: GO TO de</code>]
D 28458 The target must be in the same location.
B 28458,4,4 Line number 1353 and length 24
B 28462,24,16,8
b 28486 BASIC line 1354
D 28486 #HTML[<code>1354 IF im THEN IF NOT FN a(n,im) THEN LET t=im: LET e=k3: GO TO de</code>]
D 28486 An instrument that the attacker does not hold gives error 3.
B 28486,4,4 Line number 1354 and length 31
B 28490,31,16,15
b 28521 BASIC line 1355
D 28521 #HTML[<code>1355 LET v=CODE &quot;j&quot;: GO SUB rf: IF e THEN RETURN </code>]
D 28521 Calls rf and returns if that failed.
B 28521,4,4 Line number 1355 and length 17
B 28525,17,16,1
b 28542 BASIC line 1356
D 28542 #HTML[<code>1356 IF ll=l THEN GO SUB rep: IF RND&lt;l/z THEN LET d=FN g(b)&lt;k8: LET d=d-NOT d: LET x=d*l6+CODE c$(s,l7): IF x AND x&lt;CODE &quot; COPY &quot; THEN LET c$(s,l7)=CHR$ x</code>]
D 28542 When the attacker is the player (ll=1), the action is announced (rep prints the sentence, such as "You attack Loki."). Then, by a random chance, the high nibble of field 17 of the attacker's record moves by one: up if FN g(b) is below k8, and down otherwise.
B 28542,4,4 Line number 1356 and length 79
B 28546,79,16*4,15
b 28625 BASIC line 1360
D 28625 #HTML[<code>1360 LET a$=&quot;&quot;: GO SUB gap: IF NOT CODE c$(s) OR NOT CODE c$(b) OR p$(s)&gt;&quot;9&quot; OR p$(b)&gt;&quot;9&quot; THEN GO SUB VAL &quot;4600&quot;</code>]
D 28625 Prepares the fight with gap, which puts the two fighters two places apart, facing each other. The attacker then steps next to the defender (line #LINK(BasicListing#l4610)(4600)) if either fighter has an empty weapon slot (a zero first byte in its c$ record) or a p$ record above "9" (Gore, Raven, Nidhog and Nasher). The step changes only the picture.
B 28625,4,4 Line number 1360 and length 58
B 28629,58,16*3,10
b 28687 BASIC line 1362
D 28687 #HTML[<code>1362 LET y$=&quot;(w&gt;o)*40+(w&gt;66)*40&quot;: LET w=im: LET sa=FN k(s)+VAL y$: LET w=CODE c$(b): LET sd=FN k(b)+VAL y$: LET x=b: LET y=o: IF sa&lt;sd THEN LET x=s</code>]
D 28687 The attack strength sa and the defence strength sd are each the strength of the character, plus 40 if w is not 0, and another 40 if w is above 66. For the attacker, w is the instrument. For the defender, it is the first byte of its record.
B 28687,4,4 Line number 1362 and length 91
B 28691,91,16*5,11
b 28782 BASIC line 1363
D 28782 #HTML[<code>1363 IF CODE c$(x,z) THEN LET y=y+ww</code>]
D 28782 The weaker side (x) gets y increased by ww when the second byte of its record is not 0.
B 28782,4,4 Line number 1363 and length 18
B 28786,18,16,2
b 28804 BASIC line 1364
D 28804 #HTML[<code>1364 IF CODE c$(x,k3) THEN LET y=y+ww+ww</code>]
D 28804 It gets a further 2*ww when the third byte of its record is not 0.
B 28804,4,4 Line number 1364 and length 22
B 28808,22,16,6
b 28830 BASIC line 1365
D 28830 #HTML[<code>1365 IF NOT CODE c$(x) THEN GO TO VAL &quot;1368&quot;</code>]
D 28830 A zero first byte skips the bonus.
B 28830,4,4 Line number 1365 and length 18
B 28834,18,16,2
b 28852 BASIC line 1366
D 28852 #HTML[<code>1366 IF x=s THEN LET sa=sa+y</code>]
D 28852 The attacker adds the bonus to its attack strength.
B 28852,4,4 Line number 1366 and length 14
B 28856,14,14
b 28870 BASIC line 1367
D 28870 #HTML[<code>1367 IF x=b THEN LET sd=sd+y</code>]
D 28870 The defender adds the bonus to its defending strength.
B 28870,4,4 Line number 1367 and length 14
B 28874,14,14
b 28888 BASIC line 1370
D 28888 #HTML[<code>1370 FOR r=l TO z+(RND&gt;l/z): LET n=s: GO SUB VAL &quot;1380&quot;: LET n=b: GO SUB VAL &quot;1380&quot;: NEXT r: LET w=s: LET d=b: IF sa&lt;sd THEN LET w=d: LET d=s</code>]
D 28888 Draws one or two rounds of blows (line #LINK(BasicListing#l1380)(1380)) for each fighter, chosen at random. The winner is then w and the loser d.
B 28888,4,4 Line number 1370 and length 73
B 28892,73,16*4,9
b 28965 BASIC line 1372
D 28965 #HTML[<code>1372 LET m=ABS (sa-sd): IF m&lt;z0 THEN LET m=ww: LET n=w: GO SUB css: LET n=d: GO SUB css: LET x$=&quot;The fight is drawn.&quot;: LET s=n: GO SUB pr: GO SUB gturn: GO SUB VAL &quot;4600&quot;: GO SUB VAL &quot;4600&quot;: LET e=l: RETURN </code>]
D 28965 If sa and sd differ by less than z0, the fight is drawn: both lose ww strength and "The fight is drawn." is printed.
B 28965,4,4 Line number 1372 and length 111
B 28969,111,16*6,15
b 29080 BASIC line 1374
D 29080 #HTML[<code>1374 IF d&gt;l AND m&lt;ww+ww THEN LET n=w: LET m=ww: GO SUB css: LET n=d: LET m=ww+ww: GO SUB css: LET x$=FN v$(w,&quot;defeat&quot;)+&quot; &quot;+FN w$(d): GO SUB np: LET e=l: GO TO VAL &quot;4110&quot;</code>]
D 29080 When the loser is not the player and the difference is small, the winner loses ww and the loser loses twice ww. The message says that the winner defeats the loser, and the loser is sent away (line #LINK(BasicListing#l4110)(4110)).
B 29080,4,4 Line number 1374 and length 97
B 29084,97,16*6,1
b 29181 BASIC line 1376
D 29181 #HTML[<code>1376 LET m=ww: LET n=w: GO SUB css: LET n=d: LET x$=FN v$(w,&quot;kill&quot;)+&quot; &quot;+FN w$(d): GO SUB np: LET e=l: GO TO VAL &quot;5615&quot;</code>]
D 29181 Otherwise the winner loses ww, the message says that the winner kills the loser, and the loser dies (line #LINK(BasicListing#l5615)(5615)).
B 29181,4,4 Line number 1376 and length 68
B 29185,68,16*4,4
b 29253 BASIC line 1380
D 29253 #HTML[<code>1380 LET x=FN x(n): LET g=n: LET x$=CHR$ l1+CHR$ g+CHR$ FN r(k3)+CHR$ x: GO SUB gx: LET y$=CHR$ z+CHR$ n+CHR$ x+CHR$ o+CHR$ d(n): LET x$=y$: GO SUB gx: LET x1=x: LET x=x+d(n)-NOT d(n): LET y$(k3)=CHR$ x: LET x$=y$: GO SUB gx: GO SUB garmd: BEEP .01,o: GO SUB garmo: LET x$=y$: GO SUB gx: LET x=x1: LET y$(k3)=CHR$ x: LET x$=y$: GO SUB gx</code>]
D 29253 Draws one blow of the fight with graphics command 11.
B 29253,4,4 Line number 1380 and length 183
B 29257,183,16*11,7
b 29440 BASIC line 1390
D 29440 #HTML[<code>1390 RETURN </code>]
D 29440 End of the subroutine.
B 29440,4,4 Line number 1390 and length 2
B 29444,2,2
b 29446 BASIC line 1402
D 29446 #HTML[<code>1402 IF FN o() THEN GO TO ver</code>]
D 29446 Verb "drop": the sentence must have only an object.
B 29446,4,4 Line number 1402 and length 11
B 29450,11,11
b 29461 BASIC line 1403
D 29461 #HTML[<code>1403 GO SUB rf: IF e THEN RETURN </code>]
D 29461 Calls rf and returns if that failed.
B 29461,4,4 Line number 1403 and length 9
B 29465,9,9
b 29474 BASIC line 1405
D 29474 #HTML[<code>1405 IF t=mt THEN GO TO VAL &quot;1430&quot;</code>]
D 29474 Money is handled from line #LINK(BasicListing#l1430)(1430).
B 29474,4,4 Line number 1405 and length 15
B 29478,15,15
b 29493 BASIC line 1410
D 29493 #HTML[<code>1410 GO SUB bget: IF e THEN RETURN </code>]
D 29493 Takes the object from the character (bget).
B 29493,4,4 Line number 1410 and length 11
B 29497,11,11
b 29508 BASIC line 1411
D 29508 #HTML[<code>1411 LET y=o</code>]
D 29508 The y position is the ground.
B 29508,4,4 Line number 1411 and length 5
B 29512,5,5
b 29517 BASIC line 1412
D 29517 #HTML[<code>1412 LET d1=d(n)-NOT d(n): LET w=FN x(n)+d1: IF w&lt;l OR w&gt;ww-z THEN GO SUB gturn: GO TO VAL &quot;1412&quot;</code>]
D 29517 Works out the place in front of the character. A place too near the edge makes the character turn (gturn) and try again.
B 29517,4,4 Line number 1412 and length 55
B 29521,55,16*3,7
b 29576 BASIC line 1413
D 29576 #HTML[<code>1413 IF NOT CODE g$(z,w+l) THEN GO TO VAL &quot;1418&quot;</code>]
D 29576 If that place holds no object, it is used (line #LINK(BasicListing#l1418)(1418)).
B 29576,4,4 Line number 1413 and length 22
B 29580,22,16,6
b 29602 BASIC line 1414
D 29602 #HTML[<code>1414 LET w=w+l</code>]
D 29602 Otherwise the search moves along the floor.
B 29602,4,4 Line number 1414 and length 7
B 29606,7,7
b 29613 BASIC line 1415
D 29613 #HTML[<code>1415 LET w=w+d1: IF w&lt;l OR w&gt;ww THEN LET d1=-d1: LET w=w+d1+d1</code>]
D 29613 Moves along the floor, bouncing off the ends.
B 29613,4,4 Line number 1415 and length 37
B 29617,37,16*2,5
b 29654 BASIC line 1416
D 29654 #HTML[<code>1416 IF CODE g$(z,w) OR CODE g$(l,w-d1) THEN GO TO VAL &quot;1415&quot;</code>]
D 29654 Skips places that already hold an object or a character.
B 29654,4,4 Line number 1416 and length 31
B 29658,31,16,15
b 29689 BASIC line 1417
D 29689 #HTML[<code>1417 LET w=w-l: LET x1=FN x(n): LET x2=w-d1: GO SUB gm: LET x=x2: GO SUB mo</code>]
D 29689 Walks the character to the place beside the free one.
B 29689,4,4 Line number 1417 and length 40
B 29693,40,16*2,8
b 29733 BASIC line 1418
D 29733 #HTML[<code>1418 LET x=FN x(n): LET d=d(n): GO SUB gdrop: LET x=w: GO TO mput</code>]
D 29733 Draws the drop (gdrop) and places the object on the floor (mput).
B 29733,4,4 Line number 1418 and length 35
B 29737,35,16*2,3
b 29772 BASIC line 1430
D 29772 #HTML[<code>1430 LET m=ca: GO SUB mobs: IF e THEN RETURN </code>]
D 29772 Puts money on the floor (mobs takes it from the character).
B 29772,4,4 Line number 1430 and length 17
B 29776,17,16,1
b 29793 BASIC line 1435
D 29793 #HTML[<code>1435 GO TO moma</code>]
D 29793 Adds the money to the floor (moma).
B 29793,4,4 Line number 1435 and length 6
B 29797,6,6
b 29803 BASIC line 1452
D 29803 #HTML[<code>1452 GO SUB VAL &quot;1455&quot;: IF NOT e AND c&lt;=lc THEN LET v=CODE &quot;j&quot;: LET b=s: LET s=c: LET c=o: LET im=CODE c$(s): GO SUB rep: GO TO VAL &quot;1350&quot;</code>]
D 29803 Verb "throw": runs the throw (line #LINK(BasicListing#l1455)(1455)). If it hit a character, that character hits back. It becomes the attacker, the thrower becomes the target, and the fight starts at line #LINK(BasicListing#l1351)(1350).
B 29803,4,4 Line number 1452 and length 66
B 29807,66,16*4,2
b 29873 BASIC line 1454
D 29873 #HTML[<code>1454 RETURN </code>]
D 29873 End of the subroutine.
B 29873,4,4 Line number 1454 and length 2
B 29877,2,2
b 29879 BASIC line 1455
D 29879 #HTML[<code>1455 IF NOT b OR NOT c OR im OR so OR ex OR c=mt OR b=mt THEN GO TO ver</code>]
D 29879 The sentence needs an object and a target, and no extras.
B 29879,4,4 Line number 1455 and length 31
B 29883,31,16,15
b 29914 BASIC line 1460
D 29914 #HTML[<code>1460 GO SUB bget: IF e THEN RETURN </code>]
D 29914 Takes the object from the thrower.
B 29914,4,4 Line number 1460 and length 11
B 29918,11,11
b 29929 BASIC line 1462
D 29929 #HTML[<code>1462 IF c&lt;=lc THEN IF FN l(c)&lt;&gt;h THEN GO SUB bput: LET e=k6: LET t=c: GO TO de</code>]
D 29929 The target character must be present.
B 29929,4,4 Line number 1462 and length 36
B 29933,36,16*2,4
b 29969 BASIC line 1463
D 29969 #HTML[<code>1463 GO SUB rf: IF e THEN RETURN </code>]
D 29969 Calls rf.
B 29969,4,4 Line number 1463 and length 9
B 29973,9,9
b 29982 BASIC line 1464
D 29982 #HTML[<code>1464 IF c&lt;=lc THEN LET x=FN x(c)</code>]
D 29982 The target position.
B 29982,4,4 Line number 1464 and length 15
B 29986,15,15
b 30001 BASIC line 1465
D 30001 #HTML[<code>1465 IF c&gt;lc THEN LET t=c: GO SUB mfi: IF e THEN RETURN </code>]
D 30001 An object target is found on the floor.
B 30001,4,4 Line number 1465 and length 21
B 30005,21,16,5
b 30026 BASIC line 1471
D 30026 #HTML[<code>1471 LET x1=FN x(n): LET x2=x: IF (x1&lt;x2)&lt;&gt;d(n) THEN GO SUB gturn</code>]
D 30026 Turns the thrower to face the target.
B 30026,4,4 Line number 1471 and length 37
B 30030,37,16*2,5
b 30067 BASIC line 1472
D 30067 #HTML[<code>1472 LET m=VAL &quot;(b=67 OR b=69)*10+(b=63 OR b=64)*20+(b=66)*30+(b=87)*40&quot;: IF NOT m THEN LET m=z</code>]
D 30067 The damage depends on the object thrown (axes, swords, lightning and fireballs have different values).
B 30067,4,4 Line number 1472 and length 65
B 30071,65,16*4,1
b 30136 BASIC line 1473
D 30136 #HTML[<code>1473 IF c&lt;=lc THEN LET n=c: GO SUB css</code>]
D 30136 A character target loses strength (css).
B 30136,4,4 Line number 1473 and length 16
B 30140,16,16
b 30156 BASIC line 1475
D 30156 #HTML[<code>1475 IF b=CODE &quot;B&quot; OR b=CODE &quot;W&quot; THEN LET w=b=CODE &quot;B&quot;: GO TO gfire</code>]
D 30156 Lightning (B) and fireball (W) go to the fire routine.
B 30156,4,4 Line number 1475 and length 32
B 30160,32,16
b 30192 BASIC line 1482
D 30192 #HTML[<code>1482 IF ABS (x2-x1)&lt;z THEN LET x$=FN i$(s)+&quot; too close to throw &quot;+FN t$(b): LET e=l: GO TO np</code>]
D 30192 A target that is too close cannot be thrown at.
B 30192,4,4 Line number 1482 and length 62
B 30196,62,16*3,14
b 30258 BASIC line 1484
D 30258 #HTML[<code>1484 LET x=x1: LET d=(x&lt;x2)-(x&gt;x2): LET x1=x1+d: LET d=d&gt;o: LET y=l: LET t=b: GO SUB gdrop: LET g=t: IF NOT CODE g$(z,x2+l) THEN GO SUB gm: BEEP l/l0,-l0: LET x=x2: GO SUB gp: LET y=o: GO SUB gp: GO TO mput</code>]
D 30258 The object flies and lands (gdrop).
B 30258,4,4 Line number 1484 and length 114
B 30262,114,16*7,2
b 30376 BASIC line 1486
D 30376 #HTML[<code>1486 LET a=d-NOT d: LET w=x2+l</code>]
D 30376 Looks along the floor for a place for the object to land.
B 30376,4,4 Line number 1486 and length 16
B 30380,16,16
b 30396 BASIC line 1487
D 30396 #HTML[<code>1487 LET w=w+a: IF w&gt;ww OR NOT w THEN LET a=-a-SGN a: GO TO VAL &quot;1487&quot;</code>]
D 30396 Moves along, bouncing off the ends.
B 30396,4,4 Line number 1487 and length 34
B 30400,34,16*2,2
b 30434 BASIC line 1488
D 30434 #HTML[<code>1488 IF CODE g$(z,w) THEN LET a=-a-SGN a: GO TO VAL &quot;1487&quot;</code>]
D 30434 Skips places that are already occupied.
B 30434,4,4 Line number 1488 and length 28
B 30438,28,16,12
b 30466 BASIC line 1495
D 30466 #HTML[<code>1495 LET w=w-l: LET d=x2&lt;w: LET z$=g$(z,x2+l): GO SUB gm: BEEP l/l0,-l0: LET x1=x2: LET x2=w: GO SUB gm: LET g$(z,x1+l)=z$: LET x=x2: GO SUB gp: LET y=o: GO SUB gp: GO TO mput</code>]
D 30466 Moves the thrown object to the free place with gm and a beep, redraws it and puts it on the floor (mput).
B 30466,4,4 Line number 1495 and length 101
B 30470,101,16*6,5
b 30571 BASIC line 1505
D 30571 #HTML[<code>1505 IF FN z() THEN GO TO ver</code>]
D 30571 Verb "jump": the sentence must have no other parts.
B 30571,4,4 Line number 1505 and length 11
B 30575,11,11
b 30586 BASIC line 1510
D 30586 #HTML[<code>1510 LET t=CODE &quot;U&quot;: IF NOT FN a(n,t) THEN LET e=k3: GO TO de</code>]
D 30586 The character must hold the object with code U.
B 30586,4,4 Line number 1510 and length 28
B 30590,28,16,12
b 30618 BASIC line 1512
D 30618 #HTML[<code>1512 GO SUB rf: IF e THEN RETURN </code>]
D 30618 Calls rf.
B 30618,4,4 Line number 1512 and length 9
B 30622,9,9
b 30631 BASIC line 1515
D 30631 #HTML[<code>1515 IF NOT wh THEN LET e=l: LET x$=&quot;There is no ringway here.&quot;: GO TO pr</code>]
D 30631 There must be a ringway in this location.
B 30631,4,4 Line number 1515 and length 46
B 30635,46,16*2,14
b 30681 BASIC line 1520
D 30681 #HTML[<code>1520 LET nx=wh: GO TO VAL &quot;1077&quot;</code>]
D 30681 Moves through the ringway like a normal move (line #LINK(BasicListing#l1077)(1077)).
B 30681,4,4 Line number 1520 and length 16
B 30685,16,16
b 30701 BASIC line 1605
D 30701 #HTML[<code>1605 IF NOT b OR NOT c OR im OR so OR ex THEN GO TO ver</code>]
D 30701 Verb "put": needs an object and a container, and no extras.
B 30701,4,4 Line number 1605 and length 21
B 30705,21,16,5
b 30726 BASIC line 1610
D 30726 #HTML[<code>1610 IF c&lt;&gt;CODE &quot;D&quot; AND c&lt;&gt;CODE &quot;I&quot; THEN LET e=k5: GO TO de</code>]
D 30726 The container must have one of the two container codes (68 and 73).
B 30726,4,4 Line number 1610 and length 25
B 30730,25,16,9
b 30755 BASIC line 1612
D 30755 #HTML[<code>1612 IF b&lt;=lc OR b=mt THEN LET e=l7: GO TO de</code>]
D 30755 Characters and money cannot be put in a container.
B 30755,4,4 Line number 1612 and length 21
B 30759,21,16,5
b 30780 BASIC line 1613
D 30780 #HTML[<code>1613 IF ct AND NOT op THEN LET x$=FN t$(c)+&quot; is shut&quot;: LET e=l: GO TO np</code>]
D 30780 A shut container cannot be used.
B 30780,4,4 Line number 1613 and length 39
B 30784,39,16*2,7
b 30823 BASIC line 1615
D 30823 #HTML[<code>1615 GO SUB rf: IF e THEN RETURN </code>]
D 30823 Calls rf.
B 30823,4,4 Line number 1615 and length 9
B 30827,9,9
b 30836 BASIC line 1616
D 30836 #HTML[<code>1616 IF NOT FN a(n,b) THEN LET e=k3: GO TO de</code>]
D 30836 The character must hold the object.
B 30836,4,4 Line number 1616 and length 20
B 30840,20,16,4
b 30860 BASIC line 1617
D 30860 #HTML[<code>1617 LET t=c: GO SUB VAL &quot;1080&quot;: IF e THEN RETURN </code>]
D 30860 Walks to the container.
B 30860,4,4 Line number 1617 and length 19
B 30864,19,16,3
b 30883 BASIC line 1620
D 30883 #HTML[<code>1620 LET t=b: LET x=con: GO SUB mput: IF e THEN RETURN </code>]
D 30883 Puts the object in the container.
B 30883,4,4 Line number 1620 and length 23
B 30887,23,16,7
b 30910 BASIC line 1625
D 30910 #HTML[<code>1625 GO SUB bget: LET x$=CHR$ k8+CHR$ n+CHR$ t+CHR$ FN x(n)+CHR$ o+CHR$ d(n): GO SUB gx: LET x$=CHR$ z+CHR$ t+CHR$ (FN x(n)+d(n)-NOT d(n))+CHR$ o+CHR$ d(n): GO TO gx</code>]
D 30910 Takes the object off the character and draws the action.
B 30910,4,4 Line number 1625 and length 83
B 30914,83,16*5,3
b 30997 BASIC line 1705
D 30997 #HTML[<code>1705 LET x=CODE &quot;F&quot;: IF NOT t THEN LET t=x: LET b=t</code>]
D 30997 Verb "drink": the object defaults to wine (F).
B 30997,4,4 Line number 1705 and length 22
B 31001,22,16,6
b 31023 BASIC line 1707
D 31023 #HTML[<code>1707 IF t&lt;&gt;x THEN LET e=l7: GO TO de</code>]
D 31023 Only wine can be drunk.
B 31023,4,4 Line number 1707 and length 15
B 31027,15,15
b 31042 BASIC line 1708
D 31042 #HTML[<code>1708 GO SUB rf: IF e THEN RETURN </code>]
D 31042 Calls rf.
B 31042,4,4 Line number 1708 and length 9
B 31046,9,9
b 31055 BASIC line 1710
D 31055 #HTML[<code>1710 IF FN a(n,t) THEN GO SUB bget: LET x=FN x(n): GO TO gdrink</code>]
D 31055 If the character has the wine, it is drunk (gdrink).
B 31055,4,4 Line number 1710 and length 32
B 31059,32,16
b 31091 BASIC line 1715
D 31091 #HTML[<code>1715 LET gr=gdrinkp: LET v$=&quot;drink&quot;: GO TO VAL &quot;1202&quot;</code>]
D 31091 Otherwise it is fetched from a container first.
B 31091,4,4 Line number 1715 and length 33
B 31095,33,16*2,1
b 31128 BASIC line 1752
D 31128 #HTML[<code>1752 IF t&lt;=lc AND c&gt;lc THEN LET t=c: LET c=b: LET b=t</code>]
D 31128 Verb "give": the object and the recipient may be typed in either order.
B 31128,4,4 Line number 1752 and length 26
B 31132,26,16,10
b 31158 BASIC line 1755
D 31158 #HTML[<code>1755 IF NOT b OR NOT c OR b&lt;=lc OR c&gt;lc OR im OR so OR ex THEN GO TO ver</code>]
D 31158 Needs an object and a character as recipient.
B 31158,4,4 Line number 1755 and length 31
B 31162,31,16,15
b 31193 BASIC line 1757
D 31193 #HTML[<code>1757 GO SUB rf: IF e THEN RETURN </code>]
D 31193 Calls rf.
B 31193,4,4 Line number 1757 and length 9
B 31197,9,9
b 31206 BASIC line 1760
D 31206 #HTML[<code>1760 IF t&lt;&gt;mt THEN IF NOT FN a(n,t) THEN LET e=k3: GO TO de</code>]
D 31206 The giver must hold the object, unless it is money.
B 31206,4,4 Line number 1760 and length 26
B 31210,26,16,10
b 31236 BASIC line 1765
D 31236 #HTML[<code>1765 IF FN l(c)&lt;&gt;h THEN LET t=c: LET e=k6: GO TO de</code>]
D 31236 The recipient must be present.
B 31236,4,4 Line number 1765 and length 24
B 31240,24,16,8
b 31264 BASIC line 1770
D 31264 #HTML[<code>1770 LET b2=b: LET b=c: GO SUB gap: LET b=b2</code>]
D 31264 Calls gap with the recipient as the object (b is kept in b2 meanwhile).
B 31264,4,4 Line number 1770 and length 22
B 31268,22,16,6
b 31290 BASIC line 1786
D 31290 #HTML[<code>1786 LET s2=s: LET c2=c: LET c=o: LET v=CODE &quot;l&quot;: GO SUB dov: IF e THEN RETURN </code>]
D 31290 The giver drops the object.
B 31290,4,4 Line number 1786 and length 35
B 31294,35,16*2,3
b 31329 BASIC line 1790
D 31329 #HTML[<code>1790 LET s=c2: LET c=o: LET v=CODE &quot;h&quot;: GO SUB dov: IF e THEN LET e2=ep: LET ep=o: LET s=s2: GO SUB dov: LET ep=e2</code>]
D 31329 The recipient takes it; if that fails, the giver takes it back.
B 31329,4,4 Line number 1790 and length 58
B 31333,58,16*3,10
b 31391 BASIC line 1795
D 31391 #HTML[<code>1795 RETURN </code>]
D 31391 End of the subroutine.
B 31391,4,4 Line number 1795 and length 2
B 31395,2,2
b 31397 BASIC line 1805
D 31397 #HTML[<code>1805 IF s&gt;l THEN GO TO VAL &quot;1820&quot;</code>]
D 31397 When the buyer is not the player, jump to line #LINK(BasicListing#l1820)(1820).
B 31397,4,4 Line number 1805 and length 14
B 31401,14,14
b 31415 BASIC line 1807
D 31415 #HTML[<code>1807 IF im OR c OR NOT b OR NOT so THEN GO TO ver</code>]
D 31415 The player needs an object and a seller; anything else gives the verb error.
B 31415,4,4 Line number 1807 and length 18
B 31419,18,16,2
b 31437 BASIC line 1810
D 31437 #HTML[<code>1810 LET vt=b: LET pt=ex: LET ven=so: GO TO VAL &quot;1125&quot;</code>]
D 31437 Sets up the trade (item, payment, seller) and joins the trade code at line 1125.
B 31437,4,4 Line number 1810 and length 30
B 31441,30,16,14
b 31471 BASIC line 1820
D 31471 #HTML[<code>1820 IF so=me OR NOT so THEN LET so=l</code>]
D 31471 A character that buys defaults to the player as the seller (so=1).
B 31471,4,4 Line number 1820 and length 17
B 31475,17,16,1
b 31492 BASIC line 1824
D 31492 #HTML[<code>1824 GO SUB rf: IF e THEN RETURN </code>]
D 31492 Calls rf.
B 31492,4,4 Line number 1824 and length 9
B 31496,9,9
b 31505 BASIC line 1825
D 31505 #HTML[<code>1825 IF so&gt;l THEN GO TO rp2-k5</code>]
D 31505 Any seller other than the player goes to the reply routine.
B 31505,4,4 Line number 1825 and length 14
B 31509,14,14
b 31523 BASIC line 1827
D 31523 #HTML[<code>1827 IF FN l(s)&lt;&gt;h THEN LET n=s: LET e=k6: GO TO de</code>]
D 31523 The buyer must be present.
B 31523,4,4 Line number 1827 and length 24
B 31527,24,16,8
b 31551 BASIC line 1828
D 31551 #HTML[<code>1828 IF NOT FN a(l,t) THEN LET n=l: LET e=k3: GO TO de</code>]
D 31551 The player must hold the item.
B 31551,4,4 Line number 1828 and length 25
B 31555,25,16,9
b 31580 BASIC line 1829
D 31580 #HTML[<code>1829 LET ven=s: LET vt=mt: LET pt=b: LET ptv=o</code>]
D 31580 Sets up the trade the other way round: the character pays money (vt=mt) for the item (pt=b).
B 31580,4,4 Line number 1829 and length 27
B 31584,27,16,11
b 31611 BASIC line 1830
D 31611 #HTML[<code>1830 LET f=FN f(l,ven): LET vtv=INT (FN j(pt)*(l-f/ww)): GO TO VAL &quot;1135&quot;</code>]
D 31611 The price is the value of the item, reduced by a factor that grows with f.
B 31611,4,4 Line number 1830 and length 46
B 31615,46,16*2,14
b 31661 BASIC line 1856
D 31661 #HTML[<code>1856 IF b&lt;=lc AND c&gt;lc THEN LET b=c: LET c=t: LET t=b</code>]
D 31661 Verb "sell": the object and the buyer may be typed in either order.
B 31661,4,4 Line number 1856 and length 26
B 31665,26,16,10
b 31691 BASIC line 1858
D 31691 #HTML[<code>1858 IF s=c OR b&lt;=lc OR c&gt;lc OR (ex AND ex&lt;=lc) OR im OR so THEN GO TO ver</code>]
D 31691 Checks the parts of the sentence.
B 31691,4,4 Line number 1858 and length 37
B 31695,37,16*2,5
b 31732 BASIC line 1860
D 31732 #HTML[<code>1860 IF s=l THEN LET s=c: LET c=o: LET v=CODE &quot;t&quot;: LET so=l: GO TO VAL &quot;1820&quot;</code>]
D 31732 When the player sells, the command becomes a purchase by the buyer, with the player as the seller (line #LINK(BasicListing#l1820)(1820)).
B 31732,4,4 Line number 1860 and length 38
B 31736,38,16*2,6
b 31774 BASIC line 1865
D 31774 #HTML[<code>1865 IF c AND c&lt;&gt;l THEN GO TO ver</code>]
D 31774 Only the player may be the seller.
B 31774,4,4 Line number 1865 and length 12
B 31778,12,12
b 31790 BASIC line 1867
D 31790 #HTML[<code>1867 GO SUB rf: IF e THEN RETURN </code>]
D 31790 Calls rf.
B 31790,4,4 Line number 1867 and length 9
B 31794,9,9
b 31803 BASIC line 1870
D 31803 #HTML[<code>1870 LET vt=b: LET pt=ex: LET ven=s: GO TO VAL &quot;1125&quot;</code>]
D 31803 Sets up the trade.
B 31803,4,4 Line number 1870 and length 29
B 31807,29,16,13
b 31836 BASIC line 1905
D 31836 #HTML[<code>1905 LET x=CODE &quot;£&quot;: IF NOT t THEN LET t=x: LET b=t</code>]
D 31836 Verb "eat": the object defaults to food (the pound sign).
B 31836,4,4 Line number 1905 and length 22
B 31840,22,16,6
b 31862 BASIC line 1907
D 31862 #HTML[<code>1907 IF t&lt;&gt;x THEN LET e=l7: GO TO de</code>]
D 31862 Only food can be eaten.
B 31862,4,4 Line number 1907 and length 15
B 31866,15,15
b 31881 BASIC line 1908
D 31881 #HTML[<code>1908 GO SUB rf: IF e THEN RETURN </code>]
D 31881 Calls rf.
B 31881,4,4 Line number 1908 and length 9
B 31885,9,9
b 31894 BASIC line 1910
D 31894 #HTML[<code>1910 IF FN a(n,t) THEN GO SUB bget: LET x=FN x(n): GO TO geat</code>]
D 31894 If the character has the food, it is eaten (geat).
B 31894,4,4 Line number 1910 and length 30
B 31898,30,16,14
b 31928 BASIC line 1915
D 31928 #HTML[<code>1915 LET iv=l: LET gr=geatp: LET v$=&quot;eat&quot;: GO TO VAL &quot;1202&quot;</code>]
D 31928 Otherwise it is fetched from a container first.
B 31928,4,4 Line number 1915 and length 35
B 31932,35,16*2,3
b 31967 BASIC line 1920
D 31967 #HTML[<code>1920 RETURN </code>]
D 31967 End of the subroutine.
B 31967,4,4 Line number 1920 and length 2
B 31971,2,2
b 31973 BASIC line 1955
D 31973 #HTML[<code>1955 LET im=CODE &quot;P&quot;: IF NOT FN a(n,im) THEN LET t=im: LET e=k3: GO TO de</code>]
D 31973 Verb "open": the instrument is the object P, which the character must hold.
B 31973,4,4 Line number 1955 and length 36
B 31977,36,16*2,4
b 32013 BASIC line 1960
D 32013 #HTML[<code>1960 LET im=o: IF FN o() THEN GO TO ver</code>]
D 32013 The instrument is cleared before the sentence is checked.
B 32013,4,4 Line number 1960 and length 17
B 32017,17,16,1
b 32034 BASIC line 1965
D 32034 #HTML[<code>1965 IF b&lt;&gt;CODE &quot;D&quot; AND b&lt;&gt;CODE &quot;I&quot; THEN LET e=l7: GO TO de</code>]
D 32034 Only an object with one of the two container codes (68 and 73) can be opened.
B 32034,4,4 Line number 1965 and length 25
B 32038,25,16,9
b 32063 BASIC line 1966
D 32063 #HTML[<code>1966 IF ct&lt;&gt;b THEN LET e=k6: GO TO de</code>]
D 32063 It must be the container of this location.
B 32063,4,4 Line number 1966 and length 16
B 32067,16,16
b 32083 BASIC line 1967
D 32083 #HTML[<code>1967 IF op THEN LET x$=FN t$(b)+&quot; is already open&quot;: LET e=l: GO TO np</code>]
D 32083 It must not be open already.
B 32083,4,4 Line number 1967 and length 43
B 32087,43,16*2,11
b 32130 BASIC line 1968
D 32130 #HTML[<code>1968 GO SUB rf: IF e THEN RETURN </code>]
D 32130 Calls rf.
B 32130,4,4 Line number 1968 and length 9
B 32134,9,9
b 32143 BASIC line 1969
D 32143 #HTML[<code>1969 IF VAL &quot;(35-sp)*6&quot;&gt;FN k(n) THEN LET x$=FN i$(n)+&quot; not strong enough to open &quot;+FN t$(b): LET e=l: GO TO np</code>]
D 32143 The strength of the character must be at least (35-sp)*6 to open it; otherwise the message says it is not strong enough.
B 32143,4,4 Line number 1969 and length 77
B 32147,77,16*4,13
b 32224 BASIC line 1970
D 32224 #HTML[<code>1970 LET op=l: GO SUB VAL &quot;1080&quot;</code>]
D 32224 Marks the container as open and finds it.
B 32224,4,4 Line number 1970 and length 15
B 32228,15,15
b 32243 BASIC line 1980
D 32243 #HTML[<code>1980 LET x$=VAL$ &quot;CHR$ 18+CHR$ ((5+(ct=68)*3+op)*16+INT (cx/z))&quot;: GO SUB gx: LET x$=VAL$ &quot;CHR$ 18+CHR$ ((5+(ct=68)*3+NOT op)*16+INT (cx/z))&quot;: BEEP VAL &quot;.05&quot;,-l5: GO TO gx</code>]
D 32243 Draws the container open or shut with graphics command 18 and plays a short beep.
B 32243,4,4 Line number 1980 and length 105
B 32247,105,16*6,9
b 32352 BASIC line 2002
D 32352 #HTML[<code>2002 LET e=l: IF FN o() OR b&gt;lc THEN GO TO ver</code>]
D 32352 Verb "summon": needs a character as the object, and nothing else.
B 32352,4,4 Line number 2002 and length 21
B 32356,21,16,5
b 32377 BASIC line 2004
D 32377 #HTML[<code>2004 IF s&gt;l THEN GO TO rp2-k5</code>]
D 32377 Only the player may summon.
B 32377,4,4 Line number 2004 and length 13
B 32381,13,13
b 32394 BASIC line 2005
D 32394 #HTML[<code>2005 IF a$=&quot;&quot; OR LEN a$&gt;k6 THEN LET x$=&quot;Sorry..&quot;: GO TO np</code>]
D 32394 The message "Sorry.." is printed if no character other than the player is present (a$ is empty) or if more than k6 are.
B 32394,4,4 Line number 2005 and length 32
B 32398,32,16
b 32430 BASIC line 2010
D 32430 #HTML[<code>2010 GO SUB rep: IF FN l(b)&lt;&gt;h THEN LET n=b: GO TO arr</code>]
D 32430 Builds the reply "You summon X." (rep, line #LINK(BasicListing#l5050)(5050)). There is no request test, so the call is never refused. The summoned character arrives if it is elsewhere.
B 32430,4,4 Line number 2010 and length 24
B 32434,24,16,8
b 32458 BASIC line 2015
D 32458 #HTML[<code>2015 RETURN </code>]
D 32458 End of the subroutine.
B 32458,4,4 Line number 2015 and length 2
B 32462,2,2
b 32464 BASIC line 2102
D 32464 #HTML[<code>2102 IF im AND im&lt;&gt;CODE &quot;P&quot; THEN GO TO ver</code>]
D 32464 Verbs "close" and "shut": only the instrument P is allowed.
B 32464,4,4 Line number 2102 and length 17
B 32468,17,16,1
b 32485 BASIC line 2105
D 32485 #HTML[<code>2105 LET im=o: IF FN o() THEN GO TO ver</code>]
D 32485 The instrument is cleared before the sentence is checked.
B 32485,4,4 Line number 2105 and length 17
B 32489,17,16,1
b 32506 BASIC line 2115
D 32506 #HTML[<code>2115 IF b&lt;&gt;CODE &quot;D&quot; AND b&lt;&gt;CODE &quot;I&quot; THEN LET e=l7: GO TO de</code>]
D 32506 Only an object with one of the two container codes (68 and 73) can be shut.
B 32506,4,4 Line number 2115 and length 25
B 32510,25,16,9
b 32535 BASIC line 2116
D 32535 #HTML[<code>2116 IF ct&lt;&gt;b THEN LET e=k6: GO TO de</code>]
D 32535 It must be the container of this location.
B 32535,4,4 Line number 2116 and length 16
B 32539,16,16
b 32555 BASIC line 2117
D 32555 #HTML[<code>2117 IF NOT op THEN LET x$=FN t$(b)+&quot; is already shut&quot;: LET e=l: GO TO np</code>]
D 32555 It must not be shut already.
B 32555,4,4 Line number 2117 and length 44
B 32559,44,16*2,12
b 32603 BASIC line 2118
D 32603 #HTML[<code>2118 GO SUB rf: IF e THEN RETURN </code>]
D 32603 Calls rf.
B 32603,4,4 Line number 2118 and length 9
B 32607,9,9
b 32616 BASIC line 2120
D 32616 #HTML[<code>2120 LET op=o: GO SUB VAL &quot;1080&quot;: GO TO VAL &quot;1980&quot;</code>]
D 32616 Marks the container as shut and redraws it.
B 32616,4,4 Line number 2120 and length 24
B 32620,24,16,8
b 32644 BASIC line 2125
D 32644 #HTML[<code>2125 RETURN </code>]
D 32644 End of the subroutine.
B 32644,4,4 Line number 2125 and length 2
B 32648,2,2
b 32650 BASIC line 2150
D 32650 #HTML[<code>2150 GO TO VAL &quot;1950&quot;</code>]
D 32650 Verb "unlock": handled by the "open" code.
B 32650,4,4 Line number 2150 and length 9
B 32654,9,9
b 32663 BASIC line 2200
D 32663 #HTML[<code>2200 GO TO VAL &quot;2100&quot;</code>]
D 32663 Verb "lock": handled by the "shut" code.
B 32663,4,4 Line number 2200 and length 9
B 32667,9,9
b 32676 BASIC line 2900
D 32676 #HTML[<code>2900 LET e=l: LET x$=&quot;This doesn&&#35;x27;t make sense:-&quot;: GO SUB pr: GO TO rep</code>]
D 32676 The reply to a sentence that the verb handler cannot use (ver).
B 32676,4,4 Line number 2900 and length 46
B 32680,46,16*2,14
b 32726 BASIC line 3110
D 32726 #HTML[<code>3110 LET e=o: IF NOT FN w(t) OR FN w(t)+FN w(n)&gt;FN k(n) THEN LET e=l: GO TO de</code>]
D 32726 bput: character n takes object t, if it can carry the weight and has a free hand or slot.
B 32726,4,4 Line number 3110 and length 40
B 32730,40,16*2,8
b 32770 BASIC line 3112
D 32770 #HTML[<code>3112 LET j=VAL &quot;(t=63 OR t=64 OR t=67 OR t=69)+(2 AND (t=65 OR t=72))+(3 AND (t=82 OR t=83))&quot;: IF NOT j THEN GO TO VAL &quot;3120&quot;</code>]
D 32770 Works out which carrying slot the object needs: 1 for a weapon (codes 63, 64, 67 and 69), 2 for a shield (65 and 72), 3 for a helmet (82 and 83). Other objects get 0 and are placed in line #LINK(BasicListing#l3120)(3120).
B 32770,4,4 Line number 3112 and length 73
B 32774,73,16*4,9
b 32847 BASIC line 3114
D 32847 #HTML[<code>3114 IF NOT CODE c$(n,j) THEN GO TO VAL &quot;3130&quot;</code>]
D 32847 A free slot of that kind lets the object be taken (line #LINK(BasicListing#l3130)(3130)).
B 32847,4,4 Line number 3114 and length 20
B 32851,20,16,4
b 32871 BASIC line 3116
D 32871 #HTML[<code>3116 LET e=k7: GO TO de</code>]
D 32871 Error 7: the character already has a weapon, shield or helmet.
B 32871,4,4 Line number 3116 and length 10
B 32875,10,10
b 32885 BASIC line 3120
D 32885 #HTML[<code>3120 FOR j=k4 TO bs: IF CODE c$(n,j) THEN NEXT j: LET e=z: GO TO de</code>]
D 32885 Looks for a free ordinary slot (4 upwards); if there is none, error 2 (no room to carry).
B 32885,4,4 Line number 3120 and length 31
B 32889,31,16,15
b 32920 BASIC line 3130
D 32920 #HTML[<code>3130 LET c$(n,j)=CHR$ t: LET p$(n,z)=CHR$ (FN w(n)+FN w(t))</code>]
D 32920 Stores the object in the slot and adds its weight to the weight of the character.
B 32920,4,4 Line number 3130 and length 36
B 32924,36,16*2,4
b 32960 BASIC line 3135
D 32960 #HTML[<code>3135 RETURN </code>]
D 32960 End of bput.
B 32960,4,4 Line number 3135 and length 2
B 32964,2,2
b 32966 BASIC line 3152
D 32966 #HTML[<code>3152 LET e=o: LET j=VAL &quot;(t=63 OR t=64 OR t=67 OR t=69)+(2 AND (t=65 OR t=72))+(3 AND (t=82 OR t=83))&quot;: IF NOT j THEN GO TO VAL &quot;3160&quot;</code>]
D 32966 bget: character n gives up object t.
B 32966,4,4 Line number 3152 and length 78
B 32970,78,16*4,14
b 33048 BASIC line 3154
D 33048 #HTML[<code>3154 IF CODE c$(n,j)=t THEN GO TO VAL &quot;3170&quot;</code>]
D 33048 If the slot already holds the object, it is released at line #LINK(BasicListing#l3170)(3170).
B 33048,4,4 Line number 3154 and length 21
B 33052,21,16,5
b 33073 BASIC line 3156
D 33073 #HTML[<code>3156 LET e=k3: GO TO de</code>]
D 33073 Otherwise error 3: the character has no such object.
B 33073,4,4 Line number 3156 and length 10
B 33077,10,10
b 33087 BASIC line 3160
D 33087 #HTML[<code>3160 FOR j=k4 TO bs: IF CODE c$(n,j)&lt;&gt;t THEN NEXT j: LET e=k3: GO TO de</code>]
D 33087 Searches the ordinary slots for the object; error 3 if it is not found.
B 33087,4,4 Line number 3160 and length 34
B 33091,34,16*2,2
b 33125 BASIC line 3170
D 33125 #HTML[<code>3170 LET c$(n,j)=CHR$ o: LET p$(n,z)=CHR$ (FN w(n)-FN w(t))</code>]
D 33125 Empties the slot and subtracts the weight of the object.
B 33125,4,4 Line number 3170 and length 36
B 33129,36,16*2,4
b 33165 BASIC line 3175
D 33165 #HTML[<code>3175 RETURN </code>]
D 33165 End of bget.
B 33165,4,4 Line number 3175 and length 2
B 33169,2,2
b 33171 BASIC line 3210
D 33171 #HTML[<code>3210 LET e=o: FOR j=k6 TO l6 STEP z: IF CODE m$(h,j) THEN NEXT j: LET y=x: GO TO VAL &quot;5300&quot;</code>]
D 33171 mput: object t is put on the floor at position x. If the location already has six objects, line #LINK(BasicListing#l5300)(5300) sends Klepto.
B 33171,4,4 Line number 3210 and length 43
B 33175,43,16*2,11
b 33218 BASIC line 3220
D 33218 #HTML[<code>3220 LET m$(h,j TO j+l)=CHR$ t+CHR$ x: RETURN </code>]
D 33218 Stores the object code and its position in the floor slot j.
B 33218,4,4 Line number 3220 and length 21
B 33222,21,16,5
b 33243 BASIC line 3260
D 33243 #HTML[<code>3260 LET e=o: LET x$=CHR$ t+CHR$ x: FOR j=k6 TO l6 STEP z: IF m$(h,j TO j+l)&lt;&gt;x$ THEN NEXT j: LET e=k6: GO TO de</code>]
D 33243 mget: object t is taken from the floor.
B 33243,4,4 Line number 3260 and length 55
B 33247,55,16*3,7
b 33302 BASIC line 3280
D 33302 #HTML[<code>3280 LET m$(h,j TO j+l)=CHR$ o+CHR$ o: RETURN </code>]
D 33302 Clears the floor slot j.
B 33302,4,4 Line number 3280 and length 21
B 33306,21,16,5
b 33327 BASIC line 3287
D 33327 #HTML[<code>3287 LET e=o: LET in=o: LET x=-l: LET d=ww: LET w=FN x(n): FOR j=k6 TO l6 STEP z: IF CODE m$(h,j)&lt;&gt;t THEN GO TO VAL &quot;3295&quot;</code>]
D 33327 mfi: find the nearest object t on the floor.
B 33327,4,4 Line number 3287 and length 64
B 33331,64,16
b 33395 BASIC line 3288
D 33395 #HTML[<code>3288 LET y=CODE m$(h,j+l): IF y=con AND op THEN LET y=cx: IF ABS (w-y)&lt;d THEN LET in=l</code>]
D 33395 The position of floor slot j. An object inside the open container (position con) counts as being at the container, and the flag in is set when such an object is the nearest so far.
B 33395,4,4 Line number 3288 and length 46
B 33399,46,16*2,14
b 33445 BASIC line 3290
D 33445 #HTML[<code>3290 IF ABS (w-y)&lt;d THEN LET x=y: LET d=ABS (w-y)</code>]
D 33445 Keeps the nearest object found so far.
B 33445,4,4 Line number 3290 and length 25
B 33449,25,16,9
b 33474 BASIC line 3295
D 33474 #HTML[<code>3295 NEXT j: IF x&lt;o THEN LET e=k6: GO TO de</code>]
D 33474 Error 6 if no such object is on the floor.
B 33474,4,4 Line number 3295 and length 18
B 33478,18,16,2
b 33496 BASIC line 3296
D 33496 #HTML[<code>3296 RETURN </code>]
D 33496 End of mfi.
B 33496,4,4 Line number 3296 and length 2
B 33500,2,2
b 33502 BASIC line 3320
D 33502 #HTML[<code>3320 LET y=o: LET x$=FN h$(n)+&quot; &quot;: IF n=l THEN LET x$(l)=&quot;Y&quot;</code>]
D 33502 blist: list what a character carries ("list").
B 33502,4,4 Line number 3320 and length 36
B 33506,36,16*2,4
b 33542 BASIC line 3321
D 33542 #HTML[<code>3321 FOR j=l TO bs: LET x=CODE c$(n,j): IF NOT x THEN GO TO VAL &quot;3330&quot;</code>]
D 33542 Adds the name of each carried object to the list, starting a new text line when the text is longer than ln.
B 33542,4,4 Line number 3321 and length 33
B 33546,33,16*2,1
b 33579 BASIC line 3322
D 33579 #HTML[<code>3322 LET y=l: LET x$=x$+FN b$(x)+&quot;, &quot;: IF LEN x$&gt;ln THEN GO SUB pr: LET x$=&quot;&quot;</code>]
D 33579 Adds the name and a comma. When the text is longer than ln, it is printed and a new line is started.
B 33579,4,4 Line number 3322 and length 43
B 33583,43,16*2,11
b 33626 BASIC line 3330
D 33626 #HTML[<code>3330 NEXT j: LET x=FN m(n): LET y$=&quot;&quot;: IF x AND y THEN LET y$=&quot;and &quot;</code>]
D 33626 Then the money.
B 33626,4,4 Line number 3330 and length 35
B 33630,35,16*2,3
b 33665 BASIC line 3340
D 33665 #HTML[<code>3340 IF x THEN LET y=l: LET x$=x$+y$+STR$ x+&quot; crown&quot;+(&quot;s&quot; AND x&gt;l)</code>]
D 33665 The amount in crowns, with "and" before it when objects were listed.
B 33665,4,4 Line number 3340 and length 40
B 33669,40,16*2,8
b 33709 BASIC line 3341
D 33709 #HTML[<code>3341 IF y AND NOT x THEN LET x$=x$+&quot;and no money&quot;</code>]
D 33709 No objects and no money: "and no money" is added.
B 33709,4,4 Line number 3341 and length 28
B 33713,28,16,12
b 33741 BASIC line 3342
D 33741 #HTML[<code>3342 IF NOT y THEN LET x$=x$+&quot;nothing&quot;</code>]
D 33741 Nothing at all: the word "nothing".
B 33741,4,4 Line number 3342 and length 21
B 33745,21,16,5
b 33766 BASIC line 3344
D 33766 #HTML[<code>3344 LET x$=x$+&quot;.&quot;: GO TO pr</code>]
D 33766 Ends the list with a full stop and prints it.
B 33766,4,4 Line number 3344 and length 15
B 33770,15,15
b 33785 BASIC line 3355
D 33785 #HTML[<code>3355 LET q=FN k(n)+m: LET p=CODE FN s$(n): IF q&gt;p THEN LET q=p</code>]
D 33785 csa: add m to the strength of character n, up to its maximum.
B 33785,4,4 Line number 3355 and length 32
B 33789,32,16
b 33821 BASIC line 3360
D 33821 #HTML[<code>3360 LET c$(n,z0)=CHR$ q: RETURN </code>]
D 33821 Stores the new strength q in the record.
B 33821,4,4 Line number 3360 and length 15
B 33825,15,15
b 33840 BASIC line 3380
D 33840 #HTML[<code>3380 LET q=FN k(n)-m: IF q&lt;o THEN LET q=o</code>]
D 33840 css: take m from the strength of character n.
B 33840,4,4 Line number 3380 and length 21
B 33844,21,16,5
b 33865 BASIC line 3385
D 33865 #HTML[<code>3385 GO TO VAL &quot;3360&quot;</code>]
D 33865 Jumps to line #LINK(BasicListing#l3360)(3360).
B 33865,4,4 Line number 3385 and length 9
B 33869,9,9
b 33878 BASIC line 3410
D 33878 #HTML[<code>3410 LET x=FN m(n)+n</code>]
D 33878 moba: give character n some money. This line adds n instead of m (see the bug "Picking up money adds the wrong amount").
B 33878,4,4 Line number 3410 and length 11
B 33882,11,11
b 33893 BASIC line 3420
D 33893 #HTML[<code>3420 LET c$(n,l5 TO l6)=FN d$(x): RETURN </code>]
D 33893 Stores the money as a two-byte value (fields 15 and 16).
B 33893,4,4 Line number 3420 and length 22
B 33897,22,16,6
b 33919 BASIC line 3455
D 33919 #HTML[<code>3455 LET e=o: IF NOT FN m(n) THEN LET e=l0: GO TO de</code>]
D 33919 mobs: take m crowns from character n.
B 33919,4,4 Line number 3455 and length 23
B 33923,23,16,7
b 33946 BASIC line 3460
D 33946 #HTML[<code>3460 LET x=FN m(n)-m: IF x&gt;=o THEN GO TO VAL &quot;3420&quot;</code>]
D 33946 The money left after paying m. If it is not negative, it is stored.
B 33946,4,4 Line number 3460 and length 25
B 33950,25,16,9
b 33975 BASIC line 3465
D 33975 #HTML[<code>3465 IF n=l THEN LET e=k9: GO TO de</code>]
D 33975 The player is short of money: error 9.
B 33975,4,4 Line number 3465 and length 15
B 33979,15,15
b 33994 BASIC line 3470
D 33994 #HTML[<code>3470 LET x$=&quot;refuses&quot;: LET e=l: GO TO rp2</code>]
D 33994 Any other character refuses.
B 33994,4,4 Line number 3470 and length 24
B 33998,24,16,8
b 34022 BASIC line 3510
D 34022 #HTML[<code>3510 LET x=FN q(h)+m</code>]
D 34022 moma: put m crowns on the floor of the location.
B 34022,4,4 Line number 3510 and length 11
B 34026,11,11
b 34037 BASIC line 3520
D 34037 #HTML[<code>3520 LET m$(h,k4 TO k5)=FN d$(x): RETURN </code>]
D 34037 Stores the money on the floor (fields 4 and 5 of the location record).
B 34037,4,4 Line number 3520 and length 22
B 34041,22,16,6
b 34063 BASIC line 3555
D 34063 #HTML[<code>3555 LET e=o: IF NOT FN q(h) THEN LET e=l2: GO TO de</code>]
D 34063 moms: take m crowns from the floor of the location.
B 34063,4,4 Line number 3555 and length 23
B 34067,23,16,7
b 34090 BASIC line 3560
D 34090 #HTML[<code>3560 LET x=FN q(h)-m: IF x&lt;o THEN LET e=l3: GO TO de</code>]
D 34090 The money left on the floor after taking m. If it would be negative, error 13.
B 34090,4,4 Line number 3560 and length 26
B 34094,26,16,10
b 34120 BASIC line 3570
D 34120 #HTML[<code>3570 GO TO VAL &quot;3520&quot;</code>]
D 34120 Otherwise stores it (line #LINK(BasicListing#l3520)(3520)).
B 34120,4,4 Line number 3570 and length 9
B 34124,9,9
b 34133 BASIC line 3610
D 34133 #HTML[<code>3610 LET c$(n,l3 TO l4)=CHR$ h+CHR$ x: RETURN </code>]
D 34133 Stores the new location h and position x in the character record.
B 34133,4,4 Line number 3610 and length 21
B 34137,21,16,5
b 34158 BASIC line 3760
D 34158 #HTML[<code>3760 LET sp=o: LET te=CODE m$(h): LET wh=CODE m$(h,k3): LET x=CODE m$(h,z): DIM c(k8): FOR j=k8 TO l STEP -l: LET x=x/z: LET c(j)=(x&gt;INT x): LET x=INT x: IF x THEN NEXT j</code>]
D 34158 mprop: read the terrain, exits and ringway of location h, and the details of a special location (a hall or building) from s$.
B 34158,4,4 Line number 3760 and length 93
B 34162,93,16*5,13
b 34255 BASIC line 3762
D 34255 #HTML[<code>3762 IF NOT te THEN LET te=k3</code>]
D 34255 An unset terrain becomes terrain 3.
B 34255,4,4 Line number 3762 and length 12
B 34259,12,12
b 34271 BASIC line 3765
D 34271 #HTML[<code>3765 LET w=CODE &quot;(0x80)&quot;: IF te&gt;w THEN LET sp=te-w: LET te=CODE s$(sp): LET o1=CODE s$(sp,k3): LET o2=CODE s$(sp,k4): LET x=CODE s$(sp,k5): DIM k(k8): FOR j=k8 TO l STEP -l: LET x=x/z: LET k(j)=(x&gt;INT x): LET x=INT x: IF x THEN NEXT j</code>]
D 34271 A terrain code above 128 marks a special location (a hall or a building): its number sp is the code minus 128, and its record in s$ supplies the terrain te, the conditions o1 and o2 and further bytes.
B 34271,4,4 Line number 3765 and length 129
B 34275,129,16*8,1
b 34404 BASIC line 3770
D 34404 #HTML[<code>3770 LET tb=k3: IF h&lt;=mb*mb-mb THEN LET tb=CODE m$(h+mb): IF tb&gt;w THEN LET tb=CODE s$(tb-w)</code>]
D 34404 The far terrain tb comes from the location to the north (h+mb), looked up in s$ if it is above 128. In the top row it stays 3.
B 34404,4,4 Line number 3770 and length 53
B 34408,53,16*3,5
b 34461 BASIC line 3771
D 34461 #HTML[<code>3771 IF tb=k8 THEN LET tb=k6</code>]
D 34461 Far terrain 8 is replaced by 6.
B 34461,4,4 Line number 3771 and length 14
B 34465,14,14
b 34479 BASIC line 3772
D 34479 #HTML[<code>3772 IF NOT tb THEN LET tb=k3</code>]
D 34479 An unset far terrain becomes 3.
B 34479,4,4 Line number 3772 and length 12
B 34483,12,12
b 34495 BASIC line 3775
D 34495 #HTML[<code>3775 RETURN </code>]
D 34495 End of mprop.
B 34495,4,4 Line number 3775 and length 2
B 34499,2,2
b 34501 BASIC line 3810
D 34501 #HTML[<code>3810 LET e=o: LET x=dir: LET nx=h+mb*((x=nn OR x=nw OR x=ne)-(x=ss OR x=sw OR x=se))+(x=ea OR x=ne OR x=se)-(x=we OR x=nw OR x=sw): IF nx&lt;l OR nx&gt;mb*mb THEN LET e=l4: LET tb=k3: GO TO de</code>]
D 34501 mnex: the location next to h in direction dir. It checks only that the number is from 1 to 81 (error 14 otherwise). So moving east from the east edge gives the first location of the next row. The exits are checked separately, at line 3860.
B 34501,4,4 Line number 3810 and length 123
B 34505,123,16*7,11
b 34628 BASIC line 3830
D 34628 #HTML[<code>3830 RETURN </code>]
D 34628 End of the subroutine.
B 34628,4,4 Line number 3830 and length 2
B 34632,2,2
b 34634 BASIC line 3860
D 34634 #HTML[<code>3860 LET e=o: IF c(dir-nn+l) THEN RETURN </code>]
D 34634 cango: can character n go in direction dir? An exit in the map array c is always open.
B 34634,4,4 Line number 3860 and length 20
B 34638,20,16,4
b 34658 BASIC line 3865
D 34658 #HTML[<code>3865 IF (NOT sp) OR (sp AND NOT k(dir-nn+l)) THEN LET e=l4: GO TO de</code>]
D 34658 Otherwise the way is open only through a special location. With none, or when its exit array k has no exit that way, the error is 14 ("the way ... is blocked").
B 34658,4,4 Line number 3865 and length 35
B 34662,35,16*2,3
b 34697 BASIC line 3870
D 34697 #HTML[<code>3870 IF o1&gt;lc THEN IF NOT FN a(n,o1) THEN LET e=l4: GO TO de</code>]
D 34697 A special exit may need an object o1, which the character must hold.
B 34697,4,4 Line number 3870 and length 28
B 34701,28,16,12
b 34729 BASIC line 3872
D 34729 #HTML[<code>3872 IF o1 AND o1&lt;=lc THEN IF FN l(o1)&lt;&gt;h THEN LET e=l4: GO TO de</code>]
D 34729 Or a character o1, who must be present.
B 34729,4,4 Line number 3872 and length 30
B 34733,30,16,14
b 34763 BASIC line 3873
D 34763 #HTML[<code>3873 IF o2&gt;lc THEN IF FN a(n,o2) THEN LET e=l4: GO TO de</code>]
D 34763 It may forbid an object o2: the character must not hold it.
B 34763,4,4 Line number 3873 and length 27
B 34767,27,16,11
b 34794 BASIC line 3874
D 34794 #HTML[<code>3874 IF o2 AND o2&lt;=lc THEN IF FN l(o2)=h THEN LET e=l4: GO TO de</code>]
D 34794 Or forbid a character o2, who must not be present.
B 34794,4,4 Line number 3874 and length 30
B 34798,30,16,14
b 34828 BASIC line 3879
D 34828 #HTML[<code>3879 RETURN </code>]
D 34828 End of the subroutine.
B 34828,4,4 Line number 3879 and length 2
B 34832,2,2
b 34834 BASIC line 3902
D 34834 #HTML[<code>3902 GO SUB lf: LET x$=FN i$(l)+&quot; in &quot;</code>]
D 34834 mdesc: describe the location ("You are in ...").
B 34834,4,4 Line number 3902 and length 22
B 34838,22,16,6
b 34860 BASIC line 3905
D 34860 #HTML[<code>3905 IF sp THEN LET p=CODE s$(sp,z): IF p THEN LET z$=FN w$(p): IF z$&gt;&quot;&quot; THEN LET x$=x$+z$+(&quot; hall&quot; AND z$(LEN z$-l)=&quot;&&#35;x27;&quot;)+&quot;, which is in &quot;</code>]
D 34860 The name of a special location, with " hall" added when the second last letter of the name is an apostrophe, and then ", which is in ".
B 34860,4,4 Line number 3905 and length 89
B 34864,89,16*5,9
b 34953 BASIC line 3910
D 34953 #HTML[<code>3910 IF te&lt;k8 THEN LET x$=x$+(&quot;an icy waste&quot; AND te=l)+(&quot;a marsh&quot; AND te=z)+(&quot;a plain&quot; AND te=k3)+(&quot;an area of lakes&quot; AND te=k4)+(&quot;a forest&quot; AND te=k5)+(&quot;the mountains&quot; AND te=k6)+(&quot;a cave&quot; AND te=k7)+&quot; in &quot;</code>]
D 34953 The terrain name.
B 34953,4,4 Line number 3910 and length 165
B 34957,165,16*10,5
b 35122 BASIC line 3915
D 35122 #HTML[<code>3915 LET y$=&quot;Hell&quot;: IF h&gt;CODE &quot;-&quot; THEN LET y$=&quot;Midgard&quot;: IF (h-l)-INT ((h-l)/mb)*mb&gt;k4 THEN LET y$=&quot;Asgard&quot;</code>]
D 35122 The region: Hell for locations up to 45; above that, Asgard for the four columns on the right, and Midgard for the rest.
B 35122,4,4 Line number 3915 and length 71
B 35126,71,16*4,7
b 35197 BASIC line 3922
D 35197 #HTML[<code>3922 LET x$=x$+y$: GO TO np</code>]
D 35197 Prints the sentence.
B 35197,4,4 Line number 3922 and length 14
B 35201,14,14
b 35215 BASIC line 3980
D 35215 #HTML[<code>3980 IF ep THEN RESTORE VAL &quot;9900+e&quot;: READ x$: GO TO np</code>]
D 35215 de: print error message e from the DATA statements at lines #LINK(BasicListing#l9901)(9901)-#LINK(BasicListing#l9918)(9918).
B 35215,4,4 Line number 3980 and length 23
B 35219,23,16,7
b 35242 BASIC line 3990
D 35242 #HTML[<code>3990 RETURN </code>]
D 35242 End of the subroutine.
B 35242,4,4 Line number 3990 and length 2
B 35246,2,2
b 35248 BASIC line 4010
D 35248 #HTML[<code>4010 LET n=FN r(lc-l)+l: LET p=CODE p$(n,k3): IF FN l(n)&lt;&gt;h THEN LET f=FN f(l,n): IF (FN l(n)=ph AND FN p(n)&gt;RND*k8 AND (f&lt;k5 OR f&gt;l1)) OR p=h THEN GO TO arr</code>]
D 35248 Lines #LINK(BasicListing#l4010)(4000)-#LINK(BasicListing#l4620)(4620) are the actions of the other characters. Line #LINK(BasicListing#l4010)(4010) may bring a character into the location. Lines #LINK(BasicListing#l4030)(4030)-#LINK(BasicListing#l4057)(4057) choose one of the characters present, an object on the floor, an object that the character carries, and two other characters.
B 35248,4,4 Line number 4010 and length 91
B 35252,91,16*5,11
b 35343 BASIC line 4020
D 35343 #HTML[<code>4020 LET x=LEN a$: IF NOT x THEN RETURN </code>]
D 35343 No other character is present: return.
B 35343,4,4 Line number 4020 and length 13
B 35347,13,13
b 35360 BASIC line 4030
D 35360 #HTML[<code>4030 GO SUB v0: LET iv=l: LET s=CODE a$(FN r(x)): LET ll=s: LET b=CODE m$(h,k4+FN r(k6)*z): LET t=CODE c$(s,FN r(k9)+k3)</code>]
D 35360 Clears the parse variables, then picks a random acting character (s), a random object on the floor (b) and a random object held by the character (t).
B 35360,4,4 Line number 4030 and length 72
B 35364,72,16*4,8
b 35436 BASIC line 4035
D 35436 #HTML[<code>4035 IF b THEN IF d$(b,z)&lt;&quot;a&quot; THEN LET b=o</code>]
D 35436 The floor object must be an ordinary object (the name starts with a lower-case letter).
B 35436,4,4 Line number 4035 and length 21
B 35440,21,16,5
b 35461 BASIC line 4040
D 35461 #HTML[<code>4040 FOR j=l TO k3: LET n1=CODE a$(FN r(x)): LET n2=CODE a$(FN r(x)): IF n1=s OR n2=s THEN NEXT j: RETURN </code>]
D 35461 Picks two other characters (n1 and n2) at random, trying three times.
B 35461,4,4 Line number 4040 and length 54
B 35465,54,16*3,6
b 35519 BASIC line 4045
D 35519 #HTML[<code>4045 IF RND&lt;l/k4 THEN LET n1=l</code>]
D 35519 A random chance that n1 is the player.
B 35519,4,4 Line number 4045 and length 14
B 35523,14,14
b 35537 BASIC line 4050
D 35537 #HTML[<code>4050 IF FN f(s,n1)&gt;FN f(s,n2) THEN LET w=n1: LET n1=n2: LET n2=w</code>]
D 35537 Puts the character with the smaller f into n1.
B 35537,4,4 Line number 4050 and length 38
B 35541,38,16*2,6
b 35579 BASIC line 4055
D 35579 #HTML[<code>4055 LET f=FN i(s)&gt;k7: IF RND&lt;l/l0 THEN LET f=NOT f</code>]
D 35579 The flag f is set when FN i(s) is above 7, with a one in ten chance of reversing it.
B 35579,4,4 Line number 4055 and length 26
B 35583,26,16,10
b 35609 BASIC line 4057
D 35609 #HTML[<code>4057 IF f AND RND&lt;l/z THEN LET ll=CODE a$(FN r(x)): IF s&lt;&gt;ll THEN LET iv=o: LET f=o</code>]
D 35609 If f is set, there is a random chance of choosing another character from a$ as ll, which clears iv and f.
B 35609,4,4 Line number 4057 and length 41
B 35613,41,16*2,9
b 35654 BASIC line 4060
D 35654 #HTML[<code>4060 IF PEEK fad THEN RETURN </code>]
D 35654 Stops as soon as the player presses ENTER (PEEK fad).
B 35654,4,4 Line number 4060 and length 8
B 35658,8,8
b 35666 BASIC line 4070
D 35666 #HTML[<code>4070 RANDOMIZE : LET n=s: GO TO VAL &quot;4000+FN r(6)*100&quot;</code>]
D 35666 Picks one of six actions at random with GO TO 4000+FN r(6)*100. The actions are: leave (4105); pick up, drink or eat an object on the floor (4205); drop an object (4310); attack someone or throw something at them (4410); give an object away (4510); or step left or right (4610).
B 35666,4,4 Line number 4070 and length 26
B 35670,26,16,10
b 35696 BASIC line 4105
D 35696 #HTML[<code>4105 RANDOMIZE : IF RND&lt;l/z THEN RETURN </code>]
D 35696 A random chance that the character does nothing.
B 35696,4,4 Line number 4105 and length 11
B 35700,11,11
b 35711 BASIC line 4110
D 35711 #HTML[<code>4110 LET nx=FN r(mb*mb): IF nx=h THEN GO TO VAL &quot;4110&quot;</code>]
D 35711 Picks a random new location that is not the present one.
B 35711,4,4 Line number 4110 and length 29
B 35715,29,16,13
b 35744 BASIC line 4115
D 35744 #HTML[<code>4115 GO TO dep</code>]
D 35744 The character leaves (dep).
B 35744,4,4 Line number 4115 and length 5
B 35748,5,5
b 35753 BASIC line 4205
D 35753 #HTML[<code>4205 IF s=VAL &quot;24&quot; THEN IF (b=CODE &quot;?&quot; OR b=CODE &quot;C&quot;) THEN RETURN </code>]
D 35753 Klepto (character 24) never picks up an axe (63, "?") or a sword (67, "C").
B 35753,4,4 Line number 4205 and length 28
B 35757,28,16,12
b 35785 BASIC line 4210
D 35785 #HTML[<code>4210 IF NOT b THEN GO TO VAL &quot;4600&quot;</code>]
D 35785 No object on the floor: do something else (line #LINK(BasicListing#l4610)(4600)).
B 35785,4,4 Line number 4210 and length 13
B 35789,13,13
b 35802 BASIC line 4220
D 35802 #HTML[<code>4220 LET v=CODE &quot;g&quot;: IF b=CODE &quot;F&quot; THEN LET v=CODE &quot;r&quot;</code>]
D 35802 The verb is "get", or "drink" for wine, or "eat" for food.
B 35802,4,4 Line number 4220 and length 24
B 35806,24,16,8
b 35830 BASIC line 4222
D 35830 #HTML[<code>4222 IF b=CODE &quot;£&quot; THEN LET v=CODE &quot;v&quot;</code>]
D 35830 Food is eaten.
B 35830,4,4 Line number 4222 and length 16
B 35834,16,16
b 35850 BASIC line 4223
D 35850 #HTML[<code>4223 IF s=ll THEN LET ep=o</code>]
D 35850 Clears ep when the actor is ll.
B 35850,4,4 Line number 4223 and length 12
B 35854,12,12
b 35866 BASIC line 4225
D 35866 #HTML[<code>4225 GO SUB dov: LET ep=l: IF e THEN RETURN </code>]
D 35866 Performs the verb.
B 35866,4,4 Line number 4225 and length 16
B 35870,16,16
b 35886 BASIC line 4230
D 35886 #HTML[<code>4230 GO TO rep</code>]
D 35886 Repeats the action.
B 35886,4,4 Line number 4230 and length 5
B 35890,5,5
b 35895 BASIC line 4310
D 35895 #HTML[<code>4310 IF f OR NOT t THEN GO TO VAL &quot;4600&quot;</code>]
D 35895 When f is set, or the character holds nothing, it moves instead (line #LINK(BasicListing#l4610)(4600)).
B 35895,4,4 Line number 4310 and length 15
B 35899,15,15
b 35914 BASIC line 4320
D 35914 #HTML[<code>4320 LET v=CODE &quot;l&quot;: LET b=t: GO SUB dov: IF e THEN RETURN </code>]
D 35914 The verb is "drop".
B 35914,4,4 Line number 4320 and length 23
B 35918,23,16,7
b 35941 BASIC line 4330
D 35941 #HTML[<code>4330 GO TO rep</code>]
D 35941 Repeats the action.
B 35941,4,4 Line number 4330 and length 5
B 35945,5,5
b 35950 BASIC line 4410
D 35950 #HTML[<code>4410 LET b=n2: IF FN f(n,b)&lt;k7 OR ll=b THEN GO TO VAL &quot;4600&quot;</code>]
D 35950 The target is n2. If f is below 7, or the target is ll, line #LINK(BasicListing#l4610)(4600) moves the character instead.
B 35950,4,4 Line number 4410 and length 32
B 35954,32,16
b 35986 BASIC line 4415
D 35986 #HTML[<code>4415 LET v=CODE &quot;j&quot;: IF s&lt;&gt;ll THEN GO TO dov</code>]
D 35986 The verb is "attack"; when the actor is not ll, it goes straight to the verb routine.
B 35986,4,4 Line number 4415 and length 19
B 35990,19,16,3
b 36009 BASIC line 4420
D 36009 #HTML[<code>4420 IF NOT t OR RND&gt;l/k3 THEN GO SUB rep: GO TO dov</code>]
D 36009 With no object, or by chance, a plain attack: the action is announced (rep) and then carried out (dov).
B 36009,4,4 Line number 4420 and length 21
B 36013,21,16,5
b 36034 BASIC line 4430
D 36034 #HTML[<code>4430 LET v=CODE &quot;m&quot;: LET c=b: LET b=t: GO SUB rep: GO TO dov</code>]
D 36034 Otherwise the character throws the object at the target.
B 36034,4,4 Line number 4430 and length 28
B 36038,28,16,12
b 36066 BASIC line 4510
D 36066 #HTML[<code>4510 LET c=n1: IF NOT t OR FN f(s,c)&gt;k3 THEN RETURN </code>]
D 36066 The recipient is n1. The character must hold something, and f must not exceed 3.
B 36066,4,4 Line number 4510 and length 23
B 36070,23,16,7
b 36093 BASIC line 4520
D 36093 #HTML[<code>4520 LET b=t: LET v=CODE &quot;s&quot;: IF s=ll THEN GO SUB rep</code>]
D 36093 The verb is "give".
B 36093,4,4 Line number 4520 and length 24
B 36097,24,16,8
b 36121 BASIC line 4530
D 36121 #HTML[<code>4530 GO TO dov</code>]
D 36121 Performs it.
B 36121,4,4 Line number 4530 and length 5
B 36125,5,5
b 36130 BASIC line 4610
D 36130 #HTML[<code>4610 GO SUB VAL &quot;600+20*d(s)&quot;: IF e THEN GO SUB VAL &quot;620-d(s)*20&quot;</code>]
D 36130 Moves the character one step left or right, depending on its facing, and the other way if that fails.
B 36130,4,4 Line number 4610 and length 35
B 36134,35,16*2,3
b 36169 BASIC line 4620
D 36169 #HTML[<code>4620 RETURN </code>]
D 36169 End of the subroutine.
B 36169,4,4 Line number 4620 and length 2
B 36173,2,2
b 36175 BASIC line 5007
D 36175 #HTML[<code>5007 LET x$=x$+&quot;.&quot;: IF x$(l)&gt;=&quot;a&quot; AND x$(l)&lt;=&quot;z&quot; THEN LET x$(l)=CHR$ (CODE x$(l)-ww)</code>]
D 36175 np and pr: print x$ in the text window, breaking it into lines of 32 characters (lines #LINK(BasicListing#l5010)(5010)-#LINK(BasicListing#l5021)(5021)).
B 36175,4,4 Line number 5007 and length 52
B 36179,52,16*3,4
b 36231 BASIC line 5010
D 36231 #HTML[<code>5010 LET r=VAL &quot;609&quot;: IF LEN x$&lt;ww+l THEN RANDOMIZE USR VAL &quot;23760&quot;: LET n$(r TO )=x$: GO TO VAL &quot;5020&quot;</code>]
D 36231 A text shorter than the window width is printed at once. The machine code at #R23760 (the first byte after the REM token) is called, and the text is copied into n$ at position 609 and printed (line #LINK(BasicListing#l5020)(5020)).
B 36231,4,4 Line number 5010 and length 51
B 36235,51,16*3,3
b 36286 BASIC line 5014
D 36286 #HTML[<code>5014 LET f=l: FOR k=ww+l TO z STEP -l: IF x$(k)&lt;&gt;&quot; &quot; THEN NEXT k: LET k=ww+l: LET f=o</code>]
D 36286 A longer text is broken at the last space within the width.
B 36286,4,4 Line number 5014 and length 45
B 36290,45,16*2,13
b 36335 BASIC line 5016
D 36335 #HTML[<code>5016 RANDOMIZE USR VAL &quot;23760&quot;: LET n$(r TO )=x$( TO k-l): LET x$=x$(k+f TO ): GO SUB VAL &quot;5020&quot;: GO TO pr</code>]
D 36335 Prints the first part and then the rest (which goes through pr again).
B 36335,4,4 Line number 5016 and length 54
B 36339,54,16*3,6
b 36393 BASIC line 5020
D 36393 #HTML[<code>5020 RANDOMIZE USR priad: IF pf THEN LPRINT n$(r TO )</code>]
D 36393 Shows the text window with priad, and sends the line to the printer if the printer flag pf is set.
B 36393,4,4 Line number 5020 and length 20
B 36397,20,16,4
b 36417 BASIC line 5021
D 36417 #HTML[<code>5021 RANDOMIZE : RETURN </code>]
D 36417 Reseeds the random number generator and returns.
B 36417,4,4 Line number 5021 and length 4
B 36421,4,4
b 36425 BASIC line 5030
D 36425 #HTML[<code>5030 LET x$=&quot;&quot;: GO TO pr</code>]
D 36425 Prints an empty line.
B 36425,4,4 Line number 5030 and length 11
B 36429,11,11
b 36440 BASIC line 5040
D 36440 #HTML[<code>5040 LET e=l: LET x$=&quot;refuses&quot;</code>]
D 36440 The sentence "<name> refuses to <verb>" is built from line #LINK(BasicListing#l5045)(5045); e=1 signals the failure.
B 36440,4,4 Line number 5040 and length 19
B 36444,19,16,3
b 36463 BASIC line 5045
D 36463 #HTML[<code>5045 LET f=o: LET x$=FN w$(s)+&quot; &quot;+x$+&quot; to &quot;+FN w$(v): GO TO VAL &quot;5053&quot;</code>]
D 36463 Builds "<name> refuses to <verb>" (f=0).
B 36463,4,4 Line number 5045 and length 46
B 36467,46,16*2,14
b 36513 BASIC line 5050
D 36513 #HTML[<code>5050 LET f=l: LET x$=FN v$(s,FN w$(v))</code>]
D 36513 The sentence "<name> <verb>s" for a character that does something (FN v$).
B 36513,4,4 Line number 5050 and length 23
B 36517,23,16,7
b 36540 BASIC line 5053
D 36540 #HTML[<code>5053 LET y=VAL &quot;5060&quot;: LET x=b: LET y$=&quot;&quot;: GO SUB y: LET x=im: LET y$=&quot;with&quot;: GO SUB y: LET x=so: LET y$=&quot;from&quot;: GO SUB y: LET x=c: LET y$=&quot;to&quot;: IF v=CODE &quot;m&quot; THEN LET y$=&quot;at&quot;</code>]
D 36540 Adds the parts of the command to the sentence, each with a preposition: the object, "with" the instrument, "from" the source, "to" the recipient, and "for" the exchanged item.
B 36540,4,4 Line number 5053 and length 97
B 36544,97,16*6,1
b 36641 BASIC line 5054
D 36641 #HTML[<code>5054 IF v=CODE &quot;p&quot; THEN LET y$=&quot;in&quot;</code>]
D 36641 The verb "put" uses "in" instead of "to".
B 36641,4,4 Line number 5054 and length 17
B 36645,17,16,1
b 36662 BASIC line 5055
D 36662 #HTML[<code>5055 GO SUB y: LET x=ex: LET y$=&quot;for&quot;: GO SUB y: GO TO np</code>]
D 36662 Adds the recipient with its preposition, then the exchanged item with "for", and prints the sentence.
B 36662,4,4 Line number 5055 and length 26
B 36666,26,16,10
b 36692 BASIC line 5060
D 36692 #HTML[<code>5060 IF x THEN LET x$=x$+(&quot; &quot; AND y$&gt;&quot;&quot;)+y$+&quot; &quot;+FN t$(x)</code>]
D 36692 Appends one part, with a preposition when y$ is not empty.
B 36692,4,4 Line number 5060 and length 36
B 36696,36,16*2,4
b 36732 BASIC line 5065
D 36732 #HTML[<code>5065 RETURN </code>]
D 36732 End of the subroutine.
B 36732,4,4 Line number 5065 and length 2
B 36736,2,2
b 36738 BASIC line 5105
D 36738 #HTML[<code>5105 POKE fad,o: LET a$=&quot;&quot;: LET he=o: LET neg=o: LET ct=o: LET op=o: LET c$(l,l3 TO l4)=CHR$ h+CHR$ INT (RND*ww): GO SUB mprop: GO SUB gter: GO SUB mdesc: FOR k=l TO z: FOR j=l TO ww: LET g$(k,j)=o$: NEXT j: NEXT k</code>]
D 36738 nloc: the player arrives at a new location. Draws the scenery (gter), places the objects and characters, and prints the description.
B 36738,4,4 Line number 5105 and length 117
B 36742,117,16*7,5
b 36859 BASIC line 5110
D 36859 #HTML[<code>5110 LET y=o: FOR j=k6 TO l6 STEP z</code>]
D 36859 Goes through the six floor slots of the location.
B 36859,4,4 Line number 5110 and length 16
B 36863,16,16
b 36879 BASIC line 5112
D 36879 #HTML[<code>5112 LET g=CODE m$(h,j): LET x=CODE m$(h,j+l): IF NOT g AND RND&gt;z/k3 AND fo&lt;ln THEN LET x=FN r(z): LET m$(h,j TO j+l)=CHR$ VAL &quot;70+26*(x=1)&quot;+CHR$ INT (RND*ww): LET fo=fo+x: GO TO VAL &quot;5112&quot;</code>]
D 36879 While the counter fo is below ln, an empty slot may be filled at random with a new object: food (a pound sign, code 96) or wine (F, code 70).
B 36879,4,4 Line number 5112 and length 108
B 36883,108,16*6,12
b 36991 BASIC line 5113
D 36991 #HTML[<code>5113 IF x=con THEN GO TO VAL &quot;5120&quot;</code>]
D 36991 An object inside the container is skipped.
B 36991,4,4 Line number 5113 and length 16
B 36995,16,16
b 37011 BASIC line 5114
D 37011 #HTML[<code>5114 IF CODE g$(z,x+l) THEN LET m$(h,j+l)=CHR$ INT (RND*ww): GO TO VAL &quot;5112&quot;</code>]
D 37011 An occupied floor position gets a new random position.
B 37011,4,4 Line number 5114 and length 41
B 37015,41,16*2,9
b 37056 BASIC line 5116
D 37056 #HTML[<code>5116 IF NOT ct THEN IF g=CODE &quot;D&quot; OR g=CODE &quot;I&quot; THEN LET ct=g: LET cx=x: LET g$(z,x+l)=CHR$ g+CHR$ o: GO TO VAL &quot;5120&quot;</code>]
D 37056 The first object with container code 68 or 73 becomes the container of the location (ct, at position cx). It is put into the floor row, but it is not drawn here.
B 37056,4,4 Line number 5116 and length 58
B 37060,58,16*3,10
b 37118 BASIC line 5118
D 37118 #HTML[<code>5118 IF g THEN LET d=RND&gt;l/z: GO SUB gp</code>]
D 37118 Draws the object at a random facing.
B 37118,4,4 Line number 5118 and length 16
B 37122,16,16
b 37138 BASIC line 5120
D 37138 #HTML[<code>5120 NEXT j: LET y=o: FOR g=l TO lc: IF FN l(g)&lt;&gt;h THEN GO TO VAL &quot;5130&quot;</code>]
D 37138 Goes through the characters that are in this location.
B 37138,4,4 Line number 5120 and length 34
B 37142,34,16*2,2
b 37176 BASIC line 5121
D 37176 #HTML[<code>5121 LET x=FN x(g): IF CODE g$(l,x+l) THEN LET c$(g,l4)=CHR$ INT (RND*ww): GO TO VAL &quot;5121&quot;</code>]
D 37176 A character on an occupied position gets a new random position.
B 37176,4,4 Line number 5121 and length 49
B 37180,49,16*3,1
b 37229 BASIC line 5122
D 37229 #HTML[<code>5122 IF g&gt;l THEN LET c$(g,bs+k8)=FN s$(g)</code>]
D 37229 Characters other than the player have field bs+8 set from FN s$.
B 37229,4,4 Line number 5122 and length 25
B 37233,25,16,9
b 37258 BASIC line 5125
D 37258 #HTML[<code>5125 LET d=d(g): GO SUB gp</code>]
D 37258 Draws the character.
B 37258,4,4 Line number 5125 and length 12
B 37262,12,12
b 37274 BASIC line 5130
D 37274 #HTML[<code>5130 NEXT g: IF NOT PEEK fad THEN GO SUB VAL &quot;6200&quot;</code>]
D 37274 Unless ENTER was pressed, prints the list of what is here (line #LINK(BasicListing#l6200)(6200)).
B 37274,4,4 Line number 5130 and length 19
B 37278,19,16,3
b 37297 BASIC line 5135
D 37297 #HTML[<code>5135 IF h&lt;&gt;CODE &quot;P&quot; THEN RETURN </code>]
D 37297 Only location 80 (code P) goes on to line #LINK(BasicListing#l5140)(5140).
B 37297,4,4 Line number 5135 and length 10
B 37301,10,10
b 37311 BASIC line 5140
D 37311 #HTML[<code>5140 GO SUB lf: FOR i=z TO lc-z: LET n=i: IF FN l(n)&lt;&gt;h THEN GO SUB arr</code>]
D 37311 In that location the characters from 2 to lc-z that are elsewhere arrive (arr), one after another.
B 37311,4,4 Line number 5140 and length 33
B 37315,33,16*2,1
b 37348 BASIC line 5142
D 37348 #HTML[<code>5142 LET x$=FN w$(n)+&quot; congratulates you.&quot;: GO SUB pr: RANDOMIZE : GO SUB VAL &quot;4110&quot;: IF NOT PEEK fad THEN NEXT i</code>]
D 37348 Each one prints "<name> congratulates you."
B 37348,4,4 Line number 5142 and length 58
B 37352,58,16*3,10
b 37410 BASIC line 5150
D 37410 #HTML[<code>5150 GO SUB lf: RETURN </code>]
D 37410 Leaves the screen with lf.
B 37410,4,4 Line number 5150 and length 6
B 37414,6,6
b 37420 BASIC line 5205
D 37420 #HTML[<code>5205 LET y=y+l: LET x=l: LET w=l: IF y&gt;l6 THEN LET w=-l: LET x=ww</code>]
D 37420 efi: finds an entry place for an arriving character. The target y moves up by one, and the entry place x starts at the left edge, or at the right edge when y is above 16.
B 37420,4,4 Line number 5205 and length 35
B 37424,35,16*2,3
b 37459 BASIC line 5210
D 37459 #HTML[<code>5210 IF CODE g$(l,x) OR ABS (x-y)&lt;z THEN LET x=x+w: GO TO VAL &quot;5210&quot;</code>]
D 37459 Skips places that are occupied or within two places of the target.
B 37459,4,4 Line number 5210 and length 35
B 37463,35,16*2,3
b 37498 BASIC line 5215
D 37498 #HTML[<code>5215 LET x=x-l: LET y=y-l: LET d=y&gt;x: RETURN </code>]
D 37498 Steps back one place; d is the facing of the entering character.
B 37498,4,4 Line number 5215 and length 23
B 37502,23,16,7
b 37525 BASIC line 5300
D 37525 #HTML[<code>5300 LET a$=&quot;&quot;: IF d$(t,z)&gt;&quot;Z&quot; THEN GO TO VAL &quot;5309&quot;</code>]
D 37525 Klepto steals an object when there is no room for it on the floor.
B 37525,4,4 Line number 5300 and length 29
B 37529,29,16,13
b 37558 BASIC line 5305
D 37558 #HTML[<code>5305 LET z$=CHR$ t+CHR$ y: FOR j=k6 TO l6 STEP z: LET t=CODE m$(h,j): LET y=CODE m$(h,j+l): IF t=ct OR d$(t,z)&lt;&quot;a&quot; THEN NEXT j: LET j=l6</code>]
D 37558 Klepto looks for a floor slot to take from. The slot must hold neither the container nor a named object; if no slot qualifies, the last slot is used. The new object is kept in z$ meanwhile.
B 37558,4,4 Line number 5305 and length 74
B 37562,74,16*4,10
b 37636 BASIC line 5306
D 37636 #HTML[<code>5306 LET m$(h,j TO j+l)=z$: IF y=con THEN LET y=cx</code>]
D 37636 The new object is put in that slot. An object that was in a container is put at the container position.
B 37636,4,4 Line number 5306 and length 29
B 37640,29,16,13
b 37669 BASIC line 5309
D 37669 #HTML[<code>5309 LET n=VAL &quot;24&quot;: LET g=n: LET x=FN x(n): LET x2=y-SGN (y-x): IF h&lt;&gt;FN l(n) THEN GO SUB efi: LET x2=y-d+NOT d: LET y=o: GO SUB gp</code>]
D 37669 Klepto (character 24) is made ready to walk to the object. If he is elsewhere, he enters first (efi).
B 37669,4,4 Line number 5309 and length 70
B 37673,70,16*4,6
b 37743 BASIC line 5310
D 37743 #HTML[<code>5310 LET e=k4: GO SUB de: LET y=o: LET x1=x: LET z$=g$(l,x2+l): GO SUB gm: LET x=x2: GO SUB gget: LET x2=x1: LET x1=x: LET g=n: GO SUB gm: LET g$(l,x1+l)=z$: LET x=x2: LET d=d(n): GO SUB gp</code>]
D 37743 Prints the Klepto message (error 4), then he walks to the object, picks it up (gget) and goes back.
B 37743,4,4 Line number 5310 and length 107
B 37747,107,16*6,11
b 37854 BASIC line 5312
D 37854 #HTML[<code>5312 GO SUB gdropo: RANDOMIZE : LET ep=o: LET oh=h</code>]
D 37854 Drops the object (gdropo) and reseeds the random number generator.
B 37854,4,4 Line number 5312 and length 22
B 37858,22,16,6
b 37880 BASIC line 5315
D 37880 #HTML[<code>5315 LET dir=nn+INT (RND*k8): GO SUB mnex: IF e OR oh=nx THEN GO TO VAL &quot;5315&quot;</code>]
D 37880 Picks a random direction and repeats while the way is blocked or leads back to the same location.
B 37880,4,4 Line number 5315 and length 40
B 37884,40,16*2,8
b 37924 BASIC line 5316
D 37924 #HTML[<code>5316 LET h=nx: FOR j=k6 TO l6 STEP z: IF CODE m$(h,j) THEN NEXT j: GO TO VAL &quot;5315&quot;</code>]
D 37924 The new location must have a free floor slot; if not, another direction is tried.
B 37924,4,4 Line number 5316 and length 39
B 37928,39,16*2,7
b 37967 BASIC line 5317
D 37967 #HTML[<code>5317 LET x=INT (RND*ww): FOR k=k7 TO l7 STEP z: IF CODE m$(h,k)=x THEN GO TO VAL &quot;5317&quot;</code>]
D 37967 A random position that is not already taken by an object in the container slots.
B 37967,4,4 Line number 5317 and length 43
B 37971,43,16*2,11
b 38014 BASIC line 5320
D 38014 #HTML[<code>5320 LET m$(h,j TO j+l)=CHR$ t+CHR$ x: LET n=VAL &quot;24&quot;: GO SUB mo: LET ep=l: LET h=oh: LET e=l: RETURN </code>]
D 38014 Puts the object in the new location, moves Klepto there (mo) and restores h.
B 38014,4,4 Line number 5320 and length 51
B 38018,51,16*3,3
b 38069 BASIC line 5405
D 38069 #HTML[<code>5405 LET s=o: LET v=o: LET b=o: LET im=o: LET so=o: LET c=o: LET ex=o: LET ca=o: LET qu=o: LET sc=o: RETURN </code>]
D 38069 Clears the parser variables s, v, b, im, so, c, ex, ca, qu and sc.
B 38069,4,4 Line number 5405 and length 58
B 38073,58,16*3,10
b 38131 BASIC line 5450
D 38131 #HTML[<code>5450 LET n=s: LET g=n: LET t=b: LET q=FN k(n): IF NOT q THEN LET y$=&quot;of hunger&quot;: GO TO die</code>]
D 38131 dov: carry out verb v for character s, by GO TO 50*v-4000 (line #LINK(BasicListing#l5455)(5455)).
B 38131,4,4 Line number 5450 and length 49
B 38135,49,16*3,1
b 38184 BASIC line 5455
D 38184 #HTML[<code>5455 LET m=k5: GO SUB css: LET h=FN l(n): GO TO VAL &quot;50*v-4000&quot;</code>]
D 38184 Takes strength off the character (css, m=k5) and then jumps to the verb routine at 50*v-4000.
B 38184,4,4 Line number 5455 and length 34
B 38188,34,16*2,2
b 38222 BASIC line 5456
D 38222 #HTML[<code>5456 RETURN </code>]
D 38222 End of dov.
B 38222,4,4 Line number 5456 and length 2
B 38226,2,2
b 38228 BASIC line 5500
D 38228 #HTML[<code>5500 IF a$&gt;&quot;&quot; THEN GO TO VAL &quot;5512&quot;</code>]
D 38228 Builds the list a$ of the characters present (excluding the player), unless it exists already.
B 38228,4,4 Line number 5500 and length 16
B 38232,16,16
b 38248 BASIC line 5502
D 38248 #HTML[<code>5502 LET a$=&quot;&quot;: FOR j=l TO ww: LET x=CODE g$(l,j): IF x&gt;l THEN LET a$=a$+CHR$ x</code>]
D 38248 Collects the character numbers above 1 from the character row of the floor array into a$.
B 38248,4,4 Line number 5502 and length 42
B 38252,42,16*2,10
b 38294 BASIC line 5505
D 38294 #HTML[<code>5505 IF PEEK fad THEN LET a$=&quot;&quot;: RETURN </code>]
D 38294 Stops when ENTER was pressed.
B 38294,4,4 Line number 5505 and length 15
B 38298,15,15
b 38313 BASIC line 5510
D 38313 #HTML[<code>5510 NEXT j</code>]
D 38313 Next position.
B 38313,4,4 Line number 5510 and length 3
B 38317,3,3
b 38320 BASIC line 5512
D 38320 #HTML[<code>5512 LET y=k3-LEN a$: IF RND&lt;l/z OR y=SGN y THEN RETURN </code>]
D 38320 Returns at random, or when two to four characters are present.
B 38320,4,4 Line number 5512 and length 24
B 38324,24,16,8
b 38348 BASIC line 5515
D 38348 #HTML[<code>5515 IF y&gt;o THEN GO TO VAL &quot;5524&quot;</code>]
D 38348 With none or one present, someone arrives (line #LINK(BasicListing#l5524)(5524)).
B 38348,4,4 Line number 5515 and length 14
B 38352,14,14
b 38366 BASIC line 5517
D 38366 #HTML[<code>5517 LET p=INT (RND*l1)+k3</code>]
D 38366 With five or more present, one of them leaves: p is a random number from 3 to 13.
B 38366,4,4 Line number 5517 and length 14
B 38370,14,14
b 38384 BASIC line 5518
D 38384 #HTML[<code>5518 FOR j=l TO k8: LET n=CODE a$(INT (RND*LEN a$)+l): IF FN p(n)&lt;p OR FN g(n)&gt;p THEN NEXT j</code>]
D 38384 Picks one of the characters present at random (up to eight tries), subject to the tests FN p(n)<p and FN g(n)>p.
B 38384,4,4 Line number 5518 and length 47
B 38388,47,16*2,15
b 38435 BASIC line 5519
D 38435 #HTML[<code>5519 LET h0=FN l(n)</code>]
D 38435 The location of the chosen character.
B 38435,4,4 Line number 5519 and length 10
B 38439,10,10
b 38449 BASIC line 5520
D 38449 #HTML[<code>5520 LET oh=h: LET dir=INT (RND*k8)+nn: LET h=h0: LET ep=o: GO SUB mnex: LET h=oh: IF e THEN GO TO VAL &quot;5520&quot;</code>]
D 38449 Picks a random direction and the neighbouring location in that direction (mnex, line #LINK(BasicListing#l3810)(3810)), and tries again until that location number is from 1 to 81. The exits of the location are not checked. So the character can leave through a wall, and from the east or west edge it comes out on the next row.
B 38449,4,4 Line number 5520 and length 58
B 38453,58,16*3,10
b 38511 BASIC line 5521
D 38511 #HTML[<code>5521 LET ep=l: IF h0=h THEN GO TO dep</code>]
D 38511 A character that is here departs (dep).
B 38511,4,4 Line number 5521 and length 17
B 38515,17,16,1
b 38532 BASIC line 5522
D 38532 #HTML[<code>5522 IF h=nx THEN GO TO arr</code>]
D 38532 A character whose destination is here arrives (arr).
B 38532,4,4 Line number 5522 and length 11
B 38536,11,11
b 38547 BASIC line 5523
D 38547 #HTML[<code>5523 LET c$(n,l3 TO l4)=CHR$ nx+CHR$ INT (RND*ww): RETURN </code>]
D 38547 Otherwise the character is moved to the new location without being shown.
B 38547,4,4 Line number 5523 and length 28
B 38551,28,16,12
b 38579 BASIC line 5524
D 38579 #HTML[<code>5524 IF PEEK fad THEN RETURN </code>]
D 38579 Stops when ENTER was pressed.
B 38579,4,4 Line number 5524 and length 8
B 38583,8,8
b 38591 BASIC line 5525
D 38591 #HTML[<code>5525 FOR j=l TO k9: LET n=INT (RND*lc)+l: IF FN l(n)=h THEN NEXT j: RETURN </code>]
D 38591 Tries up to nine random characters, looking for one that is not here.
B 38591,4,4 Line number 5525 and length 35
B 38595,35,16*2,3
b 38630 BASIC line 5526
D 38630 #HTML[<code>5526 GO TO arr</code>]
D 38630 That character arrives (arr).
B 38630,4,4 Line number 5526 and length 5
B 38634,5,5
b 38639 BASIC line 5610
D 38639 #HTML[<code>5610 LET x$=FN v$(n,&quot;die&quot;)+&quot; &quot;+y$: GO SUB np</code>]
D 38639 die: character n dies; its objects are scattered over the map.
B 38639,4,4 Line number 5610 and length 28
B 38643,28,16,12
b 38671 BASIC line 5615
D 38671 #HTML[<code>5615 FOR j=k4 TO bs: LET t=CODE c$(n,j): IF NOT t THEN GO TO VAL &quot;5619&quot;</code>]
D 38671 For each ordinary carrying slot (4 to bs) that holds an object:
B 38671,4,4 Line number 5615 and length 34
B 38675,34,16*2,2
b 38709 BASIC line 5616
D 38709 #HTML[<code>5616 LET q=FN r(mb*mb): IF q=h THEN GO TO VAL &quot;5616&quot;</code>]
D 38709 Picks a random location other than this one.
B 38709,4,4 Line number 5616 and length 27
B 38713,27,16,11
b 38740 BASIC line 5617
D 38740 #HTML[<code>5617 FOR k=k6 TO l6 STEP z: IF CODE m$(q,k) THEN NEXT k: GO TO VAL &quot;5616&quot;</code>]
D 38740 It must have a free floor slot (k).
B 38740,4,4 Line number 5617 and length 33
B 38744,33,16*2,1
b 38777 BASIC line 5618
D 38777 #HTML[<code>5618 GO SUB VAL &quot;3170&quot;: LET m$(q,k TO k+l)=CHR$ t+CHR$ INT (RND*ww)</code>]
D 38777 Takes the object off the character (line #LINK(BasicListing#l3170)(3170)) and puts it in that slot at a random position.
B 38777,4,4 Line number 5618 and length 34
B 38781,34,16*2,2
b 38815 BASIC line 5619
D 38815 #HTML[<code>5619 NEXT j</code>]
D 38815 Next slot.
B 38815,4,4 Line number 5619 and length 3
B 38819,3,3
b 38822 BASIC line 5620
D 38822 #HTML[<code>5620 LET a$=&quot;&quot;: LET y=-l2: BEEP l/z,y: PAUSE z: BEEP l/z,y: PAUSE z: BEEP l/k6,y: PAUSE z: BEEP l/z,y</code>]
D 38822 Clears the list a$ and plays the four beeps of the death jingle.
B 38822,4,4 Line number 5620 and length 52
B 38826,52,16*3,4
b 38878 BASIC line 5621
D 38878 #HTML[<code>5621 IF n=l THEN LET z$=VAL$ &quot;CHR$ 30+CHR$ 39+CHR$ 21&quot;: LET nx=CODE z$(FN r(k3)): IF nx=h THEN GO TO VAL &quot;5621&quot;</code>]
D 38878 The player returns at location 30, 39 or 21, chosen at random and never the current one.
B 38878,4,4 Line number 5621 and length 55
B 38882,55,16*3,7
b 38937 BASIC line 5622
D 38937 #HTML[<code>5622 IF n&gt;l THEN LET nx=FN r(mb*mb): IF nx=h THEN GO TO VAL &quot;5622&quot;</code>]
D 38937 Any other character goes to a random location.
B 38937,4,4 Line number 5622 and length 34
B 38941,34,16*2,2
b 38975 BASIC line 5625
D 38975 #HTML[<code>5625 LET g=n: LET x=FN x(n): LET y=o: LET d=d(n): GO SUB gp: GO SUB glie: PAUSE ww*k3</code>]
D 38975 Draws the body: the character, then lying down (glie), and a pause of ww*3 frames.
B 38975,4,4 Line number 5625 and length 44
B 38979,44,16*2,12
b 39023 BASIC line 5630
D 39023 #HTML[<code>5630 LET m=ww*ww: GO SUB csa: LET c$(n,l3)=CHR$ nx: LET e=l: IF n=l THEN LET ph=o: LET h=nx: GO TO nloc</code>]
D 39023 Restores the strength (csa with m=ww*ww) and stores the new location. For the player, the game then moves there (nloc).
B 39023,4,4 Line number 5630 and length 56
B 39027,56,16*3,8
b 39083 BASIC line 5640
D 39083 #HTML[<code>5640 GO SUB glie: RETURN </code>]
D 39083 Another character: the body is drawn again.
B 39083,4,4 Line number 5640 and length 8
B 39087,8,8
b 39095 BASIC line 5655
D 39095 #HTML[<code>5655 LET att=FN x(s): LET def=FN x(b): IF ABS (att-def)=z THEN LET x=ABS ((att+def)/z)+l: IF NOT CODE g$(l,x) AND NOT CODE g$(z,x) THEN GO TO VAL &quot;5690&quot;</code>]
D 39095 gap: brings a fighter and its target to the right distance. When they are exactly two places apart, with the place between them free, nothing moves (line #LINK(BasicListing#l5690)(5690)).
B 39095,4,4 Line number 5655 and length 86
B 39099,86,16*5,6
b 39185 BASIC line 5660
D 39185 #HTML[<code>5660 LET w=def+l: LET d=d(b)-NOT d(b)</code>]
D 39185 Starts looking for a place beside the defender, on the side it faces.
B 39185,4,4 Line number 5660 and length 23
B 39189,23,16,7
b 39212 BASIC line 5665
D 39212 #HTML[<code>5665 IF w+d&lt;z OR w+d&gt;ww-l THEN LET d=-d</code>]
D 39212 Bounces off the ends of the row.
B 39212,4,4 Line number 5665 and length 22
B 39216,22,16,6
b 39238 BASIC line 5670
D 39238 #HTML[<code>5670 IF (CODE g$(l,w) AND CODE g$(l,w)&lt;&gt;b) OR CODE g$(l,w+d) OR CODE g$(z,w+d) OR CODE g$(l,w+d+d) THEN LET w=w+d: GO TO VAL &quot;5665&quot;</code>]
D 39238 Skips places that are occupied.
B 39238,4,4 Line number 5670 and length 74
B 39242,74,16*4,10
b 39316 BASIC line 5675
D 39316 #HTML[<code>5675 LET y=o: LET g=b: LET x1=def: LET def=w-l: LET x2=def: GO SUB gm: LET c$(b,l4)=CHR$ x2: LET g=s: LET x1=att: LET att=def+d+d: LET x2=att: GO SUB gm: LET c$(s,l4)=CHR$ x2</code>]
D 39316 Moves the defender, then the attacker (two places further along), and stores their new positions.
B 39316,4,4 Line number 5675 and length 105
B 39320,105,16*6,9
b 39425 BASIC line 5690
D 39425 #HTML[<code>5690 IF d(s)&lt;&gt;(att&lt;def) THEN LET n=s: GO SUB gturn</code>]
D 39425 Turns the attacker to face the defender if needed.
B 39425,4,4 Line number 5690 and length 28
B 39429,28,16,12
b 39457 BASIC line 5692
D 39457 #HTML[<code>5692 IF d(b)&lt;&gt;(def&lt;att) THEN LET n=b: GO SUB gturn: LET n=s</code>]
D 39457 Turns the defender to face the attacker if needed.
B 39457,4,4 Line number 5692 and length 33
B 39461,33,16*2,1
b 39494 BASIC line 5694
D 39494 #HTML[<code>5694 RETURN </code>]
D 39494 End of gap.
B 39494,4,4 Line number 5694 and length 2
B 39498,2,2
b 39500 BASIC line 5705
D 39500 #HTML[<code>5705 LET a$=&quot;&quot;: LET y=FN x(n): GO SUB efi: LET x1=y: LET y=o: LET g=n: LET x2=x: GO SUB gm: LET d=d(n): GO SUB gp: LET c$(n,l3 TO l4)=CHR$ nx+CHR$ INT (RND*ww): LET x$=FN w$(n)+&quot; leaves.&quot;: GO TO pr</code>]
D 39500 dep: character n leaves the location.
B 39500,4,4 Line number 5705 and length 111
B 39504,111,16*6,15
b 39615 BASIC line 5750
D 39615 #HTML[<code>5750 LET y=INT (RND*ww): IF CODE g$(l,y+l) THEN GO TO arr</code>]
D 39615 arr: character n arrives at the location.
B 39615,4,4 Line number 5750 and length 28
B 39619,28,16,12
b 39647 BASIC line 5755
D 39647 #HTML[<code>5755 IF a$&gt;&quot;&quot; THEN LET a$=a$+CHR$ n</code>]
D 39647 Adds the arriving character to the list a$.
B 39647,4,4 Line number 5755 and length 17
B 39651,17,16,1
b 39668 BASIC line 5760
D 39668 #HTML[<code>5760 LET x$=FN w$(n)+&quot; arrives.&quot;: GO SUB pr: LET c$(n,bs+k8)=FN s$(n): GO SUB efi: LET g=n: LET x1=x: LET x2=y: LET y=o: LET d=d(n): GO SUB gp: GO SUB gm: LET c$(n,l3 TO l4)=CHR$ h+CHR$ x2: RETURN </code>]
D 39668 Prints " arrives.", draws the character at the entry place, moves it into position (gm), and stores its location and place.
B 39668,4,4 Line number 5760 and length 112
B 39672,112,16
b 39784 BASIC line 5900
D 39784 #HTML[<code>5900 GO TO VAL &quot;600&quot;</code>]
D 39784 The command "l": jumps to line #LINK(BasicListing#l600)(600).
B 39784,4,4 Line number 5900 and length 8
B 39788,8,8
b 39796 BASIC line 5950
D 39796 #HTML[<code>5950 GO TO VAL &quot;620&quot;</code>]
D 39796 The command "r": jumps to line #LINK(BasicListing#l620)(620).
B 39796,4,4 Line number 5950 and length 8
B 39800,8,8
b 39808 BASIC line 6020
D 39808 #HTML[<code>6020 GO SUB lf: LET x$=&quot;            VALHALLA&quot;: GO SUB pr: LET pa=l: GO SUB lf: LET x$=&quot;Enter any command to continue...&quot;: GO SUB pr: GO SUB lf</code>]
D 39808 "pause".
B 39808,4,4 Line number 6020 and length 92
B 39812,92,16*5,12
b 39904 BASIC line 6030
D 39904 #HTML[<code>6030 IF PEEK fad THEN GO TO synt</code>]
D 39904 When ENTER is pressed, the game parses the line again.
B 39904,4,4 Line number 6030 and length 12
B 39908,12,12
b 39920 BASIC line 6040
D 39920 #HTML[<code>6040 GO TO VAL &quot;6030&quot;</code>]
D 39920 Otherwise it keeps waiting.
B 39920,4,4 Line number 6040 and length 9
B 39924,9,9
b 39933 BASIC line 6050
D 39933 #HTML[<code>6050 RANDOMIZE USR VAL &quot;23792&quot;: LET x$=&quot;Game position saved.&quot;: GO TO pr</code>]
D 39933 "save" (#R23792).
B 39933,4,4 Line number 6050 and length 42
B 39937,42,16*2,10
b 39979 BASIC line 6100
D 39979 #HTML[<code>6100 LET n=l: GO TO blist</code>]
D 39979 Lists what the player carries (blist for character 1).
B 39979,4,4 Line number 6100 and length 12
B 39983,12,12
b 39995 BASIC line 6200
D 39995 #HTML[<code>6200 LET a=l</code>]
D 39995 The command "who": a=1 selects the row of characters in the floor array.
B 39995,4,4 Line number 6200 and length 5
B 39999,5,5
b 40004 BASIC line 6210
D 40004 #HTML[<code>6210 GO SUB lf: LET p=o: LET y=o: LET y$=&quot; &quot;: LET x$=y$: FOR j=l TO ww: LET x=CODE g$(a,j): IF x THEN LET y=l: GO SUB VAL &quot;6230&quot;</code>]
D 40004 Builds a line of text with the name of each character under its position, using line #LINK(BasicListing#l6230)(6230).
B 40004,4,4 Line number 6210 and length 97
B 40008,97,16*6,1
b 40105 BASIC line 6220
D 40105 #HTML[<code>6220 NEXT j: IF p THEN GO SUB pr</code>]
D 40105 Prints the line.
B 40105,4,4 Line number 6220 and length 10
B 40109,10,10
b 40119 BASIC line 6221
D 40119 #HTML[<code>6221 IF a=l OR (NOT ct) OR (NOT op) THEN GO TO VAL &quot;6225&quot;</code>]
D 40119 For objects (a=2), if the location has an open container, its contents are listed.
B 40119,4,4 Line number 6221 and length 26
B 40123,26,16,10
b 40149 BASIC line 6222
D 40149 #HTML[<code>6222 LET x$=&quot;&quot;: FOR j=k6 TO l6 STEP z: LET x=CODE m$(h,j): IF x AND CODE m$(h,j+l)=con THEN LET y=l: LET x$=x$+&quot;, &quot;+FN b$(x)</code>]
D 40149 Lists the objects whose position is the container (position con).
B 40149,4,4 Line number 6222 and length 72
B 40153,72,16*4,8
b 40225 BASIC line 6223
D 40225 #HTML[<code>6223 NEXT j: IF x$=&quot;&quot; THEN LET x$=&quot;, nothing&quot;</code>]
D 40225 Nothing in the container: ", nothing".
B 40225,4,4 Line number 6223 and length 26
B 40229,26,16,10
b 40255 BASIC line 6224
D 40255 #HTML[<code>6224 LET x$=&quot;In the &quot;+FN w$(ct)+x$: GO SUB np</code>]
D 40255 Prints "In the <container>" and the list.
B 40255,4,4 Line number 6224 and length 29
B 40259,29,16,13
b 40288 BASIC line 6225
D 40288 #HTML[<code>6225 IF NOT y THEN LET x$=&quot;There is nothing here.&quot;: GO SUB pr</code>]
D 40288 If nothing was listed, "There is nothing here." is printed.
B 40288,4,4 Line number 6225 and length 37
B 40292,37,16*2,5
b 40329 BASIC line 6226
D 40329 #HTML[<code>6226 GO TO lf</code>]
D 40329 Leaves the screen with lf.
B 40329,4,4 Line number 6226 and length 4
B 40333,4,4
b 40337 BASIC line 6230
D 40337 #HTML[<code>6230 LET q=j: LET z$=&quot;↑&quot;+FN w$(x): IF q+LEN z$&gt;ww+l THEN LET z$=z$(z TO )+&quot;↑&quot;: LET q=j-LEN z$+l</code>]
D 40337 Builds the name with an arrow in front of it, moving it left if it would run off the end of the line.
B 40337,4,4 Line number 6230 and length 58
B 40341,58,16*3,10
b 40399 BASIC line 6232
D 40399 #HTML[<code>6232 IF q&lt;p THEN GO SUB pr: LET x$=y$: LET p=o</code>]
D 40399 A name that would overlap the previous one starts a new line.
B 40399,4,4 Line number 6232 and length 21
B 40403,21,16,5
b 40424 BASIC line 6235
D 40424 #HTML[<code>6235 LET x$(q TO )=z$: LET p=q+LEN z$: RETURN </code>]
D 40424 Puts the name at its place in the line.
B 40424,4,4 Line number 6235 and length 22
B 40428,22,16,6
b 40450 BASIC line 6255
D 40450 #HTML[<code>6255 LET x$=&quot;Play the tape.&quot;: GO SUB pr: RANDOMIZE USR VAL &quot;23819&quot;: LET x$=&quot;STOP THE TAPE. Please wait for characters to be re-created...&quot;: GO SUB pr</code>]
D 40450 "load" (#R23819); the character pictures are then rebuilt with graphics command 14.
B 40450,4,4 Line number 6255 and length 108
B 40454,108,16*6,12
b 40562 BASIC line 6260
D 40562 #HTML[<code>6260 GO SUB lf: FOR i=l TO lc: LET g=i: LET x$=CHR$ l4+CHR$ g: LET x$=STR$ USR gi: FOR j=l TO k3: LET t=CODE c$(g,j): IF t THEN GO SUB ggeto</code>]
D 40562 For each character g, sends graphics command 14 and fits its weapon, shield and helmet (ggeto).
B 40562,4,4 Line number 6260 and length 67
B 40566,67,16*4,3
b 40633 BASIC line 6265
D 40633 #HTML[<code>6265 NEXT j: LET n$(VAL &quot;609&quot; TO )=FN w$(g): RANDOMIZE USR priad: NEXT i: LET n$(VAL &quot;609&quot; TO )=&quot;&quot;</code>]
D 40633 Prints the name of each character in the text window as it is done.
B 40633,4,4 Line number 6265 and length 50
B 40637,50,16*3,2
b 40687 BASIC line 6290
D 40687 #HTML[<code>6290 LET h=FN l(l): GO TO nloc</code>]
D 40687 After a load, the game redraws the current location.
B 40687,4,4 Line number 6290 and length 15
B 40691,15,15
b 40706 BASIC line 6300
D 40706 #HTML[<code>6300 LET pf=l: RETURN </code>]
D 40706 Turns the printer flag on ("print").
B 40706,4,4 Line number 6300 and length 8
B 40710,8,8
b 40718 BASIC line 6350
D 40718 #HTML[<code>6350 LET pf=o: RETURN </code>]
D 40718 Turns the printer flag off ("noprint").
B 40718,4,4 Line number 6350 and length 8
B 40722,8,8
b 40730 BASIC line 6400
D 40730 #HTML[<code>6400 COPY : RETURN </code>]
D 40730 Copies the screen to the printer ("copy").
B 40730,4,4 Line number 6400 and length 4
B 40734,4,4
b 40738 BASIC line 6450
D 40738 #HTML[<code>6450 LET a=z: GO TO VAL &quot;6210&quot;</code>]
D 40738 The command "what": the same listing as "who" for the row of objects (a=2).
B 40738,4,4 Line number 6450 and length 14
B 40742,14,14
b 40756 BASIC line 6500
D 40756 #HTML[<code>6500 GO SUB mdesc</code>]
D 40756 Describes the location, then lists the exits.
B 40756,4,4 Line number 6500 and length 7
B 40760,7,7
b 40767 BASIC line 6510
D 40767 #HTML[<code>6510 LET x$=&quot;You can go &quot;: LET y$=&quot;&quot;: LET y=o: FOR j=nn TO nw: IF c(j-nn+l) THEN LET x$=x$+y$+(&quot;, &quot; AND y$&gt;&quot;&quot;): LET y$=FN w$(j): LET y=y+l</code>]
D 40767 Builds "You can go ..." from the open exits of the location.
B 40767,4,4 Line number 6510 and length 91
B 40771,91,16*5,11
b 40862 BASIC line 6515
D 40862 #HTML[<code>6515 NEXT j: GO SUB VAL &quot;6567&quot;</code>]
D 40862 Finishes the exits sentence (line #LINK(BasicListing#l6567)(6567)).
B 40862,4,4 Line number 6515 and length 12
B 40866,12,12
b 40878 BASIC line 6516
D 40878 #HTML[<code>6516 IF wh THEN LET x$=&quot;There is a ringway here.&quot;: GO SUB pr</code>]
D 40878 Mentions a ringway if there is one.
B 40878,4,4 Line number 6516 and length 39
B 40882,39,16*2,7
b 40921 BASIC line 6517
D 40921 #HTML[<code>6517 RETURN </code>]
D 40921 End of the subroutine.
B 40921,4,4 Line number 6517 and length 2
B 40925,2,2
b 40927 BASIC line 6550
D 40927 #HTML[<code>6550 IF he AND RND&gt;l/l0 OR RND&gt;l/z THEN LET x$=&quot;Sorry..&quot;: GO TO np</code>]
D 40927 With a random chance, "Sorry.." is printed instead of a hint.
B 40927,4,4 Line number 6550 and length 35
B 40931,35,16*2,3
b 40966 BASIC line 6555
D 40966 #HTML[<code>6555 LET he=l: IF NOT sp OR o1 AND o2 THEN GO TO VAL &quot;6571&quot;</code>]
D 40966 Sets the flag he. With no special location, or with both conditions o1 and o2 set, the hint is skipped (line #LINK(BasicListing#l6571)(6571)).
B 40966,4,4 Line number 6555 and length 26
B 40970,26,16,10
b 40996 BASIC line 6560
D 40996 #HTML[<code>6560 LET x$=&quot;&quot;: IF o1 THEN LET x$=&quot;You need &quot;+FN b$(o1)+&quot; &quot;: IF o1&lt;lc THEN LET x$=&quot;You need &quot;+FN w$(o1)+&quot;&&#35;x27;s help &quot;</code>]
D 40996 Starts the hint with "You need" and an object, or the help of a character (o1).
B 40996,4,4 Line number 6560 and length 81
B 41000,81,16*5,1
b 41081 BASIC line 6561
D 41081 #HTML[<code>6561 IF o2 THEN LET x$=((&quot;you must not have &quot;+FN b$(o2)+&quot; &quot;) AND o2&gt;lc)+((FN w$(o2)+&quot; must not be present &quot;) AND o2&lt;=lc)</code>]
D 41081 Adds "you must not have ..." for a forbidden object, or "... must not be present" for a forbidden character (o2).
B 41081,4,4 Line number 6561 and length 93
B 41085,93,16*5,13
b 41178 BASIC line 6562
D 41178 #HTML[<code>6562 IF o1 OR o2 THEN LET x$=x$+&quot;if you wish to go &quot;</code>]
D 41178 Adds "if you wish to go ".
B 41178,4,4 Line number 6562 and length 35
B 41182,35,16*2,3
b 41217 BASIC line 6563
D 41217 #HTML[<code>6563 IF NOT o1 THEN LET x$=&quot;You can go &quot;</code>]
D 41217 When no object or character is needed, the hint starts "You can go ".
B 41217,4,4 Line number 6563 and length 23
B 41221,23,16,7
b 41244 BASIC line 6564
D 41244 #HTML[<code>6564 LET y$=&quot;&quot;: LET y=o: FOR j=nn TO nw: IF k(j-nn+l) THEN LET x$=x$+y$+(&quot;, &quot; AND y$&gt;&quot;&quot;): LET y$=FN w$(j): LET y=y+l</code>]
D 41244 Lists the directions in which the special location has exits.
B 41244,4,4 Line number 6564 and length 73
B 41248,73,16*4,9
b 41321 BASIC line 6565
D 41321 #HTML[<code>6565 NEXT j: IF y THEN GO SUB VAL &quot;6568&quot;</code>]
D 41321 If any direction was listed, finishes the list (line #LINK(BasicListing#l6568)(6568)).
B 41321,4,4 Line number 6565 and length 15
B 41325,15,15
b 41340 BASIC line 6566
D 41340 #HTML[<code>6566 GO TO VAL &quot;6571&quot;</code>]
D 41340 Continues at line #LINK(BasicListing#l6571)(6571).
B 41340,4,4 Line number 6566 and length 9
B 41344,9,9
b 41353 BASIC line 6567
D 41353 #HTML[<code>6567 IF NOT y THEN LET x$=&quot;there is no obvious way out&quot;</code>]
D 41353 No exits: "there is no obvious way out".
B 41353,4,4 Line number 6567 and length 38
B 41357,38,16*2,6
b 41395 BASIC line 6568
D 41395 #HTML[<code>6568 IF y=l THEN LET x$=x$+y$</code>]
D 41395 One exit: just its name.
B 41395,4,4 Line number 6568 and length 15
B 41399,15,15
b 41414 BASIC line 6569
D 41414 #HTML[<code>6569 IF y&gt;l THEN LET x$=x$+&quot;or &quot;+y$</code>]
D 41414 Several exits: the last is introduced with "or".
B 41414,4,4 Line number 6569 and length 21
B 41418,21,16,5
b 41439 BASIC line 6570
D 41439 #HTML[<code>6570 GO TO np</code>]
D 41439 Prints the sentence.
B 41439,4,4 Line number 6570 and length 4
B 41443,4,4
b 41447 BASIC line 6571
D 41447 #HTML[<code>6571 IF a$&gt;&quot;&quot; THEN LET n=CODE a$(FN r(LEN a$)): GO SUB blist</code>]
D 41447 May list what a random character present carries (blist).
B 41447,4,4 Line number 6571 and length 30
B 41451,30,16,14
b 41481 BASIC line 6575
D 41481 #HTML[<code>6575 IF wh THEN LET x$=&quot;The ringway leads to &quot;: LET h=wh: GO SUB mprop: GO SUB md2: LET h=FN l(l): GO SUB mprop</code>]
D 41481 Describes the place where the ringway leads.
B 41481,4,4 Line number 6575 and length 66
B 41485,66,16*4,2
b 41551 BASIC line 6595
D 41551 #HTML[<code>6595 RETURN </code>]
D 41551 End of the subroutine.
B 41551,4,4 Line number 6595 and length 2
B 41555,2,2
b 41557 BASIC line 6610
D 41557 #HTML[<code>6610 GO SUB VAL &quot;6630&quot;: LET x$=FN i$(n)+&quot; feeling&quot;+x$: GO TO np</code>]
D 41557 Prints the condition of character n, for example "... feeling very strong".
B 41557,4,4 Line number 6610 and length 38
B 41561,38,16*2,6
b 41599 BASIC line 6630
D 41599 #HTML[<code>6630 LET q=FN k(n)/CODE FN s$(n): LET x$=&quot; strong&quot;: IF q&lt;l/z THEN LET x$=&quot; weak&quot;</code>]
D 41599 The ratio of the strength of the character to its maximum: " strong", or " weak" when it is below one half.
B 41599,4,4 Line number 6630 and length 50
B 41603,50,16*3,2
b 41653 BASIC line 6632
D 41653 #HTML[<code>6632 IF q&gt;k3/k4 OR q&lt;l/k4 THEN LET x$=&quot; very&quot;+x$</code>]
D 41653 Adds " very" when the ratio is above three quarters or below one quarter.
B 41653,4,4 Line number 6632 and length 31
B 41657,31,16,15
b 41688 BASIC line 6635
D 41688 #HTML[<code>6635 RETURN </code>]
D 41688 End of the subroutine.
B 41688,4,4 Line number 6635 and length 2
B 41692,2,2
b 41694 BASIC line 6999
D 41694 #HTML[<code>6999 RETURN </code>]
D 41694 End of the subroutine.
B 41694,4,4 Line number 6999 and length 2
B 41698,2,2
b 41700 BASIC line 7010
D 41700 #HTML[<code>7010 RANDOMIZE h*ln*k5: IF VAL &quot;h&lt;46 OR h=56 OR h=57 OR h=65 OR h=66 OR h=81&quot; THEN LET x$=CHR$ l9: GO SUB gx</code>]
D 41700 gter: draw the scenery for location h (graphics commands 19, 1 and 18).
B 41700,4,4 Line number 7010 and length 55
B 41704,55,16*3,7
b 41759 BASIC line 7011
D 41759 #HTML[<code>7011 LET y$=CHR$ l8: LET x$=CHR$ l+CHR$ FN u(CHR$ h)+CHR$ FN n(CHR$ h)+CHR$ te+CHR$ tb: GO SUB gx</code>]
D 41759 Graphics command 1 for the terrain: the two nibbles of h, then te and tb.
B 41759,4,4 Line number 7011 and length 43
B 41763,43,16*2,11
b 41806 BASIC line 7012
D 41806 #HTML[<code>7012 IF te=k8 THEN FOR j=FN r(k3) TO l4: LET x$=y$+CHR$ (l1*l6+j): GO SUB gx: LET j=j+FN r(k4): NEXT j</code>]
D 41806 For terrain 8 (a hall), draws a few extra features (command 18, type 11).
B 41806,4,4 Line number 7012 and length 57
B 41810,57,16*3,9
b 41867 BASIC line 7015
D 41867 #HTML[<code>7015 LET x=CODE m$(h,l8): GO SUB VAL &quot;7020&quot;: IF NOT sp THEN RETURN </code>]
D 41867 Draws the feature recorded in field 18 of the location, and then those of a special location.
B 41867,4,4 Line number 7015 and length 29
B 41871,29,16,13
b 41900 BASIC line 7018
D 41900 #HTML[<code>7018 FOR j=k6 TO k9: LET x=CODE s$(sp,j): GO SUB VAL &quot;7020&quot;: NEXT j: RETURN </code>]
D 41900 The special location has four feature bytes (6 to 9).
B 41900,4,4 Line number 7018 and length 36
B 41904,36,16*2,4
b 41940 BASIC line 7020
D 41940 #HTML[<code>7020 IF x THEN LET x$=y$+CHR$ x: GO SUB gx</code>]
D 41940 Draws one feature (graphics command 18).
B 41940,4,4 Line number 7020 and length 17
B 41944,17,16,1
b 41961 BASIC line 7021
D 41961 #HTML[<code>7021 IF NOT x OR x&gt;CODE &quot;O&quot; THEN RETURN </code>]
D 41961 Nothing more for a missing feature or one above "O".
B 41961,4,4 Line number 7021 and length 13
B 41965,13,13
b 41978 BASIC line 7022
D 41978 #HTML[<code>7022 LET p=FN u(CHR$ x): LET x=FN n(CHR$ x): LET w=k4+k4*(p&gt;o): IF p=z THEN LET w=k5</code>]
D 41978 Works out how many decorations the feature has.
B 41978,4,4 Line number 7022 and length 46
B 41982,46,16*2,14
b 42028 BASIC line 7023
D 42028 #HTML[<code>7023 IF p=k4 THEN GO TO VAL &quot;7035&quot;</code>]
D 42028 The feature type 4 is handled at line #LINK(BasicListing#l7035)(7035).
B 42028,4,4 Line number 7023 and length 15
B 42032,15,15
b 42047 BASIC line 7024
D 42047 #HTML[<code>7024 FOR k=l TO w: LET y=RND&lt;l/z: IF p&lt;z AND k=z THEN LET y=l</code>]
D 42047 Chooses each decoration at random.
B 42047,4,4 Line number 7024 and length 30
B 42051,30,16,14
b 42081 BASIC line 7025
D 42081 #HTML[<code>7025 IF (p=l AND (k=k3 OR k=k4)) OR (p=k3 AND k&gt;k3 AND k&lt;k7) THEN GO TO VAL &quot;7030&quot;</code>]
D 42081 Skips some decoration numbers for feature types 1 and 3.
B 42081,4,4 Line number 7025 and length 45
B 42085,45,16*2,13
b 42130 BASIC line 7026
D 42130 #HTML[<code>7026 IF p=z THEN LET y=o: IF k=z OR k=k3 THEN GO TO VAL &quot;7030&quot;</code>]
D 42130 For type 2, y is 0 and decorations 2 and 3 are skipped.
B 42130,4,4 Line number 7026 and length 29
B 42134,29,16,13
b 42163 BASIC line 7027
D 42163 #HTML[<code>7027 IF p=k3 THEN LET y=l: IF k=k3 OR k=k7 THEN LET y=o</code>]
D 42163 For type 3, y is 1 except for decorations 3 and 7, where it is 0.
B 42163,4,4 Line number 7027 and length 27
B 42167,27,16,11
b 42194 BASIC line 7028
D 42194 #HTML[<code>7028 IF p=l AND k=k5 THEN LET y=o</code>]
D 42194 For type 1, decoration 5 has y=0.
B 42194,4,4 Line number 7028 and length 15
B 42198,15,15
b 42213 BASIC line 7029
D 42213 #HTML[<code>7029 LET x$=CHR$ l8+CHR$ ((l0+y)*l6+k+x): GO SUB gx</code>]
D 42213 Draws the decoration with graphics command 18.
B 42213,4,4 Line number 7029 and length 29
B 42217,29,16,13
b 42246 BASIC line 7030
D 42246 #HTML[<code>7030 NEXT k: RETURN </code>]
D 42246 Next decoration.
B 42246,4,4 Line number 7030 and length 5
B 42250,5,5
b 42255 BASIC line 7035
D 42255 #HTML[<code>7035 IF RND&lt;l/z THEN LET x$=CHR$ l8+CHR$ VAL &quot;160+x&quot;: GO SUB gx</code>]
D 42255 Adds random decorations to the feature (command 18).
B 42255,4,4 Line number 7035 and length 29
B 42259,29,16,13
b 42288 BASIC line 7037
D 42288 #HTML[<code>7037 IF RND&lt;l/k4 THEN LET x$=CHR$ l8+CHR$ VAL &quot;112+x+l&quot;: GO SUB gx</code>]
D 42288 A one in four chance of one more decoration (command 18).
B 42288,4,4 Line number 7037 and length 32
B 42292,32,16
b 42324 BASIC line 7039
D 42324 #HTML[<code>7039 RETURN </code>]
D 42324 End of the subroutine.
B 42324,4,4 Line number 7039 and length 2
B 42328,2,2
b 42330 BASIC line 7050
D 42330 #HTML[<code>7050 LET x$=CHR$ z+CHR$ g+CHR$ x+CHR$ y+CHR$ d: GO SUB gx: LET q=(g&gt;lc)+l: LET g$(q,x+l)=CHR$ (g AND NOT CODE g$(q,x+l))+CHR$ d: RETURN </code>]
D 42330 Lines #LINK(BasicListing#l7050)(7050)-#LINK(BasicListing#l7820)(7820) build the graphics command strings for the machine code (gp, gm, glie, geat, gdrink, gget, gdrop, garmd, garmo, gemb, gfire, gturn).
B 42330,4,4 Line number 7050 and length 68
B 42334,68,16*4,4
b 42402 BASIC line 7100
D 42402 #HTML[<code>7100 IF x1=x2 THEN RETURN </code>]
D 42402 gm: character or object g moves from x1 to x2 (graphics command 3), and the floor arrays are updated.
B 42402,4,4 Line number 7100 and length 9
B 42406,9,9
b 42415 BASIC line 7101
D 42415 #HTML[<code>7101 LET x$=CHR$ k3+CHR$ g+CHR$ x1+CHR$ x2+CHR$ y+g$(z,x1+l,z): GO SUB gx: LET q=g&gt;lc: IF NOT q THEN LET d(g)=x1&lt;x2</code>]
D 42415 Draws the move, and for a character stores its new facing.
B 42415,4,4 Line number 7101 and length 63
B 42419,63,16*3,15
b 42482 BASIC line 7102
D 42482 #HTML[<code>7102 LET q=q+l: LET g$(q,x2+l)=g$(q,x1+l): LET g$(q,x1+l)=o$: RETURN </code>]
D 42482 Moves the entry in the floor array from x1 to x2.
B 42482,4,4 Line number 7102 and length 47
B 42486,47,16*2,15
b 42533 BASIC line 7120
D 42533 #HTML[<code>7120 LET x$=CHR$ k4+CHR$ g+CHR$ x+CHR$ y+CHR$ d: GO TO gx</code>]
D 42533 glie: graphics command 4, lay the character down.
B 42533,4,4 Line number 7120 and length 24
B 42537,24,16,8
b 42561 BASIC line 7150
D 42561 #HTML[<code>7150 LET x$=CHR$ k5+CHR$ g+CHR$ x: GO SUB gx</code>]
D 42561 geat: graphics command 5, eating, then the food counter fo goes down and the strength goes up (line #LINK(BasicListing#l7160)(7160)).
B 42561,4,4 Line number 7150 and length 18
B 42565,18,16,2
b 42583 BASIC line 7160
D 42583 #HTML[<code>7160 LET fo=fo-z: LET m=ww*z: LET n=g: GO TO csa</code>]
D 42583 The counter fo goes down by z, and the strength goes up by ww*z.
B 42583,4,4 Line number 7160 and length 27
B 42587,27,16,11
b 42614 BASIC line 7170
D 42614 #HTML[<code>7170 LET p=x+d(g)*z: LET d=CODE g$(z,p,z): LET x$=CHR$ k5+CHR$ g+CHR$ x+CHR$ y+CHR$ d: LET g$(z,p)=o$: GO SUB gx: GO TO VAL &quot;7160&quot;</code>]
D 42614 geatp: the same for food that was in a container.
B 42614,4,4 Line number 7170 and length 71
B 42618,71,16*4,7
b 42689 BASIC line 7200
D 42689 #HTML[<code>7200 LET x$=CHR$ k6+CHR$ g+CHR$ x: GO SUB gx</code>]
D 42689 gdrink: graphics command 6, drinking, then the counter fo goes down by 1 and the strength goes up by ww (line #LINK(BasicListing#l7210)(7210)).
B 42689,4,4 Line number 7200 and length 18
B 42693,18,16,2
b 42711 BASIC line 7210
D 42711 #HTML[<code>7210 LET fo=fo-l: LET m=ww: LET n=g: GO TO csa</code>]
D 42711 The counter fo goes down by 1 and the strength goes up by ww (csa).
B 42711,4,4 Line number 7210 and length 25
B 42715,25,16,9
b 42740 BASIC line 7220
D 42740 #HTML[<code>7220 LET p=x+d(g)*z: LET d=CODE g$(z,p,z): LET g$(z,p)=o$: LET x$=CHR$ k6+CHR$ g+CHR$ x+CHR$ y+CHR$ d: GO SUB gx: GO TO VAL &quot;7210&quot;</code>]
D 42740 gdrinkp: the same for wine that was in a container.
B 42740,4,4 Line number 7220 and length 71
B 42744,71,16*4,7
b 42815 BASIC line 7250
D 42815 #HTML[<code>7250 LET x$=CHR$ k7+CHR$ g+CHR$ t: GO TO gx</code>]
D 42815 gget: graphics command 7, picking up object t.
B 42815,4,4 Line number 7250 and length 18
B 42819,18,16,2
b 42837 BASIC line 7270
D 42837 #HTML[<code>7270 LET p=x+d(g)*z: LET d=CODE g$(z,p,z): LET g$(z,p)=o$: LET x$=CHR$ k7+CHR$ g+CHR$ t+CHR$ x+CHR$ y+CHR$ d: GO TO gx</code>]
D 42837 The variant of gget used when the object comes out of a container.
B 42837,4,4 Line number 7270 and length 65
B 42841,65,16*4,1
b 42906 BASIC line 7300
D 42906 #HTML[<code>7300 LET x$=CHR$ k8+CHR$ g+CHR$ t: GO TO gx</code>]
D 42906 gdrop: graphics command 8, putting object t down.
B 42906,4,4 Line number 7300 and length 18
B 42910,18,16,2
b 42928 BASIC line 7320
D 42928 #HTML[<code>7320 LET g$(z,x+d+d)=CHR$ t+CHR$ d: LET x$=CHR$ k8+CHR$ g+CHR$ t+CHR$ x+CHR$ y+CHR$ d: GO TO gx</code>]
D 42928 Records the object on the floor row and draws it.
B 42928,4,4 Line number 7320 and length 46
B 42932,46,16*2,14
b 42978 BASIC line 7350
D 42978 #HTML[<code>7350 RETURN </code>]
D 42978 End of gdrop.
B 42978,4,4 Line number 7350 and length 2
B 42982,2,2
b 42984 BASIC line 7370
D 42984 #HTML[<code>7370 LET x$=CHR$ k9+CHR$ g+CHR$ x: GO TO gx</code>]
D 42984 Graphics command 9 for character g at x.
B 42984,4,4 Line number 7370 and length 18
B 42988,18,16,2
b 43006 BASIC line 7400
D 43006 #HTML[<code>7400 RETURN </code>]
D 43006 End of the arm routine.
B 43006,4,4 Line number 7400 and length 2
B 43010,2,2
b 43012 BASIC line 7420
D 43012 #HTML[<code>7420 LET x$=CHR$ l0+CHR$ g+CHR$ x: GO TO gx</code>]
D 43012 Graphics command 10 for character g at x.
B 43012,4,4 Line number 7420 and length 18
B 43016,18,16,2
b 43034 BASIC line 7470
D 43034 #HTML[<code>7470 RETURN </code>]
D 43034 End of the arm routine.
B 43034,4,4 Line number 7470 and length 2
B 43038,2,2
b 43040 BASIC line 7550
D 43040 #HTML[<code>7550 LET x$=CHR$ l3+CHR$ x: GO TO gx</code>]
D 43040 gemb: graphics command 13, the colour change for the embarrassed character at x.
B 43040,4,4 Line number 7550 and length 15
B 43044,15,15
b 43059 BASIC line 7750
D 43059 #HTML[<code>7750 LET x$=CHR$ l7+CHR$ w+CHR$ x1+CHR$ x2+CHR$ l: GO TO gx</code>]
D 43059 gfire: graphics command 17 for a fireball or lightning from x1 to x2.
B 43059,4,4 Line number 7750 and length 26
B 43063,26,16,10
b 43089 BASIC line 7820
D 43089 #HTML[<code>7820 LET g=n: LET x=FN x(n): LET y=o: LET d=d(n): GO SUB gp: LET d=NOT d: LET d(n)=d: GO SUB gp: RETURN </code>]
D 43089 gturn: the character is drawn, its facing is reversed, and it is drawn again.
B 43089,4,4 Line number 7820 and length 51
B 43093,51,16*3,3
b 43144 BASIC line 8100
D 43144 #HTML[<code>8100 RANDOMIZE : FOR i=l TO l0: IF NOT PEEK fad THEN GO SUB VAL &quot;4000&quot;: NEXT i</code>]
D 43144 The main loop (mx=8000): up to ten actions by the other characters, a random flag wave (graphics command 20), and arrivals and departures (line #LINK(BasicListing#l5500)(5500)). All of this stops as soon as PEEK fad shows that the player has pressed ENTER.
B 43144,4,4 Line number 8100 and length 29
B 43148,29,16,13
b 43177 BASIC line 8110
D 43177 #HTML[<code>8110 IF RND&lt;l/z THEN LET x$=CHR$ z0: GO SUB gx</code>]
D 43177 A random chance of graphics command 20 (the flag wave).
B 43177,4,4 Line number 8110 and length 19
B 43181,19,16,3
b 43200 BASIC line 8120
D 43200 #HTML[<code>8120 GO SUB VAL &quot;5500&quot;: IF NOT PEEK fad THEN GO TO mx</code>]
D 43200 Calls the arrivals and departures (line #LINK(BasicListing#l5500)(5500)), and loops back to the main loop unless ENTER was pressed.
B 43200,4,4 Line number 8120 and length 20
B 43204,20,16,4
b 43224 BASIC line 8320
D 43224 #HTML[<code>8320 LET e=o: LET sen=o: GO SUB synt: IF e OR sc THEN GO TO mx</code>]
D 43224 The player's command: parse it (synt), then carry it out (line #LINK(BasicListing#l8420)(8420)).
B 43224,4,4 Line number 8320 and length 28
B 43228,28,16,12
b 43256 BASIC line 8330
D 43256 #HTML[<code>8330 IF b=me THEN LET b=l</code>]
D 43256 The word "me" as an object means the player.
B 43256,4,4 Line number 8330 and length 11
B 43260,11,11
b 43271 BASIC line 8335
D 43271 #HTML[<code>8335 IF c=me THEN LET c=l</code>]
D 43271 The same for the recipient.
B 43271,4,4 Line number 8335 and length 11
B 43275,11,11
b 43286 BASIC line 8337
D 43286 #HTML[<code>8337 IF s=b OR s=c OR s=so THEN LET x$=&quot;what?&quot;: GO SUB pr: GO TO mx</code>]
D 43286 A command whose subject is also its object, source or recipient gives "what?".
B 43286,4,4 Line number 8337 and length 34
B 43290,34,16*2,2
b 43324 BASIC line 8401
D 43324 #HTML[<code>8401 LET x=VAL &quot;175/4&quot;: LET n=l: LET q=FN k(l): IF INT (q/x)&lt;INT (lq/x) AND q&lt;CODE &quot;W&quot; THEN GO SUB VAL &quot;6630&quot;: LET x$=&quot;You are getting&quot;+x$+&quot; - you need to eat or drink.&quot;: GO SUB pr</code>]
D 43324 Warns the player when its strength drops into a lower band, and kills it when the strength reaches 0 ("of hunger").
B 43324,4,4 Line number 8401 and length 118
B 43328,118,16*7,6
b 43446 BASIC line 8402
D 43446 #HTML[<code>8402 LET lq=q: IF s=l AND NOT q THEN LET y$=&quot;of hunger&quot;: GO SUB die: GO TO mx</code>]
D 43446 Remembers the strength in lq. A player with no strength dies of hunger (die).
B 43446,4,4 Line number 8402 and length 39
B 43450,39,16*2,7
b 43489 BASIC line 8403
D 43489 #HTML[<code>8403 IF NOT v AND s&gt;lc THEN LET v=VAL &quot;101&quot;+neg: LET b=s: LET s=l</code>]
D 43489 An object word typed alone means "go" towards it (101), or "offer" (102) in a trade (neg=1).
B 43489,4,4 Line number 8403 and length 33
B 43493,33,16*2,1
b 43526 BASIC line 8405
D 43526 #HTML[<code>8405 IF NOT v THEN GO TO mx</code>]
D 43526 No verb: nothing happens.
B 43526,4,4 Line number 8405 and length 8
B 43530,8,8
b 43538 BASIC line 8406
D 43538 #HTML[<code>8406 IF s=l THEN GO TO VAL &quot;8420&quot;</code>]
D 43538 The player carries on at line #LINK(BasicListing#l8420)(8420).
B 43538,4,4 Line number 8406 and length 14
B 43542,14,14
b 43556 BASIC line 8407
D 43556 #HTML[<code>8407 IF s&gt;lc THEN GO SUB ver: GO TO mx</code>]
D 43556 A subject that is not a character gives the verb error.
B 43556,4,4 Line number 8407 and length 15
B 43560,15,15
b 43575 BASIC line 8410
D 43575 #HTML[<code>8410 IF FN l(s)&lt;&gt;h THEN LET e=k6: LET t=s: GO SUB de: GO TO mx</code>]
D 43575 A character that is not here: error 6.
B 43575,4,4 Line number 8410 and length 28
B 43579,28,16,12
b 43607 BASIC line 8420
D 43607 #HTML[<code>8420 LET ll=l: LET iv=o: GO SUB dov: IF NOT e THEN GO SUB rep: LET a$=&quot;&quot;</code>]
D 43607 The player acts.
B 43607,4,4 Line number 8420 and length 33
B 43611,33,16*2,1
b 43644 BASIC line 8430
D 43644 #HTML[<code>8430 GO TO mx</code>]
D 43644 Back to the main loop.
B 43644,4,4 Line number 8430 and length 4
B 43648,4,4
b 43652 BASIC line 9800
D 43652 #HTML[<code>9800 POKE VAL &quot;23659&quot;,z: POKE fad,o: LET a$=&quot;&quot;: PAPER o: BORDER o: CLS : GO SUB v0: LET h=FN l(l): LET ph=h: RANDOMIZE USR ioad: POKE fad+l,o: RANDOMIZE USR priad: GO SUB nloc: GO TO mx</code>]
D 43652 The program starts here (the tape was saved with LINE 9800). It sets up the screen, calls ioad (#R54413) to start the line editor, prints the text window and describes the first location.
B 43652,4,4 Line number 9800 and length 87
B 43656,87,16*5,7
b 43743 BASIC line 9901
D 43743 #HTML[<code>9901 DATA FN w$(n)+&quot; can&&#35;x27;t carry &quot;+FN t$(t)</code>]
D 43743 Lines #LINK(BasicListing#l9901)(9901)-#LINK(BasicListing#l9918)(9918) are the error messages printed by line #LINK(BasicListing#l3980)(3980), one DATA statement per error number.
B 43743,4,4 Line number 9901 and length 31
B 43747,31,16,15
b 43778 BASIC line 9902
D 43778 #HTML[<code>9902 DATA FN h$(n)+&quot; no room to carry &quot;+FN b$(t)</code>]
D 43778 Error 2: no room to carry the object.
B 43778,4,4 Line number 9902 and length 36
B 43782,36,16*2,4
b 43818 BASIC line 9903
D 43818 #HTML[<code>9903 DATA FN h$(n)+&quot; no &quot;+FN w$(t)</code>]
D 43818 Error 3: does not have the object.
B 43818,4,4 Line number 9903 and length 22
B 43822,22,16,6
b 43844 BASIC line 9904
D 43844 #HTML[<code>9904 DATA &quot;Klepto steals &quot;+FN t$(t)</code>]
D 43844 Error 4: the Klepto message.
B 43844,4,4 Line number 9904 and length 25
B 43848,25,16,9
b 43873 BASIC line 9905
D 43873 #HTML[<code>9905 DATA FN b$(c)+&quot; is not a container&quot;</code>]
D 43873 Error 5: not a container.
B 43873,4,4 Line number 9905 and length 30
B 43877,30,16,14
b 43907 BASIC line 9906
D 43907 #HTML[<code>9906 DATA ((FN w$(t)+&quot; is not here&quot;) AND t&lt;=lc)+((&quot;there is no &quot;+FN w$(t)+&quot; here&quot;) AND t&gt;lc)</code>]
D 43907 Error 6: the character or object is not here.
B 43907,4,4 Line number 9906 and length 71
B 43911,71,16*4,7
b 43982 BASIC line 9907
D 43982 #HTML[<code>9907 DATA VAL$ &quot;FN h$(n)+&quot;&quot; &quot;&quot;+(&quot;&quot;a weapon&quot;&quot; AND (t=63 OR t=64 OR t=67 OR t=69))+(&quot;&quot;a shield&quot;&quot; AND (t=65 OR t=72))+(&quot;&quot;a helmet&quot;&quot; AND (t=82 OR t=83))+&quot;&quot; already&quot;&quot;&quot;</code>]
D 43982 Error 7: already has a weapon, shield or helmet.
B 43982,4,4 Line number 9907 and length 121
B 43986,121,16*7,9
b 44107 BASIC line 9909
D 44107 #HTML[<code>9909 DATA FN h$(n)+&quot; only &quot;+STR$ FN m(n)+&quot; crowns&quot;</code>]
D 44107 Error 9: only so many crowns.
B 44107,4,4 Line number 9909 and length 34
B 44111,34,16*2,2
b 44145 BASIC line 9910
D 44145 #HTML[<code>9910 DATA FN h$(n)+&quot; no money&quot;</code>]
D 44145 Error 10: no money.
B 44145,4,4 Line number 9910 and length 20
B 44149,20,16,4
b 44169 BASIC line 9912
D 44169 #HTML[<code>9912 DATA &quot;there is no money here&quot;</code>]
D 44169 Error 12: no money here.
B 44169,4,4 Line number 9912 and length 26
B 44173,26,16,10
b 44199 BASIC line 9913
D 44199 #HTML[<code>9913 DATA &quot;there are only &quot;+STR$ FN q(h)+&quot; crowns here&quot;</code>]
D 44199 Error 13: only so many crowns on the floor.
B 44199,4,4 Line number 9913 and length 41
B 44203,41,16*2,9
b 44244 BASIC line 9914
D 44244 #HTML[<code>9914 DATA &quot;the way &quot;+FN w$(dir)+&quot; is blocked&quot;</code>]
D 44244 Error 14: the way is blocked.
B 44244,4,4 Line number 9914 and length 35
B 44248,35,16*2,3
b 44283 BASIC line 9917
D 44283 #HTML[<code>9917 DATA FN b$(n)+&quot; can&&#35;x27;t &quot;+FN w$(v)+&quot; &quot;+(FN b$(t) AND t&lt;&gt;mt)+(&quot;money&quot; AND t=mt)</code>]
D 44283 Error 17: cannot do that.
B 44283,4,4 Line number 9917 and length 58
B 44287,58,16*3,10
b 44345 BASIC line 9918
D 44345 #HTML[<code>9918 DATA FN i$(n)+&quot; not strong enough&quot;</code>]
D 44345 Error 18: not strong enough.
B 44345,4,4 Line number 9918 and length 29
B 44349,29,16,13
b 44378 Variable n$() (character array)
D 44378 The text window buffer: 640 characters, 20 lines of 32. New text is written to n$(609 TO) and printed by the machine code at priad (#R55019).
B 44378,6,6 Name, length and dimensions
B 44384,640,16
b 45024 Variable d$() (character array)
D 45024 The vocabulary and names of characters, objects and places: 255 entries of 11 characters. The first character of each entry is its length, then the word, then a flag.
B 45024,8,8 Name, length and dimensions
B 45032,11,11 Entry 1: "you" (class 1)
B 45043,11,11 Entry 2: "Loki" (class 1)
B 45054,11,11 Entry 3: "Odin" (class 1)
B 45065,11,11 Entry 4: "Thor" (class 1)
B 45076,11,11 Entry 5: "Boldir" (class 1)
B 45087,11,11 Entry 6: "Saga" (class 1)
B 45098,11,11 Entry 7: "Kon" (class 1)
B 45109,11,11 Entry 8: "Kir" (class 1)
B 45120,11,11 Entry 9: "Thudd" (class 1)
B 45131,11,11 Entry 10: "Hel" (class 1)
B 45142,11,11 Entry 11: "Talis" (class 1)
B 45153,11,11 Entry 12: "Gore" (class 1)
B 45164,11,11 Entry 13: "Nidhog" (class 1)
B 45175,11,11 Entry 14: "Idun" (class 1)
B 45186,11,11 Entry 15: "Heimdal" (class 1)
B 45197,11,11 Entry 16: "Bragi" (class 1)
B 45208,11,11 Entry 17: "Drudge" (class 1)
B 45219,11,11 Entry 18: "Gripe" (class 1)
B 45230,11,11 Entry 19: "Alvin" (class 1)
B 45241,11,11 Entry 20: "Nasher" (class 1)
B 45252,11,11 Entry 21: "Rankle" (class 1)
B 45263,11,11 Entry 22: "Boogi" (class 1)
B 45274,11,11 Entry 23: "Mary" (class 1)
B 45285,11,11 Entry 24: "Klepto" (class 1)
B 45296,11,11 Entry 25: "Od" (class 1)
B 45307,11,11 Entry 26: "Tyr" (class 1)
B 45318,11,11 Entry 27: "Mistra" (class 1)
B 45329,11,11 Entry 28: "Snor" (class 1)
B 45340,11,11 Entry 29: "Glut" (class 1)
B 45351,11,11 Entry 30: "Grunt" (class 1)
B 45362,11,11 Entry 31: "Krank" (class 1)
B 45373,11,11 Entry 32: "Klout" (class 1)
B 45384,11,11 Entry 33: "Leer" (class 1)
B 45395,11,11 Entry 34: "Bug" (class 1)
B 45406,11,11 Entry 35: "Skadi" (class 1)
B 45417,11,11 Entry 36: "Frantic" (class 1)
B 45428,11,11 Entry 37: "Gastro" (class 1)
B 45439,11,11 Entry 38: "Snake" (class 1)
B 45450,11,11 Entry 39: "Raven" (class 1)
B 45461,11,11 Entry 40: "n" (class 1)
B 45472,11,11 Entry 41: "ne" (class 1)
B 45483,11,11 Entry 42: "e" (class 1)
B 45494,11,11 Entry 43: "se" (class 1)
B 45505,11,11 Entry 44: "s" (class 1)
B 45516,11,11 Entry 45: "sw" (class 1)
B 45527,11,11 Entry 46: "w" (class 1)
B 45538,11,11 Entry 47: "nw" (class 1)
B 45549,11,11 Entry 48: blank (class 32)
B 45560,11,11 Entry 49: blank (class 32)
B 45571,11,11 Entry 50: blank (class 32)
B 45582,11,11 Entry 51: blank (class 32)
B 45593,11,11 Entry 52: blank (class 32)
B 45604,11,11 Entry 53: blank (class 32)
B 45615,11,11 Entry 54: blank (class 32)
B 45626,11,11 Entry 55: blank (class 32)
B 45637,11,11 Entry 56: blank (class 32)
B 45648,11,11 Entry 57: blank (class 32)
B 45659,11,11 Entry 58: blank (class 32)
B 45670,11,11 Entry 59: blank (class 32)
B 45681,11,11 Entry 60: blank (class 32)
B 45692,11,11 Entry 61: blank (class 32)
B 45703,11,11 Entry 62: blank (class 32)
B 45714,11,11 Entry 63: "axe" (class 1)
B 45725,11,11 Entry 64: "Felstrong" (class 1)
B 45736,11,11 Entry 65: "shield" (class 1)
B 45747,11,11 Entry 66: "lightning" (class 1)
B 45758,11,11 Entry 67: "sword" (class 1)
B 45769,11,11 Entry 68: "chest" (class 1)
B 45780,11,11 Entry 69: "Skalir" (class 1)
B 45791,11,11 Entry 70: "wine" (class 1)
B 45802,11,11 Entry 71: "jewel" (class 1)
B 45813,11,11 Entry 72: "Skornir" (class 1)
B 45824,11,11 Entry 73: "cupboard" (class 1)
B 45835,11,11 Entry 74: blank (class 1)
B 45846,11,11 Entry 75: blank (class 1)
B 45857,11,11 Entry 76: "stone" (class 1)
B 45868,11,11 Entry 77: "rock" (class 1)
B 45879,11,11 Entry 78: "Drapnir" (class 1)
B 45890,11,11 Entry 79: "Ofnir" (class 1)
B 45901,11,11 Entry 80: "key" (class 1)
B 45912,11,11 Entry 81: blank (class 1)
B 45923,11,11 Entry 82: "Grimnir" (class 1)
B 45934,11,11 Entry 83: "helmet" (class 1)
B 45945,11,11 Entry 84: blank (class 1)
B 45956,11,11 Entry 85: "ring" (class 1)
B 45967,11,11 Entry 86: blank (class 1)
B 45978,11,11 Entry 87: "fireball" (class 1)
B 45989,11,11 Entry 88: "north" (class 1)
B 46000,11,11 Entry 89: "northeast" (class 1)
B 46011,11,11 Entry 90: "east" (class 1)
B 46022,11,11 Entry 91: "southeast" (class 1)
B 46033,11,11 Entry 92: "south" (class 1)
B 46044,11,11 Entry 93: "southwest" (class 1)
B 46055,11,11 Entry 94: "west" (class 1)
B 46066,11,11 Entry 95: "northwest" (class 1)
B 46077,11,11 Entry 96: "food" (class 1)
B 46088,11,11 Entry 97: "crown" (class 1)
B 46099,11,11 Entry 98: blank (class 1)
B 46110,11,11 Entry 99: "me" (class 1)
B 46121,11,11 Entry 100: blank (class 32)
B 46132,11,11 Entry 101: "go" (class 2)
B 46143,11,11 Entry 102: "offer" (class 2)
B 46154,11,11 Entry 103: "get" (class 2)
B 46165,11,11 Entry 104: "take" (class 2)
B 46176,11,11 Entry 105: "hit" (class 2)
B 46187,11,11 Entry 106: "attack" (class 2)
B 46198,11,11 Entry 107: "kill" (class 2)
B 46209,11,11 Entry 108: "drop" (class 2)
B 46220,11,11 Entry 109: "throw" (class 2)
B 46231,11,11 Entry 110: "jump" (class 2)
B 46242,11,11 Entry 111: blank (class 2)
B 46253,11,11 Entry 112: "put" (class 2)
B 46264,11,11 Entry 113: blank (class 2)
B 46275,11,11 Entry 114: "drink" (class 2)
B 46286,11,11 Entry 115: "give" (class 2)
B 46297,11,11 Entry 116: "buy" (class 2)
B 46308,11,11 Entry 117: "sell" (class 2)
B 46319,11,11 Entry 118: "eat" (class 2)
B 46330,11,11 Entry 119: "open" (class 2)
B 46341,11,11 Entry 120: "summon" (class 2)
B 46352,11,11 Entry 121: "close" (class 2)
B 46363,11,11 Entry 122: "shut" (class 2)
B 46374,11,11 Entry 123: "unlock" (class 2)
B 46385,11,11 Entry 124: "lock" (class 2)
B 46396,11,11 Entry 125: blank (class 2)
B 46407,11,11 Entry 126: blank (class 2)
B 46418,11,11 Entry 127: blank (class 2)
B 46429,11,11 Entry 128: blank (class 2)
B 46440,11,11 Entry 129: blank (class 2)
B 46451,11,11 Entry 130: blank (class 2)
B 46462,11,11 Entry 131: blank (class 2)
B 46473,11,11 Entry 132: "l" (class 7)
B 46484,11,11 Entry 133: "r" (class 7)
B 46495,11,11 Entry 134: "pause" (class 7)
B 46506,11,11 Entry 135: "save" (class 7)
B 46517,11,11 Entry 136: "list" (class 7)
B 46528,11,11 Entry 137: blank (class 0)
B 46539,11,11 Entry 138: "who" (class 7)
B 46550,11,11 Entry 139: "load" (class 7)
B 46561,11,11 Entry 140: "print" (class 7)
B 46572,11,11 Entry 141: "noprint" (class 7)
B 46583,11,11 Entry 142: "copy" (class 7)
B 46594,11,11 Entry 143: "what" (class 7)
B 46605,11,11 Entry 144: "where" (class 7)
B 46616,11,11 Entry 145: "help" (class 7)
B 46627,11,11 Entry 146: "how" (class 7)
B 46638,11,11 Entry 147: blank (class 32)
B 46649,11,11 Entry 148: blank (class 32)
B 46660,11,11 Entry 149: blank (class 32)
B 46671,11,11 Entry 150: blank (class 32)
B 46682,11,11 Entry 151: blank (class 3)
B 46693,11,11 Entry 152: blank (class 3)
B 46704,11,11 Entry 153: "with" (class 3)
B 46715,11,11 Entry 154: "to" (class 3)
B 46726,11,11 Entry 155: "from" (class 3)
B 46737,11,11 Entry 156: blank (class 3)
B 46748,11,11 Entry 157: blank (class 3)
B 46759,11,11 Entry 158: blank (class 3)
B 46770,11,11 Entry 159: blank (class 3)
B 46781,11,11 Entry 160: "for" (class 3)
B 46792,11,11 Entry 161: "and" (class 5)
B 46803,11,11 Entry 162: "the" (class 5)
B 46814,11,11 Entry 163: "a" (class 5)
B 46825,11,11 Entry 164: "an" (class 5)
B 46836,11,11 Entry 165: "now" (class 5)
B 46847,11,11 Entry 166: "got" (class 5)
B 46858,11,11 Entry 167: "here" (class 5)
B 46869,11,11 Entry 168: "at" (class 5)
B 46880,11,11 Entry 169: "off" (class 5)
B 46891,11,11 Entry 170: "your" (class 5)
B 46902,11,11 Entry 171: "my" (class 5)
B 46913,11,11 Entry 172: "in" (class 5)
B 46924,11,11 Entry 173: "into" (class 5)
B 46935,11,11 Entry 174: "please" (class 5)
B 46946,11,11 Entry 175: "hallo" (class 5)
B 46957,11,11 Entry 176: "thankyou" (class 5)
B 46968,11,11 Entry 177: "goodbye" (class 5)
B 46979,11,11 Entry 178: "Ecstasy" (class 5)
B 46990,11,11 Entry 179: blank (class 32)
B 47001,11,11 Entry 180: blank (class 32)
B 47012,11,11 Entry 181: blank (class 32)
B 47023,11,11 Entry 182: blank (class 32)
B 47034,11,11 Entry 183: "Krank's" (class 5)
B 47045,11,11 Entry 184: "VALHALLA" (class 5)
B 47056,11,11 Entry 185: "Loki's" (class 5)
B 47067,11,11 Entry 186: "Thor's" (class 5)
B 47078,11,11 Entry 187: blank (class 5)
B 47089,11,11 Entry 188: blank (class 5)
B 47100,11,11 Entry 189: blank (class 5)
B 47111,11,11 Entry 190: "Asnir" (class 5)
B 47122,11,11 Entry 191: blank (class 32)
B 47133,11,11 Entry 192: blank (class 32)
B 47144,11,11 Entry 193: blank (class 32)
B 47155,11,11 Entry 194: blank (class 32)
B 47166,11,11 Entry 195: blank (class 32)
B 47177,11,11 Entry 196: "Trouble" (class 5)
B 47188,11,11 Entry 197: blank (class 5)
B 47199,11,11 Entry 198: blank (class 5)
B 47210,11,11 Entry 199: "Klepto's" (class 5)
B 47221,11,11 Entry 200: "Despair" (class 5)
B 47232,11,11 Entry 201: "Hellgate" (class 5)
B 47243,11,11 Entry 202: "Krank's" (class 5)
B 47254,11,11 Entry 203: blank (class 5)
B 47265,11,11 Entry 204: blank (class 5)
B 47276,11,11 Entry 205: "Valheim" (class 5)
B 47287,11,11 Entry 206: blank (class 5)
B 47298,11,11 Entry 207: blank (class 5)
B 47309,11,11 Entry 208: "Hel's" (class 5)
B 47320,11,11 Entry 209: blank (class 5)
B 47331,11,11 Entry 210: blank (class 5)
B 47342,11,11 Entry 211: blank (class 5)
B 47353,11,11 Entry 212: "Rankle's" (class 5)
B 47364,11,11 Entry 213: blank (class 32)
B 47375,11,11 Entry 214: blank (class 32)
B 47386,11,11 Entry 215: blank (class 32)
B 47397,11,11 Entry 216: blank (class 32)
B 47408,11,11 Entry 217: blank (class 32)
B 47419,11,11 Entry 218: blank (class 32)
B 47430,11,11 Entry 219: blank (class 32)
B 47441,11,11 Entry 220: blank (class 32)
B 47452,11,11 Entry 221: blank (class 32)
B 47463,11,11 Entry 222: blank (class 32)
B 47474,11,11 Entry 223: blank (class 32)
B 47485,11,11 Entry 224: blank (class 32)
B 47496,11,11 Entry 225: blank (class 32)
B 47507,11,11 Entry 226: blank (class 32)
B 47518,11,11 Entry 227: blank (class 32)
B 47529,11,11 Entry 228: blank (class 32)
B 47540,11,11 Entry 229: blank (class 32)
B 47551,11,11 Entry 230: blank (class 32)
B 47562,11,11 Entry 231: blank (class 32)
B 47573,11,11 Entry 232: blank (class 32)
B 47584,11,11 Entry 233: blank (class 32)
B 47595,11,11 Entry 234: blank (class 32)
B 47606,11,11 Entry 235: blank (class 32)
B 47617,11,11 Entry 236: blank (class 32)
B 47628,11,11 Entry 237: blank (class 32)
B 47639,11,11 Entry 238: blank (class 32)
B 47650,11,11 Entry 239: blank (class 32)
B 47661,11,11 Entry 240: blank (class 32)
B 47672,11,11 Entry 241: "wank" (class 6)
B 47683,11,11 Entry 242: "bugger" (class 6)
B 47694,11,11 Entry 243: "fuck" (class 6)
B 47705,11,11 Entry 244: "fucker" (class 6)
B 47716,11,11 Entry 245: "fucking" (class 6)
B 47727,11,11 Entry 246: "cunt" (class 6)
B 47738,11,11 Entry 247: "shit" (class 6)
B 47749,11,11 Entry 248: "wanker" (class 6)
B 47760,11,11 Entry 249: "crap" (class 6)
B 47771,11,11 Entry 250: "rape" (class 6)
B 47782,11,11 Entry 251: "screw" (class 6)
B 47793,11,11 Entry 252: "damn" (class 6)
B 47804,11,11 Entry 253: "bloody" (class 6)
B 47815,11,11 Entry 254: "piss" (class 6)
B 47826,11,11 Entry 255: blank (class 32)
b 47837 Variable l (number)
D 47837 The number 1, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 47837,6,6
b 47843 Variable o (number)
D 47843 The number 0, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 47843,6,6
b 47849 Variable z (number)
D 47849 The number 2, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 47849,6,6
b 47855 Variable p$() (character array)
D 47855 Properties: 100 entries of 3 characters. FN w and FN j (line #LINK(BasicListing#l42)(42)) read the second and third characters. FN s reads the first, but it is used only by FN t, which is never called. For an object, p$(t,2) is its weight and p$(t,3) its value. For a character, p$(n,2) is the weight it is carrying, and p$(n,3) is its home, which line #LINK(BasicListing#l4010)(4010) compares with the location. Line #LINK(BasicListing#l1360)(1360) compares p$(n,1) with "9". If it is above "9", as it is for Gore, Raven, Nidhog and Nasher, the attacker steps next to the defender before a fight; the values 51 to 55 of the other characters do nothing. See the #LINK(Characters#p1)(Characters page).
B 47855,8,8 Name, length and dimensions
B 47863,3,3 Properties of 1 (you)
B 47866,3,3 Properties of 2 (Loki)
B 47869,3,3 Properties of 3 (Odin)
B 47872,3,3 Properties of 4 (Thor)
B 47875,3,3 Properties of 5 (Boldir)
B 47878,3,3 Properties of 6 (Saga)
B 47881,3,3 Properties of 7 (Kon)
B 47884,3,3 Properties of 8 (Kir)
B 47887,3,3 Properties of 9 (Thudd)
B 47890,3,3 Properties of 10 (Hel)
B 47893,3,3 Properties of 11 (Talis)
B 47896,3,3 Properties of 12 (Gore)
B 47899,3,3 Properties of 13 (Nidhog)
B 47902,3,3 Properties of 14 (Idun)
B 47905,3,3 Properties of 15 (Heimdal)
B 47908,3,3 Properties of 16 (Bragi)
B 47911,3,3 Properties of 17 (Drudge)
B 47914,3,3 Properties of 18 (Gripe)
B 47917,3,3 Properties of 19 (Alvin)
B 47920,3,3 Properties of 20 (Nasher)
B 47923,3,3 Properties of 21 (Rankle)
B 47926,3,3 Properties of 22 (Boogi)
B 47929,3,3 Properties of 23 (Mary)
B 47932,3,3 Properties of 24 (Klepto)
B 47935,3,3 Properties of 25 (Od)
B 47938,3,3 Properties of 26 (Tyr)
B 47941,3,3 Properties of 27 (Mistra)
B 47944,3,3 Properties of 28 (Snor)
B 47947,3,3 Properties of 29 (Glut)
B 47950,3,3 Properties of 30 (Grunt)
B 47953,3,3 Properties of 31 (Krank)
B 47956,3,3 Properties of 32 (Klout)
B 47959,3,3 Properties of 33 (Leer)
B 47962,3,3 Properties of 34 (Bug)
B 47965,3,3 Properties of 35 (Skadi)
B 47968,3,3 Properties of 36 (Frantic)
B 47971,3,3 Properties of 37 (Gastro)
B 47974,3,3 Properties of 38 (Snake)
B 47977,3,3 Properties of 39 (Raven)
B 47980,3,3 Properties of 40 (n)
B 47983,3,3 Properties of 41 (ne)
B 47986,3,3 Properties of 42 (e)
B 47989,3,3 Properties of 43 (se)
B 47992,3,3 Properties of 44 (s)
B 47995,3,3 Properties of 45 (sw)
B 47998,3,3 Properties of 46 (w)
B 48001,3,3 Properties of 47 (nw)
B 48004,3,3 Properties of 48
B 48007,3,3 Properties of 49
B 48010,3,3 Properties of 50
B 48013,3,3 Properties of 51
B 48016,3,3 Properties of 52
B 48019,3,3 Properties of 53
B 48022,3,3 Properties of 54
B 48025,3,3 Properties of 55
B 48028,3,3 Properties of 56
B 48031,3,3 Properties of 57
B 48034,3,3 Properties of 58
B 48037,3,3 Properties of 59
B 48040,3,3 Properties of 60
B 48043,3,3 Properties of 61
B 48046,3,3 Properties of 62
B 48049,3,3 Properties of 63 (axe)
B 48052,3,3 Properties of 64 (Felstrong)
B 48055,3,3 Properties of 65 (shield)
B 48058,3,3 Properties of 66 (lightning)
B 48061,3,3 Properties of 67 (sword)
B 48064,3,3 Properties of 68 (chest)
B 48067,3,3 Properties of 69 (Skalir)
B 48070,3,3 Properties of 70 (wine)
B 48073,3,3 Properties of 71 (jewel)
B 48076,3,3 Properties of 72 (Skornir)
B 48079,3,3 Properties of 73 (cupboard)
B 48082,3,3 Properties of 74
B 48085,3,3 Properties of 75
B 48088,3,3 Properties of 76 (stone)
B 48091,3,3 Properties of 77 (rock)
B 48094,3,3 Properties of 78 (Drapnir)
B 48097,3,3 Properties of 79 (Ofnir)
B 48100,3,3 Properties of 80 (key)
B 48103,3,3 Properties of 81
B 48106,3,3 Properties of 82 (Grimnir)
B 48109,3,3 Properties of 83 (helmet)
B 48112,3,3 Properties of 84
B 48115,3,3 Properties of 85 (ring)
B 48118,3,3 Properties of 86
B 48121,3,3 Properties of 87 (fireball)
B 48124,3,3 Properties of 88 (north)
B 48127,3,3 Properties of 89 (northeast)
B 48130,3,3 Properties of 90 (east)
B 48133,3,3 Properties of 91 (southeast)
B 48136,3,3 Properties of 92 (south)
B 48139,3,3 Properties of 93 (southwest)
B 48142,3,3 Properties of 94 (west)
B 48145,3,3 Properties of 95 (northwest)
B 48148,3,3 Properties of 96 (food)
B 48151,3,3 Properties of 97 (crown)
B 48154,3,3 Properties of 98
B 48157,3,3 Properties of 99 (me)
B 48160,3,3 Properties of 100
b 48163 Variable c$() (character array)
D 48163 Character records: 39 entries of 20 characters, read by the functions defined at lines #LINK(BasicListing#l38)(38)-#LINK(BasicListing#l62)(62). Characters 1-12 are the objects carried: 1 is a weapon, 2 a shield, 3 a helmet, and 4-12 anything else. Character 13 is the location (FN l), 14 the position on screen (FN x), and 15-16 the money (FN m). Characters 17-19 hold six values in their nibbles (FN g, FN h, FN y, FN b, FN i, FN p), which decide how the characters behave. Character 20 is the strength (FN k), whose maximum is FN y*16+15 (FN s$).
B 48163,8,8 Name, length and dimensions
B 48171,20,16,4 Character 1: you
B 48191,20,16,4 Character 2: Loki
B 48211,20,16,4 Character 3: Odin
B 48231,20,16,4 Character 4: Thor
B 48251,20,16,4 Character 5: Boldir
B 48271,20,16,4 Character 6: Saga
B 48291,20,16,4 Character 7: Kon
B 48311,20,16,4 Character 8: Kir
B 48331,20,16,4 Character 9: Thudd
B 48351,20,16,4 Character 10: Hel
B 48371,20,16,4 Character 11: Talis
B 48391,20,16,4 Character 12: Gore
B 48411,20,16,4 Character 13: Nidhog
B 48431,20,16,4 Character 14: Idun
B 48451,20,16,4 Character 15: Heimdal
B 48471,20,16,4 Character 16: Bragi
B 48491,20,16,4 Character 17: Drudge
B 48511,20,16,4 Character 18: Gripe
B 48531,20,16,4 Character 19: Alvin
B 48551,20,16,4 Character 20: Nasher
B 48571,20,16,4 Character 21: Rankle
B 48591,20,16,4 Character 22: Boogi
B 48611,20,16,4 Character 23: Mary
B 48631,20,16,4 Character 24: Klepto
B 48651,20,16,4 Character 25: Od
B 48671,20,16,4 Character 26: Tyr
B 48691,20,16,4 Character 27: Mistra
B 48711,20,16,4 Character 28: Snor
B 48731,20,16,4 Character 29: Glut
B 48751,20,16,4 Character 30: Grunt
B 48771,20,16,4 Character 31: Krank
B 48791,20,16,4 Character 32: Klout
B 48811,20,16,4 Character 33: Leer
B 48831,20,16,4 Character 34: Bug
B 48851,20,16,4 Character 35: Skadi
B 48871,20,16,4 Character 36: Frantic
B 48891,20,16,4 Character 37: Gastro
B 48911,20,16,4 Character 38: Snake
B 48931,20,16,4 Character 39: Raven
b 48951 Variable m$() (character array)
D 48951 The map: 81 locations (a 9x9 grid) of 18 characters. Character 1 is the terrain (above 128 for a special location in s$), 2 the exits (one bit per direction, line #LINK(BasicListing#l3760)(3760)), 3 the ringway destination, 4-5 the money on the floor (FN q), 6-17 six objects with their positions, and 18 a building feature for graphics command 18. Locations 1-45 are Hell; the rest are Midgard and, in the right-hand columns, Asgard (line #LINK(BasicListing#l3915)(3915)).
B 48951,8,8 Name, length and dimensions
B 48959,18,16,2 Location 1: special location 21, a cave, Hell
B 48977,18,16,2 Location 2: a cave, Hell
B 48995,18,16,2 Location 3: special location 20, inside a hall, Hell
B 49013,18,16,2 Location 4: special location 4, inside a hall, Hell
B 49031,18,16,2 Location 5: an icy waste, Hell
B 49049,18,16,2 Location 6: special location 2, a cave, Hell
B 49067,18,16,2 Location 7: an icy waste, Hell
B 49085,18,16,2 Location 8: special location 16, a marsh, Hell
B 49103,18,16,2 Location 9: a plain, Hell
B 49121,18,16,2 Location 10: a cave, Hell
B 49139,18,16,2 Location 11: special location 33, a cave, Hell
B 49157,18,16,2 Location 12: a cave, Hell
B 49175,18,16,2 Location 13: the mountains, Hell
B 49193,18,16,2 Location 14: special location 13 (Asnir), the mountains, Hell
B 49211,18,16,2 Location 15: special location 18, the mountains, Hell
B 49229,18,16,2 Location 16: an icy waste, Hell
B 49247,18,16,2 Location 17: special location 17, a plain, Hell
B 49265,18,16,2 Location 18: the mountains, Hell
B 49283,18,16,2 Location 19: special location 34, inside a hall, Hell
B 49301,18,16,2 Location 20: an icy waste, Hell
B 49319,18,16,2 Location 21: special location 32, an icy waste, Hell
B 49337,18,16,2 Location 22: a marsh, Hell
B 49355,18,16,2 Location 23: a marsh, Hell
B 49373,18,16,2 Location 24: special location 14, a cave, Hell
B 49391,18,16,2 Location 25: special location 15, a cave, Hell
B 49409,18,16,2 Location 26: a cave, Hell
B 49427,18,16,2 Location 27: special location 12, an area of lakes, Hell
B 49445,18,16,2 Location 28: special location 23 (Despair), inside a hall, Hell
B 49463,18,16,2 Location 29: an icy waste, Hell
B 49481,18,16,2 Location 30: special location 31 (Hel's), inside a hall, Hell
B 49499,18,16,2 Location 31: an icy waste, Hell
B 49517,18,16,2 Location 32: special location 22 (Klepto's), inside a hall, Hell
B 49535,18,16,2 Location 33: a marsh, Hell
B 49553,18,16,2 Location 34: a marsh, Hell
B 49571,18,16,2 Location 35: special location 36, a marsh, Hell
B 49589,18,16,2 Location 36: the mountains, Hell
B 49607,18,16,2 Location 37: special location 5, inside a hall, Hell
B 49625,18,16,2 Location 38: inside a hall, Hell
B 49643,18,16,2 Location 39: an icy waste, Hell
B 49661,18,16,2 Location 40: special location 35 (Rankle's), inside a hall, Hell
B 49679,18,16,2 Location 41: special location 19 (Trouble), inside a hall, Hell
B 49697,18,16,2 Location 42: a cave, Hell
B 49715,18,16,2 Location 43: an icy waste, Hell
B 49733,18,16,2 Location 44: special location 3, the mountains, Hell
B 49751,18,16,2 Location 45: a forest, Hell
B 49769,18,16,2 Location 46: a cave, Midgard
B 49787,18,16,2 Location 47: a marsh, Midgard
B 49805,18,16,2 Location 48: special location 24 (Hellgate), a marsh, Midgard
B 49823,18,16,2 Location 49: a marsh, Midgard
B 49841,18,16,2 Location 50: special location 30, the mountains, Midgard
B 49859,18,16,2 Location 51: special location 29, an area of lakes, Asgard
B 49877,18,16,2 Location 52: an area of lakes, Asgard
B 49895,18,16,2 Location 53: the mountains, Asgard
B 49913,18,16,2 Location 54: a marsh, Asgard
B 49931,18,16,2 Location 55: a forest, Midgard
B 49949,18,16,2 Location 56: special location 26, a plain, Midgard
B 49967,18,16,2 Location 57: inside a hall, Midgard
B 49985,18,16,2 Location 58: a plain, Midgard
B 50003,18,16,2 Location 59: inside a hall, Midgard
B 50021,18,16,2 Location 60: inside a hall, Asgard
B 50039,18,16,2 Location 61: a forest, Asgard
B 50057,18,16,2 Location 62: inside a hall, Asgard
B 50075,18,16,2 Location 63: special location 11, an area of lakes, Asgard
B 50093,18,16,2 Location 64: an area of lakes, Midgard
B 50111,18,16,2 Location 65: special location 25 (Krank's), inside a hall, Midgard
B 50129,18,16,2 Location 66: special location 10, inside a hall, Midgard
B 50147,18,16,2 Location 67: a forest, Midgard
B 50165,18,16,2 Location 68: a marsh, Midgard
B 50183,18,16,2 Location 69: special location 27, a forest, Asgard
B 50201,18,16,2 Location 70: the mountains, Asgard
B 50219,18,16,2 Location 71: special location 28 (Valheim), an area of lakes, Asgard
B 50237,18,16,2 Location 72: special location 8 (Loki's), inside a hall, Asgard
B 50255,18,16,2 Location 73: special location 6 (Krank's), inside a hall, Midgard
B 50273,18,16,2 Location 74: a marsh, Midgard
B 50291,18,16,2 Location 75: the mountains, Midgard
B 50309,18,16,2 Location 76: an area of lakes, Midgard
B 50327,18,16,2 Location 77: inside a hall, Midgard
B 50345,18,16,2 Location 78: inside a hall, Asgard
B 50363,18,16,2 Location 79: special location 9 (Thor's), inside a hall, Asgard
B 50381,18,16,2 Location 80: special location 7 (VALHALLA), inside a hall, Asgard
B 50399,18,16,2 Location 81: special location 1 (Ecstasy), inside a hall, Asgard
b 50417 Variable d() (numeric array)
D 50417 The direction each character is facing.
B 50417,3,3 Name and length
B 50420,198,16*12,6
b 50618 Variable g$() (character array)
D 50618 What is on screen: two rows of 32 positions, one for characters and one for objects.
B 50618,10,8,2 Name, length and dimensions
B 50628,128,2
b 50756 Variable s$() (character array)
D 50756 Special locations (halls and buildings): 36 entries of 9 characters.
B 50756,8,8 Name, length and dimensions
B 50764,9,9 Special location 1: Ecstasy
B 50773,9,9 Special location 2
B 50782,9,9 Special location 3
B 50791,9,9 Special location 4
B 50800,9,9 Special location 5
B 50809,9,9 Special location 6: Krank's
B 50818,9,9 Special location 7: VALHALLA
B 50827,9,9 Special location 8: Loki's
B 50836,9,9 Special location 9: Thor's
B 50845,9,9 Special location 10
B 50854,9,9 Special location 11
B 50863,9,9 Special location 12
B 50872,9,9 Special location 13: Asnir
B 50881,9,9 Special location 14
B 50890,9,9 Special location 15
B 50899,9,9 Special location 16
B 50908,9,9 Special location 17
B 50917,9,9 Special location 18
B 50926,9,9 Special location 19: Trouble
B 50935,9,9 Special location 20
B 50944,9,9 Special location 21
B 50953,9,9 Special location 22: Klepto's
B 50962,9,9 Special location 23: Despair
B 50971,9,9 Special location 24: Hellgate
B 50980,9,9 Special location 25: Krank's
B 50989,9,9 Special location 26
B 50998,9,9 Special location 27
B 51007,9,9 Special location 28: Valheim
B 51016,9,9 Special location 29
B 51025,9,9 Special location 30
B 51034,9,9 Special location 31: Hel's
B 51043,9,9 Special location 32
B 51052,9,9 Special location 33
B 51061,9,9 Special location 34
B 51070,9,9 Special location 35: Rankle's
B 51079,9,9 Special location 36
b 51088 Variable n (number)
D 51088 Holds 1 when the game is loaded.
B 51088,6,6
b 51094 Variable g (number)
D 51094 Holds 1 when the game is loaded.
B 51094,6,6
b 51100 Variable x (number)
D 51100 Holds 1 when the game is loaded.
B 51100,6,6
b 51106 Variable y (number)
D 51106 Holds 0 when the game is loaded.
B 51106,6,6
b 51112 Variable a (number)
D 51112 Holds 0 when the game is loaded.
B 51112,6,6
b 51118 Variable d (number)
D 51118 Holds 0 when the game is loaded.
B 51118,6,6
b 51124 Variable w (number)
D 51124 Holds 0 when the game is loaded.
B 51124,6,6
b 51130 Variable s (number)
D 51130 Holds 0 when the game is loaded.
B 51130,6,6
b 51136 Variable v (number)
D 51136 Holds 0 when the game is loaded.
B 51136,6,6
b 51142 Variable b (number)
D 51142 Holds 0 when the game is loaded.
B 51142,6,6
b 51148 Variable c (number)
D 51148 Holds 0 when the game is loaded.
B 51148,6,6
b 51154 Variable so (number)
D 51154 Holds 0 when the game is loaded.
B 51154,7,7
b 51161 Variable im (number)
D 51161 Holds 0 when the game is loaded.
B 51161,7,7
b 51168 Variable ex (number)
D 51168 Holds 0 when the game is loaded.
B 51168,7,7
b 51175 Variable ca (number)
D 51175 Holds 0 when the game is loaded.
B 51175,7,7
b 51182 Variable sc (number)
D 51182 Holds 0 when the game is loaded.
B 51182,7,7
b 51189 Variable p (number)
D 51189 Holds 0 when the game is loaded.
B 51189,6,6
b 51195 Variable q (number)
D 51195 Holds 0 when the game is loaded.
B 51195,6,6
b 51201 Variable e (number)
D 51201 Holds 0 when the game is loaded.
B 51201,6,6
b 51207 Variable t (number)
D 51207 Holds 0 when the game is loaded.
B 51207,6,6
b 51213 Variable k3 (number)
D 51213 The number 3, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51213,7,7
b 51220 Variable k4 (number)
D 51220 The number 4, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51220,7,7
b 51227 Variable k5 (number)
D 51227 The number 5, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51227,7,7
b 51234 Variable k6 (number)
D 51234 The number 6, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51234,7,7
b 51241 Variable k7 (number)
D 51241 The number 7, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51241,7,7
b 51248 Variable k8 (number)
D 51248 The number 8, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51248,7,7
b 51255 Variable k9 (number)
D 51255 The number 9, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51255,7,7
b 51262 Variable l0 (number)
D 51262 The number 10, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51262,7,7
b 51269 Variable l1 (number)
D 51269 The number 11, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51269,7,7
b 51276 Variable l2 (number)
D 51276 The number 12, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51276,7,7
b 51283 Variable l3 (number)
D 51283 The number 13, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51283,7,7
b 51290 Variable l4 (number)
D 51290 The number 14, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51290,7,7
b 51297 Variable l5 (number)
D 51297 The number 15, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51297,7,7
b 51304 Variable l6 (number)
D 51304 The number 16, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51304,7,7
b 51311 Variable l7 (number)
D 51311 The number 17, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51311,7,7
b 51318 Variable l8 (number)
D 51318 The number 18, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51318,7,7
b 51325 Variable l9 (number)
D 51325 The number 19, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51325,7,7
b 51332 Variable z0 (number)
D 51332 The number 20, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51332,7,7
b 51339 Variable gi (number)
D 51339 Holds the address of #R63407, for use with USR.
B 51339,7,7
b 51346 Variable gx (number)
D 51346 Holds 15: GO SUB gx or GO TO gx goes to line #LINK(BasicListing#l15)(15).
B 51346,7,7
b 51353 Variable co (number)
D 51353 Holds 1 when the game is loaded.
B 51353,7,7
b 51360 Variable ww (number)
D 51360 Holds 32 when the game is loaded.
B 51360,7,7
b 51367 Variable bs (number)
D 51367 Holds 12 when the game is loaded.
B 51367,7,7
b 51374 Variable lc (number)
D 51374 Holds 39 when the game is loaded.
B 51374,7,7
b 51381 Variable ln (number)
D 51381 Holds 100 when the game is loaded.
B 51381,7,7
b 51388 Variable mb (number)
D 51388 Holds 9 when the game is loaded.
B 51388,7,7
b 51395 Variable ep (number)
D 51395 Holds 1 when the game is loaded.
B 51395,7,7
b 51402 Variable pf (number)
D 51402 Holds 0 when the game is loaded.
B 51402,7,7
b 51409 Variable neg (number)
D 51409 Holds 0 when the game is loaded.
B 51409,8,8
b 51417 Variable la (number)
D 51417 Holds 0 when the game is loaded.
B 51417,7,7
b 51424 Variable he (number)
D 51424 Holds 0 when the game is loaded.
B 51424,7,7
b 51431 Variable fo (number)
D 51431 Holds 230 when the game is loaded.
B 51431,7,7
b 51438 Variable gp (number)
D 51438 Holds 7050: GO SUB gp or GO TO gp goes to line #LINK(BasicListing#l7050)(7050).
B 51438,7,7
b 51445 Variable gm (number)
D 51445 Holds 7100: GO SUB gm or GO TO gm goes to line #LINK(BasicListing#l7100)(7100).
B 51445,7,7
b 51452 Variable mo (number)
D 51452 Holds 3600 when the game is loaded.
B 51452,7,7
b 51459 Variable np (number)
D 51459 Holds 5000 when the game is loaded.
B 51459,7,7
b 51466 Variable pr (number)
D 51466 Holds 5010: GO SUB pr or GO TO pr goes to line #LINK(BasicListing#l5010)(5010).
B 51466,7,7
b 51473 Variable lf (number)
D 51473 Holds 5030: GO SUB lf or GO TO lf goes to line #LINK(BasicListing#l5030)(5030).
B 51473,7,7
b 51480 Variable dov (number)
D 51480 Holds 5450: GO SUB dov or GO TO dov goes to line #LINK(BasicListing#l5450)(5450).
B 51480,8,8
b 51488 Variable rf (number)
D 51488 Holds 200: GO SUB rf or GO TO rf goes to line #LINK(BasicListing#l200)(200).
B 51488,7,7
b 51495 Variable iv (number)
D 51495 Holds 0 when the game is loaded.
B 51495,7,7
b 51502 Variable de (number)
D 51502 Holds 3980: GO SUB de or GO TO de goes to line #LINK(BasicListing#l3980)(3980).
B 51502,7,7
b 51509 Variable c() (numeric array)
B 51509,3,3 Name and length
B 51512,43,16*2,11
b 51555 Variable k() (numeric array)
B 51555,3,3 Name and length
B 51558,43,16*2,11
b 51601 Variable i (FOR-NEXT control variable)
B 51601,19,8*2,3
b 51620 Variable nn (number)
D 51620 Holds 88 when the game is loaded.
B 51620,7,7
b 51627 Variable ne (number)
D 51627 Holds 89 when the game is loaded.
B 51627,7,7
b 51634 Variable ea (number)
D 51634 Holds 90 when the game is loaded.
B 51634,7,7
b 51641 Variable se (number)
D 51641 Holds 91 when the game is loaded.
B 51641,7,7
b 51648 Variable ss (number)
D 51648 Holds 92 when the game is loaded.
B 51648,7,7
b 51655 Variable sw (number)
D 51655 Holds 93 when the game is loaded.
B 51655,7,7
b 51662 Variable we (number)
D 51662 Holds 94 when the game is loaded.
B 51662,7,7
b 51669 Variable nw (number)
D 51669 Holds 95 when the game is loaded.
B 51669,7,7
b 51676 Variable ll (number)
D 51676 Holds 1 when the game is loaded.
B 51676,7,7
b 51683 Variable a$ (string)
B 51683,3,3 Name and length
b 51686 Variable o1 (number)
D 51686 Holds 0 when the game is loaded.
B 51686,7,7
b 51693 Variable o2 (number)
D 51693 Holds 0 when the game is loaded.
B 51693,7,7
b 51700 Variable con (number)
D 51700 Holds 255 when the game is loaded.
B 51700,8,8
b 51708 Variable rad (number)
D 51708 Holds the address of the parser results (#R53350), for use with PEEK.
B 51708,8,8
b 51716 Variable syntad (number)
D 51716 Holds the address of #R53363, for use with USR.
B 51716,11,8,3
b 51727 Variable ioad (number)
D 51727 Holds the address of #R54413, for use with USR.
B 51727,9,8,1
b 51736 Variable priad (number)
D 51736 Holds the address of #R55019, for use with USR.
B 51736,10,8,2
b 51746 Variable fad (number)
D 51746 Holds the address of the input flags (#R53939), for use with PEEK and POKE.
B 51746,8,8
b 51754 Variable tokad (number)
D 51754 Holds the address of the token buffer (#R54113), for use with PEEK and POKE.
B 51754,10,8,2
b 51764 Variable brkad (number)
D 51764 Holds the address of #R54749, for use with USR.
B 51764,10,8,2
b 51774 Variable mt (number)
D 51774 Holds 97 when the game is loaded.
B 51774,7,7
b 51781 Variable me (number)
D 51781 Holds 99 when the game is loaded.
B 51781,7,7
b 51788 Variable mx (number)
D 51788 Holds 8000 when the game is loaded.
B 51788,7,7
b 51795 Variable synt (number)
D 51795 Holds 100: GO SUB synt or GO TO synt goes to line #LINK(BasicListing#l100)(100).
B 51795,9,8,1
b 51804 Variable ver (number)
D 51804 Holds 2900: GO SUB ver or GO TO ver goes to line #LINK(BasicListing#l2900)(2900).
B 51804,8,8
b 51812 Variable bput (number)
D 51812 Holds 3100 when the game is loaded.
B 51812,9,8,1
b 51821 Variable bget (number)
D 51821 Holds 3150 when the game is loaded.
B 51821,9,8,1
b 51830 Variable mput (number)
D 51830 Holds 3200 when the game is loaded.
B 51830,9,8,1
b 51839 Variable mget (number)
D 51839 Holds 3250 when the game is loaded.
B 51839,9,8,1
b 51848 Variable mfi (number)
D 51848 Holds 3285 when the game is loaded.
B 51848,8,8
b 51856 Variable blist (number)
D 51856 Holds 3300 when the game is loaded.
B 51856,10,8,2
b 51866 Variable csa (number)
D 51866 Holds 3350 when the game is loaded.
B 51866,8,8
b 51874 Variable css (number)
D 51874 Holds 3375 when the game is loaded.
B 51874,8,8
b 51882 Variable moba (number)
D 51882 Holds 3400 when the game is loaded.
B 51882,9,8,1
b 51891 Variable mobs (number)
D 51891 Holds 3450 when the game is loaded.
B 51891,9,8,1
b 51900 Variable moma (number)
D 51900 Holds 3500 when the game is loaded.
B 51900,9,8,1
b 51909 Variable o$() (character array)
B 51909,6,6 Name, length and dimensions
B 51915,12,12
b 51927 Variable moms (number)
D 51927 Holds 3550 when the game is loaded.
B 51927,9,8,1
b 51936 Variable gter (number)
D 51936 Holds 7010: GO SUB gter or GO TO gter goes to line #LINK(BasicListing#l7010)(7010).
B 51936,9,8,1
b 51945 Variable glie (number)
D 51945 Holds 7120: GO SUB glie or GO TO glie goes to line #LINK(BasicListing#l7120)(7120).
B 51945,9,8,1
b 51954 Variable geat (number)
D 51954 Holds 7150: GO SUB geat or GO TO geat goes to line #LINK(BasicListing#l7150)(7150).
B 51954,9,8,1
b 51963 Variable geatp (number)
D 51963 Holds 7170 when the game is loaded.
B 51963,10,8,2
b 51973 Variable gdrink (number)
D 51973 Holds 7200: GO SUB gdrink or GO TO gdrink goes to line #LINK(BasicListing#l7200)(7200).
B 51973,11,8,3
b 51984 Variable gdrinkp (number)
D 51984 Holds 7220 when the game is loaded.
B 51984,12,8,4
b 51996 Variable ggeto (number)
D 51996 Holds 7250: GO SUB ggeto or GO TO ggeto goes to line #LINK(BasicListing#l7250)(7250).
B 51996,10,8,2
b 52006 Variable gget (number)
D 52006 Holds 7270: GO SUB gget or GO TO gget goes to line #LINK(BasicListing#l7270)(7270).
B 52006,9,8,1
b 52015 Variable gdropo (number)
D 52015 Holds 7300: GO SUB gdropo or GO TO gdropo goes to line #LINK(BasicListing#l7300)(7300).
B 52015,11,8,3
b 52026 Variable gdrop (number)
D 52026 Holds 7320: GO SUB gdrop or GO TO gdrop goes to line #LINK(BasicListing#l7320)(7320).
B 52026,10,8,2
b 52036 Variable garmd (number)
D 52036 Holds 7370: GO SUB garmd or GO TO garmd goes to line #LINK(BasicListing#l7370)(7370).
B 52036,10,8,2
b 52046 Variable garmo (number)
D 52046 Holds 7420: GO SUB garmo or GO TO garmo goes to line #LINK(BasicListing#l7420)(7420).
B 52046,10,8,2
b 52056 Variable gemb (number)
D 52056 Holds 7550: GO SUB gemb or GO TO gemb goes to line #LINK(BasicListing#l7550)(7550).
B 52056,9,8,1
b 52065 Variable gfire (number)
D 52065 Holds 7750: GO SUB gfire or GO TO gfire goes to line #LINK(BasicListing#l7750)(7750).
B 52065,10,8,2
b 52075 Variable gturn (number)
D 52075 Holds 7820: GO SUB gturn or GO TO gturn goes to line #LINK(BasicListing#l7820)(7820).
B 52075,10,8,2
b 52085 Variable mprop (number)
D 52085 Holds 3750 when the game is loaded.
B 52085,10,8,2
b 52095 Variable mnex (number)
D 52095 Holds 3800 when the game is loaded.
B 52095,9,8,1
b 52104 Variable cango (number)
D 52104 Holds 3850 when the game is loaded.
B 52104,10,8,2
b 52114 Variable mdesc (number)
D 52114 Holds 3900 when the game is loaded.
B 52114,10,8,2
b 52124 Variable md2 (number)
D 52124 Holds 3905: GO SUB md2 or GO TO md2 goes to line #LINK(BasicListing#l3905)(3905).
B 52124,8,8
b 52132 Variable rep (number)
D 52132 Holds 5050: GO SUB rep or GO TO rep goes to line #LINK(BasicListing#l5050)(5050).
B 52132,8,8
b 52140 Variable rp2 (number)
D 52140 Holds 5045: GO SUB rp2 or GO TO rp2 goes to line #LINK(BasicListing#l5045)(5045).
B 52140,8,8
b 52148 Variable v0 (number)
D 52148 Holds 5400 when the game is loaded.
B 52148,7,7
b 52155 Variable gap (number)
D 52155 Holds 5650 when the game is loaded.
B 52155,8,8
b 52163 Variable nloc (number)
D 52163 Holds 5100 when the game is loaded.
B 52163,9,8,1
b 52172 Variable efi (number)
D 52172 Holds 5200 when the game is loaded.
B 52172,8,8
b 52180 Variable die (number)
D 52180 Holds 5600 when the game is loaded.
B 52180,8,8
b 52188 Variable dep (number)
D 52188 Holds 5700 when the game is loaded.
B 52188,8,8
b 52196 Variable arr (number)
D 52196 Holds 5750: GO SUB arr or GO TO arr goes to line #LINK(BasicListing#l5750)(5750).
B 52196,8,8
b 52204 Variable lq (number)
D 52204 Holds 255 when the game is loaded.
B 52204,7,7
i 52211
@ 53350 org
b 53350 Parser results
D 53350 Written by #R53363 and read by line #LINK(BasicListing#l110)(110) of the BASIC program (rad=53350).
B 53350,1,1 Subject
B 53351,1,1 Verb
B 53352,1,1 Object
B 53353,1,1 Instrument ("with")
B 53354,1,1 Source ("from")
B 53355,1,1 Recipient ("to")
B 53356,1,1 Item exchanged ("for")
B 53357,1,1 Special command word
W 53358,2,2 Number
B 53360,1,1 Special command number
B 53361,1,1 Previous word code
B 53362,1,1 End-of-sentence flag
c 53363 Parse the tokenised command
D 53363 Called by LET e=USR syntad at line #LINK(BasicListing#l100)(100). Reads the word codes stored in the token buffer at #R54113 by the ENTER handler (#R55172) and sorts them into the sentence slots at #R53350 (subject, verb, object, instrument, source, recipient, item exchanged, number). The BASIC program then copies these into s, v, b, im, so, c, ex and ca.
C 53363,3 Point HL at the parser results
C 53366,2 There are 13 bytes to clear
C 53368,1 A=0
C 53369,1 Clear the parser results
C 53370,1 Next byte
C 53371,2 Clear all 13
C 53373,3 Point HL at the token buffer
C 53376,3 Fetch the next word: B=word code, C=word class
C 53379,3 Has the end of the sentence been reached?
C 53382,2 Is it set?
C 53384,3 Finish (at #R53699) if so
C 53387,1 Is the word "crown" (97)?
C 53388,2 Is it 97?
C 53390,2 Jump if not
C 53392,3 Was the previous word "crown" too?
C 53395,2 Is it 97?
C 53397,2 Ignore a repeated "crown"
C 53399,2 E=3 (error: "crown" in the wrong place)
C 53401,3 Finish with error 3
C 53404,1 Is this entry a number (class 255)?
C 53405,2 Is the class 255?
C 53407,2 Jump if not
C 53409,3 A=low byte of any number already stored
C 53412,1 D=it
C 53413,3 A=high byte of any number already stored
C 53416,1 Combine them (this tests 255 as "no number")
C 53417,2 Is the result 0 (no number yet)?
C 53419,2 E=1 (error: too many numbers)
C 53421,3 Finish with error 1 if there is already a number
C 53424,3 Store the number and treat it as "crown"
C 53427,1 A=word class
C 53428,2 Class 1: a name or object?
C 53430,2 Jump if so
C 53432,2 Class 2: a verb?
C 53434,2 Jump if so
C 53436,2 Class 3: a preposition?
C 53438,2 Jump if so
C 53440,2 Class 4? (no word in the vocabulary has this class)
C 53442,3 Jump if so
C 53445,2 Class 7: a command such as "save" or "list"?
C 53447,3 Jump if so
C 53450,2 Class 6: a rude word?
C 53452,2 Ignore other words (class 5: "the", "please" and so on)
C 53454,2 E=4: a rude word (line #LINK(BasicListing#l115)(115) sends this to line #LINK(BasicListing#l120)(120), where Mary appears)
C 53456,3 Finish with error 4
C 53459,3 A name or object: has a verb been seen yet?
C 53462,2 Is there one?
C 53464,2 Jump if so
C 53466,3 No verb yet: is there already a subject?
C 53469,2 E=5 (error: two subjects)
C 53471,2 Is there one?
C 53473,3 Finish with error 5 if so
C 53476,1 Otherwise the word is the subject ("Odin, go north")
C 53477,3 Store the subject
C 53480,2 Next word
C 53482,3 After the verb: is there an object yet?
C 53485,2 Is there one?
C 53487,2 Jump if so
C 53489,1 Otherwise the word is the object
C 53490,3 Store the object
C 53493,3 Next word
C 53496,3 Is there a recipient yet?
C 53499,2 Is there one?
C 53501,2 E=1 (error: too many nouns)
C 53503,3 Finish with error 1 if so
C 53506,1 Otherwise a second noun is the recipient ("give Odin wine")
C 53507,3 Store the recipient
C 53510,3 Next word
C 53513,3 A verb: is there one already?
C 53516,2 Is there one?
C 53518,2 E=1 (error: two verbs)
C 53520,3 Finish with error 1 if so
C 53523,1 Store the verb
C 53524,3 Store the verb
C 53527,3 Next word
C 53530,3 A preposition: fetch the word after it
C 53533,3 Was there one?
C 53536,2 Is it set?
C 53538,2 E=2 (error: preposition at the end)
C 53540,2 Finish with error 2 if not
C 53542,1 Save the token buffer pointer
C 53543,3 A=the preposition
C 53546,3 Point HL at the instrument slot
C 53549,2 Is the preposition "with" (153)?
C 53551,2 Jump if so
C 53553,3 Point HL at the source slot
C 53556,2 Is the preposition "from" (155)?
C 53558,2 Jump if so
C 53560,3 Point HL at the recipient slot
C 53563,2 Is the preposition "to" (154)?
C 53565,2 Jump if not (treat it as "for")
C 53567,2 Is the preposition "with"?
C 53569,2 Jump if not
C 53571,3 A=verb
C 53574,2 Is it "buy" (116)?
C 53576,2 "buy ... with" means "for", so jump
C 53578,2 Is it "sell" (117)?
C 53580,2 "sell ... with" means "for", so jump
C 53582,1 Store the word in the slot
C 53583,1 Restore the token buffer pointer
C 53584,1 A=class of the word after the preposition
C 53585,2 E=6 (error: preposition not followed by a noun)
C 53587,2 Was it a noun (class 1)?
C 53589,2 Finish with error 6 if not
C 53591,3 Next word
C 53594,1 The "for" slot: is the word a number?
C 53595,2 Is the class 255?
C 53597,3 Point HL at the exchanged item slot
C 53600,2 Store the word there if it is not a number
C 53602,3 A=low byte of any number already stored
C 53605,1 D=it
C 53606,3 A=high byte of any number already stored
C 53609,1 Combine them
C 53610,2 Is the result 0 (no number yet)?
C 53612,2 E=1 (error: too many numbers)
C 53614,2 Finish with error 1 if there is already a number
C 53616,1 Restore the token buffer pointer
C 53617,3 Store the number and treat it as "crown"
C 53620,1 Save the token buffer pointer again
C 53621,3 Point HL at the exchanged item slot
C 53624,2 Store "crown" there
C 53626,3 A special word: is there one already?
C 53629,2 Is there one?
C 53631,2 E=1 (error: two special words)
C 53633,2 Finish with error 1 if so
C 53635,1 Store the special word
C 53636,3 Store the special word
C 53639,3 Next word
C 53642,1 A command word: store its code as the special command number
C 53643,3 Store it as the special command number (sc)
C 53646,2 Finish without an error
C 53648,2 B=0
C 53650,1 C=error number (0 if none); USR syntad returns BC
C 53651,1 Return to BASIC
c 53652 Fetch the next word from the token buffer
D 53652 Used by #R53363. Each token buffer entry is five bytes long: the position of the word in the line, a flag, the word class, 0, and the word code. For a number (stored by #R55123), the class is 255 and the last two bytes hold its value. The routine skips entries of class 5 and entries whose code is 255. It stores the previous word code in #R53361, and sets the end-of-sentence flag at #R53362 when it reaches an empty entry.
C 53652,1 D=code of this word (to become the previous word)
C 53653,1 Skip the position and flag bytes
C 53654,1 (two bytes)
C 53655,1 C=word class
C 53656,1 Skip the zero byte
C 53657,1 (two bytes)
C 53658,1 B=word code
C 53659,1 Point HL at the next entry
C 53660,1 A=word class
C 53661,2 Is it class 5 (words to ignore)?
C 53663,2 Skip the word if so
C 53665,1 A=word code
C 53666,2 Is it 255?
C 53668,2 Skip the word if so
C 53670,1 A=code of the previous word
C 53671,3 Store it
C 53674,1 A=word class
C 53675,2 Is it 0 (an empty entry: the end of the buffer)?
C 53677,1 Return if not
C 53678,2 A=255
C 53680,3 Set the end-of-sentence flag
C 53683,1 Return
c 53684 Handle a number in the command
D 53684 Used by #R53363. Stores the two-byte number in #R53358 and returns the word code 97 ("crown") so that "5" is read like "5 crowns".
C 53684,1 Back to the number in this entry
C 53685,1 (two bytes)
C 53686,1 E=low byte
C 53687,1 Next byte
C 53688,1 D=high byte
C 53689,1 Point HL at the next entry
C 53690,4 Store the number
C 53694,2 B=97: treat the number as the word "crown"
C 53696,2 C=1: a noun
C 53698,1 Return
N 53699 This entry point is used by the routine at #R53363.
C 53699,3 End of sentence: is there a subject?
C 53702,2 Is there one?
C 53704,2 Jump if so
C 53706,2 Otherwise the subject is 1 ("you")
C 53708,3 Store it
N 53711 This entry point is used by the routine at #R53363.
C 53711,3 BC=0: no error
C 53714,1 Return to BASIC
b 53715 Line editor and parser workspace
D 53715 Variables used by the line editor, the interrupt routine and the word lookup, followed by the input line, the current word and the token buffer. fad=53939 and tokad=54113 in the BASIC program.
B 53715,224,16 Unused (leftover text and zeros)
B 53939,1,1 Input flags (fad)
B 53940,1,1 Line editor flags
B 53941,1,1 Cursor position
B 53942,1,1 Line length
B 53943,1,1 Word count flag
B 53944,2,2 Saved stack pointer
B 53946,1,1 Saved cursor position
B 53947,1,1 Saved line length
B 53948,2,2 Display file address of the bottom text line
B 53950,2,2 Number being read
B 53952,2,2 Token buffer pointer
B 53954,5,5 Workspace for the word search
B 53959,2,2 Word length counter
B 53961,2,2 Address of the text window buffer (n$)
B 53963,7,7 Workspace for the word search
B 53970,11,11 Saved system variables
B 53981,68,16*4,4 Input line buffer
B 54049,64,16 Current word buffer
B 54113,300,16*18,12 Token buffer (five bytes per word)
c 54413 Initialise the line editor and interrupts
D 54413 Called by RANDOMIZE USR ioad at line #LINK(BasicListing#l9800)(9800). Selects L mode with caps lock off, sets DF-SZ to 7 (a seven-line lower screen), and points the error return address at #R55868. It then switches to interrupt mode 2 with I=9, so that interrupts go through the vector in ROM at 2559, which points to #R65129.
C 54413,1 Disable interrupts while setting up
C 54414,4 Set bit 3 of FLAGS (L mode)
C 54418,4 Reset bit 3 of FLAGS2: caps lock off
C 54422,2 MODE=0
C 54424,3 MODE=0 (L mode)
C 54427,2 Bit 7 of the line editor flags: interrupt mode 2 active
C 54429,3 Store the line editor flags
C 54432,2 DF-SZ=7: seven lines for the lower screen
C 54434,3 Set DF-SZ
C 54437,3 HL=address of the error return address on the stack
C 54440,3 BC=#R55868
C 54443,1 Make errors go to #R55868
C 54444,1 Point HL at the high byte
C 54445,1 Store it
C 54446,2 A=9
C 54448,2 I=9: the interrupt vector is read from ROM address 2559
C 54450,2 Switch to interrupt mode 2
C 54452,1 Enable interrupts
C 54453,1 Return to BASIC
c 54454 Redraw the input line
D 54454 Used by the interrupt routine (#R65129) and #R55496. Opens channel K (the lower screen), clears the line first if bit 0 of #R53963 is set, and falls through to #R54477.
C 54454,1 A=0: channel K (the lower screen)
C 54455,1 Save the line number
C 54456,3 Open channel K
C 54459,1 Restore the line number
C 54460,4 Does the input line need clearing first (bit 0 of #R53963)?
C 54464,2 Jump if not
C 54466,3 Clear the bottom lines with the ROM CL-LINE routine
C 54469,4 Reset the clearing flag
C 54473,4 The cursor is no longer on screen
c 54477 Print text in the lower screen
D 54477 Moves the print position to line B of the lower screen with the ROM CL-SET routine and prints the characters whose address and count were pushed on the stack by the caller.
C 54477,2 A=17
C 54479,1 Add the line number
C 54480,1 B=line for CL-SET (17 is the top of the lower screen)
C 54481,2 C=33: column 0
C 54483,3 Set the print position with the ROM CL-SET routine
C 54486,4 Save the stack pointer
C 54490,4 Point IX at the stack
C 54494,3 B=number of characters (pushed by the caller)
C 54497,3 L=low byte of the address of the text (pushed by the caller)
C 54500,3 H=high byte of the address of the text
C 54503,4 Point IX at the line editor flags again
C 54507,1 A=number of characters
C 54508,1 Is it 0?
C 54509,3 Print the characters if not
C 54512,1 Return
c 54513 Toggle the cursor
D 54513 Prints the five bytes at #R54556 (OVER 1, an underscore and OVER 0, as control codes) at the cursor position, so that printing them twice removes the cursor. The interrupt routine calls this every 16 frames after flipping bit 6 of the line editor flags, which makes the cursor flash.
C 54513,1 Save BC
C 54514,1 Save HL
C 54515,1 A=0: channel K
C 54516,3 Open channel K
C 54519,3 HL=4897 (screen row 19, column 33 in CL-SET terms)
C 54522,4 C=cursor position
C 54526,2 B=0
C 54528,1 Clear the carry flag
C 54529,2 Count back from the start of the input line
C 54531,1 A=the line part
C 54532,2 Has the column part gone past the start of a line?
C 54534,2 Jump if not
C 54536,1 A=column part
C 54537,2 Correct it for the line above
C 54539,1 L=the corrected column
C 54540,1 BC=the print position for the cursor
C 54541,1 C=the column
C 54542,3 Set the print position with the ROM CL-SET routine
C 54545,2 B=5 characters
C 54547,3 Point HL at the cursor codes
C 54550,3 Print the cursor (OVER 1, "_", OVER 0)
C 54553,1 Restore HL
C 54554,1 Restore BC
C 54555,1 Return
b 54556 The cursor
D 54556 Printed by #R54513: OVER 1, an underscore (95) and OVER 0. Because it is printed with OVER 1, printing it a second time removes it.
B 54556,5,5 OVER 1, "_", OVER 0
c 54561 Print B characters from HL
D 54561 Used by #R54477 and #R54513.
R 54561 Input:B Number of characters
R 54561 Input:HL Address of the characters
C 54561,1 A=next character
C 54562,1 Move the pointer on
C 54563,1 Save the pointer
C 54564,1 Save the counter
C 54565,1 Print the character
C 54566,1 Restore the counter
C 54567,1 Restore the pointer
C 54568,2 Loop until all the characters have been printed
C 54570,1 Return
c 54571 Handle a keypress in the line editor
D 54571 Called by the interrupt routine (#R65129) with the new key code from LAST-K. Control keys (EDIT, the cursor keys, DELETE and ENTER) go to their handlers. Letters, digits and a few punctuation marks are inserted at the cursor. Anything else makes a low beep.
R 54571 Input:A Key code
C 54571,4 Point IX at the line editor flags
C 54575,4 Clear the "new key" flag in FLAGS
C 54579,3 Make the key handlers return via #R54711 (the key click)
C 54582,1 Push it as the return address
C 54583,2 Is it CAPS SHIFT+2 (code 6)?
C 54585,3 Recall the last line if so
C 54588,2 Is it EDIT (7)?
C 54590,3 Clear the input line if so
C 54593,2 Is it cursor left (8)?
C 54595,3 Move the cursor left if so
C 54598,2 Is it cursor right (9)?
C 54600,3 Move the cursor right if so
C 54603,2 Is it cursor down (10)?
C 54605,3 Move the cursor down a screen line if so
C 54608,2 Is it cursor up (11)?
C 54610,3 Move the cursor up a screen line if so
C 54613,2 Is it DELETE (12)?
C 54615,3 Delete a character if so
C 54618,2 Is it ENTER (13)?
C 54620,3 Look up the words of the line if so
C 54623,2 Is it NOT (SYMBOL SHIFT+S, 195)?
C 54625,3 Switch back to interrupt mode 1 if so
C 54628,2 Is it <= (SYMBOL SHIFT+Q, 199)?
C 54630,3 Scroll the text window back if so
C 54633,2 Is it STOP (SYMBOL SHIFT+A, 226)?
C 54635,3 Scroll the text window forward if so
C 54638,2 Is it ":" (SYMBOL SHIFT+Z)?
C 54640,3 Reprint the latest text if so
C 54643,4 A new character means the saved line can no longer be recalled
C 54647,2 Codes below 32 are not allowed
C 54649,2 Beep if so
C 54651,2 Allow space, "!" and the quote mark (32-34)
C 54653,3 Insert the character if so
C 54656,2 Codes 35-43 are not allowed
C 54658,2 Beep if so
C 54660,2 Allow ",", "-" and "." (44-46)
C 54662,3 Insert the character if so
C 54665,2 Code 47 ("/") is not allowed
C 54667,2 Beep if so
C 54669,2 Allow digits (48-57)
C 54671,3 Insert the character if so
C 54674,2 Allow ";"
C 54676,3 Insert the character if so
C 54679,2 Allow "?"
C 54681,3 Insert the character if so
C 54684,2 Codes 64 and below are not allowed
C 54686,2 Beep if so
C 54688,2 Allow capital letters
C 54690,3 Insert the character if so
C 54693,2 Codes 91-96 are not allowed
C 54695,2 Beep if so
C 54697,2 Allow small letters
C 54699,3 Insert the character if so
C 54702,1 Discard the return address to the key click
C 54703,3 DE=40: duration of the error beep
C 54706,3 HL=1064: pitch of the error beep
C 54709,2 Make the beep
C 54711,3 DE=7: duration of the key click
C 54714,3 HL=407: pitch of the key click
C 54717,3 Make the sound with the ROM BEEPER routine
C 54720,1 The ROM routine enabled interrupts; disable them again
C 54721,4 Point IX at the line editor flags again
C 54725,1 Return
b 54726 Unused byte
D 54726 One zero byte between two routines.
B 54726,1,1
c 54727 Clear the current word buffer
D 54727 Fills the 64 bytes at #R54049 with zero, copying from the zero byte at #R55282 with LDI one byte at a time.
C 54727,1 Save BC
C 54728,1 Save DE
C 54729,1 Save HL
C 54730,3 Point DE at the current word buffer
C 54733,3 HL=a zero byte
C 54736,3 BC=64 bytes
C 54739,2 Copy the zero byte
C 54741,1 Point HL back at it
C 54742,3 Loop until BC is 0
C 54745,1 Restore HL
C 54746,1 Restore DE
C 54747,1 Restore BC
C 54748,1 Return
c 54749 Key SYMBOL SHIFT+S (NOT): back to interrupt mode 1
D 54749 Also called from BASIC as brkad. If interrupt mode 2 is active (bit 7 of the line editor flags), switches to interrupt mode 1, which stops the line editor.
C 54749,4 Is interrupt mode 2 active?
C 54753,1 Return if not
C 54754,2 Switch to interrupt mode 1 (the line editor stops)
C 54756,1 Return
c 54757 Key CAPS SHIFT+5: cursor left
D 54757 Moves the cursor one character left unless it is at the start of the line, removing it from the screen while it moves.
C 54757,1 A=0
C 54758,3 Is the cursor at the start of the line?
C 54761,1 Return if so
C 54762,4 Is the cursor showing?
C 54766,3 Remove it if so
C 54769,3 Move the cursor left
C 54772,4 Was the cursor showing?
C 54776,3 Show it in its new place if so
C 54779,1 Return
c 54780 Key CAPS SHIFT+8: cursor right
D 54780 Moves the cursor one character right unless it is at the end of the line.
C 54780,3 D=length of the input line
C 54783,3 A=cursor position
C 54786,1 Is the cursor at the end of the line?
C 54787,1 Return if so
C 54788,4 Is the cursor showing?
C 54792,3 Remove it if so
C 54795,3 Move the cursor right
C 54798,4 Was the cursor showing?
C 54802,3 Show it in its new place if so
C 54805,1 Return
c 54806 Key CAPS SHIFT+1 (EDIT): clear the input line
D 54806 Saves the cursor position and line length so that the line can be recalled with CAPS SHIFT+2 (#R54993), then empties the line. Also used after the words of a line have been stored.
C 54806,3 A=cursor position
C 54809,3 Save it for recall
C 54812,3 A=length of the input line
C 54815,3 Save it for recall
C 54818,4 Bit 0: there is a line to recall
C 54822,2 A=0
C 54824,3 Empty the input line
C 54827,3 Cursor at the start
C 54830,4 Bit 5 of FLAGS: redraw the input line
C 54834,4 Bit 0 of #R53963: clear it first
C 54838,4 Was a number being read?
C 54842,3 Store it in the token buffer if so
C 54845,1 Return
c 54846 Key CAPS SHIFT+0 (DELETE): delete the character before the cursor
D 54846 Also used by #R55496 to remove the colour codes it inserted.
C 54846,3 A=length of the input line
C 54849,3 L=cursor position
C 54852,1 Is the cursor at the start of the line?
C 54853,1 Return if so
C 54854,3 The line is one character shorter
C 54857,3 Move the cursor left
C 54860,1 L=old cursor position
C 54861,4 Bit 5 of FLAGS: redraw the input line
C 54865,4 Bit 0 of #R53963: clear it first
C 54869,2 HL=old cursor position
C 54871,1 A=number of characters after the cursor
C 54872,1 Return if there are none
C 54873,3 BC=start of the input line
C 54876,1 HL=address of the character after the deleted one
C 54877,1 DE=HL-1
C 54878,1 E=the offset of the deleted character
C 54879,1 DE=the address of the deleted character
C 54880,1 BC=number of characters to move
C 54881,2 BC=the number of characters to move
C 54883,2 Close the gap
C 54885,1 Return
c 54886 Insert a character at the cursor
D 54886 Used by #R54571 for normal keys and by #R55283.
C 54886,1 B=the character
C 54887,4 Bit 5 of FLAGS: redraw the input line
C 54891,3 L=length of the input line
C 54894,1 A=length
C 54895,2 HL=length
C 54897,2 Is the line #LINK(BasicListing#l63)(63) characters long already?
C 54899,1 Return if so (the line is full)
C 54900,1 Save the character
C 54901,3 A=cursor position
C 54904,1 Subtract the length
C 54905,2 A=number of characters after the cursor
C 54907,1 Plus one
C 54908,3 BC=start of the input line
C 54911,1 HL=address of the end of the line
C 54912,1 DE=HL
C 54913,1 E=the offset of the end of the line
C 54914,1 DE=HL+1
C 54915,1 BC=number of characters to move
C 54916,2 BC=the number of characters to move
C 54918,2 Are there any?
C 54920,2 Jump if not
C 54922,2 Open a gap at the cursor
C 54924,4 The cursor has been overwritten
C 54928,3 The line is one character longer
C 54931,3 Move the cursor right
C 54934,1 A=the character
C 54935,1 Put it in the gap
C 54936,1 Return
c 54937 Key CAPS SHIFT+7: cursor up one screen line
D 54937 Moves the cursor back 32 characters, or to the start of the line.
C 54937,4 Is the cursor showing?
C 54941,3 Remove it if so
C 54944,3 A=cursor position
C 54947,2 Move it back one screen line
C 54949,2 Jump unless that is before the start of the line
C 54951,1 Otherwise go to the start of the line
C 54952,3 Store the new cursor position
C 54955,4 Was the cursor showing?
C 54959,3 Show it in its new place if so
C 54962,1 Return
c 54963 Key CAPS SHIFT+6: cursor down one screen line
D 54963 Moves the cursor forward 32 characters, or to the end of the line.
C 54963,4 Is the cursor showing?
C 54967,3 Remove it if so
C 54970,3 A=cursor position
C 54973,2 Move it forward one screen line
C 54975,3 B=length of the input line
C 54978,1 Is that past the end of the line?
C 54979,2 Jump if not
C 54981,1 Otherwise go to the end of the line
C 54982,3 Store the new cursor position
C 54985,4 Was the cursor showing?
C 54989,3 Show it in its new place if so
C 54992,1 Return
c 54993 Key CAPS SHIFT+2: recall the last line
D 54993 Restores the line cleared by EDIT (#R54806) if bit 0 of the line editor flags shows that one was saved.
C 54993,4 Is there a line to recall?
C 54997,1 Return if not
C 54998,3 Restore the cursor position
C 55001,3 Make it the cursor position
C 55004,3 Restore the length of the line
C 55007,3 Make it the length of the input line
C 55010,4 Bit 5 of FLAGS: redraw the input line
C 55014,4 The cursor is not on screen
C 55018,1 Return
c 55019 Print the text window
D 55019 Called by RANDOMIZE USR priad after each new line of text, and by the line editor when SYMBOL SHIFT+Z (:) is pressed. Points the view at the last five lines of the 20-line buffer n$, and prints those 160 characters in the lower screen.
C 55019,1 Disable interrupts while printing
C 55020,3 HL=VARS
C 55023,3 n$ is the first variable; its text starts 6 bytes in
C 55026,1 HL=address of n$(1)
C 55027,3 Store it as the top of the text window buffer
C 55030,3 Text row 16 of the 20 in the buffer...
C 55033,1 ...is the first of the last five lines
C 55034,3 Show the text from there
N 55037 This entry point is used by the routine at #R55078.
C 55037,1 Save the alternate registers
C 55038,1 Save the address of the text to show
C 55039,1 Save the line length
C 55040,1 Save the cursor position
C 55041,1 A=0: channel K
C 55042,3 Open channel K
C 55045,3 L=P-FLAG
C 55048,1 Save it
C 55049,4 Set bit 2 of P-FLAG while printing
C 55053,3 HL=address of the first line to show
C 55056,3 BC=160 characters (five lines)
C 55059,1 Push the address of the text
C 55060,1 Push the number of characters (the low byte is read)
C 55061,2 B=7: line 7 of the lower screen
C 55063,3 Print the five lines
C 55066,1 Drop the parameters
C 55067,1 Recover the saved P-FLAG
C 55068,1 Restore P-FLAG
C 55069,3 Put P-FLAG back
C 55072,1 Restore the alternate registers
C 55073,1 Restore the third alternate register
C 55074,1 Restore the second alternate register
C 55075,1 Switch back to the main registers
C 55076,1 Enable interrupts
C 55077,1 Return
c 55078 Key SYMBOL SHIFT+Q: scroll the text window back
D 55078 Moves the view of the text window buffer back one line (32 characters), unless it is already at the first line, and prints it. This lets the player read up to 15 lines that have scrolled away.
C 55078,3 HL=address of the first line shown
C 55081,3 One line is 32 characters
C 55084,1 Clear the carry flag
C 55085,2 HL=address of the line before
C 55087,1 Save it
C 55088,4 DE=address of the first line in the buffer
N 55092 This entry point is used by the routine at #R55104.
C 55092,1 Clear the carry flag
C 55093,2 Would the new address be outside the buffer?
C 55095,1 HL=new address
C 55096,3 Reprint without moving if so
C 55099,3 Otherwise show the text from the new line
C 55102,2 Reprint the text window
c 55104 Key SYMBOL SHIFT+A: scroll the text window forward
D 55104 Moves the view forward one line, unless it already shows the last five lines, and prints it.
C 55104,3 HL=address of the first line shown
C 55107,3 One line is 32 characters
C 55110,1 HL=address of the line after
C 55111,1 Save it
C 55112,4 DE=address of the first line in the buffer
C 55116,1 HL=address of the first line in the buffer, DE=new address
C 55117,3 The last five lines start 480 characters in
C 55120,1 HL=address of the last five lines (the limit)
C 55121,2 Check the new address against the limit and reprint
c 55123 Store a number in the token buffer
D 55123 Used when a number has been read from the input line. Writes a five-byte entry: the position after the number in the line, the word count, 255 (the number marker) and the two-byte value.
C 55123,1 Save HL
C 55124,1 Save BC
C 55125,1 Save DE
C 55126,3 E=position of the number in the line
C 55129,1 Plus one
C 55130,4 BC=the number
C 55134,3 HL=0
C 55137,3 Reset the number for the next one
C 55140,3 HL=next free entry in the token buffer
C 55143,3 D=word count flag
C 55146,1 Store the position
C 55147,1 Move to the flag byte of the entry
C 55148,1 Store the flag
C 55149,1 Move to the class byte of the entry
C 55150,2 Store 255: the class of a number
C 55152,1 Move to the first code byte of the entry
C 55153,1 Store the low byte of the number
C 55154,1 Move to the second code byte of the entry
C 55155,1 Store the high byte
C 55156,1 Move on to the next free entry
C 55157,3 Store the token buffer pointer
C 55160,1 Restore DE
C 55161,1 Restore BC
C 55162,1 Restore HL
C 55163,4 No number is being read now
C 55167,4 Reset the letter count
C 55171,1 Return
c 55172 Key ENTER: look up the words of the input line
D 55172 Does nothing if the line is empty or input is locked (bit 0 of fad). Otherwise it sets bit 1 of fad and clears the token buffer at #R54113. It then copies each word of the line in lower case into #R54049, and looks it up in the vocabulary (#R55607). Numbers are read digit by digit (#R55283). Each word found is stored as a five-byte entry in the token buffer. An unknown word is shown in red (#R55496).
C 55172,3 A=length of the input line
C 55175,2 Is the line empty?
C 55177,1 Ignore ENTER if so
C 55178,4 Is the cursor showing?
C 55182,3 Remove it if so
C 55185,4 Is input locked (bit 0 of fad)?
C 55189,1 Ignore ENTER if so
C 55190,4 Set bit 1 of fad: a command is waiting
C 55194,3 Point the token buffer pointer at the start
C 55197,4 The buffer is now empty
C 55201,3 BC=300 bytes
C 55204,3 HL=a zero byte
C 55207,2 Clear the token buffer, copying the same zero byte each time
C 55209,1 Point HL back at the zero byte
C 55210,3 Loop until BC is 0
C 55213,3 Point HL at the input line
C 55216,2 B=0: position in the line
C 55218,1 Start one byte before the line
N 55219 This entry point is used by the routine at #R55283.
C 55219,3 Point DE at the current word buffer
C 55222,2 A=0
C 55224,3 Word length=0
C 55227,4 Is a number being read?
C 55231,2 Jump if not
C 55233,1 A=1
C 55234,3 Store the word count flag
C 55237,3 Clear the current word buffer
C 55240,4 No letters in the word yet
C 55244,1 Start one byte before the word buffer
N 55245 This entry point is used by the routine at #R55283.
C 55245,1 A=position in the line
C 55246,3 Has the end of the line been reached?
C 55249,2 Finish the last word if so
C 55251,3 Finished with the line: clear it (at #R54806)
C 55254,1 Next character of the line
C 55255,1 Next byte of the word buffer
C 55256,2 Is the character a letter?
C 55258,1 Compare the character with 64: letters are above it
C 55259,2 Jump if not (it ends a word, or is a digit)
C 55261,4 Was a number being read?
C 55265,3 Store it in the token buffer if so
C 55268,1 A=the letter
C 55269,2 Convert it to lower case
C 55271,1 Store it in the word buffer
C 55272,1 Next position in the line
C 55273,3 Count the letter
C 55276,4 Bit 2: a word is being read
C 55280,2 Next character
b 55282 Zero byte
D 55282 Used by #R54727 and #R55172 as the source when clearing buffers.
B 55282,1,1
c 55283 Add a digit to the number being read
D 55283 Multiplies the number at #R53950 by 10 (#R55808) and adds the digit at HL.
C 55283,1 Save the line position
C 55284,3 Remember the position of the number in the line
C 55287,4 Bit 5: a number is being read
C 55291,3 Multiply the number so far by 10
C 55294,1 A=the digit character
C 55295,2 Convert it to 0-9
C 55297,4 BC=the number so far
C 55301,1 Add the digit
C 55302,1 C=low byte
C 55303,1 A=high byte
C 55304,2 Add the carry
C 55306,1 B=high byte
C 55307,4 Store the new number
C 55311,1 Restore the line position
C 55312,1 Return
N 55313 This entry point is used by the routine at #R55172.
C 55313,2 Not a letter: is it a digit?
C 55315,1 Is the character "/" or lower?
C 55316,2 Jump if it is below "0"
C 55318,2 A=58
C 55320,1 Is it "9" or lower?
C 55321,3 Add it to the number if it is a digit
N 55324 This entry point is used by the routine at #R55172.
C 55324,1 Step back over the character in the word buffer
C 55325,1 Next position in the line
C 55326,4 Has a word been collected (bit 2)?
C 55330,2 Carry on along the line if not
C 55332,1 Save the line pointer
C 55333,3 HL=VARS
C 55336,3 d$ is the second variable; its first entry is 654 bytes in
C 55339,1 HL=address of d$(1)
C 55340,3 Start the vocabulary search there
C 55343,2 A=0
C 55345,3 Entry counter=0
C 55348,3 Best match=none
C 55351,1 DE=address of d$(1)
C 55352,1 Save the line position
C 55353,3 Search the vocabulary for the word
C 55356,1 Restore the line position
C 55357,2 Was the word found?
C 55359,2 Jump if so
C 55361,1 Restore the line pointer
C 55362,3 Show the unknown word in red and stop
C 55365,3 A=word count flag
C 55368,3 HL=address of the vocabulary entry found
C 55371,3 The word class is the 11th byte
C 55374,1 HL=address of the class byte
C 55375,1 C=word class
C 55376,3 E=word code
C 55379,1 B=position of the end of the word
C 55380,3 HL=next free entry in the token buffer
C 55383,1 Store the position
C 55384,1 Move to the flag byte of the entry
C 55385,1 Store the word count flag
C 55386,1 Move to the class byte of the entry
C 55387,1 Store the word class
C 55388,1 Move to the first code byte of the entry
C 55389,2 Store 0
C 55391,1 Move to the second code byte of the entry
C 55392,1 Store the word code
C 55393,1 Move on to the next entry
C 55394,2 E=255 for a second entry
C 55396,4 Did the word end in "s" (bit 1)?
C 55400,4 Clear the flag
C 55404,2 Store a second entry with code 255 if so
C 55406,1 Restore the line position
C 55407,3 Store the token buffer pointer
C 55410,1 Restore the line pointer
C 55411,3 Collect the next word
c 55414 Unreferenced routine
D 55414 No instruction, table or BASIC line refers to this code. It recalls the last input line (#R54993). It then puts the cursor on the word whose number is the operand of the LD L,0 instruction at #R55437, using the position stored in the token buffer. It shows that word in red with the second half of #R55496, and saves and restores the print system variables as the interrupt routine does. It may have been meant to let the BASIC program point at a word that it could not use. The last seven instructions of #R55496 are NOPs, perhaps where a call was removed.
C 55414,1 Disable interrupts
C 55415,1 Save the alternate registers
C 55416,1 Save the first alternate register pair
C 55417,1 Save the second alternate register pair
C 55418,1 Save the third alternate register pair
C 55419,3 Save ATTR-T
C 55422,3 Keep the colour attribute for later
C 55425,3 Save MASK-T
C 55428,3 Keep the colour mask for later
C 55431,3 Save P-FLAG
C 55434,3 Keep the print flags for later
C 55437,2 L=word number (this operand would have been set beforehand)
C 55439,2 H=0
C 55441,1 Minus one
C 55442,1 Save it
C 55443,1 Times 4...
C 55444,1 HL=four times the word number
C 55445,1 ...plus one...
C 55446,1 ...is times 5
C 55447,3 BC=54113, the token buffer...
C 55450,1 ...so HL points at the entry for the word
C 55451,3 Recall the last line
C 55454,1 Save the result
C 55455,1 A=position of the word
C 55456,3 Put the cursor there
C 55459,1 Next byte
C 55460,1 A=flag byte
C 55461,3 Store it as the letter count
C 55464,4 Point IX at the line editor flags
C 55468,1 Restore the result
C 55469,3 Show the word in red if a line was recalled
C 55472,3 Restore ATTR-T
C 55475,3 Put the colour attribute back
C 55478,3 Restore MASK-T
C 55481,3 Put the colour mask back
C 55484,3 Restore P-FLAG
C 55487,3 Put the print flags back
C 55490,1 Restore the alternate registers
C 55491,1 Restore the second alternate register pair
C 55492,1 Restore the first alternate register pair
C 55493,1 Switch back to the main registers
C 55494,1 Enable interrupts
C 55495,1 Return
c 55496 Show an unknown word
D 55496 Puts the cursor on the unknown word and inserts the control codes PAPER 0 and PAPER 2 around it. It redraws the input line, so that the word appears on a red background, and then deletes the control codes again. Clears bit 1 of fad so that the BASIC program waits for the corrected line.
C 55496,3 BC=start of the input line
C 55499,2 Is the character at HL a letter?
C 55501,1 Compare the character with 64: letters are above it
C 55502,1 Save the result
C 55503,1 Clear the carry flag
C 55504,2 L=position of HL in the line
C 55506,1 Restore the result
C 55507,2 Jump if it is not a letter
C 55509,1 A letter: move one character on
C 55510,3 Put the cursor after the unknown word
N 55513 This entry point is used by the routine at #R55414.
C 55513,1 Save DE
C 55514,1 Save BC
C 55515,1 Save HL
C 55516,4 Is the cursor showing?
C 55520,3 Remove it if so
C 55523,4 Clear bit 1 of fad: no command for the BASIC program
C 55527,2 Insert PAPER (17)...
C 55529,3 Insert it
C 55532,2 ...0 (black) after the word
C 55534,3 Insert it
C 55537,3 A=cursor position
C 55540,1 Save it
C 55541,3 B=length of the word
C 55544,1 Move back over the word
C 55545,1 and over the two codes just inserted
C 55546,1 Back one more
C 55547,3 Put the cursor before the word
C 55550,2 Insert PAPER (17)...
C 55552,3 Insert it
C 55555,2 ...2 (red) before the word
C 55557,3 Insert it
C 55560,4 C=cursor position, B=line length
C 55564,3 Point HL at the input line
C 55567,1 Push the address and length of the text for #R54477
C 55568,1 Push the line length for #R54477
C 55569,2 B=2: line 2 of the lower screen
C 55571,3 Redraw the input line with the word in red
C 55574,1 Drop the parameters
C 55575,1 Drop the other parameter
C 55576,3 Delete the PAPER 2 codes before the word
C 55579,3 Delete the second code
C 55582,1 Restore the cursor position after the word
C 55583,3 Restore the cursor position
C 55586,3 Delete the PAPER 0 codes after the word
C 55589,3 Delete the second code
C 55592,4 Do not redraw the line again (the red word stays on screen)
C 55596,1 Seven NOPs
C 55597,1 Do nothing
C 55598,1 Do nothing
C 55599,1 Do nothing
C 55600,1 Do nothing
C 55601,1 Do nothing
C 55602,1 Do nothing
C 55603,1 Restore HL
C 55604,1 Restore BC
C 55605,1 Restore DE
C 55606,1 Return
c 55607 Search the vocabulary for a word
D 55607 Compares the word in #R54049 with every entry of d$ (11 bytes each, starting at VARS+654), and keeps the entry that matches the most letters. As it goes, it allows for a letter that is missing, extra or different; bits 3-5 of #R53963 record which allowance has been used. When two entries match the same number of letters, the earlier one is kept. The entry number is the word code. It is returned in A if the number of letters matched differs from the length of the typed word by less than 3; otherwise A is 0. In the simulator, "look" (not a word the game knows) was read as "lock" (124), and "lok" as "Loki" (2), which comes before "lock".
C 55607,2 A=0
C 55609,3 Matched letters=0
C 55612,3 Letter position=0
C 55615,3 A=search flags
C 55618,2 Clear the mismatch allowances (bits 3-5)
C 55620,3 Store the flags
C 55623,1 A=length of this vocabulary entry
C 55624,1 Point DE at its first letter
C 55625,1 C=length
C 55626,2 B=0
C 55628,3 Point HL at the typed word
C 55631,3 Count the entry
C 55634,1 A=next letter of the entry, in lower case
C 55635,2 Convert it to lower case
C 55637,1 Keep it in A'
C 55638,3 A=number of letters matched
C 55641,3 Have all the letters of the typed word been matched?
C 55644,2 Check the match if so
C 55646,1 A=the letter of the entry
C 55647,2 Is it 27?
C 55649,2 Treat it as the end of the entry if so
C 55651,1 A=number of letters matched
C 55652,1 Have as many letters matched as the entry has?
C 55653,2 Check the match if so
C 55655,1 B=letters matched
C 55656,3 A=position in the entry
C 55659,1 Has the end of the entry been reached?
C 55660,1 A=letters matched
C 55661,2 Check the match if so
C 55663,1 A=the letter of the entry
C 55664,1 Does it match the typed letter?
C 55665,2 Jump if so
C 55667,1 B=the letter of the entry
C 55668,3 A=position in the entry
C 55671,2 Is this the first letter?
C 55673,3 Try the next entry if so (the first letter must match)
C 55676,4 Has a mismatch been seen already in this entry?
C 55680,4 Mark that one has
C 55684,2 If not, skip this letter of the entry (an extra letter)
C 55686,1 A=letters matched
C 55687,2 Have none been matched?
C 55689,1 A=the letter of the entry
C 55690,2 Skip the next test if so
C 55692,4 Has a doubled typed letter been allowed already (bit 3)?
C 55696,2 Jump if so
C 55698,1 Back to the previous typed letter
C 55699,1 Does the entry letter match it?
C 55700,1 Forward again
C 55701,4 Mark the allowance as used
C 55705,2 Carry on if it matched
C 55707,4 Has a missing letter been allowed already (bit 4)?
C 55711,2 Jump if so
C 55713,1 Next typed letter
C 55714,1 Does the entry letter match it?
C 55715,4 Mark the allowance as used
C 55719,2 Count it as matched if so
C 55721,4 Has a second missing letter been allowed already (bit 5)?
C 55725,2 Try the next entry if so
C 55727,1 Next typed letter
C 55728,1 Does the entry letter match it?
C 55729,4 Mark the allowance as used
C 55733,2 Count it as matched if so
C 55735,2 Otherwise try the next entry
C 55737,1 Next typed letter
C 55738,3 Count a matched letter
C 55741,1 Next letter of the entry
C 55742,3 Next position in the entry
C 55745,2 Next letter
C 55747,3 A=letters matched
C 55750,1 Is it the whole entry?
C 55751,2 Jump if so (an exact match)
C 55753,4 Mark the match as not exact
C 55757,3 A=letters matched by the best entry so far
C 55760,3 Has this entry matched more?
C 55763,3 Try the next entry if not
C 55766,1 A=next typed letter
C 55767,2 Is it "s"?
C 55769,4 Bit 1: the word ends in "s"
C 55773,2 Jump if so
C 55775,4 Bit 1 reset: no "s"
C 55779,3 A=letters matched
C 55782,3 This is the best match so far
C 55785,3 A=entry counter
C 55788,3 Store it as the code of the best entry
C 55791,3 HL=address of this entry
C 55794,3 Store it
C 55797,4 Was the match exact?
C 55801,3 Keep searching if not
C 55804,3 A=code of the best entry
C 55807,1 Return
c 55808 Multiply the number being read by 10
D 55808 Used by #R55283. Continues at #R55825 with the end of the vocabulary search loop (#R55607).
C 55808,1 Save BC
C 55809,1 Save HL
C 55810,3 HL=the number so far
C 55813,1 Times 2
C 55814,1 Save it
C 55815,1 Times 4...
C 55816,1 ...is times 8
C 55817,1 BC=number times 2
C 55818,1 HL=number times 10
C 55819,3 Store it
C 55822,1 Restore HL
C 55823,1 Restore BC
C 55824,1 Return
N 55825 This entry point is used by the routine at #R55607.
C 55825,3 Each entry is 11 bytes
C 55828,3 HL=address of this entry
C 55831,1 Move to the next entry
C 55832,3 Store its address
C 55835,1 DE=address of the next entry
C 55836,4 Clear the mismatch flag
C 55840,3 A=entry counter
C 55843,2 Have all 255 entries been tried?
C 55845,3 Try the next entry if not
C 55848,3 A=letters matched by the best entry
C 55851,3 Subtract the length of the typed word
C 55854,3 Jump if the difference is not negative
C 55857,2 Make it positive
C 55859,2 Is the difference 3 or more?
C 55861,3 A=code of the best entry
C 55864,2 Return it if the difference is less than 3
C 55866,1 Otherwise return 0 (not found)
C 55867,1 Return
c 55868 Error handler
D 55868 The error return address on the stack points here (it is set by #R54413). If the error is "L BREAK into program" (code 20) and interrupt mode 2 is active, the error is ignored, and the BASIC program carries on (ROM STMT-RET). Any other error switches back to interrupt mode 1 and goes to the ROM error report.
C 55868,3 A=error code (ERR-NR)
C 55871,2 Is it 20 (L BREAK into program)?
C 55873,2 Jump if not
C 55875,2 Save IX
C 55877,4 Point IX at the line editor flags
C 55881,4 Is interrupt mode 2 active?
C 55885,2 If so, ignore the BREAK
C 55887,2 Back to interrupt mode 1
C 55889,2 Restore IX (on the way from #R55873 nothing was pushed, so this drops a word from the stack instead)
C 55891,3 Report the error in the usual way
C 55894,4 Put the error return address back on the stack
C 55898,2 Restore IX (and keep the return address)
C 55900,3 Carry on with the next statement (ROM STMT-RET)
b 55903 Leftover bytes
D 55903 A copy of 54558-54568: the last three bytes of the cursor codes at #R54556 and the first eight bytes of #R54561. Nothing refers to them.
B 55903,11,11
c 55914 Dither the top six rows of the picture
D 55914 Sets D=6 rows and E=32 columns and falls through to #R55917.
C 55914,3 D=6 rows, E=32 columns
c 55917 Fill part of the picture with a dither pattern
D 55917 Masks the display bytes from the start address in HL with alternating 01010101/10101010 patterns, for the number of rows in D. Used by the forest (#R57783) and a hall interior (#R59234).
C 55917,1 A=left column
C 55918,3 Write it into the LD L,0 instruction at #R55957
C 55921,1 Add the width
C 55922,3 Write the right edge into the CP 32 instruction at #R55952
C 55925,1 A=top row
C 55926,1 Add the height
C 55927,3 Write the bottom edge into the CP 6 instruction at #R55961
C 55930,1 B=row
C 55931,1 C=column
C 55932,3 DE=display file address of the cell
C 55935,1 HL=that address
C 55936,2 B=8 pixel rows
C 55938,2 C=01010101
C 55940,1 A=display byte
C 55941,1 Mask it with the pattern
C 55942,1 Store it
C 55943,1 A=pattern
C 55944,1 Invert it for the next pixel row
C 55945,1 C=new pattern
C 55946,1 Next pixel row
C 55947,2 Do all eight rows of the cell
C 55949,1 Restore the row and column
C 55950,1 Next column
C 55951,1 A=column
C 55952,2 Past the right edge? (the operand is written by the instruction at #R55922)
C 55954,3 Next cell if not
C 55957,2 Back to the left column (the operand is written by the instruction at #R55918)
C 55959,1 Next row
C 55960,1 A=row
C 55961,2 Past the bottom edge? (the operand is written by the instruction at #R55927)
C 55963,2 Next row of cells if not
C 55965,1 Return
c 55966 Convert row and column into a display file address
D 55966 Input: B is the row and C the column. Returns the display file address in DE.
R 55966 Input:B Row
R 55966 Input:C Column
R 55966 Output:DE Display file address
C 55966,1 A=row
C 55967,1 Save it
C 55968,2 Bits 3-4: the third of the screen
C 55970,2 Add the display file base
C 55972,1 D=high byte of the display file address
C 55973,1 A=row
C 55974,1 Move bits 0-2 to bits 5-7
C 55975,1 Second step of the rotation
C 55976,1 Third step: bits 0-2 are now in bits 5-7
C 55977,2 Keep them
C 55979,1 E=row part of the low byte
C 55980,1 A=column
C 55981,1 Add the column
C 55982,1 E=low byte of the display file address
C 55983,1 Return
b 55984 Scenery random number generator
D 55984 Four bytes of shift register state, seeded by #R56885 from the location and advanced by #R55988.
B 55984,1,1 Byte 1
B 55985,1,1 Byte 2
B 55986,1,1 Byte 3
B 55987,1,1 Byte 4
c 55988 Generate a random number
D 55988 Advances the shift register at #R55984 (four bytes, with bit 7 of the fourth always 0, so 31 bits) by 16 steps, feeding back bits 3 and 6 of the fourth byte. Used by the scenery routines.
C 55988,2 B=16 steps
C 55990,3 Point HL at the fourth byte of the state
C 55993,1 A=fourth byte
C 55994,1 Move bit 3...
C 55995,1 Second step of the shift
C 55996,1 Third step: bit 3 is now in bit 0
C 55997,2 ...to bit 0
C 55999,1 C=bit 3
C 56000,1 A=fourth byte
C 56001,1 Move bit 6 to bit 0
C 56002,1 Second step: bit 6 is now in bit 0
C 56003,2 Keep it
C 56005,1 Combine it with bit 3
C 56006,1 Put the result in the carry flag
C 56007,1 Point HL at the third byte
C 56008,1 Point HL at the second byte
C 56009,1 Point HL at the first byte
C 56010,1 Save the step counter
C 56011,2 B=3 bytes
C 56013,2 Shift the carry in at the bottom
C 56015,1 Next byte
C 56016,2 Do the first three bytes
C 56018,1 Restore the step counter
C 56019,1 A=fourth byte
C 56020,1 Shift the carry in
C 56021,2 Keep bit 7 reset
C 56023,1 Store the fourth byte
C 56024,2 Do 16 steps
C 56026,1 Return
c 56027 Scatter random strokes (six inline parameter bytes)
D 56027 Called with six parameter bytes after the CALL instruction, which give the area and the stroke heights. Reads them by pointing the stack pointer at them. Uses the random number generator (#R55988) to place short vertical strokes, such as grass and reeds, across the area.
C 56027,1 HL=address of the parameters (the return address)
C 56028,1 Copy it to DE
C 56029,1 DE=the address of the parameters
C 56030,3 The parameters are 6 bytes long
C 56033,1 HL=the real return address
C 56034,1 Put it on the stack
C 56035,1 HL=address of the parameters
C 56036,4 Save the stack pointer
C 56040,1 Point the stack pointer at the parameters
C 56041,1 HL=first two parameters
C 56042,1 BC=next two
C 56043,1 DE=last two
C 56044,4 Restore the stack pointer
C 56048,1 A=H
C 56049,3 Write it into the CP 10 instruction at #R56105 (the widest gap)
C 56052,3 Make a mask from it
C 56055,3 Write it into the AND 15 instruction at #R56103
C 56058,1 A=B
C 56059,1 Plus one
C 56060,3 Write it into the CP 156 instructions at #R56130...
C 56063,3 ...and #R56191 (the top limit)
C 56066,1 A=C
C 56067,3 Write it into the CP 129 instructions at #R56134...
C 56070,3 ...and #R56195 (the bottom limit)
C 56073,1 A=D
C 56074,3 Starting row
C 56077,1 A=E
C 56078,2 Half of it
C 56080,3 Write it into the SUB 1 instruction at #R56120
C 56083,1 A=E
C 56084,3 Write it into the CP 3 instruction at #R56116
C 56087,3 Make a mask from it
C 56090,3 Write it into the AND 3 instruction at #R56114
C 56093,1 A=L: starting column
C 56094,3 Write it into the LD D,3 instruction at #R56141 (the stroke length)
N 56097 This entry point is used by the routine at #R56172.
C 56097,3 Next random number
C 56100,3 A=random byte
C 56103,2 Mask it (the operand is written by the instruction at #R56055)
C 56105,2 Within range? (the operand is written by the instruction at #R56049)
C 56107,2 Try again if not
C 56109,1 Plus one
C 56110,1 E=gap to the next stroke
C 56111,3 A=random byte
C 56114,2 Mask it (the operand is written by the instruction at #R56090)
C 56116,2 Within range? (the operand is written by the instruction at #R56084)
C 56118,2 Try again if not
C 56120,2 Make it a step up or down (the operand is written by the instruction at #R56080)
C 56122,3 Write it into the ADD A,1 instruction at #R56189
C 56125,1 D=step
C 56126,3 A=stroke row
C 56129,1 Move it up or down
C 56130,2 Above the top limit? (operand changed by #R56060)
C 56132,2 Try again if so
C 56134,2 Below the bottom limit? (operand changed by #R56067)
C 56136,2 Try again if so
C 56138,3 Store the new row
N 56141 This entry point is used by the routine at #R56172.
C 56141,2 D=stroke length (the operand is written by the instruction at #R56094)
C 56143,3 A=stroke row
C 56146,1 Save the counters
C 56147,1 B=row
C 56148,3 A=column
C 56151,1 C=column
C 56152,3 Draw a stroke or plot a dot (the address is written by #R56815)
C 56155,1 Restore the counters
C 56156,3 Point HL at the column
C 56159,1 Next column
C 56160,1 Return at the right edge of the screen
C 56161,1 Count the stroke length
C 56162,2 Change the row when the stroke is done
C 56164,1 Count the gap
C 56165,2 Carry on
C 56167,3 Start a new stroke
b 56170 Stroke position
D 56170 Used by #R56027: the row and column of the current stroke.
B 56170,1,1 Row
B 56171,1,1 Column
c 56172 Make a left-filled pixel mask
D 56172 Returns a byte in A in which bit 0 and every bit up to the highest set bit of the original A are set.
C 56172,1 Save BC
C 56173,2 C=11111111
C 56175,1 Move the next bit of A into the carry flag
C 56176,2 Jump when the highest set bit has been found
C 56178,2 Drop a bit from the mask
C 56180,3 Try the next bit
C 56183,1 A=the mask
C 56184,1 Restore BC
C 56185,1 Return
N 56186 This entry point is used by the routine at #R56027.
C 56186,3 A=stroke row
C 56189,2 Up one pixel (operand changed by #R56122)
C 56191,2 Above row 155? (operand changed by #R56063)
C 56193,2 Start a new stroke if so
C 56195,2 Below row 129? (operand changed by #R56070)
C 56197,2 Start a new stroke if so
C 56199,3 Store the new row
C 56202,1 Count down the stroke length
C 56203,2 Carry on if there is more to draw
C 56205,3 Start a new stroke
c 56208 Plot a pixel, with the horizontal pixel mask set
D 56208 Sets D=128 and falls through to #R56210.
C 56208,2 D=stroke height (the operand is changed by the terrain routines)
c 56210 Draw a vertical line down to row 127
D 56210 Used by #R59234.
C 56210,1 A=C
C 56211,3 Write it into the LD C,255 instruction at #R56224
C 56214,1 D=D-1
C 56215,1 A=D
C 56216,3 Write it into the CP 127 instruction at #R56228
C 56219,1 Save the row in H
C 56220,3 Plot a pixel
C 56223,1 Restore the row
C 56224,2 C=column (the operand is written by the instruction at #R56211)
C 56226,1 Down one pixel
C 56227,1 A=row
C 56228,2 Has the bottom been reached? (the operand is written by the instruction at #R56216)
C 56230,3 Plot the next pixel if not
C 56233,1 Return
c 56234 Plot a pixel
D 56234 Converts the pixel position into a display file address and changes that pixel with the instructions at 56280-56282, which are set by #R56682 (XOR), #R56689 (OR) or #R56694 (AND).
R 56234 Input:B Pixel row (0-175, counted from the bottom)
R 56234 Input:C Pixel column
C 56234,3 DE=0
C 56237,2 Flip the pixel row: 0 at the bottom becomes 175 at the top
C 56239,1 A=the pixel row counted from the top of the screen
C 56240,1 E=screen pixel row
C 56241,2 Bits 0-2: pixel line within the character row
C 56243,2 Add the display file base (64*256)
C 56245,1 B=high byte so far
C 56246,1 A=screen pixel row
C 56247,2 Bits 6-7: the third of the screen
C 56249,1 Move them to bits 3-4
C 56250,1 Second step of the shift
C 56251,1 Third step: bits 6-7 are now in bits 3-4
C 56252,1 Add them to the high byte
C 56253,1 D=high byte of the display file address
C 56254,1 A=screen pixel row
C 56255,2 Bits 3-5: the character row within the third
C 56257,1 Move them to bits 5-7
C 56258,1 Second step: the bits are now in bits 6-7 and the rest in 5
C 56259,1 E=character row part of the low byte
C 56260,1 A=pixel column
C 56261,2 Bits 3-7: the character column
C 56263,1 Move them to bits 0-4
C 56264,1 Second step of the shift
C 56265,1 Third step: bits 3-7 are now in bits 0-4
C 56266,1 Add the character column to the low byte
C 56267,1 E=low byte of the display file address
C 56268,1 A=pixel column
C 56269,2 Bits 0-2: the pixel within the byte
C 56271,1 Turn it into a SET 0,A..SET 7,A opcode (bit number in bits 3-5, inverted)
C 56272,1 Second step of the rotation
C 56273,1 Third step: the bit number is now in bits 3-5
C 56274,1 Invert it (SET 7,A is used for the leftmost pixel)
C 56275,3 Write the bit number into the SET instruction at #R56279
C 56278,1 A=0
C 56279,2 Set the pixel bit (the operand is written by the instruction at #R56275)
C 56281,1 HL=display file address
C 56282,1 Combine with the screen byte (XOR, OR or AND; see #R56682)
C 56283,1 Write the screen byte back
C 56284,1 Restore HL
C 56285,1 Return
c 56286 Fill an area with random dots (six inline parameter bytes)
D 56286 Like #R56027, reads six parameter bytes after the CALL instruction, then continues at #R56307.
C 56286,1 HL=address of the parameters (the return address)
C 56287,1 Copy it to DE
C 56288,1 DE=the address of the parameters
C 56289,3 The parameters are 6 bytes long
C 56292,1 HL=the real return address
C 56293,1 Put it on the stack
C 56294,1 HL=address of the parameters
C 56295,4 Save the stack pointer
C 56299,1 Point the stack pointer at the parameters
C 56300,1 HL=number of dots
C 56301,1 BC=corner of the area
C 56302,1 DE=size of the area
C 56303,4 Restore the stack pointer and continue at #R56307
c 56307 Plot random dots in an area
D 56307 Plots HL dots at random positions inside the area given by D, E, B and C, using the random number generator (#R55988). Used for textures in the scenery and for stippled walls (#R57421).
C 56307,1 A=D
C 56308,3 Write it into the CP 8 instruction at #R56345
C 56311,3 Make a mask from it
C 56314,3 Write it into the AND 15 instruction at #R56343
C 56317,1 A=E
C 56318,3 Write it into the CP 8 instruction at #R56357
C 56321,3 Make a mask from it
C 56324,3 Write it into the AND 15 instruction at #R56355
C 56327,1 A=B
C 56328,3 Write it into the ADD A,192 instruction at #R56349
C 56331,1 A=C
C 56332,3 Write it into the ADD A,152 instruction at #R56361
N 56335 This entry point is used by the routines at #R56456 and #R56525.
C 56335,1 Save the dot counter
C 56336,3 Next random number
C 56339,1 Restore the counter
C 56340,3 A=random byte
C 56343,2 Mask it (the operand is written by the instruction at #R56314)
C 56345,2 Within the width? (the operand is written by the instruction at #R56308)
C 56347,2 Try again if not
C 56349,2 Add the left edge (the operand is written by the instruction at #R56328)
C 56351,1 C=x
C 56352,3 A=random byte
C 56355,2 Mask it (the operand is written by the instruction at #R56324)
C 56357,2 Within the height? (the operand is written by the instruction at #R56318)
C 56359,2 Try again if not
C 56361,2 Add the bottom edge (the operand is written by the instruction at #R56332)
C 56363,1 B=y
C 56364,3 Plot the dot (or call the routine written here by #R56377 or #R56525)
C 56367,3 DE=1
C 56370,1 Clear the carry flag
C 56371,2 Count the dot
C 56373,3 Do them all
C 56376,1 Return
c 56377 Draw a stretch of water
D 56377 Draws random short lines (ripples) across an area with the ROM DRAW-LINE routine. Used by the plain and lake scenery.
C 56377,3 A=ATTR-T
C 56380,3 Save it
C 56383,1 Save HL'
C 56384,3 Keep the alternate HL while the dots are being drawn
C 56387,1 Switch back to the main registers
C 56388,1 A=L
C 56389,3 Write it into the CP 3 instruction at #R56465
C 56392,2 Half of it
C 56394,3 Write it into the SUB 1 instruction at #R56469
C 56397,1 A=L
C 56398,3 Make a mask from it
C 56401,3 Write it into the AND 3 instruction at #R56463
C 56404,1 A=H
C 56405,1 Plus one
C 56406,3 Write it into the CP 6 instruction at #R56502
C 56409,3 Make a mask from it
C 56412,3 Write it into the AND 7 instruction at #R56500
C 56415,2 Save IX (the number of ripples)
C 56417,1 A=B
C 56418,3 Write it into the CP 0 instruction at #R56493
C 56421,1 Add D
C 56422,3 Write it into the CP 254 instruction at #R56489
C 56425,3 HL=#R56456
C 56428,3 Make #R56307 call it instead of plotting a dot
C 56431,1 HL=number of ripples
C 56432,3 Draw them at random positions
C 56435,3 HL=#R56234
C 56438,3 Make #R56307 plot dots again
C 56441,1 Restore HL'
C 56442,3 Get the alternate HL back
C 56445,1 Switch back to the main registers
C 56446,3 Restore ATTR-T
C 56449,3 Put the colour attribute back
C 56452,1 Return
b 56453 Saved registers for drawing water
D 56453 Used by #R56377 to keep HL' and ATTR-T.
B 56453,2,2 Saved HL'
B 56455,1,1 Saved ATTR-T
c 56456 Draw a ripple
D 56456 Written into the CALL at #R56364 by #R56377, so that #R56307 draws a short line with the ROM DRAW-LINE routine at each random position instead of plotting a dot.
C 56456,4 Set the start of the line (COORDS)
C 56460,3 A=random byte
C 56463,2 Mask it (the operand is written by the instruction at #R56401)
C 56465,2 Within range? (the operand is written by the instruction at #R56389)
C 56467,2 Give up on this ripple if not
C 56469,2 Centre it on 0 (the operand is written by the instruction at #R56394)
C 56471,1 D=vertical step
C 56472,3 Jump if it is negative
C 56475,2 E=1: to the right
C 56477,3 Join the common code
C 56480,2 E=255: to the left
C 56482,2 Make the step positive
C 56484,1 C=length
C 56485,3 A=start y
C 56488,1 Add the step
C 56489,2 Above the limit? (the operand is written by the instruction at #R56422)
C 56491,2 Give up if so
C 56493,2 Below the limit? (the operand is written by the instruction at #R56418)
C 56495,2 Give up if so
C 56497,3 A=random byte
C 56500,2 Mask it (the operand is written by the instruction at #R56412)
C 56502,2 Within range? (the operand is written by the instruction at #R56406)
C 56504,2 Give up if not
C 56506,1 Plus one
C 56507,1 B=height
C 56508,2 D=1
C 56510,1 Save the counter
C 56511,2 A=32: green paper, black ink
C 56513,3 Set ATTR-T
C 56516,3 Draw the line with the ROM DRAW-LINE routine
C 56519,1 Restore the counter
C 56520,1 Return
C 56521,1 Discard the return address
C 56522,3 Try another position (in #R56307)
c 56525 Draw a random texture
D 56525 Draws random short horizontal runs of pixels across an area.
C 56525,1 Plus one
C 56526,3 Write it into the CP 6 instruction at #R56563
C 56529,3 Make a mask from it
C 56532,3 Write it into the AND 7 instruction at #R56561
C 56535,1 Save the number of runs
C 56536,1 A=B
C 56537,1 Add D
C 56538,3 Write it into the CP 254 instruction at #R56578
C 56541,3 HL=56558
C 56544,3 Make #R56307 call #R56558 instead of plotting a dot
C 56547,1 HL=number of runs
C 56548,3 Draw them at random positions
C 56551,3 HL=#R56234
C 56554,3 Make #R56307 plot dots again
C 56557,1 Return
C 56558,3 A=random byte
C 56561,2 Mask it (the operand is written by the instruction at #R56532)
C 56563,2 Within range? (the operand is written by the instruction at #R56526)
C 56565,2 Give up on this run if not
C 56567,1 A=length of the run
C 56568,1 Save the length
C 56569,1 Save the position
C 56570,3 Plot a pixel
C 56573,1 Restore the position
C 56574,1 A=x
C 56575,1 Next pixel to the right
C 56576,2 Stop at the edge of the screen
C 56578,2 Past the limit? (the operand is written by the instruction at #R56538)
C 56580,2 Stop if so
C 56582,1 C=new x
C 56583,1 Restore the length
C 56584,1 Count the pixel
C 56585,3 Do the whole run
C 56588,1 Return
C 56589,1 Discard the length
C 56590,1 Discard the return address
C 56591,3 Try another position (in #R56307)
c 56594 Draw a sprite
D 56594 Draws the eight-byte sprite at HL with its bottom left corner at the pixel position in BC (C=x, B=y counted up from the bottom of the screen). The last byte of the sprite is the bottom row. Each set bit is plotted with #R56234, so the drawing mode (#R56682, #R56689 or #R56694) decides whether pixels are set, flipped or cleared.
C 56594,3 DE=7
C 56597,1 Point HL at the last byte of the sprite (the bottom row)
C 56598,1 E=8 rows
C 56599,1 Save the row counter
C 56600,1 D=the pixels of this row
C 56601,2 E=128: start with the leftmost pixel
C 56603,1 A=the pixels of this row
C 56604,1 Is this pixel set?
C 56605,2 Jump if not
C 56607,1 Save the row and the mask
C 56608,1 Save the position
C 56609,3 Plot the pixel
C 56612,1 Restore the position
C 56613,1 Restore the row and the mask
C 56614,2 Move the mask to the next pixel
C 56616,2 Jump when all eight pixels have been done
C 56618,1 Next x coordinate
C 56619,3 Do the next pixel
C 56622,1 A=x coordinate
C 56623,2 Back to the left edge
C 56625,1 C=x coordinate of the left edge
C 56626,1 Up one pixel row
C 56627,1 Point HL at the row above
C 56628,1 Restore the row counter
C 56629,1 Count the row
C 56630,3 Loop until all eight rows have been drawn
C 56633,1 Return
c 56634 Fill the attributes of rows 6-16
D 56634 Sets D=11 rows and E=32 columns and falls through to #R56637.
C 56634,3 D=11 rows, E=32 columns
c 56637 Fill attributes from row 6
D 56637 Sets H=6 and L=0 and falls through to #R56640.
C 56637,3 H=row 6, L=column 0
c 56640 Fill a rectangle of attributes
D 56640 Fills a rectangle of the attribute file with the colour in A. H and L give the row and column of the corner, D and E the height and width.
C 56640,1 C=colour
C 56641,1 Save the size
C 56642,1 A=row
C 56643,3 D=22 (the attribute file starts at 22*256)
C 56646,1 A=row*8
C 56647,1 Second doubling
C 56648,1 Third doubling: A=row*8
C 56649,1 Clear the carry flag
C 56650,1 Shift row*32 into D and A
C 56651,2 Carry the top bit into D
C 56653,1 Shift in the second bit
C 56654,2 Carry the second bit into D
C 56656,1 Add the column
C 56657,1 DE=attribute address of the corner
C 56658,1 HL=size (H=height, L=width)
C 56659,1 Exchange: HL=address, DE=size
C 56660,1 B=height
C 56661,2 DE=width
C 56663,1 A=width
C 56664,1 Set the colour of a cell
C 56665,1 Count the cells in this row
C 56666,2 Jump at the end of the row
C 56668,1 Next cell
C 56669,3 Do the rest of the row
C 56672,1 E=width
C 56673,2 Back to the start of the row
C 56675,2 E=33
C 56677,1 Down one row
C 56678,1 E=width
C 56679,2 Do all the rows
C 56681,1 Return
c 56682 Select drawing mode: XOR
D 56682 Writes 174 and 119 (XOR (HL): LD (HL),A) into the pixel-plotting instructions at #R56282, so that drawing flips pixels.
C 56682,3 HL=XOR (HL): LD (HL),A
N 56685 This entry point is used by the routines at #R56689 and #R56694.
C 56685,3 Write the instructions into the pixel plotter at #R56282
C 56688,1 Return
c 56689 Select drawing mode: OR
D 56689 Writes 182 and 119 (OR (HL): LD (HL),A) into the pixel-plotting instructions at #R56282, so that drawing sets pixels.
C 56689,3 HL=OR (HL): LD (HL),A
C 56692,2 Write them
c 56694 Select drawing mode: AND
D 56694 Writes 166 and 0 (AND (HL): NOP) into the pixel-plotting instructions at #R56282, so that drawing clears pixels outside the shape.
C 56694,3 HL=AND (HL): NOP
C 56697,2 Write them
c 56699 Fill between outlines
D 56699 Works across the columns from H to L. In each column it goes down from row E to row 84, testing each pixel (#R56234 in AND mode). Every pixel that is already set switches the fill on or off, and while the fill is on, the pixels are set (OR mode). A gives the starting state. Used by the forest (#R57783) and two of the hall interiors.
C 56699,3 Store the starting fill state...
C 56702,3 ...and keep a copy for each new column
C 56705,1 L=right column+1
C 56706,1 A=L
C 56707,3 Write it into the CP 255 instruction at #R56766
C 56710,1 A=E: the top row
C 56711,3 Write it into the LD B,98 instruction at #R56762
C 56714,1 B=top row
C 56715,1 C=left column
C 56716,1 A=D
C 56717,3 Write it into the CP 83 instruction at #R56747
C 56720,1 Save the position
C 56721,3 HL=AND (HL): NOP
C 56724,3 Select AND mode (to test the pixel)
C 56727,3 Test the pixel: A is non-zero if it is set
C 56730,3 HL=OR (HL): LD (HL),A
C 56733,3 Select OR mode again
C 56736,1 Restore the position
C 56737,2 Switch the fill state if the pixel was set
C 56739,3 A=fill state
C 56742,1 Is the fill on?
C 56743,2 Set the pixel if so
C 56745,1 A=row
C 56746,1 Down one row
C 56747,2 Has the bottom been reached? (the operand is written by the instruction at #R56717)
C 56749,2 Jump if so
C 56751,1 B=new row
C 56752,3 Next pixel
C 56755,3 A=starting fill state
C 56758,3 Reset the fill state for the next column
C 56761,1 A=column
C 56762,2 B=top row (the operand is written by the instruction at #R56711)
C 56764,1 Next column
C 56765,1 Return at the edge of the screen
C 56766,2 Past the right column? (the operand is written by the instruction at #R56707)
C 56768,1 Return if so
C 56769,1 C=new column
C 56770,3 Do the next column
C 56773,3 A=fill state
C 56776,1 Switch it
C 56777,3 Store it
C 56780,3 Carry on
C 56783,1 Save the position
C 56784,3 Set the pixel
C 56787,1 Restore the position
C 56788,3 Carry on down the column
b 56791 Variables for fill between outlines
D 56791 Used by #R56699.
B 56791,2,2
c 56793 Mirror a sprite
D 56793 Reverses the bits of each byte so that a character can face the other way.
C 56793,2 B=number of sprites...
C 56795,2 ...times 8...
C 56797,2 ...is the number of bytes
C 56799,1 Save the counter
C 56800,1 A=next byte
C 56801,3 B=8 bits, C=0
C 56804,1 Move the top bit of A...
C 56805,2 ...into the top of C
C 56807,2 Do all eight bits
C 56809,1 Store the reversed byte
C 56810,1 Next byte
C 56811,1 Restore the counter
C 56812,2 Do all the bytes
C 56814,1 Return
c 56815 Switch the scatter routine between strokes and dots
D 56815 Changes the CALL at #R56152 used by #R56027 between #R56208 and #R56234.
C 56815,3 A=low byte of #R56208 (from #R56832)
C 56818,1 H=A
C 56819,3 A=low byte of the address in the CALL at #R56152
C 56822,1 Is it #R56208 (strokes)?
C 56823,2 Switch to dots if so
C 56825,3 HL=#R56208
C 56828,3 Make the CALL draw strokes
C 56831,1 Return
w 56832 Address of the stroke routine
D 56832 Used by #R56815 to tell whether the scatter routine is drawing strokes (#R56208) or dots.
W 56832,2,2 #R56208
c 56834 Switch the scatter routine to dots
D 56834 The second half of #R56815, after the address at #R56832.
C 56834,3 HL=#R56234
C 56837,3 Make the CALL plot dots
C 56840,1 Return
c 56841 Clear the pixels of a rectangle
D 56841 Used by #R57131. H and L give the row and column of the corner, D and E the height and width (in character cells).
C 56841,1 A=left column
C 56842,3 Write it into the LD L,26 instruction at #R56875
C 56845,1 Add the width
C 56846,3 Write the right edge into the CP 27 instruction at #R56870
C 56849,1 A=top row
C 56850,1 Add the height
C 56851,3 Write the bottom edge into the CP 7 instruction at #R56879
C 56854,1 B=row
C 56855,1 C=column
C 56856,3 DE=display file address of the cell
C 56859,1 HL=that address
C 56860,2 B=8 pixel rows
C 56862,1 A=0
C 56863,1 Clear the byte
C 56864,1 Next pixel row
C 56865,2 Do all eight rows of the cell
C 56867,1 Restore the row and column
C 56868,1 Next column
C 56869,1 A=column
C 56870,2 Past the right edge? (the operand is written by the instruction at #R56846)
C 56872,3 Next cell if not
C 56875,2 Back to the left column (the operand is written by the instruction at #R56842)
C 56877,1 Next row
C 56878,1 A=row
C 56879,2 Past the bottom edge? (the operand is written by the instruction at #R56851)
C 56881,3 Next row of cells if not
C 56884,1 Return
c 56885 Seed the scenery random number generator
D 56885 Used by graphics command 1 (#R58051). Sets the four bytes at #R55984 from the two nibbles of the location number (B and C), so that each location always gets the same picture.
C 56885,1 A=high nibble of the location number
C 56886,1 Clear the carry flag
C 56887,1 Mix it into a seed
C 56888,1 Shift the row again
C 56889,1 Subtract the row to scramble the bits
C 56890,2 Jump unless the result is zero
C 56892,2 Use 10 instead of 0
C 56894,3 Store byte 1 of the generator state
C 56897,1 Byte 3 is its complement
C 56898,3 Store byte 3 of the generator state
C 56901,1 A=low nibble of the location number
C 56902,1 Mix it into a seed
C 56903,1 Rotate the column bits through the carry
C 56904,1 Add the column to scramble the bits
C 56905,2 Jump unless the result is zero
C 56907,2 Use 237 instead of 0
C 56909,3 Store byte 2 of the generator state
C 56912,1 Byte 4 is its complement, without bit 7
C 56913,2 Drop bit 7
C 56915,3 Store byte 4
C 56918,3 Generate the first number
c 56921 Clear the picture area
D 56921 Fills the top 17 rows of the attribute file with 56 (black ink on white paper) and clears their pixels (#R57131).
C 56921,3 H=row 0, L=column 0
C 56924,2 A=56: black ink on white paper
C 56926,3 D=17 rows, E=32 columns
C 56929,3 Colour the area and clear it
c 56932 Return to BASIC from the graphics interpreter
D 56932 Restores the stack pointer saved by #R63407 and returns. Every graphics command handler jumps here when it has finished or when the command string is the wrong length.
C 56932,4 Restore the stack pointer saved by #R63407
C 56936,3 BC=1, the value returned by USR gi
C 56939,1 Return to BASIC
b 56940 Saved stack pointers
B 56940,2,2 Stack pointer saved by #R63407
B 56942,2,2 Stack pointer saved by the inline parameter readers
c 56944 Get the attribute address of a character cell
D 56944 Returns in DE the attribute file address for row B, column C, and its contents in A.
C 56944,3 D=22 (the attribute file starts at 22*256)
C 56947,1 A=row
C 56948,1 A=row*8
C 56949,1 Second doubling
C 56950,1 Third doubling: A=row*8
C 56951,1 Clear the carry flag
C 56952,1 Shift row*32 into D and A
C 56953,2 Carry the top bit into D
C 56955,1 Shift in the second bit
C 56956,2 Carry the second bit into D
C 56958,1 Add the column
C 56959,1 DE=attribute address
C 56960,1 A=attribute
C 56961,1 Return
c 56962 Convert pixel coordinates to a character cell
D 56962 Converts the pixel position in BC to a row and column.
C 56962,1 A=x
C 56963,2 Ignore the pixel within the cell
C 56965,1 Divide by 8
C 56966,1 Second division by 2
C 56967,1 Third division by 2: A=x/8
C 56968,1 C=column
C 56969,1 A=y (0 at the bottom)
C 56970,2 A=-y
C 56972,2 A=168-y
C 56974,2 Ignore the pixel within the cell
C 56976,1 Divide by 8
C 56977,1 Second division by 2
C 56978,1 Third division by 2: A=(168-y)/8
C 56979,1 B=row
C 56980,1 Return
c 56981 Convert a character cell to pixel coordinates
D 56981 Converts row B, column C into the pixel coordinates of the bottom left corner of the cell: C=8*column and B=168-8*row.
C 56981,1 A=column
C 56982,1 Times 8
C 56983,1 Second doubling
C 56984,1 Third doubling: A=8*column
C 56985,1 C=x
C 56986,1 A=row
C 56987,1 Times 8
C 56988,1 Second doubling
C 56989,1 Third doubling: A=8*row
C 56990,2 A=-8*row
C 56992,2 A=168-8*row
C 56994,1 Clear the carry flag
C 56995,1 B=y
C 56996,1 Return
c 56997 Mirror the left half of the picture
D 56997 Copies the left 16 columns of each pixel row in the top third of the screen to the right 16 columns, reversing the bits, so that the hall interiors are symmetrical.
C 56997,3 DE=start of the display file
C 57000,3 HL=31
C 57003,1 HL=address of the last byte of this pixel row
C 57004,1 HL=start of the row, DE=end of the row
C 57005,3 C=16 bytes (B is cleared below)
C 57008,1 A=0
C 57009,2 B=8 bits
C 57011,2 Take the top bit of the byte on the left...
C 57013,1 ...and put it at the top of A, so the bits are reversed
C 57014,2 Do all eight bits
C 57016,1 Store the reversed byte on the right
C 57017,1 Next byte from the right
C 57018,1 Next byte from the left
C 57019,1 Count the bytes
C 57020,3 Do half the row
C 57023,1 A=low byte of the address
C 57024,2 Back to the start of the row
C 57026,1 L=start of the row
C 57027,2 BC=32
C 57029,1 Point HL at the next row (in the display file order)
C 57030,1 DE=start of the next row
C 57031,1 A=high byte
C 57032,2 Still in the top third of the screen?
C 57034,3 Do the next row if so
C 57037,1 Return
b 57038 Saved ATTR-T
D 57038 Used by #R57060.
B 57038,2,2
c 57040 Draw a line (four inline parameter bytes)
D 57040 Called with four bytes after the CALL instruction: the start and end coordinates. Plots the start point with the ROM PLOT-SUB routine and draws the line with the ROM DRAW-LINE routine, using a temporary ATTR-T. The hall interiors (#R58993) use it 24 times.
C 57040,1 HL=address of the parameters (the return address)
C 57041,1 Copy it to DE
C 57042,1 DE=the address of the parameters
C 57043,3 The parameters are 4 bytes long
C 57046,1 HL=the real return address, after the parameters
C 57047,1 Put it on the stack
C 57048,1 HL=address of the parameters
C 57049,4 Save the stack pointer
C 57053,1 Point the stack pointer at the parameters
C 57054,1 BC=start point (C=x, B=y)
C 57055,1 HL=end point (L=x, H=y)
C 57056,4 Restore the stack pointer
c 57060 Draw a line from BC to HL
D 57060 The second entry point of #R57040, for coordinates in registers.
C 57060,1 Save the start point
C 57061,3 Convert it to a character cell
C 57064,3 A=attribute of that cell
C 57067,1 B=the attribute
C 57068,3 Save ATTR-T
C 57071,3 Save ATTR-T
C 57074,1 Draw in the colour already in that cell
C 57075,3 Set ATTR-T to the colour of the cell
C 57078,1 Restore the start point
C 57079,1 Save HL' (the ROM DRAW-LINE routine changes it)
C 57080,1 Save HL'
C 57081,1 Switch back to the main registers
C 57082,1 Save the start and end points
C 57083,1 Save the end point
C 57084,3 Plot the start point with the ROM PLOT-SUB routine
C 57087,1 Restore the end point
C 57088,1 Restore the start point
C 57089,1 A=end y-start y
C 57090,1 A=end y-start y
C 57091,2 Jump if it is positive
C 57093,2 D=255: draw downwards
C 57095,2 Make the difference positive
C 57097,2 Join the common code
C 57099,2 D=1: draw upwards
C 57101,1 B=vertical distance
C 57102,1 A=end x
C 57103,1 A=end x-start x
C 57104,2 Jump if it is positive
C 57106,2 E=255: draw to the left
C 57108,2 Make the difference positive
C 57110,2 Join the common code
C 57112,2 E=1: draw to the right
C 57114,1 C=horizontal distance
C 57115,3 Draw the line with the ROM DRAW-LINE routine
C 57118,1 Restore HL'
C 57119,1 Restore HL'
C 57120,1 Switch back to the main registers
C 57121,3 Restore ATTR-T
C 57124,3 Restore ATTR-T
C 57127,1 Return
c 57128 Unreferenced LD HL,0
D 57128 An LD HL,0 instruction after the RET of #R57060 that nothing jumps to.
C 57128,3 H=row 0, L=column 0 (never reached)
c 57131 Fill a rectangle of attributes and clear its pixels
D 57131 Calls #R56640 and then clears the matching part of the display file.
C 57131,1 Save the position
C 57132,1 Save the size
C 57133,3 Fill the attributes
C 57136,1 Restore the size
C 57137,1 Restore the position
C 57138,3 Clear the pixels
b 57141 Drawing variables
D 57141 Used by the character and scenery drawing routines.
B 57141,2,2 Address of the current limb sprite set
B 57143,1,1 Number of sprites in the set
B 57144,1,1 Drawing x coordinate
B 57145,1,1 Drawing y coordinate
B 57146,2,2 Flag position
B 57148,1,1 Scenery colour 1
B 57149,1,1 Scenery colour 2
B 57150,1,1 Scenery colour 3
B 57151,1,1 Scenery flags (bit 2: Hell colours; bit 6: the picture has a flag; bit 7: building colours chosen)
c 57152 Pick random scenery colours
D 57152 Used by #R64523. Does nothing if bit 7 of the scenery flags is set; otherwise picks a random colour scheme (#R57163).
C 57152,3 A=scenery flags
C 57155,2 Have the building colours been chosen (bit 7)?
C 57157,1 Return if so
C 57158,3 Next random number
C 57161,2 B=128: set bit 7 when choosing the colours
c 57163 Choose the scenery colours
D 57163 Sets the low bits of the scenery flags from B and the random number generator, and sets the three scenery colours at 57148-57150. Normally colour 3 is 48 or 56 (black ink on yellow or white paper), colour 2 is the same, and colour 1 is the other of the two. When bit 2 of the scenery flags is set (by graphics command 19, for Hell), colour 1 is 2 (red ink on black paper) and colour 2 is 6 or 7 (yellow or white ink on black). The bit is then reset.
C 57163,3 A=scenery flags
C 57166,2 Keep bit 2 (the Hell colours)
C 57168,1 C=bit 2
C 57169,3 A=random byte
C 57172,2 Keep bits 0 and 1
C 57174,1 Add B
C 57175,1 Add bit 2
C 57176,3 Store the new scenery flags
N 57179 This entry point is used by the routine at #R57644.
C 57179,3 A=random byte
C 57182,2 Bit 3: 0 or 8
C 57184,2 A=48 (yellow paper) or 56 (white paper)
C 57186,3 Store colour 3
C 57189,3 A=scenery flags
C 57192,2 Is bit 2 set (Hell)?
C 57194,2 Jump if so
C 57196,3 A=colour 3
C 57199,3 Colour 2 is the same
C 57202,2 Switch between yellow and white
C 57204,3 Colour 1 is the other
C 57207,1 Return
C 57208,2 A=2: red ink on black paper
C 57210,3 Store colour 1
C 57213,3 A=random byte
C 57216,2 Bit 0
C 57218,2 A=6 (yellow ink) or 7 (white ink) on black paper
C 57220,3 Store colour 2
C 57223,3 A=scenery flags
C 57226,2 Reset bit 2
C 57228,3 Store the flags
C 57231,1 Return
b 57232 Building block graphics
D 57232 Ten eight-byte building blocks, drawn by #R57312 (which can also mirror or invert them). #HTML[<br>]#UDGARRAY10,56,4(57232-57304-8)(building_blocks)
B 57232,8,8 Block 0
B 57240,8,8 Block 1
B 57248,8,8 Block 2
B 57256,8,8 Block 3
B 57264,8,8 Block 4
B 57272,8,8 Block 5
B 57280,8,8 Block 6
B 57288,8,8 Block 7
B 57296,8,8 Block 8
B 57304,8,8 Block 9
c 57312 Draw a building block character
D 57312 Copies eight bytes of the building graphics at #R57232 (indexed by A) to the printer buffer at 23416. It can mirror them (bit 6 of A) or invert them (bit 7 of A). It then copies them to the character cell at row B, column C.
C 57312,3 Write the block number and flags into the LD A,5 instruction at #R57335
C 57315,2 Bits 0-4: block number
C 57317,1 Times 8
C 57318,1 Second doubling
C 57319,1 Third doubling: A=block number*8
C 57320,3 Point HL at the building blocks
C 57323,1 Save the position
C 57324,2 B=0
C 57326,1 BC=offset
C 57327,1 Point HL at the block
C 57328,2 C=8 bytes
C 57330,3 DE=a workspace in the printer buffer
C 57333,2 Copy the block there
C 57335,2 A=block number and flags (the operand is written by the instruction at #R57312)
C 57337,1 Save them
C 57338,2 Bit 6 set?
C 57340,2 Jump if not
C 57342,3 Point HL at the copy
C 57345,2 B=1 sprite
C 57347,3 Mirror it
C 57350,1 Restore the flags
C 57351,2 Bit 7 set?
C 57353,2 Jump if not
C 57355,3 Point HL at the copy
C 57358,2 B=8 bytes
C 57360,1 A=byte
C 57361,1 Invert it
C 57362,1 Store it
C 57363,1 Next byte
C 57364,2 Do all eight
C 57366,1 Restore the position
C 57367,1 Save it again
C 57368,3 DE=display file address of the cell
C 57371,3 Point HL at the copy
C 57374,2 A=8 rows
C 57376,2 Copy a byte to the screen
C 57378,1 Back to the same column
C 57379,1 Next pixel row
C 57380,1 Count the rows
C 57381,2 Do all eight
C 57383,1 Restore the position
C 57384,1 Return
c 57385 Work out the window area of a wall section
D 57385 Used by #R57471 before it stipples or fills part of a wall.
C 57385,1 B=E
C 57386,1 A=0
C 57387,1 Add D, E times
C 57388,2 A=D*E
C 57390,1 Times 4: the number of dots
C 57391,1 Second doubling: A=the number of dots
C 57392,3 Write it into the LD HL,36 instruction at #R57417
C 57395,1 A=top row
C 57396,1 Add the height
C 57397,1 Minus one: the bottom row
C 57398,1 B=bottom row
C 57399,1 C=column
C 57400,1 A=height
C 57401,1 Times 8...
C 57402,1 Second doubling
C 57403,1 Third doubling: A=height*8
C 57404,1 D=width
C 57405,1 E=height in pixels
C 57406,1 A=width
C 57407,1 Times 8...
C 57408,1 Second doubling
C 57409,1 Third doubling: A=width*8
C 57410,1 D=width in pixels
c 57411 Get the pixel position of a cell for stippling
D 57411 Used by #R57421: converts the cell in BC to pixel coordinates (#R56981) and sets HL=36.
C 57411,3 Convert the cell to pixel coordinates
C 57414,1 A=y
C 57415,1 B=x
C 57416,1 C=y
C 57417,3 HL=number of dots (the operand is written by the instruction at #R57392)
C 57420,1 Return
c 57421 Stipple a character cell
D 57421 Plots four random dots in the cell (#R56307).
C 57421,1 Save the position
C 57422,3 Get the pixel position of the cell
C 57425,3 HL=4 dots
C 57428,3 D=8, E=8: the size of the cell
C 57431,3 Plot the dots
C 57434,1 Restore the position
C 57435,1 Return
c 57436 Draw and colour a building block
D 57436 Draws block A at row B, column C (#R57312), gives it scenery colour 1, stipples it (#R57421) if bit 4 of #R57462 is set, and moves C to the next column.
C 57436,3 Draw building block A at row B, column C
C 57439,1 Save the position
C 57440,3 DE=attribute address of the cell
C 57443,3 A=scenery colour 1
C 57446,1 Colour the cell
C 57447,1 Restore the position
C 57448,3 A=stipple flag
C 57451,2 Is bit 4 set?
C 57453,3 Stipple the cell if so
C 57456,1 Next column
C 57457,1 Return
b 57458 Building variables
D 57458 Used by #R57471.
B 57458,2,2 Width and height
B 57460,2,2 Position
B 57462,1,1 Stipple flag
c 57463 Draw a building wall (three inline parameter bytes)
D 57463 Reads the width (E), height (D) and position (B: column in bits 0-4, flags in bits 5-7) after the CALL instruction, and continues at #R57471.
C 57463,1 HL=address of the parameters (the return address)
C 57464,1 E=width
C 57465,1 Next parameter
C 57466,1 D=height
C 57467,1 Next parameter
C 57468,1 B=position and flags
C 57469,1 HL=the real return address
C 57470,1 Put it on the stack
c 57471 Draw a building wall
D 57471 The second entry point of #R57463. Draws the battlements along the top (block 71), the wall body (blocks 7, 8 and 9), and stipples parts of it.
C 57471,2 A=31
C 57473,1 Bits 0-4 of B: the column offset
C 57474,3 L=building column
C 57477,1 Add the offset
C 57478,1 L=column of the wall
C 57479,2 A=224
C 57481,1 Bits 5-7 of B: flags
C 57482,3 Write them into the LD A,64 instruction at #R57595
C 57485,2 A=12
C 57487,1 Minus the height
C 57488,1 H=top row of the wall
C 57489,3 Store the position
C 57492,1 Save it
C 57493,4 Store the width and height
C 57497,3 A=scenery colour 1
C 57500,3 Colour the area and clear its pixels
C 57503,1 BC=position
C 57504,2 Block 71: the left edge, mirrored
C 57506,3 Draw it
C 57509,1 Next row down
C 57510,1 A=row
C 57511,2 Down to row 11?
C 57513,2 Draw the whole left edge
C 57515,4 BC=position
C 57519,3 A=width
C 57522,1 Minus one
C 57523,1 Add the column
C 57524,1 C=right column
C 57525,2 Block 7: the right edge
C 57527,3 Draw it
C 57530,1 Next row down
C 57531,1 A=row
C 57532,2 Down to row 11?
C 57534,2 Draw the whole right edge
C 57536,3 A=width
C 57539,2 Is it 9 or more?
C 57541,2 No top edge if so
C 57543,4 BC=position
C 57547,2 Block 8: the top left corner
C 57549,3 Draw it
C 57552,3 A=width
C 57555,2 Minus the two corners
C 57557,1 D=number of top blocks
C 57558,1 Next column
C 57559,1 Save the counter
C 57560,2 Block 9: the top edge
C 57562,3 Draw it
C 57565,1 Restore the counter
C 57566,1 Next column
C 57567,1 Count the blocks
C 57568,2 Do the whole top edge
C 57570,2 Block 72: the top right corner (block 8 mirrored)
C 57572,3 Draw it
C 57575,3 A=stipple flag
C 57578,2 Is bit 4 set?
C 57580,2 Jump if not
C 57582,4 DE=width and height
C 57586,3 HL=position
C 57589,3 Work out the area
C 57592,3 Stipple it
C 57595,2 A=flags (the operand is written by the instruction at #R57482)
C 57597,1 Save them
C 57598,2 Bits 6 and 7...
C 57600,1 ...moved to bits 0 and 1
C 57601,1 Second rotation: bits 6-7 are now in bits 0-1
C 57602,2 Jump if both are 0
C 57604,4 DE=width and height
C 57608,1 E=the value of bits 6 and 7
C 57609,3 HL=position
C 57612,3 Work out the area
C 57615,3 Stipple it
C 57618,1 Restore the flags
C 57619,2 Is bit 5 set?
C 57621,1 Return if not
C 57622,4 DE=width and height
C 57626,1 B=width
C 57627,2 E=1
C 57629,3 HL=position
C 57632,1 A=width
C 57633,1 Minus one
C 57634,1 Add the column
C 57635,1 L=right column
C 57636,3 Work out the area
C 57639,3 Stipple it
b 57642 Building column
D 57642 The column of the current building feature, set by #R64207.
B 57642,2,2
c 57644 Set up a building
D 57644 Chooses the colours of the building and whether it has stippled walls.
C 57644,1 D=building number
C 57645,3 A=scenery flags
C 57648,2 Keep the Hell colours flag
C 57650,2 Set bit 7: building colours chosen
C 57652,1 Add the building number
C 57653,3 Store the flags
C 57656,3 Next random number
C 57659,3 A=random byte
C 57662,2 Bit 4: stippled walls or not
C 57664,3 Store the stipple flag
C 57667,3 Choose the colours
c 57670 Draw a row of battlements (two inline parameter bytes)
D 57670 Reads two parameter bytes after the CALL instruction. The first holds the column (bits 0-4) and the width minus 1 (bits 5-7), and the second holds the row (bits 0-6). Draws two rows of battlement blocks (3 and 9). If bit 7 of the second byte is set, it draws another group of blocks (69, 4, 6 and 5) below them. It then stipples three cells.
C 57670,1 HL=address of the parameters (the return address)
C 57671,1 C=first parameter
C 57672,1 Move to the second parameter
C 57673,1 B=second parameter
C 57674,1 HL=the real return address
C 57675,1 Put it on the stack
C 57676,1 A=first parameter
C 57677,2 Bits 5-7...
C 57679,1 ...moved to bits 0-2
C 57680,1 Second rotation
C 57681,1 Third rotation: bits 5-7 are now in bits 0-2
C 57682,1 Plus one: the width
C 57683,3 Write it into the LD D,3 instruction at #R57745
C 57686,1 D=width
C 57687,1 A=second parameter
C 57688,3 Write it into the LD A,129 instruction at #R57729
C 57691,2 Bits 0-6: the row
C 57693,1 B=row
C 57694,3 A=building column
C 57697,1 E=building column
C 57698,1 A=first parameter
C 57699,2 Bits 0-4: the column offset
C 57701,1 Add the building column
C 57702,1 C=column
C 57703,4 Store the position
C 57707,2 Block 3
C 57709,1 Save the counter
C 57710,3 Draw it
C 57713,1 Down one row
C 57714,2 Block 9
C 57716,3 Draw it
C 57719,1 Back up a row
C 57720,1 Restore the counter
C 57721,1 Count the width
C 57722,2 Do the whole row
C 57724,2 Block 3 at the end
C 57726,3 Draw it
C 57729,2 A=second parameter (the operand is written by the instruction at #R57688)
C 57731,2 Is bit 7 set?
C 57733,2 Jump if not
C 57735,4 BC=position
C 57739,1 Down one row
C 57740,2 Block 69 (block 5 mirrored)
C 57742,3 Draw it
C 57745,2 D=width (the operand is written by the instruction at #R57683)
C 57747,1 Save the counter
C 57748,2 Block 4
C 57750,3 Draw it
C 57753,2 Block 6
C 57755,3 Draw it
C 57758,1 Restore the counter
C 57759,1 Count the width
C 57760,2 Do the whole row
C 57762,1 Back one column
C 57763,2 Block 5
C 57765,3 Draw it
C 57768,4 BC=position
C 57772,3 Stipple the cell
C 57775,1 Down one row
C 57776,3 Stipple that cell
C 57779,1 Next column
C 57780,3 Stipple that cell
c 57783 Terrain 5: forest
D 57783 Entry 5 in the terrain table at #R58192 (the BASIC program calls terrain 5 "a forest"). Draws the ground, then a row of randomly sized trees (#R56699).
C 57783,2 A=32: black ink on green paper for the forest floor
C 57785,3 Fill rows 6-16
C 57788,2 A=40
C 57790,3 Write the stroke height into the LD D,128 instruction at #R56208
C 57793,3 Scatter strokes over the ground
B 57796,6,6 Parameters: L=1, H=1, C=45, B=51, E=7, D=50
C 57802,3 H=row 14, L=column 0: the foreground band
C 57805,3 D=3 rows, E=32 columns
C 57808,3 Dither the area
C 57811,3 Switch the scatter routine to dots
C 57814,3 Scatter dots
B 57817,6,6 Parameters: L=3, H=6, C=119, B=127, E=3, D=126
C 57823,3 Scatter dots
B 57826,6,6 Parameters: L=3, H=6, C=119, B=127, E=3, D=123
C 57832,3 Scatter dots
B 57835,6,6 Parameters: L=3, H=6, C=119, B=127, E=3, D=120
C 57841,3 Scatter dots
B 57844,6,6 Parameters: L=3, H=6, C=95, B=97, E=3, D=96
C 57850,2 H=0: the left edge of the first tree
C 57852,2 E=98: the base row
C 57854,1 Save the position
C 57855,3 Next random number
C 57858,1 Restore the position
C 57859,3 A=random byte
C 57862,2 Keep bits 0-3
C 57864,2 Plus 10: the gap to the next tree
C 57866,1 Add it to the position
C 57867,2 Finish at the right edge of the screen
C 57869,1 H=left edge of the tree
C 57870,3 A=random byte
C 57873,2 Keep bits 0 and 1
C 57875,1 Plus one: the width of the trunk
C 57876,1 B=width
C 57877,1 Add it to the position
C 57878,2 Finish at the right edge of the screen
C 57880,1 L=right edge of the tree
C 57881,1 A=width
C 57882,1 Times 2...
C 57883,1 ...plus the width...
C 57884,2 ...plus 3: the height
C 57886,2 Negate it
C 57888,1 Subtract it from the base row
C 57889,1 D=top row of the tree
C 57890,1 Save the position
C 57891,1 Save the rows
C 57892,1 A=0: start with the fill off
C 57893,3 Fill the tree
C 57896,1 Restore the rows
C 57897,1 Restore the position
C 57898,3 Next tree
C 57901,3 Switch the scatter routine back
C 57904,2 B=93: the row of the tree tops
C 57906,2 C=0: start at the left
C 57908,3 Select AND mode (to test pixels)
C 57911,1 Save the position
C 57912,3 Test the pixel
C 57915,1 Restore the position
C 57916,1 Is it set (a tree)?
C 57917,2 Jump if so
C 57919,1 Next column
C 57920,2 Carry on to the right edge
C 57922,3 Select OR mode
C 57925,3 Finish the picture
C 57928,2 H=0: width of this tree
C 57930,1 Save the position
C 57931,3 Test the pixel
C 57934,1 Restore the position
C 57935,1 Is it set?
C 57936,2 Jump at the end of the tree
C 57938,1 Count the width
C 57939,1 Next column
C 57940,2 Carry on
C 57942,1 Save the position
C 57943,1 A=width
C 57944,3 Select OR mode
C 57947,1 Half the width
C 57948,1 Clear the carry flag
C 57949,2 Negate it
C 57951,1 Add the column after the tree
C 57952,1 L=start of the leaves
C 57953,1 A=width
C 57954,1 Times 2
C 57955,1 H=width of the leaves
C 57956,1 Add the start
C 57957,3 Write it into the LD B,236 instruction at #R57981
C 57960,1 A=width of the leaves
C 57961,2 Minus 8
C 57963,1 Minus the start
C 57964,1 B=left edge of the leaves
C 57965,1 Clear the carry flag
C 57966,2 Plus 8
C 57968,2 Skip the left side if it is off the screen
C 57970,2 C=100: the bottom row of the leaves
C 57972,3 D=8, E=24: the size of the area
C 57975,3 HL=45 dots
C 57978,3 Draw the leaves on the left
C 57981,2 B=right edge of the leaves (the operand is written by the instruction at #R57957)
C 57983,1 A=B
C 57984,2 Plus 8
C 57986,2 Skip the right side if it is off the screen
C 57988,2 C=100: the bottom row of the leaves
C 57990,3 D=8, E=24: the size of the area
C 57993,3 HL=45 dots
C 57996,3 Draw the leaves on the right
C 57999,1 Restore the position
C 58000,3 Look for the next tree
C 58003,3 Fill an area with random dots
B 58006,6,6 Parameters: L=200, H=0, C=97, B=0, E=24, D=255
C 58012,3 Fill an area with random dots
B 58015,6,6 Parameters: L=0, H=3, C=92, B=0, E=8, D=255
C 58021,2 A=39: white ink on green paper for the top rows of the hill
C 58023,3 D=2 rows, E=32 columns: the top of the hill
C 58026,3 Colour the area
C 58029,2 A=37: cyan ink on green paper
C 58031,3 H=row 8, L=column 0
C 58034,3 D=1 row, E=32 columns
C 58037,3 Colour the area
C 58040,2 A=33: blue ink on green paper
C 58042,3 H=row 9, L=column 0
C 58045,3 D=3 rows, E=32 columns
C 58048,3 Colour the area
c 58051 Graphics command 1: draw the scenery for a location
D 58051 Called by line #LINK(BasicListing#l7011)(7011) with x$=CHR$ 1+CHR$ INT (h/16)+CHR$ (h-16*INT (h/16))+CHR$ te+CHR$ tb, where te is the terrain type of the location and tb the terrain of the location to the north (line #LINK(BasicListing#l3770)(3770)). Seeds the random number generator from the two nibbles of h (#R56885), clears the picture, and jumps to the routine for terrain te in the table at #R58192. On return (at #R58124) it may add a band of colour. It then draws the far terrain for tb from the second half of the table. This is a skyline in the top six rows of the picture, which shows the terrain of the location to the north. It is drawn only when te is below 6 and tb is not below te.
C 58051,2 Is the command string x$ exactly 5 characters long?
C 58053,3 Return to BASIC if x$ is not 5 characters long
C 58056,1 B=high nibble of the location number h
C 58057,1 Move to the map column byte
C 58058,1 C=low nibble of h
C 58059,1 Save the parameter pointer
C 58060,3 Seed the random number generator from the row and column
C 58063,3 Clear the picture area
C 58066,3 Select OR mode
C 58069,2 B=40: pixel row 40, the bottom edge of the picture
C 58071,2 C=0: start at the left (256 pixels)
C 58073,1 Save the position
C 58074,3 Plot a pixel
C 58077,1 Restore the position
C 58078,1 Next pixel to the left (C wraps round from 0 to 255)
C 58079,2 Draw the whole bottom edge
C 58081,1 Restore the parameter pointer
C 58082,1 Point HL at te
C 58083,1 A=terrain type (te)
C 58084,2 Keep the low four bits
C 58086,1 Return if it is 0
C 58087,3 Store te
C 58090,1 C=te
C 58091,3 A=scenery flags
C 58094,2 Keep bits 0-2 (the Hell colours flag survives)
C 58096,3 Store the flags
C 58099,1 Point HL at tb
C 58100,1 A=far terrain tb (from the location to the north)
C 58101,2 Keep bits 0-2
C 58103,1 Return if it is 0
C 58104,3 Store tb
C 58107,2 C=te*2
C 58109,2 B=0
C 58111,3 Point HL at the terrain table (entry 0 is te and tb)
C 58114,1 Point HL at the entry for te
C 58115,1 E=low byte of the address
C 58116,1 Move to the high byte of the address
C 58117,1 D=high byte
C 58118,1 HL=address of the terrain routine
C 58119,3 Return to #R58124 when it has finished
C 58122,1 Push the return address
C 58123,1 Draw the terrain
C 58124,3 A=random number
C 58127,2 One time in four (by these bits)...
C 58129,2 ...add a yellow band: jump if not
C 58131,3 A=te
C 58134,2 Is it an icy waste?
C 58136,2 No band if so
C 58138,2 Is it a cave?
C 58140,2 No band if so
C 58142,2 A=48: yellow paper, black ink
C 58144,3 H=13, L=0: row 13, column 0
C 58147,3 D=3 rows, E=32 columns
C 58150,3 Fill the band
C 58153,3 A=te
C 58156,2 Is it 6 (mountains) or more?
C 58158,1 No far terrain if so
C 58159,1 Clear the carry flag for the later subtraction
C 58160,1 B=te
C 58161,3 A=tb
C 58164,1 Is tb less than te?
C 58165,1 No far terrain if so
C 58166,1 A=tb-1
C 58167,1 Two bytes per entry
C 58168,1 C=offset
C 58169,2 B=0 so that BC=the offset
C 58171,3 Point HL at the far terrain table (entries 9-16 of #R58192)
C 58174,1 Point HL at the entry for tb
C 58175,1 E=low byte of the address
C 58176,1 Move to the high byte of the address
C 58177,1 D=high byte
C 58178,1 HL=address of the far terrain routine
C 58179,1 Save it
C 58180,2 A=60: the colour of the far terrain
C 58182,3 Colour the top six rows of the picture
C 58185,1 Restore the routine address
C 58186,2 A=128
C 58188,3 Set the stroke height used by #R56027
C 58191,1 Draw the far terrain
b 58192 Terrain drawing routine table
D 58192 Sixteen addresses after an unused word, indexed by terrain type.
W 58192,2,2 Unused
W 58194,2,2 Terrain 1 (icy waste): #R58226
W 58196,2,2 Terrain 2 (marsh): #R58309
W 58198,2,2 Terrain 3 (plain): #R58471
W 58200,2,2 Terrain 4 (lakes): #R58538
W 58202,2,2 Terrain 5 (forest): #R57783
W 58204,2,2 Terrain 6 (mountains): #R58647
W 58206,2,2 Terrain 7 (cave): #R58754
W 58208,2,2 Terrain 8 (hall): #R58867
W 58210,2,2 Far terrain 1 (icy waste): #R58296
W 58212,2,2 Far terrain 2 (marsh): #R58461
W 58214,2,2 Far terrain 3 (plain): #R58527
W 58216,2,2 Far terrain 4 (lakes): #R58612
W 58218,2,2 Far terrain 5 (forest): #R58739
W 58220,2,2 Far terrain 6 (mountains): #R58704
W 58222,2,2 Far terrain 7 (cave): #R58704 (the mountains skyline)
W 58224,2,2 Far terrain 8 (hall): #R58704 (the mountains skyline)
c 58226 Terrain 1: icy waste
D 58226 Entry 1 in the terrain table at #R58192. Draws a cyan sky over white ice with blue and cyan lines (see the #LINK(Pictures)(pictures)).
C 58226,2 A=56: black ink on white paper for the ice
C 58228,3 Fill rows 6-16
C 58231,2 A=57: blue ink on white paper for the lower sky
C 58233,3 D=6 rows, E=32 columns
C 58236,3 Colour the area
C 58239,2 A=61: cyan ink on white paper for the upper sky
C 58241,3 D=2 rows, E=32 columns
C 58244,3 Colour the area
C 58247,2 A=24: the longest run
C 58249,3 HL=32 runs
C 58252,3 B=0, C=81: the corner of the area
C 58255,3 D=254, E=47: the size of the area
C 58258,3 Draw lines across the ice
C 58261,3 Switch the scatter routine to dots
C 58264,3 Scatter dots
B 58267,6,6 Parameters: L=7, H=17, C=120, B=127, E=3, D=125
C 58273,3 Scatter dots
B 58276,6,6 Parameters: L=3, H=10, C=87, B=91, E=3, D=90
C 58282,3 Switch the scatter routine back
c 58285 Set the far-terrain colour
D 58285 Sets A to 47 and falls through.
C 58285,2 A=47: white ink on cyan paper
c 58287 Fill the far-terrain attributes
D 58287 Sets DE to 1568 and falls through to #R58290.
C 58287,3 D=6 rows, E=32 columns
c 58290 Fill attributes from the top left
D 58290 Sets HL to 0 and jumps to #R56640.
C 58290,3 H=row 0, L=column 0
C 58293,3 Colour the area
c 58296 Far terrain 1
D 58296 Entry 9 in the table at #R58192, used for the skyline at the top of the picture when the location to the north has terrain 1.
C 58296,3 Set the far-terrain colour
C 58299,3 Scatter strokes
B 58302,6,6 Parameters: L=5, H=10, C=136, B=140, E=3, D=138
C 58308,1 Return
c 58309 Terrain 2: marsh
D 58309 Entry 2 in the terrain table at #R58192. Draws green ground with dark stippling and small pools.
C 58309,2 A=32: black ink on green paper for the ground
C 58311,3 Fill rows 6-16
C 58314,2 A=37: cyan ink on green paper for the pools
C 58316,3 D=1 row, E=32 columns
C 58319,3 Colour the area
C 58322,3 Switch the scatter routine to dots
C 58325,3 Scatter dots
B 58328,6,6 Parameters: L=1, H=1, C=45, B=51, E=7, D=50
C 58334,3 Scatter dots
B 58337,6,6 Parameters: L=1, H=1, C=98, B=103, E=3, D=100
C 58343,3 Switch the scatter routine back
C 58346,3 Fill an area with random dots
B 58349,6,6 Parameters: L=40, H=0, C=127, B=0, E=1, D=255
C 58355,3 Fill an area with random dots
B 58358,6,6 Parameters: L=44, H=1, C=80, B=0, E=47, D=255
C 58364,3 Fill an area with random dots
B 58367,6,6 Parameters: L=113, H=2, C=81, B=0, E=15, D=254
C 58373,1 A=0
C 58374,3 Start with no pool
C 58377,3 Start at column 0
C 58380,3 Next random number
C 58383,3 A=column
C 58386,1 B=column
C 58387,2 Has the right edge been reached?
C 58389,1 Return if so
C 58390,3 A=random byte
C 58393,2 Keep bits 0-2
C 58395,1 Plus one: the width
C 58396,1 C=width
C 58397,1 Add the column
C 58398,3 Write it into the LD A,0 instruction at #R58415
C 58401,2 Past column 31?
C 58403,2 Try again if so
C 58405,3 A=pool flag
C 58408,2 Switch between pool and grass
C 58410,3 Store it
C 58413,2 Draw a pool if the flag was set
C 58415,2 A=next column (the operand is written by the instruction at #R58398)
C 58417,3 Store it
C 58420,2 Next stretch
C 58422,1 E=width
C 58423,2 D=1 row
C 58425,1 L=column
C 58426,2 H=row 10
C 58428,1 Save the column and width
C 58429,2 A=37: cyan ink on green paper
C 58431,3 Colour the cells and clear their pixels
C 58434,1 Restore the column and width
C 58435,1 A=width
C 58436,1 Times 8
C 58437,1 Second doubling
C 58438,1 Third doubling: A=width*8
C 58439,1 D=width in pixels
C 58440,1 A=column
C 58441,1 Times 8
C 58442,1 Second doubling
C 58443,1 Third doubling: A=column*8
C 58444,1 B=x in pixels
C 58445,2 C=88: the row
C 58447,2 E=8: the height
C 58449,1 A=width in pixels
C 58450,1 Half of it
C 58451,1 L=number of runs
C 58452,2 H=0
C 58454,3 Draw the ripples of the pool
C 58457,2 Next stretch
b 58459 Variables for terrain 2: marsh
D 58459 Used by #R58309.
B 58459,2,2
c 58461 Far terrain 2
D 58461 Entry 10 in the table at #R58192.
C 58461,3 Scatter strokes
B 58464,6,6 Parameters: L=3, H=2, C=128, B=131, E=3, D=129
C 58470,1 Return
c 58471 Terrain 3: plain
D 58471 Entry 3 in the terrain table at #R58192. Draws green ground with scattered tufts (#R56377).
C 58471,2 A=32: black ink on green paper for the ground
C 58473,3 Fill rows 6-16
C 58476,4 IX=150 lines
C 58480,3 H=4, L=3: the line size limits
C 58483,3 B=0, C=83: the corner of the area
C 58486,3 D=254, E=8: the size of the area
C 58489,3 Draw short lines across the plain
C 58492,4 IX=125 lines
C 58496,3 H=7, L=3: the line size limits
C 58499,3 B=0, C=40: the corner of the area
C 58502,3 D=254, E=8: the size of the area
C 58505,3 Draw more lines nearer the front
C 58508,3 Fill an area with random dots
B 58511,6,6 Parameters: L=160, H=0, C=88, B=0, E=39, D=255
C 58517,3 Fill an area with random dots
B 58520,6,6 Parameters: L=160, H=0, C=84, B=0, E=10, D=255
C 58526,1 Return
c 58527 Far terrain 3
D 58527 Entry 11 in the table at #R58192.
C 58527,2 A=32: black ink on green paper for the near ground
C 58529,3 H=row 4, L=column 0
C 58532,3 D=2 rows, E=32 columns
C 58535,3 Colour the area
c 58538 Terrain 4: lakes
D 58538 Entry 4 in the terrain table at #R58192. Draws blue water with ripples (#R56377) beyond a green shore.
C 58538,2 A=32: black ink on green paper for the shore
C 58540,3 Fill rows 6-16
C 58543,2 A=12: green ink on blue paper for the water
C 58545,3 D=6 rows, E=32 columns
C 58548,3 Colour the area
C 58551,2 A=13: cyan ink on blue paper for the ripples
C 58553,3 D=2 rows, E=32 columns
C 58556,3 Colour the area
C 58559,3 Fill an area with random dots
B 58562,6,6 Parameters: L=244, H=1, C=115, B=0, E=12, D=255
C 58568,2 A=5: the longest run
C 58570,3 HL=256 runs
C 58573,3 B=0, C=88: the corner of the area
C 58576,3 D=254, E=40: the size of the area
C 58579,3 Draw the water
C 58582,2 A=80
C 58584,3 Write the stroke height into the LD D,128 instruction at #R56208
C 58587,3 Scatter strokes
B 58590,6,6 Parameters: L=4, H=2, C=81, B=95, E=5, D=87
C 58596,3 H=5, L=3: the line size limits
C 58599,3 B=0, C=40: the corner of the area
C 58602,3 D=254, E=8: the size of the area
C 58605,4 IX=100 lines
C 58609,3 Draw short lines on the shore
c 58612 Far terrain 4
D 58612 Entry 12 in the table at #R58192.
C 58612,2 A=15: white ink on blue paper for the near water
C 58614,3 H=row 4, L=column 0
C 58617,3 D=2 rows, E=32 columns
C 58620,3 Colour the area
C 58623,3 B=0, C=128: the corner of the area
C 58626,3 D=254, E=16: the size of the area
C 58629,2 A=5: the longest run
C 58631,3 HL=25 runs
C 58634,3 Draw ripples
C 58637,3 Fill an area with random dots
B 58640,6,6 Parameters: L=32, H=3, C=128, B=0, E=16, D=255
C 58646,1 Return
c 58647 Terrain 6: mountains
D 58647 Entry 6 in the terrain table at #R58192. Draws stippled grey mountains with a dark foot over green ground.
C 58647,2 A=32: black ink on green paper for the foot of the mountains
C 58649,3 Fill rows 6-16
C 58652,2 A=4: green ink on black paper for the dark foot
C 58654,3 D=3 rows, E=32 columns
C 58657,3 Colour the area
C 58660,2 A=104
C 58662,3 Write the stroke height into the LD D,128 instruction at #R56208
C 58665,3 Scatter strokes
B 58668,6,6 Parameters: L=2, H=8, C=104, B=127, E=3, D=115
C 58674,3 Fill an area with random dots
B 58677,6,6 Parameters: L=128, H=0, C=85, B=0, E=10, D=255
C 58683,3 Switch the scatter routine to dots
C 58686,2 B=3 times
C 58688,1 Save the counter
C 58689,3 Scatter dots
B 58692,6,6 Parameters: L=3, H=8, C=40, B=50, E=7, D=45
C 58698,1 Restore the counter
C 58699,2 Do it three times
C 58701,3 Switch the scatter routine back
c 58704 Far terrain 6
D 58704 Entries 14-16 in the table at #R58192.
C 58704,2 A=56: black ink on white paper for the far terrain
C 58706,3 Colour the far terrain
C 58709,2 A=128
C 58711,3 Write the stroke height into the LD D,128 instruction at #R56208
C 58714,3 Scatter strokes
B 58717,6,6 Parameters: L=2, H=4, C=138, B=174, E=3, D=151
C 58723,3 HL=0: from the top left
C 58726,3 Dither the top six rows
C 58729,3 Scatter strokes
B 58732,6,6 Parameters: L=3, H=10, C=129, B=155, E=3, D=140
C 58738,1 Return
c 58739 Far terrain 5
D 58739 Entry 13 in the table at #R58192.
C 58739,2 A=60: green ink on white paper for the far terrain
C 58741,3 Colour the far terrain
C 58744,3 Scatter strokes
B 58747,6,6 Parameters: L=10, H=3, C=140, B=150, E=5, D=145
C 58753,1 Return
c 58754 Terrain 7: cave
D 58754 Entry 7 in the terrain table at #R58192. Draws jagged yellow rock walls under a black roof.
C 58754,3 A=random byte
C 58757,2 Keep bits 0 and 1
C 58759,3 Store them as the scenery flags
C 58762,2 A=48: black ink on yellow paper
C 58764,3 Store scenery colour 1
C 58767,3 Store scenery colour 2
C 58770,3 Fill rows 6-16
C 58773,2 A=6: yellow ink on black paper
C 58775,3 Colour the top of the picture
C 58778,3 Fill an area with random dots
B 58781,6,6 Parameters: L=132, H=3, C=80, B=0, E=48, D=255
C 58787,2 B=255: start at the right edge
C 58789,1 Save the position
C 58790,3 Next random number
C 58793,3 A=random byte
C 58796,2 Keep bits 3 and 4
C 58798,2 Try again if they are 0
C 58800,2 Plus 10: the width of this patch
C 58802,1 Restore the position
C 58803,1 D=width
C 58804,1 A=position
C 58805,1 Move left by the width
C 58806,2 Finish at the left edge
C 58808,1 B=new position
C 58809,2 C=80: the bottom row
C 58811,3 D=9, E=48: the size of the area
C 58814,3 HL=80 dots
C 58817,1 Save the position
C 58818,3 Plot the dots
C 58821,2 Next patch
C 58823,2 A=128
C 58825,3 Write the stroke height into the LD D,128 instruction at #R56208
C 58828,3 Scatter strokes (the rock edges)
B 58831,6,6 Parameters: L=1, H=4, C=137, B=158, E=7, D=140
C 58837,3 HL=0: from the top left
C 58840,3 Dither the top six rows
C 58843,3 Scatter strokes
B 58846,6,6 Parameters: L=1, H=4, C=128, B=147, E=7, D=130
C 58852,2 A=40
C 58854,3 Write the stroke height into the LD D,128 instruction at #R56208
C 58857,3 Scatter strokes
B 58860,6,6 Parameters: L=4, H=16, C=48, B=55, E=3, D=51
C 58866,1 Return
c 58867 Terrain 8: inside a hall
D 58867 Entry 8 in the terrain table at #R58192. The BASIC program uses terrain 8 for the inside of a hall, and line #LINK(BasicListing#l3910)(3910) gives no terrain words for it. The routine picks one of four interiors with the random number generator: a ceiling beam (#R58993), a vaulted ceiling (#R59056), rafters (#R59121) or an arched ceiling (#R59234). See the #LINK(Pictures)(pictures).
C 58867,3 Next random number
C 58870,3 And another
C 58873,2 B=0
C 58875,3 Choose the scenery colours
C 58878,3 A=scenery flags
C 58881,2 Bits 0 and 1: the hall style
C 58883,3 HL=58900
C 58886,2 Style 0: jump straight to the common part
C 58888,1 Return to #R58900 after the other styles
C 58889,1 Is it style 1?
C 58890,3 Draw a vaulted ceiling if so
C 58893,1 Is it style 2?
C 58894,3 Draw rafters if so
C 58897,3 Draw an arched ceiling
C 58900,3 A=random byte
C 58903,2 Bit 0
C 58905,2 Jump if it is set
C 58907,3 Fill an area with random dots
B 58910,6,6 Parameters: L=190, H=0, C=80, B=0, E=56, D=255
C 58916,3 H=row 16, L=column 0
C 58919,3 D=1 row, E=32 columns
C 58922,1 A=0: black
C 58923,3 Colour the bottom row of the picture
C 58926,3 A=scenery colour 3
C 58929,3 H=row 12, L=column 0
C 58932,3 D=4 rows, E=32 columns
C 58935,3 Colour the floor
C 58938,3 A=scenery colour 1
C 58941,3 D=12 rows, E=32 columns
C 58944,3 Colour the walls
C 58947,3 A=random byte
C 58950,2 Bit 0
C 58952,2 Jump if it is set
C 58954,2 A=3: the longest run
C 58956,3 HL=20 runs
C 58959,3 B=0, C=48: the corner of the area
C 58962,3 D=255, E=8: the size of the area
C 58965,3 Draw marks on the floor
C 58968,3 A=scenery flags
C 58971,2 Keep bits 0 and 1
C 58973,3 Store the flags
C 58976,2 Is the style 2 or 3?
C 58978,2 Jump if so
C 58980,1 Is it style 0?
C 58981,3 Draw the ceiling beam if so
C 58984,1 A=0: black
C 58985,3 D=1 row, E=32 columns
C 58988,3 Colour the top row
C 58991,1 Discard the return address to #R58124, so no far terrain is drawn inside a hall
C 58992,1 Return
c 58993 Hall style 0: a ceiling beam
D 58993 Used by #R58867. Draws the beam with inline line-drawing calls (#R57040), mirrors the picture (#R56997) and adds a random texture.
C 58993,2 A=7: white ink on black paper
C 58995,3 D=3 rows, E=32 columns
C 58998,3 H=row 0, L=column 0
C 59001,3 Colour the top three rows and clear them
C 59004,3 Draw the beam
B 59007,4,4 Line from x=0, y=160 to x=255, y=160
C 59011,1 A=0: building block 0
C 59012,3 B=row 3, C=column 0
C 59015,3 Draw the block
C 59018,1 A=0: building block 0
C 59019,3 B=row 4, C=column 1
C 59022,3 Draw the block
C 59025,3 Draw a line
B 59028,4,4 Line from x=8, y=151 to x=8, y=144
C 59032,3 Draw a line
B 59035,4,4 Line from x=247, y=144 to x=8, y=144
C 59039,3 Mirror the left half onto the right
C 59042,2 A=4: the longest run
C 59044,3 HL=200 runs
C 59047,3 D=240, E=8: the size of the area
C 59050,3 B=8, C=144: the corner of the area
C 59053,3 Draw the texture of the beam
c 59056 Hall style 1: a vaulted ceiling
D 59056 Reached from #R58867.
C 59056,2 A=1: building block 1
C 59058,3 B=row 1, C=column 0
C 59061,3 Draw the block
C 59064,2 A=2: building block 2
C 59066,3 B=row 1, C=column 1
C 59069,3 Draw the block
C 59072,3 Draw a line
B 59075,4,4 Line from x=8, y=167 to x=31, y=144
C 59079,3 Draw a line
B 59082,4,4 Line from x=40, y=167 to x=47, y=152
C 59086,3 Draw a line
B 59089,4,4 Line from x=47, y=152 to x=130, y=152
C 59093,3 B=152, C=0: the start of the first rib
C 59096,3 H=175, L=47: its end
C 59099,1 Save the start
C 59100,1 Save the end
C 59101,3 Draw the rib
C 59104,1 Restore the end
C 59105,1 Restore the start
C 59106,1 A=end x
C 59107,2 Move it 16 pixels right
C 59109,1 L=new end x
C 59110,1 A=start y
C 59111,2 Move it 8 pixels down
C 59113,1 B=new start y
C 59114,2 Is it below row 127?
C 59116,2 Draw the next rib if not
C 59118,3 Mirror the left half onto the right
c 59121 Hall style 2: rafters
D 59121 Reached from #R58867.
C 59121,3 Draw a rafter edge
B 59124,4,4 Line from x=0, y=159 to x=40, y=175
C 59128,3 Draw a rafter edge
B 59131,4,4 Line from x=0, y=152 to x=55, y=174
C 59135,3 Draw a rafter edge
B 59138,4,4 Line from x=0, y=143 to x=103, y=175
C 59142,3 Draw a rafter edge
B 59145,4,4 Line from x=0, y=128 to x=63, y=151
C 59149,3 Draw a rafter edge
B 59152,4,4 Line from x=95, y=160 to x=128, y=174
C 59156,3 Draw a rafter edge
B 59159,4,4 Line from x=95, y=160 to x=127, y=160
C 59163,3 Draw a rafter edge
B 59166,4,4 Line from x=63, y=151 to x=127, y=151
C 59170,3 Draw a rafter edge
B 59173,4,4 Line from x=40, y=175 to x=55, y=175
C 59177,3 Draw a rafter edge
B 59180,4,4 Line from x=104, y=175 to x=127, y=175
C 59184,3 Draw a rafter edge
B 59187,4,4 Line from x=95, y=158 to x=96, y=158
C 59191,3 H=0, L=127: the columns to fill
C 59194,3 D=128, E=175: the rows to fill
C 59197,1 A=0: start with the fill off
C 59198,3 Fill between the rafter edges
C 59201,3 Draw a line
B 59204,4,4 Line from x=0, y=167 to x=31, y=152
C 59208,3 Draw a line
B 59211,4,4 Line from x=31, y=175 to x=47, y=160
C 59215,2 A=1: building block 1
C 59217,3 B=row 0, C=column 0
C 59220,3 Draw the block
C 59223,2 A=2: building block 2
C 59225,3 B=row 0, C=column 1
C 59228,3 Draw the block
C 59231,3 Mirror the left half onto the right
c 59234 Hall style 3: an arched ceiling
D 59234 Reached from #R58867.
C 59234,3 Draw a line
B 59237,4,4 Line from x=8, y=143 to x=24, y=159
C 59241,3 Draw a line
B 59244,4,4 Line from x=24, y=159 to x=63, y=175
C 59248,2 A=255: start with the fill on
C 59250,3 H=0, L=62: the columns to fill
C 59253,3 D=136, E=175: the rows to fill
C 59256,3 Fill the arch
C 59259,3 H=row 0, L=column 0
C 59262,3 D=5 rows, E=8 columns
C 59265,3 Dither the corner
C 59268,3 Draw a line
B 59271,4,4 Line from x=15, y=128 to x=15, y=135
C 59275,3 Draw a line
B 59278,4,4 Line from x=16, y=136 to x=40, y=151
C 59282,3 Draw a line
B 59285,4,4 Line from x=40, y=151 to x=79, y=167
C 59289,3 Draw a line
B 59292,4,4 Line from x=79, y=167 to x=127, y=170
C 59296,1 A=0: building block 0
C 59297,3 B=row 5, C=column 1
C 59300,3 Draw the block
C 59303,1 A=0: building block 0
C 59304,3 B=row 6, C=column 0
C 59307,3 Draw the block
C 59310,2 D=144: the first line height
C 59312,3 B=175, C=0: the first column
C 59315,1 Save the position
C 59316,1 Save D
C 59317,3 Draw a vertical line
C 59320,1 Restore D
C 59321,1 Restore the position
C 59322,1 Next line height
C 59323,1 Next column
C 59324,1 A=column
C 59325,2 Has column 31 been reached?
C 59327,2 Draw the next line if not
C 59329,3 Mirror the left half onto the right
b 59332 Limb sprite set addresses
D 59332 Eight addresses used by #R61420; each set ends where the next begins, and the last address marks the end of the sets.
W 59332,16,2
b 59348 Character body definition addresses
D 59348 Seven addresses used by #R61369 (indexed by the body type in a character record).
W 59348,14,2
b 59362 Character body definitions
D 59362 Seven definitions, at #R59362, 59406, 59435, 59480, 59509, 59530 and 59546, that list the sprites of each body type: a header, the first list (fixed sprites from the pool at #R60348) and the second list (limb sprites).
B 59362,200,16*12,8
b 59562 Character graphics records
D 59562 Five bytes for each of the 39 characters, searched by #R61369, followed by a zero byte. A record holds the character number, the body type and facing, the first-list sprites shown, the limb positions, and the walking speed (bits 6 and 7 of the fifth byte). The zero byte at the end is also the first byte of the first limb sprite set, which starts at #R59757.
B 59562,5,5 Character 1
B 59567,5,5 Character 2
B 59572,5,5 Character 3
B 59577,5,5 Character 4
B 59582,5,5 Character 5
B 59587,5,5 Character 6
B 59592,5,5 Character 7
B 59597,5,5 Character 8
B 59602,5,5 Character 9
B 59607,5,5 Character 10
B 59612,5,5 Character 11
B 59617,5,5 Character 12
B 59622,5,5 Character 13
B 59627,5,5 Character 14
B 59632,5,5 Character 15
B 59637,5,5 Character 16
B 59642,5,5 Character 17
B 59647,5,5 Character 18
B 59652,5,5 Character 19
B 59657,5,5 Character 20
B 59662,5,5 Character 21
B 59667,5,5 Character 22
B 59672,5,5 Character 23
B 59677,5,5 Character 24
B 59682,5,5 Character 25
B 59687,5,5 Character 26
B 59692,5,5 Character 27
B 59697,5,5 Character 28
B 59702,5,5 Character 29
B 59707,5,5 Character 30
B 59712,5,5 Character 31
B 59717,5,5 Character 32
B 59722,5,5 Character 33
B 59727,5,5 Character 34
B 59732,5,5 Character 35
B 59737,5,5 Character 36
B 59742,5,5 Character 37
B 59747,5,5 Character 38
B 59752,5,5 Character 39
B 59757,1,1 End marker
b 59758 Limb sprites
D 59758 Eight-byte sprites for the limbs of each body type. The sets start at the addresses in #R59332; the first set starts at #R59757, so the sprites below are taken from there. #HTML[<br>]#UDGARRAY22,56,3(59757-60277-8)(limb_sprites)
B 59758,528,8
b 60286 Hand position table
D 60286 Seven addresses used by #R62189 when a character picks up or puts down an object.
W 60286,14,2
b 60300 Sprite pool index
D 60300 One byte per sprite in the pool at #R60348: bits 1-7 identify the sprite (for an object, twice its code minus 62) and bit 0 holds its facing. Searched by #R62040.
B 60300,48,16
b 60348 Sprite pool
D 60348 Eight-byte sprites for the objects and the fixed parts of the characters, in the same order as the index at #R60300. #HTML[<br>]#UDGARRAY17,56,3(60348-60476-8)(sprite_pool)
B 60348,136,8
b 60484 Lying-down sprites
D 60484 Used by #R62469.
B 60484,151,8*18,7
b 60635 Building feature sprites
D 60635 Used by the building feature routines (#R64798, #R64859, #R64919, #R64965, #R65031 and #R64734).
B 60635,436,8*54,4
c 61071 Walk a character
D 61071 Reached from graphics command 3 (#R62878) when the character number is below 63. Moves the character one pixel at a time from x1 to x2 (eight pixels per position). For each step it copies the sprite definition to the printer buffer, draws it in XOR mode, advances the animation frames of the legs, waits, and draws it again to remove it. The delay is 20 times one more than bits 6 and 7 of the fifth byte of the character record, so some characters walk faster than others. The 20 is the operand of the ADD A,20 instruction at #R61145, which graphics command 21 (#R63497) can change.
C 61071,1 B=character number (g)
C 61072,1 Point HL at x1
C 61073,3 Return to BASIC if the number is 64 or more
C 61076,3 Find the character record and sprite definition
C 61079,1 Point HL at x1 again
C 61080,1 A=x1 (start position)
C 61081,1 Point HL at x2
C 61082,1 A=x1-x2
C 61083,3 Return to BASIC if the character does not move
C 61086,1 Bit 0: 1 if moving left, 0 if moving right
C 61087,2 A=1 if moving left, else 0
C 61089,3 Write the facing into the LD A,1 instruction at #R61168
C 61092,1 Point HL at x1
C 61093,1 A=x1
C 61094,1 Times 8...
C 61095,1 Second doubling
C 61096,1 Third doubling: A=x1*8
C 61097,3 ...gives the starting x coordinate in pixels
C 61100,1 A=x1
C 61101,1 Point HL at x2
C 61102,1 A=x1-x2
C 61103,2 Jump if moving left
C 61105,2 B=1: move right one pixel per step
C 61107,2 A=x2-x1
C 61109,2 Join the common code
C 61111,2 B=255: move left one pixel per step
C 61113,1 Clear the carry flag
C 61114,1 A=distance in pixels (8 per position)
C 61115,1 Second doubling
C 61116,1 Third doubling: A=distance*8
C 61117,3 Store the number of steps
C 61120,1 A=step (1 or 255)
C 61121,3 Write it into the ADD A,1 instruction at #R61302
C 61124,3 Choose which body parts are shown
C 61127,3 Select XOR mode
C 61130,3 HL=address of the character record
C 61133,1 Move to the second byte
C 61134,1 Move to the third byte, then on to the fourth
C 61135,1 Move to the fifth byte
C 61136,1 Point HL at the fifth byte
C 61137,1 A=fifth byte of the record
C 61138,1 Bits 6 and 7...
C 61139,1 Second rotation: bits 6-7 are now in bits 0-1
C 61140,2 ...give the walking speed (0-3)
C 61142,1 B=speed+1
C 61143,1 B=the number of pixels moved per step
C 61144,1 A=0
C 61145,2 Add 20 for each speed step (the operand is changed by graphics command 21)
C 61147,2 Loop
C 61149,3 Write the delay into the LD B,40 instruction at #R61272
C 61152,3 Choose which limb positions are shown
C 61155,3 HL=address of the character record
C 61158,1 Point HL at the second byte
C 61159,1 A=second byte
C 61160,2 Bit 0: the facing of the character now
C 61162,3 Make the sprites face that way
C 61165,3 Erase the character at its old position (XOR)
C 61168,2 A=facing for the walk (the operand is written by the instruction at #R61089)
C 61170,3 Turn the sprites to face the way the character walks
C 61173,3 A=step
C 61176,1 B=step
C 61177,3 A=x coordinate
C 61180,1 Move one pixel
C 61181,3 Store the new x coordinate
C 61184,3 HL=address of the sprite definition
C 61187,3 Copy it (55 bytes) into the printer buffer
C 61190,3 The definition is 55 bytes long
C 61193,2 Copy the definition into the buffer
N 61195 This entry point is used by the routine at #R61249.
C 61195,3 Point HL at the copy
C 61198,3 Draw the character (XOR)
C 61201,3 Copy the definition to a second buffer at 23356
C 61204,3 The second buffer is at 23356
C 61207,3 The definition is 55 bytes long
C 61210,2 Copy the definition into the second buffer
C 61212,3 Point HL at the second copy
C 61215,1 Point HL at the sprite count
C 61216,1 A=number of body parts
C 61217,1 Two bytes per part
C 61218,1 C=the size of the body part entries in bytes
C 61219,2 B=0 so that BC=the size of the entries
C 61221,1 Skip the body part entries
N 61222 This entry point is used by the routine at #R61249.
C 61222,1 Next entry of the list after the body parts
C 61223,1 A=entry type (bits 0 and 1)
C 61224,2 Is it 0 (the end of the list)?
C 61226,2 Finish the step if so
C 61228,1 Is it type 1?
C 61229,2 Leave type 1 entries alone
C 61231,1 Point HL at the byte holding two frame numbers (one per nibble)
C 61232,1 Move on to the second frame byte
C 61233,1 A=0
C 61234,2 Rotate the frame nibbles (RLD): A=the high nibble
C 61236,1 C=A
C 61237,1 Compare A with C (always equal)
C 61238,2 So this always jumps
C 61240,1 Not reached
C 61241,2 Not reached
C 61243,1 Skip the rest of this entry
C 61244,1 Skip the last byte of the entry
C 61245,2 Next entry
b 61247 Walking variables
D 61247 Used by #R61071.
B 61247,1,1 Steps left
B 61248,1,1 Facing direction
c 61249 Walk a character (continued)
D 61249 Part of #R61071, after its two variables at #R61247.
C 61249,1 A=0
C 61250,2 Rotate the nibbles back
C 61252,1 Point HL two bytes on
C 61253,1 Move on to the next byte
C 61254,2 Rotate the frame nibbles: A=the high nibble
C 61256,1 C=that frame number
C 61257,2 Rotate again: A=the next nibble
C 61259,1 Are the two frame numbers the same?
C 61260,2 Jump if so
C 61262,1 Otherwise increase A
C 61263,2 and rotate it back in
C 61265,2 Next entry
C 61267,1 A=0
C 61268,2 Rotate 0 in
C 61270,2 Next entry
N 61272 This entry point is used by the routine at #R61071.
C 61272,2 B=delay (the operand is written by the instruction at #R61149)
C 61274,1 Save the outer counter
C 61275,2 B=0: 256 times round the inner loop
C 61277,1 Do nothing
C 61278,2 Inner delay loop
C 61280,1 Restore the outer counter
C 61281,1 Do nothing
C 61282,2 Outer delay loop
C 61284,3 Point HL at the first copy (the frame on screen)
C 61287,3 Erase it (XOR)
C 61290,3 A=steps left
C 61293,1 Is this the last one?
C 61294,2 Finish if so
C 61296,3 Store the steps left
C 61299,3 A=x coordinate
C 61302,2 Move one pixel (the operand is written by the instruction at #R61121)
C 61304,3 Store the new x coordinate
C 61307,3 Copy the second buffer (the next frame) to the first
C 61310,3 The first buffer is at 23296
C 61313,3 The definition is 55 bytes long
C 61316,2 Copy the next frame into the first buffer
C 61318,3 Draw the next step
C 61321,3 Draw the character at its final position
N 61324 This entry point is used by the routine at #R61977.
C 61324,1 B=character number (g)
C 61325,1 Point HL at x
C 61326,3 Return to BASIC if the number is 64 or more
C 61329,3 Find the character record and sprite definition
C 61332,1 Point HL at x
C 61333,3 Set the sprite position from x and y
C 61336,1 A=direction (d)
C 61337,2 Bit 0: facing left or right
C 61339,3 Turn the sprites that way
C 61342,3 Choose which body parts are shown
C 61345,3 Choose which limb positions are shown
C 61348,3 Select XOR mode
C 61351,3 Draw the character
c 61354 Check a character or object number
D 61354 Returns to BASIC (#R56932) if B is 64 or more.
C 61354,1 A=character or object number
C 61355,1 Point HL back at it
C 61356,2 Is it 64 or more?
C 61358,3 Return to BASIC if so
C 61361,1 Clear the carry flag
C 61362,3 Store the number
C 61365,1 Return
b 61366 Character variables
B 61366,1,1 Current character or object number
B 61367,2,2 Saved parameter pointer
c 61369 Find the record of a character
D 61369 Searches the five-byte records at #R59562 for the number in A. Stores the address of the record in #R61418, and the address of its sprite definition (from the table at #R59348) in #R61416. Returns to BASIC if the number is not found.
C 61369,3 Save the parameter pointer
C 61372,1 C=character number
C 61373,3 Each record is 5 bytes
C 61376,3 Point HL at the first character graphics record
C 61379,1 Do nothing
C 61380,1 A=character number in this record
C 61381,1 Is it the one?
C 61382,2 Jump if so
C 61384,1 Next record
C 61385,1 Was this the zero byte at the end?
C 61386,2 Keep looking if not
C 61388,3 Return to BASIC if the character has no record
C 61391,3 Store the address of the record
C 61394,1 Point HL at its second byte
C 61395,1 A=second byte
C 61396,2 Bits 1-7: body type times 2
C 61398,3 Point HL at the body definition addresses
C 61401,1 BC=offset
C 61402,2 B=0 so that BC=the offset
C 61404,1 Point HL at the entry for this body type
C 61405,1 C=low byte of the address
C 61406,1 Move to the high byte of the address
C 61407,1 B=high byte
C 61408,4 Store the address of the body definition
C 61412,3 Restore the parameter pointer
C 61415,1 Return
b 61416 Current character pointers
D 61416 Set by #R61369.
B 61416,2,2 Address of the sprite definition
B 61418,2,2 Address of the record
c 61420 Get the limb sprite set for a body type
D 61420 Looks up entry A of the table at #R59332 and stores the address of the set at #R57141 and the number of sprites in it at #R57143.
C 61420,1 Two bytes per entry
C 61421,1 Save HL
C 61422,1 BC=offset
C 61423,2 B=0 so that BC=the offset
C 61425,3 Point HL at the sprite set addresses
C 61428,1 Point HL at the entry
C 61429,1 DE=start of this set
C 61430,1 Move to the high byte of the start
C 61431,1 D=high byte of the start of this set
C 61432,1 BC=start of the next set
C 61433,1 C=low byte of the start of the next set
C 61434,1 Move to the high byte of the next start
C 61435,1 B=high byte of the start of the next set
C 61436,1 HL=start of this set
C 61437,3 Store it
C 61440,1 DE=start of the next set
C 61441,1 E=low byte of the start of the next set
C 61442,1 HL=start of the next set, DE=start of this set
C 61443,1 Clear the carry flag
C 61444,2 HL=size of the set in bytes
C 61446,2 Divide by 8...
C 61448,2 Second halving: L=L/2
C 61450,2 Halve the size again
C 61452,2 Third halving: L=L/4
C 61454,2 Halve the size a third time
C 61456,2 Fourth halving: HL=the size of the set divided by 8
C 61458,1 ...H=entry number
C 61459,1 A=number of sprites in the set
C 61460,3 Store it
C 61463,1 Restore HL
C 61464,1 Return
c 61465 Turn a character to face left or right
D 61465 Mirrors the sprites of the character (#R56793) if its facing direction differs from C.
C 61465,1 C=facing wanted
C 61466,3 Save the parameter pointer
C 61469,3 HL=address of the sprite definition
C 61472,1 Point HL at the number of entries in the first list
C 61473,1 B=that number
C 61474,1 Next entry
C 61475,1 Skip the offset byte
C 61476,1 E=object sprite number
C 61477,4 Point IX at the object sprite table
C 61481,2 D=0
C 61483,2 Point IX at the entry for this sprite
C 61485,2 A=1
C 61487,3 A=facing of this sprite (bit 0)
C 61490,1 Is it facing the right way already?
C 61491,2 Jump if so
C 61493,1 Save the pointer
C 61494,1 Save the counter
C 61495,2 A=254
C 61497,3 Keep bits 1-7
C 61500,1 Set bit 0 to the new facing
C 61501,3 Store it
C 61504,3 Point HL at the sprite pool
C 61507,2 DE=sprite number*4
C 61509,2 Shift the sprite number into D
C 61511,2 Shift the sprite number left again
C 61513,2 Shift the top bit into D
C 61515,1 Point HL at the sprite (8 bytes each)
C 61516,1 Add the sprite number again: DE*8 in total, so HL points at the sprite
C 61517,2 B=1 sprite
C 61519,3 Mirror it
C 61522,1 Restore the counter
C 61523,1 Restore the pointer
C 61524,2 Do the whole first list
C 61526,1 B=facing wanted
C 61527,3 HL=address of the character record
C 61530,1 Point HL at the second byte
C 61531,1 A=second byte
C 61532,2 Bit 0: the facing it had
C 61534,3 Remember it
C 61537,1 A=second byte
C 61538,2 Keep bits 1-7
C 61540,1 Set bit 0 to the new facing
C 61541,1 Store it
C 61542,3 HL=address of the sprite definition
C 61545,1 A=first byte
C 61546,1 Save the facing
C 61547,1 A=body type
C 61548,3 Get the limb sprite set for it
C 61551,1 Restore the facing
C 61552,1 A=first byte of the definition
C 61553,2 Bit 0: the facing of the limb sprites
C 61555,1 Is it the facing wanted?
C 61556,2 Jump if not
C 61558,3 Restore the parameter pointer
C 61561,1 Return
C 61562,2 A=254
C 61564,1 Keep bits 1-7
C 61565,1 Set bit 0 to the new facing
C 61566,1 Store it
C 61567,1 Point HL at the number of body parts
C 61568,1 B=that number
C 61569,2 A=128
C 61571,1 Point HL at the offset of the next part
C 61572,1 Flip the sign of its x offset
C 61573,1 Store it
C 61574,1 Skip the sprite number
C 61575,2 Do all the body parts
C 61577,1 Next entry of the second (limb) list
C 61578,2 A=3
C 61580,1 A=entry type
C 61581,1 Point HL at the offset
C 61582,2 Jump at the end of the list
C 61584,1 Is it type 1?
C 61585,2 A=128
C 61587,2 Jump if not
C 61589,1 Flip the sign of the x offset
C 61590,1 Store it
C 61591,1 Next byte
C 61592,3 Next entry
C 61595,1 Flip the sign of the x offset
C 61596,1 Store it
C 61597,1 Skip the extra bytes of this entry
C 61598,1 Skip the next byte
C 61599,2 Next entry
C 61601,3 A=number of sprites in the set
C 61604,1 B=that number
C 61605,3 HL=address of the set
C 61608,3 Mirror all the limb sprites
C 61611,2 Finish
c 61613 Choose which first-list sprites are shown
D 61613 A character sprite definition has two lists. Each entry of the first list has an offset byte (bit 3 is set if the sprite is shown) and a sprite number in the sprite pool at #R60348. These sprites include the objects that a character holds. This routine sets bit 3 of each entry from the bits of the third byte of the character record.
C 61613,3 HL=address of the character record
C 61616,1 Move to the second byte
C 61617,1 Point HL at the third byte
C 61618,1 C=first-list sprites shown
C 61619,3 HL=address of the sprite definition
C 61622,1 Point HL at the length of the first list
C 61623,1 B=number of entries
C 61624,2 D=1: the mask for the first entry
C 61626,1 Next entry
C 61627,1 A=sprites shown
C 61628,1 Is this one shown?
C 61629,1 A=offset byte
C 61630,2 Jump if so
C 61632,2 Hide it (reset bit 3)
C 61634,1 Skip the sprite number
C 61635,2 Mask for the next entry
C 61637,2 Do the whole list
C 61639,1 Return
C 61640,2 Show it (set bit 3)
C 61642,2 Next entry
c 61644 Choose which limb positions are shown
D 61644 The second list of a character sprite definition holds limb sprites from the set for the body type. Entries with bit 7 set are optional, and bit 6 says whether they are shown. This routine sets bit 6 from the bits of the fourth and fifth bytes of the character record.
C 61644,3 HL=address of the character record
C 61647,1 Point HL at the fourth byte
C 61648,1 Move to the fourth byte
C 61649,1 Point HL at the fourth byte
C 61650,1 D=fourth byte (limb positions)
C 61651,1 Point HL at the fifth byte
C 61652,1 A=fifth byte
C 61653,2 Keep bits 0-5 (bits 6 and 7 are the walking speed)
C 61655,1 E=more limb positions
C 61656,3 HL=address of the sprite definition
C 61659,1 Point HL at the length of the first list
C 61660,1 C=number of entries
C 61661,2 Two bytes each
C 61663,2 B=0
C 61665,1 Skip the first list
C 61666,1 Point HL at the second list
C 61667,2 C=1: the mask for the first optional entry
C 61669,1 A=entry type and flags
C 61670,1 Is it 0 (the end of the list)?
C 61671,1 Return if so
C 61672,2 Is it optional (bit 7)?
C 61674,2 Jump if so
C 61676,2 A=3
C 61678,1 A=entry type
C 61679,1 Is it type 1?
C 61680,2 Jump if so
C 61682,1 Skip the extra bytes of an animated entry
C 61683,1 Skip the second extra byte
C 61684,1 Skip the flags, offset and sprite number
C 61685,1 Skip the offset byte
C 61686,1 Skip the sprite number byte
C 61687,2 Next entry
C 61689,2 Hide it (reset bit 6)
C 61691,2 Next mask
C 61693,1 A=limb positions
C 61694,1 Is this one shown?
C 61695,2 Jump if not
C 61697,2 Show it (set bit 6)
C 61699,2 Mask for the next optional entry
C 61701,2 Carry on until all eight bits of D have been used
C 61703,2 C=1
C 61705,1 Then use the bits of E
C 61706,2 Carry on
c 61708 Convert a sprite offset to screen coordinates
D 61708 Adds the offset in A to the drawing position. Returns with the carry flag set if the result is off the picture.
C 61708,1 D=offset byte
C 61709,2 Bits 0-2: the y offset in cells
C 61711,1 Times 8
C 61712,1 Second doubling
C 61713,1 Third doubling: A=y offset*8
C 61714,1 B=y offset in pixels
C 61715,3 A=drawing y coordinate
C 61718,1 Add the offset
C 61719,1 B=y
C 61720,1 A=offset byte
C 61721,2 Bit 7 set (a negative x offset)?
C 61723,2 Jump if so
C 61725,2 Bits 4-6: the x offset in cells
C 61727,1 Times 8 (it is in bits 3-5 now)
C 61728,1 C=x offset in pixels
C 61729,3 A=drawing x coordinate
C 61732,1 Add the offset
C 61733,1 C=x
C 61734,2 Off the right edge if it overflowed
C 61736,2 Is x 249 or more?
C 61738,2 Off the picture if so
C 61740,1 A=0, carry clear: on the picture
C 61741,1 Return
C 61742,1 Carry set: off the picture
C 61743,1 Return
C 61744,2 Bits 4-6: the x offset in cells
C 61746,2 Treat a zero offset as positive
C 61748,1 Times 8 (it is in bits 3-5 now)
C 61749,1 C=x offset in pixels
C 61750,3 A=drawing x coordinate
C 61753,1 Subtract the offset
C 61754,2 Check the result
c 61756 Draw a sprite from the sprite pool
D 61756 Draws sprite A of the pool at #R60348 (eight bytes each) at BC, keeping HL.
C 61756,3 Save HL
C 61759,1 DE=sprite number
C 61760,2 D=0 so that DE=the sprite number
C 61762,3 Point HL at the sprite pool
C 61765,2 DE=sprite number*4
C 61767,2 Shift the top bit into D
C 61769,2 Shift the sprite number left again
C 61771,2 Shift the top bit into D
C 61773,1 Point HL at the sprite (8 bytes each)
C 61774,1 Add the sprite number again, so that HL points at the sprite
C 61775,3 Draw it
C 61778,3 Restore HL
C 61781,1 Return
N 61782 This entry point is used by the routine at #R61784.
C 61782,1 Enable interrupts (the exit of #R61784)
C 61783,1 Return
c 61784 Draw a character
D 61784 Draws the shown sprites of both lists of the character sprite definition at HL (#R61756 and #R61880). Interrupts are disabled while drawing.
C 61784,1 Disable interrupts while drawing
C 61785,1 Point HL at the length of the first list
C 61786,1 B=number of entries
C 61787,1 Next entry
C 61788,1 Save the counter
C 61789,2 Is this sprite shown (bit 3)?
C 61791,2 Skip it if not
C 61793,1 A=offset byte
C 61794,3 Work out the screen position
C 61797,2 Skip it if it is off the picture
C 61799,1 Point HL at the sprite number
C 61800,1 A=sprite number
C 61801,3 Draw the sprite from the pool
C 61804,1 Restore the counter
C 61805,2 Do the whole first list
C 61807,2 Go on to the second list
C 61809,1 Skip the sprite number
C 61810,2 Next entry
C 61812,1 Next entry of the second list
C 61813,1 A=entry type and flags
C 61814,1 Is it 0 (the end of the list)?
C 61815,2 Enable interrupts and return if so
C 61817,2 Is bit 5 set?
C 61819,2 Skip the entry if so
C 61821,2 Is it optional (bit 7)?
C 61823,2 Jump if so
C 61825,2 A=entry type (bits 0 and 1)
C 61827,1 Is it type 1?
C 61828,1 Point HL at the offset
C 61829,2 Jump if not (an animated limb)
C 61831,1 A=offset byte
C 61832,3 Work out the screen position
C 61835,1 Point HL at the sprite number
C 61836,2 Skip it if it is off the picture
C 61838,1 A=sprite number
C 61839,3 Draw the limb sprite
C 61842,2 Next entry
C 61844,2 Is the optional entry shown (bit 6)?
C 61846,2 Skip it if not
C 61848,2 Draw it
C 61850,2 A=entry type
C 61852,1 Is it type 1?
C 61853,2 Jump if so (a two-byte entry)
C 61855,1 Skip the extra bytes of an animated entry
C 61856,1 Skip the second extra byte
C 61857,1 Skip the offset and sprite number
C 61858,1 Skip the sprite number byte
C 61859,2 Next entry
C 61861,1 A=offset byte
C 61862,3 Work out the screen position
C 61865,2 Skip it if it is off the picture
C 61867,1 Point HL at the first sprite number
C 61868,1 Point HL at the sprite number
C 61869,1 D=first sprite number
C 61870,1 Point HL at the frame numbers
C 61871,1 A=frame numbers
C 61872,2 Bits 0-3: the current frame
C 61874,1 A=sprite number for this frame
C 61875,3 Draw the limb sprite
C 61878,2 Next entry
c 61880 Draw a limb sprite
D 61880 Draws sprite A of the current limb set (whose address is at #R57141) at BC, keeping HL.
C 61880,3 Save HL
C 61883,1 DE=sprite number
C 61884,2 D=0 so that DE=the sprite number
C 61886,2 DE=sprite number*4
C 61888,2 Shift the top bit into D
C 61890,2 Shift the sprite number left again
C 61892,2 Shift the top bit into D
C 61894,3 HL=address of the limb sprite set
C 61897,1 Point HL at the sprite (8 bytes each)
C 61898,1 Add the sprite number again, so that HL points at the sprite
C 61899,3 Draw it
C 61902,3 Restore HL
C 61905,1 Return
c 61906 Draw a character (with interrupts enabled)
D 61906 Like #R61784, but for the sprite definition of the current character and without disabling interrupts.
C 61906,3 HL=address of the sprite definition
C 61909,1 Point HL at the length of the first list
C 61910,1 B=number of entries
C 61911,1 Next entry
C 61912,1 Save the counter
C 61913,2 Is this sprite shown (bit 3)?
C 61915,2 Skip it if not
C 61917,1 A=offset byte
C 61918,3 Work out the screen position
C 61921,2 Skip it if it is off the picture
C 61923,1 Point HL at the sprite number
C 61924,1 A=sprite number
C 61925,3 Draw the sprite from the pool
C 61928,1 Restore the counter
C 61929,2 Do the whole first list
C 61931,2 Go on to the second list
C 61933,1 Skip the sprite number
C 61934,2 Next entry
C 61936,1 Next entry of the second list
C 61937,1 A=entry type and flags
C 61938,1 Is it 0 (the end of the list)?
C 61939,1 Return if so
C 61940,2 Is bit 4 set?
C 61942,2 Skip the entry if not (only bit-4 entries are drawn here)
C 61944,2 Is it optional (bit 7)?
C 61946,2 Jump if so
C 61948,1 Point HL at the offset
C 61949,1 A=offset byte
C 61950,3 Work out the screen position
C 61953,1 Point HL at the sprite number
C 61954,2 Skip it if it is off the picture
C 61956,1 A=sprite number
C 61957,3 Draw the limb sprite
C 61960,2 Next entry
C 61962,2 Is the optional entry shown (bit 6)?
C 61964,2 Draw it if so
C 61966,2 A=entry type
C 61968,1 Is it type 1?
C 61969,2 Jump if so (a two-byte entry)
C 61971,1 Skip the extra bytes of an animated entry
C 61972,1 Skip the second extra byte
C 61973,1 Skip the offset and sprite number
C 61974,1 Skip the sprite number byte
C 61975,2 Next entry
c 61977 Graphics command 2: place a character or object
D 61977 Called by line #LINK(BasicListing#l7050)(7050) (gp) with x$=CHR$ 2+CHR$ g+CHR$ x+CHR$ y+CHR$ d. A number below 63 is a character (#R61324); 63 and above are objects, drawn with their own sprite.
C 61977,2 Is the command string x$ exactly 5 characters long?
C 61979,3 Return to BASIC if x$ is not 5 characters long
C 61982,1 A=character or object number (g)
C 61983,2 Is it a character (below 63)?
C 61985,3 Place the character if so
C 61988,3 Find the sprite of the object
C 61991,3 Set the sprite position from x and y
C 61994,1 A=direction (d)
C 61995,2 Bit 0: facing left or right
C 61997,3 Turn the sprite to face that way
C 62000,4 BC=sprite position
C 62004,3 Select XOR mode
C 62007,3 HL=address of the sprite
C 62010,3 Draw the object
c 62013 Move an object to the hand
D 62013 Moves the sprite x coordinate 8 pixels left or right, depending on which way the character faces.
C 62013,3 HL=address of the character record
C 62016,1 Point HL at the second byte
C 62017,1 A=second byte
C 62018,2 Bit 0: facing
C 62020,2 Jump if it is 0
C 62022,2 A=16
C 62024,2 A=-8 or +8
C 62026,1 B=offset
C 62027,3 A=sprite x coordinate
C 62030,1 Add the offset
C 62031,3 Store the new x coordinate
C 62034,1 Return
b 62035 Current object pointers
D 62035 Set by #R62040.
B 62035,2,2 Address of the entry in the object table
B 62037,2,2 Address of the sprite
B 62039,1,1 Facing direction
c 62040 Find the sprite of an object
D 62040 Some objects share a sprite: Felstrong (64) is drawn as an axe, Skalir (69) as a sword, Skornir (72) as a shield, Grimnir (82) as a helmet, Drapnir (78) as a ring and Ofnir (79) as a key. Returns to BASIC if the object has no sprite.
C 62040,1 A=object code
C 62041,2 Is it Felstrong (64)?
C 62043,2 Jump if not
C 62045,1 Use the axe (63)
C 62046,2 Is it Skalir (69)?
C 62048,2 Jump if not
C 62050,2 Use the sword (67)
C 62052,2 Is it Skornir (72)?
C 62054,2 Jump if not
C 62056,2 Use the shield (65)
C 62058,2 Is it Grimnir (82)?
C 62060,2 Jump if not
C 62062,1 Use the helmet (83)
C 62063,2 Is it Drapnir (78)?
C 62065,2 Jump if not
C 62067,2 Use the ring (85)
C 62069,2 Is it Ofnir (79)?
C 62071,2 Jump if not
C 62073,1 Use the key (80)
C 62074,2 Subtract 62
C 62076,2 Keep bits 0-6
C 62078,2 Times 2: the identifier in the sprite pool index
C 62080,2 B=0: position in the index
C 62082,3 Save the parameter pointer
C 62085,3 Point HL at the sprite pool index
C 62088,1 C=identifier
C 62089,2 A=254
C 62091,1 A=identifier of this entry
C 62092,1 Is it the object?
C 62093,2 Jump if so
C 62095,1 Is it 0 (the end of the index)?
C 62096,3 Return to BASIC if so: the object has no sprite
C 62099,1 Next entry
C 62100,1 Count it
C 62101,2 Keep looking
C 62103,3 Store the address of the entry
C 62106,1 A=entry
C 62107,2 Bit 0: the facing of the sprite
C 62109,3 Store it
C 62112,1 C=position in the index
C 62113,2 B=0
C 62115,3 Point HL at the sprite pool
C 62118,2 BC=position*4
C 62120,2 Shift the top bit into B
C 62122,2 Shift the position left again
C 62124,2 Shift the top bit into B
C 62126,1 Point HL at the sprite (8 bytes each)
C 62127,1 Add the position*4 again, so that HL points at the sprite
C 62128,3 Store its address
C 62131,3 Restore the parameter pointer
C 62134,1 Point HL at the next parameter
C 62135,1 Return
b 62136 Sprite position
D 62136 Set by #R62138.
B 62136,1,1 x coordinate
B 62137,1,1 y coordinate
c 62138 Set the sprite position
D 62138 Reads the screen column and row from the command string.
C 62138,1 A=x
C 62139,2 Keep bits 0-4
C 62141,1 Times 8...
C 62142,1 Second doubling
C 62143,1 Third doubling: A=x*8
C 62144,3 ...gives the drawing x coordinate
C 62147,3 and the sprite x coordinate
C 62150,1 Point HL at y
C 62151,1 A=y
C 62152,2 Keep bits 0 and 1
C 62154,1 Times 8
C 62155,1 Second doubling
C 62156,1 Third doubling: A=y*8
C 62157,1 C=y offset
C 62158,3 A=drawing y coordinate
C 62161,1 Add the offset
C 62162,3 Store the sprite y coordinate
C 62165,1 Point HL at the next parameter
C 62166,1 Return
c 62167 Turn an object sprite to face left or right
D 62167 Mirrors the object sprite (#R56793) and flips its facing bit if the facing differs from A.
C 62167,3 HL=address of the entry in the sprite pool index
C 62170,1 B=facing wanted
C 62171,1 A=entry
C 62172,2 Bit 0: the facing now
C 62174,1 Is it the facing wanted?
C 62175,1 Return if so
C 62176,1 A=entry
C 62177,2 Flip the facing bit
C 62179,1 Store it
C 62180,3 HL=address of the sprite
C 62183,2 B=1 sprite
C 62185,3 Mirror it
b 62188 Graphics command flags
D 62188 IX points here in several command handlers. Bit 0 is set for "put down" (command 8) and for arm commands; bit 1 controls redrawing.
B 62188,1,1
c 62189 Graphics commands 7 and 8: pick up or put down an object
D 62189 Called by lines #LINK(BasicListing#l7250)(7250)-#LINK(BasicListing#l7320)(7320). (#R62189 is also the operand of the CALL at #R63442 in the snapshot, left there by the last command before the game was saved.)
C 62189,4 Point IX at the graphics command flags
C 62193,2 Is x$ 6 characters long (an object on the floor too)?
C 62195,2 Jump if so
C 62197,2 Is it 3 characters long (only the character)?
C 62199,3 Return to BASIC if not
C 62202,4 Bit 0 set: nothing to draw on the floor
C 62206,2 Join the common code
C 62208,4 Bit 0 reset: draw the object on the floor too
C 62212,1 B=character number (g)
C 62213,1 Point HL at the object number (t)
C 62214,1 C=object number
C 62215,3 Return to BASIC if the character number is 64 or more
C 62218,3 Find the character record and sprite definition
C 62221,1 Point HL at the next parameter
C 62222,3 Find the sprite of the object
C 62225,3 Set the sprite position from x and y
C 62228,1 A=direction (d)
C 62229,2 Bit 0: facing
C 62231,3 Turn the object sprite that way
C 62234,3 Move it next to the hand
C 62237,3 Select XOR mode
C 62240,4 BC=sprite position
C 62244,3 HL=address of the object sprite
C 62247,4 Point IX at the flags again
C 62251,4 Is there an object on the floor to draw or remove?
C 62255,3 Flip it on or off the floor if so (XOR)
C 62258,3 HL=address of the character record
C 62261,1 Point HL at the second byte
C 62262,1 A=second byte
C 62263,2 Bit 0: facing
C 62265,3 Turn the character that way
C 62268,3 Choose which body parts are shown
C 62271,3 Choose which limb positions are shown
C 62274,4 Point IX at the flags
C 62278,4 Is the character drawn too?
C 62282,3 Erase the character (XOR) if so
C 62285,3 HL=DEST: the command string
C 62288,1 A=command number
C 62289,2 0 for get (7), 1 for drop (8)
C 62291,3 Write it into the LD A,1 instruction at #R62342
C 62294,3 HL=address of the entry in the object sprite table
C 62297,1 D=entry
C 62298,2 D=the sprite number
C 62300,3 HL=address of the sprite definition
C 62303,1 A=first byte
C 62304,2 Bits 1-7: body type times 2
C 62306,1 BC=offset
C 62307,2 B=0 so that BC=the offset
C 62309,1 Point HL at the second byte
C 62310,1 E=number of hand positions
C 62311,3 Point HL at the hand position table
C 62314,1 Point HL at the entry for this body type
C 62315,1 BC=address of the hand positions for this body type
C 62316,1 Move to the high byte of the address
C 62317,1 B=high byte of the hand position table
C 62318,4 Write it into the LD HL instruction at #R62322
C 62322,3 HL=address of the hand positions (the operand is written by the instruction at #R62318)
C 62325,1 B=number of entries
C 62326,1 C=sprite number
C 62327,3 Four bytes per entry
C 62330,1 A=sprite number in this entry
C 62331,1 Is it 0 (the end of the list)?
C 62332,2 Finish if so
C 62334,1 Is it this object?
C 62335,2 Jump if so
C 62337,1 Next entry
C 62338,2 Try them all
C 62340,2 Not found: just redraw the character
C 62342,2 A=0 for get or 1 for drop (the operand is written by the instruction at #R62291)
C 62344,1 Point HL at the bit masks in the entry
C 62345,4 Point IX at the flags
C 62349,1 Is this a drop?
C 62350,2 Jump if so
C 62352,1 DE=address of the masks
C 62353,3 HL=address of the character record
C 62356,1 Point HL at the third byte (which first-list sprites are shown)
C 62357,1 Point HL at the third byte
C 62358,1 A=first-list sprites shown
C 62359,1 HL=address of the masks
C 62360,1 Show the sprites for the object
C 62361,1 Next mask
C 62362,1 HL=address of the third byte of the record
C 62363,4 Is bit 1 of the flags set?
C 62367,2 Skip the store if so
C 62369,1 Store the first-list sprites shown
C 62370,1 Point HL at the fourth byte (the limb positions)
C 62371,1 B=limb positions
C 62372,1 HL=address of the masks
C 62373,1 A=mask of limb positions to set
C 62374,1 Set them
C 62375,1 B=result
C 62376,1 Next mask
C 62377,1 A=mask of limb positions to clear
C 62378,1 Invert it
C 62379,1 Clear them
C 62380,1 HL=address of the fourth byte of the record
C 62381,1 Store the limb positions
C 62382,2 Redraw the character
C 62384,1 Drop: DE=address of the masks
C 62385,3 HL=address of the character record
C 62388,1 Point HL at the second byte
C 62389,1 A=second byte
C 62390,2 Bits 1-7: body type
C 62392,1 Point HL at the third byte
C 62393,2 Jump unless body type 0
C 62395,4 BC=address of the object entry
C 62399,1 A=entry
C 62400,1 A=sprite number
C 62401,2 Is it sprite 3?
C 62403,2 Jump if so
C 62405,2 Is it sprite 21?
C 62407,2 Jump if so
C 62409,2 B=250: the mask to keep
C 62411,2 Join the common code
C 62413,2 B=63: the mask to keep
C 62415,1 A=first-list sprites shown
C 62416,1 Keep the bits in B
C 62417,2 Jump if none are left
C 62419,1 A=bits outside the mask
C 62420,1 Invert it
C 62421,1 Clear those parts
C 62422,1 Skip the first mask
C 62423,2 Join the common code
C 62425,1 B=first-list sprites shown
C 62426,1 HL=address of the masks
C 62427,1 A=mask
C 62428,1 Invert it
C 62429,1 Clear the parts for the object
C 62430,1 Next mask
C 62431,1 HL=address of the third byte of the record
C 62432,4 Is bit 1 of the flags set?
C 62436,2 Skip the store if so
C 62438,1 Store the first-list sprites shown
C 62439,1 Point HL at the fourth byte (the limb positions)
C 62440,1 B=limb positions
C 62441,1 HL=address of the masks
C 62442,1 A=mask of limb positions to set
C 62443,1 Invert it
C 62444,1 Clear them
C 62445,1 B=result
C 62446,1 Next mask
C 62447,1 A=mask of limb positions to clear
C 62448,1 Set those again
C 62449,1 HL=address of the fourth byte of the record
C 62450,1 Store the limb positions
C 62451,3 Choose which body parts are shown
C 62454,3 Choose which limb positions are shown
C 62457,4 Point IX at the flags
C 62461,4 Is the character drawn too?
C 62465,3 Draw the character (XOR) if so
C 62468,1 Return
c 62469 Graphics command 4: lay a character down
D 62469 Called by line #LINK(BasicListing#l7120)(7120) (glie) when a character dies. Finds the lying-down picture for the character's body type in the table at #R60484. Each picture has a header byte, with the number of sprites in bits 0-3 and the facing in bit 7, followed by the sprites. The routine mirrors the picture if the facing differs, and draws the sprites in a row, eight pixels apart, skipping any that would be off the picture.
C 62469,2 Is the command string x$ exactly 5 characters long?
C 62471,3 Return to BASIC if x$ is not 5 characters long
C 62474,1 B=character number (g)
C 62475,1 Point HL at x
C 62476,1 C=x
C 62477,3 Return to BASIC if the number is 64 or more
C 62480,3 Find the character record and sprite definition
C 62483,1 Point HL at x
C 62484,3 Set the sprite position from x and y
C 62487,1 A=direction (d)
C 62488,2 Bit 0: facing
C 62490,1 D=facing
C 62491,3 HL=address of the character record
C 62494,1 Point HL at the second byte
C 62495,1 A=second byte
C 62496,2 A=body type
C 62498,1 E=body type
C 62499,3 Point HL at the lying-down pictures
C 62502,2 B=0: picture counter
C 62504,1 A=counter
C 62505,1 Is this the picture for the body type?
C 62506,2 Jump if so
C 62508,1 Count the picture
C 62509,1 A=header byte
C 62510,1 Save the counter
C 62511,2 Bits 0-3: number of sprites
C 62513,1 Times 8...
C 62514,1 Second doubling
C 62515,1 Third doubling: A=number of sprites*8
C 62516,1 ...plus the header byte
C 62517,2 B=0
C 62519,1 BC=size of the picture
C 62520,1 Point HL at the next picture
C 62521,1 Restore the counter
C 62522,2 Keep looking
C 62524,1 A=header byte
C 62525,1 Bit 7: the facing of the picture
C 62526,2 Keep bit 0: the facing
C 62528,1 Is it the facing wanted?
C 62529,2 Jump if so
C 62531,2 Flip bit 7
C 62533,1 Flip the facing bit of the header
C 62534,1 Store the flipped header
C 62535,1 Save the address
C 62536,1 Point HL at the sprites
C 62537,2 Bits 0-3: number of sprites
C 62539,1 B=number of sprites
C 62540,3 Mirror them
C 62543,1 Restore the address
C 62544,1 A=header byte
C 62545,4 Point IX at the lying-down variables
C 62549,1 Bit 7: facing...
C 62550,2 Keep bit 0: the facing
C 62552,3 ...stored as a flag
C 62555,1 A=header byte
C 62556,2 Bits 0-3: number of sprites
C 62558,1 D=number of sprites
C 62559,1 A=header byte
C 62560,2 Bits 4-6...
C 62562,1 ...times 8 (shifted down by one): the x offset
C 62563,1 E=x offset
C 62564,3 A=drawing x coordinate
C 62567,4 Facing the other way?
C 62571,2 Jump if so
C 62573,1 Subtract the offset
N 62574 This entry point is used by the routine at #R62641.
C 62574,3 Set the off-picture flag if the result went below 0
C 62577,1 C=x
C 62578,3 A=sprite y coordinate
C 62581,1 B=y
C 62582,4 Store the position
C 62586,1 Point HL at the first sprite
C 62587,3 Store its address
C 62590,3 Store the number of sprites
C 62593,4 Is this sprite off the picture?
C 62597,2 Skip it if so
C 62599,4 BC=position
C 62603,3 HL=address of the sprite
C 62606,3 Draw it
C 62609,3 A=x coordinate
C 62612,4 Facing the other way?
C 62616,2 Jump if so
C 62618,2 Eight pixels to the right
N 62620 This entry point is used by the routine at #R62641.
C 62620,2 Off the right edge if it overflowed
N 62622 This entry point is used by the routine at #R62641.
C 62622,3 Store the new x coordinate
C 62625,3 Eight bytes per sprite
C 62628,3 HL=address of the sprite
C 62631,1 Point HL at the next sprite
C 62632,3 Store it
C 62635,3 Count the sprites
C 62638,2 Draw the next one
C 62640,1 Return
c 62641 Lying-down helpers
D 62641 Small pieces of #R62469 that set the off-picture flag (bit 1 of #R62664), clear it again, and step the x coordinate.
C 62641,4 Set the off-picture flag
C 62645,1 Return
N 62646 This entry point is used by the routine at #R62469.
C 62646,4 Was the sprite off the picture?
C 62650,1 Return if not (the rest are off the right edge)
C 62651,4 Back on the picture: clear the flag
C 62655,2 Carry on
N 62657 This entry point is used by the routine at #R62469.
C 62657,1 Add the offset (facing the other way)
C 62658,2 Join the common code
N 62660 This entry point is used by the routine at #R62469.
C 62660,2 Eight pixels to the left
C 62662,2 Join the common code
b 62664 Lying-down variables
D 62664 Used by #R62469.
B 62664,1,1 Flags
B 62665,1,1 Rows left
B 62666,2,2 Position
B 62668,2,2 Sprite address
c 62670 Graphics command 12: fade a character
D 62670 Not used by the BASIC program. Changes the colours of the character cells step by step (#R62754), patching a JP instruction into #R62847 for the last step.
C 62670,2 Is the command string x$ exactly 3 characters long?
C 62672,3 Return to BASIC if x$ is not 3 characters long
C 62675,1 B=character number
C 62676,1 Point HL at x
C 62677,1 Save the pointer
C 62678,1 C=x
C 62679,3 Return to BASIC if the number is 64 or more
C 62682,3 Find the character record and sprite definition
C 62685,3 HL=address of the character record
C 62688,1 Point HL at the second byte
C 62689,1 A=second byte
C 62690,2 Bit 0: facing
C 62692,3 Turn the sprites that way
C 62695,3 Choose which first-list sprites are shown
C 62698,3 Choose which limb positions are shown
C 62701,1 Restore the pointer
C 62702,1 A=x
C 62703,3 Write it into 62877
C 62706,1 Times 8...
C 62707,1 Second doubling
C 62708,1 Third doubling: A=x*8
C 62709,3 ...gives the drawing x coordinate
C 62712,2 H=7 steps
C 62714,3 Fade the colours one step
C 62717,1 Count the steps
C 62718,2 Do all seven
C 62720,3 Erase the character (XOR)
C 62723,2 A=195: the opcode of JP
C 62725,3 Write it at #R62847
C 62728,3 HL=#R62747
C 62731,3 Write JP #R62747 into the NOPs at #R62847
C 62734,3 Clear the inks of the cells
C 62737,3 HL=0
C 62740,3 Put the NOPs back
C 62743,3 (all three bytes)
C 62746,1 Return
c 62747 Clear the ink of a cell
D 62747 Reached only through the JP instruction that graphics command 12 (#R62670) writes into #R62847 for the last fading step. Keeps the paper and brightness bits of the attribute and sets the ink to black.
C 62747,1 A=attribute
C 62748,2 Keep the paper (bits 3-5)
C 62750,1 Store it with black ink
C 62751,3 Return via #R62837
c 62754 Fade the colours of a character one step
D 62754 Used by graphics command 12 (#R62670). Moves the ink of each visible body part one step towards its paper (#R62837), then pauses.
C 62754,3 Save HL
C 62757,3 HL=address of the sprite definition
C 62760,1 Point HL at the length of the first list
C 62761,1 B=number of entries
C 62762,1 Next entry
C 62763,1 Save the counter
C 62764,2 Is this sprite shown?
C 62766,2 Skip it if not
C 62768,1 A=offset byte
C 62769,3 Work out the screen position
C 62772,2 Skip it if it is off the picture
C 62774,3 Fade the cell
C 62777,1 Skip the sprite number
C 62778,1 Restore the counter
C 62779,2 Do the whole first list
C 62781,1 Next entry of the second list
C 62782,1 A=entry type and flags
C 62783,1 Is it 0 (the end of the list)?
C 62784,1 Point HL at the offset
C 62785,2 Finish if so
C 62787,2 Is it optional (bit 7)?
C 62789,2 Jump if so
C 62791,2 A=entry type
C 62793,1 Is it type 1?
C 62794,1 A=offset byte
C 62795,2 Jump if not
C 62797,3 Work out the screen position
C 62800,2 Skip it if it is off the picture
C 62802,3 Fade the cell
C 62805,2 Next entry
C 62807,1 Skip the extra bytes of an animated entry
C 62808,1 Skip the second extra byte
C 62809,1 Skip the sprite number byte
C 62810,2 Next entry
C 62812,2 Is the optional entry shown?
C 62814,2 Fade it if so
C 62816,2 A=entry type
C 62818,1 Is it type 1?
C 62819,2 Jump if not
C 62821,2 Next entry
C 62823,2 B=100
C 62825,1 Save the outer counter
C 62826,2 B=0
C 62828,2 Inner delay loop
C 62830,1 Restore the outer counter
C 62831,2 Outer delay loop
C 62833,3 Restore HL
C 62836,1 Return
c 62837 Move the ink of a cell one step towards its paper
D 62837 Uses the cell at the pixel position in BC.
C 62837,3 Convert the pixel position to a cell
C 62840,3 DE=attribute address, A=attribute
C 62843,3 Save HL
C 62846,1 HL=attribute address
C 62847,1 Three NOPs, replaced by JP #R62747 for the last step of command 12
C 62848,1 Second byte of the patch area (operand changed by #R62731, #R62743)
C 62849,1 Third byte of the patch area
C 62850,2 A=7
C 62852,1 A=ink
C 62853,1 D=ink
C 62854,1 Clear the ink bits
C 62855,2 Keep the paper
C 62857,1 Move it to bits 0-2
C 62858,1 Second rotation
C 62859,1 Third rotation: the paper colour is now in bits 0-2
C 62860,1 Is the ink the same as the paper?
C 62861,2 Jump if not
N 62863 This entry point is used by the routine at #R62747.
C 62863,3 Restore HL
C 62866,1 Return
C 62867,2 Jump if the paper is lower than the ink
C 62869,1 Increase the ink
C 62870,2 Finish
C 62872,1 Decrease the ink
C 62873,2 Finish
b 62875 Saved address
D 62875 Used by #R62837.
B 62875,3,3
c 62878 Graphics command 3: move a character or object
D 62878 Called by line #LINK(BasicListing#l7101)(7101) (gm) with x$=CHR$ 3+CHR$ g+CHR$ x1+CHR$ x2+CHR$ y+CHR$ d. Characters walk (#R61071); objects slide (#R62900), for example when thrown.
C 62878,2 Is x$ 7 characters long or more?
C 62880,3 Return to BASIC if so
C 62883,1 A=character or object number (g)
C 62884,2 Is it a character (below 63)?
C 62886,3 Walk the character if so
C 62889,4 Point IX at the move command flag
C 62893,4 Flag 1: an object is moving
C 62897,3 Find the sprite of the object
c 62900 Slide an object across the screen
D 62900 Also used by graphics command 17 (#R63128).
C 62900,3 HL=parameter pointer
C 62903,1 Point HL at x1
C 62904,3 Store the pointer
C 62907,1 Point HL at x2
C 62908,3 Set the sprite position (x1 from the pointer)
C 62911,3 HL=pointer to x1
C 62914,1 A=x1
C 62915,1 Point HL at x2
C 62916,1 A=x1-x2
C 62917,3 Return to BASIC if the object does not move
C 62920,1 Bit 0: 1 if moving left
C 62921,2 A=1 if moving left, else 0
C 62923,3 Write it into the LD A,0 instruction at #R63000
C 62926,4 Is the object being moved (rather than fired)?
C 62930,3 Turn its sprite to face the way it moves if so
C 62933,3 HL=pointer to x1
C 62936,1 A=x1
C 62937,1 Times 8...
C 62938,1 Second doubling
C 62939,1 Third doubling: A=x1*8
C 62940,3 ...gives the starting x coordinate
C 62943,1 A=x1
C 62944,1 Point HL at x2
C 62945,1 A=x1-x2
C 62946,2 Jump if moving left
C 62948,2 B=1: one pixel to the right per step
C 62950,2 A=x2-x1
C 62952,2 Join the common code
C 62954,2 B=255: one pixel to the left per step
C 62956,1 Clear the carry flag
C 62957,1 A=distance in pixels
C 62958,1 Second doubling
C 62959,1 Third doubling: A=distance*8
C 62960,1 Plus one
C 62961,3 Store the number of steps
C 62964,1 A=step
C 62965,3 Write it into the ADD A,255 instruction at #R63046
C 62968,4 BC=sprite position
C 62972,4 Point IX at the move command flag
C 62976,4 Is the object being moved?
C 62980,2 Jump if not
C 62982,1 Point HL at the direction parameter
C 62983,1 Move to the direction byte
C 62984,1 A=direction
C 62985,2 Bit 0: facing
C 62987,3 Turn the sprite that way
C 62990,4 BC=sprite position
C 62994,3 HL=address of the object sprite
C 62997,3 Remove it from its old place (XOR)
C 63000,2 A=direction of movement (the operand is written by the instruction at #R62923)
C 63002,3 Turn the sprite that way
C 63005,4 BC=sprite position
C 63009,1 Save it
C 63010,3 HL=address of the object sprite
C 63013,3 Draw it (XOR)
C 63016,2 B=delay (graphics command 17 halves it) (operand changed by #R63172, #R63189)
C 63018,1 Save the outer counter
C 63019,2 B=0
C 63021,1 Do nothing
C 63022,2 Inner delay loop
C 63024,1 Restore the outer counter
C 63025,2 Outer delay loop
C 63027,1 Restore the position
C 63028,3 HL=address of the object sprite
C 63031,3 Remove it (XOR)
C 63034,3 A=steps left
C 63037,1 Is this the last one?
C 63038,2 Finish if so
C 63040,3 Store the steps left
C 63043,3 A=x coordinate
C 63046,2 Move one pixel (the operand is written by the instruction at #R62965)
C 63048,3 Store the new x coordinate
C 63051,3 Draw the next step
C 63054,3 HL=address of the object sprite
C 63057,4 BC=final position
C 63061,4 Is the object being moved (rather than fired)?
C 63065,1 Return if not: a fireball or lightning bolt disappears
C 63066,3 Otherwise draw it at its new place
c 63069 Graphics command 16: set a character's walking speed
D 63069 Not used by the BASIC program. Sets bits 6 and 7 of the fifth byte of the character record to 3 minus the parameter; #R61071 uses those bits to set the delay between steps.
C 63069,2 Is the command string x$ exactly 3 characters long?
C 63071,3 Return to BASIC if x$ is not 3 characters long
C 63074,1 B=character number
C 63075,1 Save the parameter pointer
C 63076,1 Point HL at the next parameter
C 63077,1 C=parameter
C 63078,3 Return to BASIC if the number is 64 or more
C 63081,3 Find the character record
C 63084,3 HL=address of the record
C 63087,1 Move to the second byte
C 63088,1 Move to the third byte
C 63089,1 Move to the fourth byte
C 63090,1 Move to the fifth byte
C 63091,1 B=fifth byte
C 63092,1 DE=its address
C 63093,1 Restore the parameter pointer
C 63094,1 Point HL at the speed
C 63095,2 A=3
C 63097,1 Subtract the speed
C 63098,2 Keep bits 0 and 1
C 63100,1 Move them to bits 6 and 7
C 63101,1 Second rotation: the bits are now in bits 6-7
C 63102,1 C=new speed bits
C 63103,1 A=fifth byte
C 63104,2 Clear bits 6 and 7
C 63106,1 Add the new speed
C 63107,1 HL=address of the fifth byte
C 63108,1 Store it
C 63109,1 Return
b 63110 Fireball and lightning sprites
D 63110 Used by #R63128: two eight-byte sprites (a ball for a fireball, then the lightning bolt) and two variables. #HTML[<br>]#UDGARRAY2,56,4(63110-63118-8)(fireball_lightning)
B 63110,8,8 Fireball
B 63118,8,8 Lightning bolt
B 63126,1,1 Object entry
B 63127,1,1 Saved delay
c 63128 Graphics command 17: fire a fireball or lightning bolt
D 63128 Called by line #LINK(BasicListing#l7750)(7750) (gfire), where w is 1 for lightning and 0 for a fireball. The sprite is taken from #R63110 (a ball) or #R63118, and moved with #R62900.
C 63128,2 Is the command string x$ exactly 5 characters long?
C 63130,3 Return to BASIC if x$ is not 5 characters long
C 63133,1 A=w
C 63134,2 Is it 0 or 1?
C 63136,3 Return to BASIC if not
C 63139,1 A=w
C 63140,1 Times 8
C 63141,1 Second doubling
C 63142,1 Third doubling: A=w*8
C 63143,1 Keep the parameter pointer in DE
C 63144,1 BC=offset
C 63145,2 B=0 so that BC=the offset
C 63147,3 Point HL at the fireball and lightning sprites
C 63150,1 Point HL at the sprite
C 63151,3 Make it the current object sprite
C 63154,1 HL=parameter pointer
C 63155,3 Save it for #R62900
C 63158,3 HL=a dummy object entry
C 63161,3 Make it the current object entry
C 63164,3 A=the step delay of #R62900
C 63167,3 Save it
C 63170,2 Halve it: the shot moves twice as fast
C 63172,3 Store it
C 63175,4 Point IX at the move command flag
C 63179,4 Flag 0
C 63183,3 Move the sprite from x1 to x2
C 63186,3 A=the old delay
C 63189,3 Restore it
C 63192,1 Return
b 63193 Move command flag
D 63193 Set to 1 by #R62878 for a moving object and 0 by #R63128.
B 63193,1,1
c 63194 Graphics command 13: flash the colours of a character
D 63194 Called by line #LINK(BasicListing#l7550)(7550) (gemb), which line #LINK(BasicListing#l122)(122) uses on the player after "Mary is not amused...". Changes the ink of three character cells to magenta, blue and red in turn, with a pause after each, and then changes it back to black.
C 63194,2 Is the command string x$ exactly 2 characters long?
C 63196,3 Return to BASIC if x$ is not 2 characters long
C 63199,3 A=drawing y coordinate
C 63202,1 B=y
C 63203,3 Convert to a character row
C 63206,1 C=column (the parameter)
C 63207,4 Store the position
C 63211,2 A=3: magenta
C 63213,3 Set the ink and pause
C 63216,2 A=1: blue
C 63218,3 Set the ink and pause
C 63221,2 A=2: red
C 63223,3 Set the ink and pause
C 63226,1 A=0: black, and fall through to set it
c 63227 Set the ink of three cells and pause
D 63227 Used by #R63194. Writes A into the ADD A,0 instruction at 63242, sets the ink of three cells, one above the other, and then waits.
C 63227,3 Write the ink colour into the ADD A,0 instruction below
C 63230,4 BC=position
C 63234,2 H=3 cells
C 63236,3 DE=attribute address, A=attribute
C 63239,2 Clear the ink bits
C 63241,2 Add the ink colour (the operand is written by the instruction at #R63227)
C 63243,1 Store the attribute
C 63244,1 Next cell up
C 63245,1 Count the cells
C 63246,2 Do all three
C 63248,2 C=250
C 63250,2 B=0
C 63252,2 Waste time
C 63254,2 Inner delay loop
C 63256,1 Count down C
C 63257,2 Outer delay loop
C 63259,1 Return
b 63260 Blush position
D 63260 Used by #R63194.
B 63260,2,2
c 63262 Find a character and prepare it for drawing
D 63262 Finds the character in the command string (#R61354, #R61369), turns it to face the right way (#R61465), and chooses its visible parts and objects (#R61613 and #R61644).
C 63262,1 B=character number
C 63263,1 Save the parameter pointer
C 63264,1 Point HL at x
C 63265,1 C=x
C 63266,3 Return to BASIC if the number is 64 or more
C 63269,3 Find the character record and sprite definition
C 63272,3 HL=address of the character record
C 63275,1 Point HL at the second byte
C 63276,1 A=second byte
C 63277,2 Bit 0: facing
C 63279,3 Turn the sprites that way
C 63282,3 Choose which first-list sprites are shown
C 63285,3 Choose which limb positions are shown
C 63288,1 Restore the parameter pointer
C 63289,1 Point HL at x
C 63290,1 Return
c 63291 Graphics commands 9 and 10: arm down and arm out
D 63291 Called by lines #LINK(BasicListing#l7370)(7370) and #LINK(BasicListing#l7420)(7420) (garmd and garmo).
C 63291,4 Point IX at the graphics command flags
C 63295,2 Is x$ 3 characters long?
C 63297,2 Jump if so
C 63299,2 Is it 2 characters long?
C 63301,3 Return to BASIC if not
C 63304,4 Flag 1: do not redraw the character
C 63308,2 Join the common code
C 63310,4 Flag 0: redraw the character
C 63314,3 Find the character and prepare it for drawing
C 63317,3 Set the sprite position
N 63320 This entry point is used by the routine at #R65086.
C 63320,3 Select XOR mode (graphics command 14 joins here)
C 63323,4 Point IX at the flags
C 63327,4 Is the character to be redrawn?
C 63331,3 Erase it (XOR) if so
C 63334,3 HL=address of the character record
C 63337,1 Point HL at the second byte
C 63338,1 A=second byte
C 63339,2 A=body type
C 63341,1 C=body type
C 63342,1 Point HL at the fourth byte (the limb positions)
C 63343,1 Move to the fourth byte
C 63344,1 DE=its address
C 63345,3 HL=DEST: the command string
C 63348,1 A=command number
C 63349,1 HL=address of the fourth byte of the record
C 63350,2 Is it 9 (arm down)?
C 63352,1 A=body type
C 63353,2 Jump if arm down
C 63355,1 Arm out: is the body type 0?
C 63356,2 Jump if so
C 63358,1 Is it 1?
C 63359,2 Leave the other body types alone
C 63361,1 A=limb positions
C 63362,2 Clear bits 0 and 1
C 63364,2 Set bit 1: the arm out
C 63366,1 Store the new arm position
C 63367,3 Choose which limb positions are shown
C 63370,4 Point IX at the flags
C 63374,4 Is the character to be redrawn?
C 63378,3 Draw it (XOR) if so
C 63381,1 Return
C 63382,1 Body type 0: A=limb positions
C 63383,2 Clear bits 0 and 3
C 63385,2 Set bit 3: the arm out
C 63387,2 Store it
C 63389,1 Arm down: is the body type 0?
C 63390,2 Jump if so
C 63392,1 Is it 1?
C 63393,2 Leave the other body types alone
C 63395,1 A=limb positions
C 63396,2 Clear bits 0 and 1
C 63398,2 Set bit 0: the arm down
C 63400,2 Store it
C 63402,1 Body type 0: A=limb positions
C 63403,2 Clear bits 0 and 3
C 63405,2 Set bit 0 and store it
c 63407 Graphics interpreter
D 63407 Called by LET x$=STR$ USR gi at line #LINK(BasicListing#l15)(15) (gx). DEST points at the contents of x$, and STRLEN holds its length. The first character of x$ is the command number (1-24), which selects a handler from the jump table at #R63453. The handler is called through the self-modifying CALL at #R63442, with HL pointing at the parameters and A holding the length of x$.
R 63407 Output:BC 0 (the value of USR gi)
C 63407,4 Save the stack pointer so that handlers can return from any depth
C 63411,3 HL=DEST: the contents of x$
C 63414,1 A=command number (the first character of x$)
C 63415,2 Is it 25 or more?
C 63417,3 Return to BASIC if so
C 63420,1 Command 1 is entry 0
C 63421,1 Two bytes per entry
C 63422,1 Keep the pointer to x$ in DE
C 63423,3 Point HL at the jump table
C 63426,1 C=the offset of the entry
C 63427,2 B=0 so that BC=the offset
C 63429,1 Point HL at the entry for this command
C 63430,1 BC=address of the handler
C 63431,1 Move to the high byte of the address
C 63432,1 B=high byte of the handler address
C 63433,4 Write it into the CALL instruction below
C 63437,1 HL=pointer to x$
C 63438,1 Point HL at the parameters
C 63439,3 A=length of x$
C 63442,3 Call the command handler (the address is written by the instruction at #R63433)
C 63445,4 Restore the stack pointer
C 63449,3 BC=0, the value returned by USR gi
C 63452,1 Return to BASIC
b 63453 Graphics command jump table
D 63453 Used by #R63407. Twenty-two addresses for commands 1 to 22.
W 63453,2,2 Command 1: #R58051
W 63455,2,2 Command 2: #R61977
W 63457,2,2 Command 3: #R62878
W 63459,2,2 Command 4: #R62469
W 63461,2,2 Command 5: #R63667
W 63463,2,2 Command 6: #R63735
W 63465,2,2 Command 7: #R62189
W 63467,2,2 Command 8: #R62189
W 63469,2,2 Command 9: #R63291
W 63471,2,2 Command 10: #R63291
W 63473,2,2 Command 11: #R63511
W 63475,2,2 Command 12: #R62670
W 63477,2,2 Command 13: #R63194
W 63479,2,2 Command 14: #R65086
W 63481,2,2 Command 15: #R56932
W 63483,2,2 Command 16: #R63069
W 63485,2,2 Command 17: #R63128
W 63487,2,2 Command 18: #R64207
W 63489,2,2 Command 19: #R64450
W 63491,2,2 Command 20: #R64459
W 63493,2,2 Command 21: #R63497
W 63495,2,2 Command 22: #R63502
c 63497 Graphics command 21: set the walking speed
D 63497 Not used by the BASIC program. Writes the parameter into the operand of the ADD A,20 instruction at #R61145, which sets the delay between the steps of a walking character.
C 63497,1 A=the parameter
C 63498,3 Write it into the ADD A,20 instruction at #R61145
C 63501,1 Return
c 63502 Graphics command 22: return a random number
D 63502 Not used by the BASIC program. Generates a random number (#R55988), discards its own return address and returns straight to BASIC with the value in BC, so USR gi returns it.
C 63502,3 Generate a random number
C 63505,4 BC=the first two bytes of the generator state
C 63509,1 Discard the return address to #R63407
C 63510,1 Return straight to BASIC, so USR gi gives BC
c 63511 Graphics command 11: fighting pose
D 63511 Called by line #LINK(BasicListing#l1380)(1380) with a random pose from 1 to 3. Patches the operands at 63546 and 63579 according to the length of x$.
C 63511,2 Is x$ 4 characters long?
C 63513,2 Jump if so
C 63515,2 Is it 3 characters long?
C 63517,3 Return to BASIC if not
C 63520,2 A=0 for 3 characters, 1 for 4
C 63522,3 Write it into the LD A,0 instruction at #R63545
C 63525,3 and into the LD A,0 instruction at #R63578
C 63528,3 Find the character and prepare it for drawing
C 63531,1 A=pose (1-3)
C 63532,3 Store it for #R63649
C 63535,1 Point HL at x
C 63536,1 A=x
C 63537,2 Keep bits 0-4
C 63539,1 Times 8...
C 63540,1 Second doubling
C 63541,1 Third doubling: A=x*8
C 63542,3 ...gives the drawing x coordinate
C 63545,2 A=0 or 1 (the operand is written by the instruction at #R63522)
C 63547,1 Is it 0?
C 63548,2 Jump if so
C 63550,3 Select XOR mode
C 63553,3 Erase the character
C 63556,3 HL=address of the character record
C 63559,1 Point HL at the second byte
C 63560,1 A=second byte
C 63561,2 Bits 1-7: body type
C 63563,2 Jump unless body type 0
C 63565,1 Point HL at the third byte
C 63566,1 A=third byte
C 63567,2 Any of bits 1, 4 and 6 set?
C 63569,3 Apply pattern 1 if so
C 63572,1 A=third byte
C 63573,2 Any of bits 3, 5 and 7 set?
C 63575,3 Apply pattern 2 if so
N 63578 This entry point is used by the routine at #R63649.
C 63578,2 A=0 or 1 (the operand is written by the instruction at #R63525)
C 63580,1 Is it 0?
C 63581,2 Return if so
C 63583,3 Select XOR mode
C 63586,3 Choose which body parts are shown
C 63589,3 Draw the character in its new pose
C 63592,1 Return
C 63593,1 Point HL at the third byte
C 63594,1 A=third byte
C 63595,2 Any of bits 0, 2 and 4 set?
C 63597,3 Apply pattern 3 if so
C 63600,1 A=third byte
C 63601,2 Any of bits 1, 3 and 5 set?
C 63603,3 Apply pattern 4 if so
C 63606,2 Finish
b 63608 Variables for the fighting pose routines
D 63608 Used by #R63511, #R63649.
B 63608,1,1
c 63609 Fighting pose pattern 1
D 63609 Used by #R63511 when the character record matches mask 82. Picks a byte from #R63616 by the pose number and merges it into the record (#R63649).
C 63609,2 A=mask of bits to keep (all but 1, 4 and 6)
C 63611,3 BC=pattern 1 values
C 63614,2 Apply it
b 63616 Fighting pose 1 values
D 63616 Used by #R63609.
B 63616,3,3
c 63619 Fighting pose pattern 2
D 63619 Used by #R63511 with mask 168 and the values at #R63626.
C 63619,2 A=mask of bits to keep (all but 3, 5 and 7)
C 63621,3 BC=pattern 2 values
C 63624,2 Apply it
b 63626 Fighting pose 2 values
D 63626 Used by #R63619.
B 63626,3,3
c 63629 Fighting pose pattern 3
D 63629 Used by #R63511 with mask 21 and the values at #R63636.
C 63629,2 A=mask of bits to keep (all but 0, 2 and 4)
C 63631,3 BC=pattern 3 values
C 63634,2 Apply it
b 63636 Fighting pose 3 values
D 63636 Used by #R63629.
B 63636,3,3
c 63639 Fighting pose pattern 4
D 63639 Used by #R63511 with mask 42 and the values at #R63646.
C 63639,2 A=mask of bits to keep (all but 1, 3 and 5)
C 63641,3 BC=pattern 4 values
C 63644,2 Apply it
b 63646 Fighting pose 4 values
D 63646 Used by #R63639.
B 63646,3,3
c 63649 Apply a pose pattern
D 63649 The common end of #R63609, #R63619, #R63629 and #R63639. Picks the byte for the current pose from the table in BC, and merges it into the character record with the mask in A. It then discards its return address and jumps to #R63578, so only the first matching pattern is applied.
C 63649,1 D=mask
C 63650,3 A=pose (1-3)
C 63653,1 Back one byte
C 63654,1 Step through the values
C 63655,1 Count down the pose
C 63656,2 Until the value for this pose is reached
C 63658,1 A=value
C 63659,1 E=value
C 63660,1 A=third byte of the record
C 63661,1 Clear the pattern bits
C 63662,1 Set the bits for this pose
C 63663,1 Store it
C 63664,1 Discard the return address
C 63665,2 Finish
c 63667 Graphics command 5: eating animation
D 63667 Called by lines #LINK(BasicListing#l7150)(7150) and #LINK(BasicListing#l7170)(7170).
C 63667,3 Check x$, find the character and set its position
C 63670,3 BC=address of the eating sequence
C 63673,4 Store it for #R63848
C 63677,3 Select the eating sequence and turn it to face the right way
C 63680,3 Point HL at the code for food (96)
N 63683 This entry point is used by the routine at #R63735.
C 63683,3 Find the sprite of the food or wine
C 63686,3 HL=parameter pointer
C 63689,1 A=direction (d)
C 63690,2 Bit 0: facing left or right
C 63692,3 Turn the object sprite that way
C 63695,3 Move it to the hand
C 63698,4 BC=sprite position
C 63702,3 Select XOR mode
C 63705,3 HL=address of the object sprite
C 63708,4 Point IX at the eating and drinking flags
C 63712,4 Is this the 5-character form (bit 0 reset)?
C 63716,3 Draw the food or wine in the hand if so
C 63719,4 Was only the object to be drawn (bit 1)?
C 63723,1 Return if so
C 63724,3 Play the eating or drinking sequence
C 63727,3 Turn the arm and head the right way
C 63730,2 Draw the head frame if needed
C 63732,1 Return
b 63733 Food and wine
D 63733 The object codes used by the eating and drinking animations: 96 (food) and 70 (wine).
B 63733,1,1 Food
B 63734,1,1 Wine
c 63735 Graphics command 6: drinking animation
D 63735 Called by lines #LINK(BasicListing#l7200)(7200) and #LINK(BasicListing#l7220)(7220).
C 63735,3 Check x$, find the character and set its position
C 63738,3 BC=address of the drinking sequence
C 63741,4 Store it for #R63848
C 63745,3 Select the drinking sequence and turn it to face the right way
C 63748,3 Point HL at the code for wine (70)
C 63751,2 Join the eating code
b 63753 Arm animation sequence
D 63753 Used by #R63812.
B 63753,11,11
c 63764 Prepare a character for eating or drinking
D 63764 Used by #R63667 and #R63735. Checks the length of x$ (5, or 3 for the short form), finds the character (#R63262) and sets its position.
C 63764,2 Is x$ 5 characters long?
C 63766,2 Jump if so
C 63768,2 Is it 3 characters long?
C 63770,3 Return to BASIC if not
C 63773,2 A=1: the short form (no object drawn)
C 63775,2 Join the common code
C 63777,1 A=0: the long form
C 63778,3 Store the flags
C 63781,3 Find the character and prepare it for drawing
C 63784,3 Set the sprite position from x and y
C 63787,3 Save the parameter pointer
C 63790,3 HL=address of the sprite definition
C 63793,1 A=its first byte
C 63794,2 Bits 1-7: the body type
C 63796,2 Body type 0: turn the arm and head the right way first
C 63798,3 A=flags
C 63801,1 Is this the long form?
C 63802,2 Jump if so
C 63804,1 Discard the return address: the command is finished
C 63805,1 Return to the interpreter
C 63806,3 Point HL at the flags
C 63809,2 Set bit 1: draw the object only
C 63811,1 Return
c 63812 Animate the arm and head
D 63812 Mirrors the arm animation if needed (#R63858) and, unless bit 2 of the record is set, draws a head frame (#R63895).
C 63812,3 HL=address of the character record
C 63815,1 Point HL at the second byte
C 63816,1 Save it
C 63817,3 DE=the arm animation sequence
C 63820,4 Make it the current sequence
C 63824,1 A=second byte of the record
C 63825,2 Bit 0: facing
C 63827,3 Turn the arm sequence that way
C 63830,1 Restore the pointer
C 63831,1 Point HL at the third byte
C 63832,1 A=third byte
C 63833,2 Bit 2 set?
C 63835,1 Return if so
N 63836 This entry point is used by the routine at #R63667.
C 63836,1 Save the pointer
C 63837,3 Point HL at the head frame
C 63840,3 Draw it
C 63843,1 Restore the pointer
C 63844,1 Return
b 63845 Eating and drinking variables
B 63845,2,2 Parameter pointer
B 63847,1,1 Flags
c 63848 Select the eating or drinking sequence
D 63848 Copies the address of the sequence (set at #R62666 by the caller) to #R63990.
C 63848,1 Point HL at the direction parameter
C 63849,1 A=direction
C 63850,2 Bit 0: facing
C 63852,3 HL=address of the sequence
C 63855,3 Make it the current sequence
c 63858 Turn an animation sequence to face left or right
D 63858 Mirrors each frame of the sequence at #R63990 (#R56793) if its facing differs from A.
C 63858,3 HL=address of the current sequence
C 63861,1 Point HL at its first frame byte
C 63862,1 B=facing wanted
C 63863,1 A=frame byte
C 63864,1 Bit 7: the facing of the sprites now
C 63865,2 Keep bit 0: the facing
C 63867,1 Is it the same?
C 63868,1 Return if so
C 63869,2 Flip bit 7
C 63871,1 Flip the facing bit of the frame byte
C 63872,1 Store the flipped frame byte
C 63873,1 Save the pointer
C 63874,1 Point HL at the offset byte
C 63875,1 A=offset
C 63876,2 Flip its sign bit (the other side of the body)
C 63878,1 Store it
C 63879,1 Point HL at the sprite
C 63880,2 B=1 (one sprite)
C 63882,3 Mirror the sprite
C 63885,1 DE=address of the next entry
C 63886,1 Restore the pointer
C 63887,1 A=frame byte
C 63888,2 Was this the last entry (bit 4)?
C 63890,1 Return if so
C 63891,1 HL=address of the next entry
C 63892,3 Mirror it too
c 63895 Draw one frame of an animation sequence
D 63895 Draws each sprite of the frame at HL at its offset (#R61708), skipping any that would be off the picture. Each entry is ten bytes: a frame byte (bits 0-3 are the frame number, and bit 4 is set on the last entry of the sequence), an offset, and an eight-byte sprite. Returns with HL pointing at the next frame.
C 63895,3 Save the frame pointer
C 63898,1 A=frame byte
C 63899,2 Bits 0-3: the frame number
C 63901,1 D=frame number
C 63902,1 E=frame byte of this entry
C 63903,1 A=frame byte
C 63904,2 Bits 0-3: its frame number
C 63906,1 Is it still the same frame?
C 63907,2 Finish if not
C 63909,1 Point HL at the offset
C 63910,1 A=offset
C 63911,1 Save the frame details
C 63912,1 Point HL at the sprite
C 63913,3 Work out the screen position
C 63916,2 Skip the sprite if it is off the picture
C 63918,1 Save the pointer
C 63919,3 Draw the sprite
C 63922,1 Restore the pointer
C 63923,1 Restore the frame details
C 63924,1 A=frame byte
C 63925,3 Eight bytes of sprite
C 63928,1 Point HL at the next entry
C 63929,2 Was this the last entry of the sequence (bit 4)?
C 63931,2 Next entry if not
C 63933,1 DE=address of the next frame
C 63934,3 Restore the frame pointer
C 63937,1 Return
c 63938 Play an animation sequence
D 63938 Draws each frame in XOR mode (#R63895), waits, and draws it again to remove it. It goes forwards to the end of the sequence and then backwards (#R63993) to the start, so that the movement is played out and then reversed.
C 63938,3 HL=address of the current sequence
C 63941,1 Point HL at the first frame
C 63942,2 A=1: play forwards
C 63944,3 Store the direction
C 63947,3 Draw the frame (XOR)
C 63950,2 B=220
C 63952,1 Save the outer counter
C 63953,2 B=0
C 63955,2 Inner delay loop
C 63957,1 Restore the outer counter
C 63958,2 Outer delay loop
C 63960,3 Draw the frame again to remove it
C 63963,2 Was this the last frame (bit 4)?
C 63965,2 Turn round if so
C 63967,3 A=direction
C 63970,1 Playing forwards?
C 63971,2 Jump if so
C 63973,1 A=frame byte
C 63974,2 Bits 0-3: frame number
C 63976,1 Return at frame 0, the start of the sequence
C 63977,3 Step back if playing backwards
C 63980,1 HL=address of the frame to draw next
C 63981,2 Draw it
C 63983,2 A=0: play backwards
C 63985,3 Store the direction
C 63988,2 Step back to the previous frame
b 63990 Animation variables
B 63990,2,2 Address of the animation sequence
B 63992,1,1 Direction flag
c 63993 Step back to the previous frame
D 63993 Used by #R63938 when the direction flag at #R63992 is 0: moves HL back ten bytes at a time to the first entry of the previous frame.
C 63993,3 Save the pointer
C 63996,3 A=direction
C 63999,1 Playing forwards?
C 64000,1 Return if so
C 64001,3 DE=10: the size of an entry
C 64004,2 Back one entry
C 64006,1 A=frame byte
C 64007,2 Bits 0-3: the frame number
C 64009,1 C=frame number
C 64010,1 A=frame byte
C 64011,1 Is this entry in the same frame?
C 64012,2 Jump if not
C 64014,1 Clear the carry flag
C 64015,2 Back another entry
C 64017,2 Keep going
C 64019,1 Forward to the first entry of the frame
C 64020,1 DE=address of the frame
C 64021,3 Restore the pointer
C 64024,1 Return
b 64025 Eating and drinking animation frames
D 64025 The eating sequence starts at #R64025 and the drinking sequence at #R64106 (see #R63667 and #R63735).
B 64025,81,16*5,1 Eating
B 64106,101,16*6,5 Drinking
c 64207 Graphics command 18: draw a building feature or door
D 64207 Called by lines #LINK(BasicListing#l1980)(1980), #LINK(BasicListing#l7012)(7012), #LINK(BasicListing#l7020)(7020), #LINK(BasicListing#l7029)(7029), #LINK(BasicListing#l7035)(7035) and #LINK(BasicListing#l7037)(7037). The parameter byte holds a feature type in the high four bits and a column in the low four bits. The routine for the feature comes from the table at #R64241.
C 64207,1 A=parameter: feature type and column
C 64208,2 Keep the column (bits 0-3)
C 64210,1 Times 2: the character column of the feature
C 64211,3 Store it
C 64214,1 Times 8...
C 64215,1 Second doubling
C 64216,1 Third doubling: A=column*8
C 64217,3 ...gives the drawing x coordinate
C 64220,1 A=parameter again
C 64221,2 Keep the feature type (bits 4-7)
C 64223,1 Move it to bits 1-4: two bytes per table entry
C 64224,1 Second shift
C 64225,1 Third shift: A=feature type*2
C 64226,1 DE=offset in the table
C 64227,2 D=0 so that DE=the offset
C 64229,3 Select OR mode
C 64232,3 Point HL at the feature table
C 64235,1 Point HL at the entry for this feature
C 64236,1 E=low byte of the address
C 64237,1 Move to the high byte of the address
C 64238,1 D=high byte
C 64239,1 HL=address of the feature routine
C 64240,1 Draw the feature
b 64241 Building feature drawing routine table
D 64241 Fifteen addresses used by #R64207, followed by the sprite lists of the two chest features (#R64309 and #R64317). Each list gives the sprites to draw from the sprite pool at #R60348.
W 64241,2,2 Feature 0: #R64582 (a tower)
W 64243,2,2 Feature 1: #R64608 (two towers joined by a wall)
W 64245,2,2 Feature 2: #R64652 (a tower on a battlemented wall)
W 64247,2,2 Feature 3: #R64690 (two towers and a gateway)
W 64249,2,2 Feature 4: #R64523 (a low building)
W 64251,2,2 Feature 5: #R65031 (an open cupboard)
W 64253,2,2 Feature 6: #R64965 (a shut cupboard)
W 64255,2,2 Feature 7: #R64734 (a door)
W 64257,2,2 Feature 8: #R64309 (an open chest)
W 64259,2,2 Feature 9: #R64317 (a shut chest)
W 64261,2,2 Feature 10: #R64859 (a small window)
W 64263,2,2 Feature 11: #R64798 (a tall window)
W 64265,2,2 Feature 12: #R64919 (a portcullis)
W 64267,2,2 Feature 13: #R64514 (black sky)
W 64269,2,2 Feature 14: #R64450 (graphics command 19, the Hell colours; no feature uses it)
B 64271,19,10,9 Sprite list for the open chest (feature 8)
B 64290,19,10,9 Sprite list for the shut chest (feature 9)
c 64309 Feature 8: an open chest
D 64309 A hall with a chest draws it shut (feature 9) when the player arrives. Opening or closing it makes line #LINK(BasicListing#l1980)(1980) send two features, the old state and then the new one. The chest pictures are drawn in XOR mode, so the first of the two removes the old picture. Draws the sprites listed at #R64271.
C 64309,3 Select XOR mode
C 64312,3 Point HL at the sprite list for the open chest
C 64315,2 Draw it
c 64317 Feature 9: a shut chest
D 64317 Draws the sprites listed at #R64290 in XOR mode. See #R64309.
C 64317,3 Select XOR mode
C 64320,3 Point HL at the sprite list for the shut chest
N 64323 This entry point is used by the routine at #R64309.
C 64323,4 DE=drawing position
C 64327,4 Save it
C 64331,2 Draw the list
c 64333 Unreferenced position-saving code
D 64333 Skipped by the JR at 64329, and not referred to anywhere else. It saves the drawing position like the code at #R64323, then calls #R56981 and stores the result.
C 64333,4 DE=drawing position
C 64337,4 Save it
C 64341,3 Convert the cell in BC to pixel coordinates
C 64344,4 Make that the drawing position
N 64348 This entry point is used by the routine at #R64317.
C 64348,1 A=offset byte of the next entry
C 64349,2 Bit 3 set (the end of the list)?
C 64351,2 Finish if so
C 64353,1 A=offset byte
C 64354,1 Save the pointer
C 64355,3 Work out the screen position
C 64358,2 Skip the sprite if it is off the picture
C 64360,1 Point HL at the sprite
C 64361,3 Draw it
C 64364,1 Restore the pointer
C 64365,3 Each entry is 9 bytes
C 64368,1 Point HL at the next entry
C 64369,3 Next entry
C 64372,4 DE=saved drawing position
C 64376,4 Restore it
C 64380,1 Return
b 64381 Saved drawing position
D 64381 Used by #R64317.
B 64381,2,2
c 64383 Put a flag on a tower
D 64383 Draws a flagpole and remembers its position at #R57146 for graphics command 20 (#R64459), unless the random number generator says the tower has no flag.
C 64383,3 A=building column
C 64386,1 Add the column of the tower
C 64387,1 C=column of the flag
C 64388,3 A=random number
C 64391,2 Keep bits 0 and 1
C 64393,1 No flag if they are both 0
C 64394,1 The flag goes in the cell above
C 64395,4 Remember where it is for graphics command 20
C 64399,3 A=scenery flags
C 64402,2 Bit 6: the picture has a flag
C 64404,3 Store the flags
C 64407,1 B=row of the tower top
C 64408,3 DE=display file address of the cell
C 64411,1 HL=that address
C 64412,2 B=8 pixel rows
C 64414,1 A=display byte
C 64415,2 Set the leftmost pixel: the flagpole
C 64417,1 Store the byte
C 64418,1 Next pixel row down
C 64419,2 Draw the whole pole
C 64421,4 BC=position of the flag
C 64425,3 Convert it to pixel coordinates
C 64428,3 Point HL at the first flag sprite
C 64431,3 Draw the flag
b 64434 Flag sprites
D 64434 The two positions of the waving flag used by #R64459. #HTML[<br>]#UDGARRAY2,56,4(64434-64442-8)(flags)
B 64434,8,8 Flag 1
B 64442,8,8 Flag 2
c 64450 Graphics command 19: select the Hell colours
D 64450 Sent by line #LINK(BasicListing#l7010)(7010) before the scenery for locations 1-45 (Hell) and for locations 56, 57, 65, 66 and 81. Sets bit 2 of the scenery flags, which makes the next call to #R57163 choose red and yellow or white ink on black paper.
C 64450,3 A=scenery flags
C 64453,2 Set bit 2: use the Hell colours
C 64455,3 Store the flags
C 64458,1 Return
c 64459 Graphics command 20: wave the flag
D 64459 Sent at random by line #LINK(BasicListing#l8110)(8110) in the main loop. If the picture has a flag (bit 6 of the scenery flags), redraws it with the other of the two flag sprites at #R64434, so that it appears to flutter.
C 64459,3 A=scenery flags
C 64462,1 Copy them to D
C 64463,2 Does the picture have a flag (bit 6)?
C 64465,1 Return if not
C 64466,1 A=scenery flags
C 64467,2 Bit 3: which flag sprite is showing (0 or 8)
C 64469,1 DE=offset of the sprite now showing
C 64470,2 D=0 so that DE=the offset
C 64472,3 Select XOR mode
C 64475,3 Point HL at the flag sprites
C 64478,1 Save it
C 64479,1 Point HL at the sprite now showing
C 64480,1 Save the offset
C 64481,4 BC=flag position
C 64485,3 Convert it to pixel coordinates
C 64488,1 Save them
C 64489,3 Remove the flag (XOR)
C 64492,3 Select OR mode
C 64495,1 Restore the position
C 64496,1 Restore the offset
C 64497,1 Restore the address of the flag sprites
C 64498,3 A=scenery flags
C 64501,2 Flip bit 3: the other flag sprite
C 64503,3 Store the flags
C 64506,1 A=offset
C 64507,2 Switch between 0 and 8
C 64509,1 E=the offset of the other sprite
C 64510,1 Point HL at the other flag sprite
C 64511,3 Draw it
c 64514 Feature 13: black sky
D 64514 Fills the top eight rows of the attribute file with black (#R57131).
C 64514,1 A=0: black
C 64515,3 D=8 rows, E=32 columns
C 64518,1 L=column 0
C 64519,1 H=row 0
C 64520,3 Colour the area and clear it
c 64523 Feature 4: a low building
D 64523 Draws a wall section of random width and height (#R57471) with random colours (#R57152), and may colour an area above it at random. Lines #LINK(BasicListing#l7035)(7035) and #LINK(BasicListing#l7037)(7037) can add a window (feature 10) and a door (feature 7).
C 64523,3 Next random number
C 64526,3 Pick random scenery colours
C 64529,3 A=random byte
C 64532,2 Bit 0
C 64534,2 Plus 3: the height (3 or 4)
C 64536,1 D=height
C 64537,3 A=random byte
C 64540,2 Bits 0 and 1
C 64542,2 Jump unless they are 0
C 64544,1 Make 0 into 1
C 64545,1 Minus one
C 64546,2 Plus 4: the width (4-6)
C 64548,1 E=width
C 64549,2 B=0: no flags
C 64551,1 Save the size
C 64552,3 Draw the wall
C 64555,1 Restore the size
C 64556,3 A=random byte
C 64559,2 Bits 0-2
C 64561,1 Return if they are 0
C 64562,3 A=building column
C 64565,1 L=column
C 64566,2 A=12
C 64568,1 Minus the height
C 64569,1 H=top row
C 64570,1 A=height
C 64571,2 Minus 2
C 64573,1 D=rows to colour
C 64574,3 A=random byte
C 64577,2 Keep bits 0 and 3: the colour
C 64579,3 Colour part of the wall
c 64582 Feature 0: a tower
D 64582 Building features 0-3 are drawn from wall sections (#R57463) and rows of battlements (#R57670), and may get a flag (#R64383). They end by setting the column of the gate (#R64908) and drawing it with the portcullis code (#R64919). See the #LINK(Pictures)(pictures).
C 64582,1 A=0: building 0
C 64583,3 Set up the building
C 64586,3 Draw a wall section
B 64589,3,3 Wall section: E=9, D=9, B=129
C 64592,3 Draw a row of battlements
B 64595,2,2 Tower: C=128, B=129
C 64597,3 B=1, C=5: the tower for the flag
C 64600,3 Put a flag on it
C 64603,2 A=5: the column of the gate
C 64605,3 Draw the gate
c 64608 Feature 1: two towers joined by a wall
D 64608 See #R64582.
C 64608,2 A=1: building 1
C 64610,3 Set up the building
C 64613,3 Draw a wall section
B 64616,3,3 Wall section: E=5, D=8, B=65
C 64619,3 Draw a wall section
B 64622,3,3 Wall section: E=4, D=6, B=38
C 64625,3 Draw a wall section
B 64628,3,3 Wall section: E=9, D=8, B=138
C 64631,3 Draw a row of battlements
B 64634,2,2 Tower: C=64, B=130
C 64636,3 Draw a row of battlements
B 64639,2,2 Tower: C=106, B=3
C 64641,3 B=2, C=14: the tower for the flag
C 64644,3 Put a flag on it
C 64647,2 A=7: the column of the gate
C 64649,3 Draw the gate
c 64652 Feature 2: a tower on a battlemented wall
D 64652 See #R64582.
C 64652,2 A=2: building 2
C 64654,3 Set up the building
C 64657,3 Draw a wall section
B 64660,3,3 Wall section: E=5, D=8, B=68
C 64663,3 Draw a wall section
B 64666,3,3 Wall section: E=13, D=5, B=128
C 64669,3 Draw a row of battlements
B 64672,2,2 Tower: C=160, B=6
C 64674,3 Draw a row of battlements
B 64677,2,2 Tower: C=67, B=130
C 64679,3 B=2, C=6: the tower for the flag
C 64682,3 Put a flag on it
C 64685,2 A=6: the column of the gate
C 64687,3 Draw the gate
c 64690 Feature 3: two towers and a gateway
D 64690 See #R64582.
C 64690,2 A=3: building 3
C 64692,3 Set up the building
C 64695,3 Draw a wall section
B 64698,3,3 Wall section: E=5, D=9, B=65
C 64701,3 Draw a wall section
B 64704,3,3 Wall section: E=8, D=7, B=38
C 64707,3 Draw a wall section
B 64710,3,3 Wall section: E=5, D=9, B=78
C 64713,3 Draw a row of battlements
B 64716,2,2 Tower: C=64, B=129
C 64718,3 Draw a row of battlements
B 64721,2,2 Tower: C=77, B=129
C 64723,3 B=1, C=3: the tower for the flag
C 64726,3 Put a flag on it
C 64729,2 A=9: the column of the gate
C 64731,3 Draw the gate
c 64734 Feature 7: a door
D 64734 Sent at random by line #LINK(BasicListing#l7037)(7037) after feature 4. Draws one of two sprites from #R64782 and one of two from 60910, chosen at random, and colours the door.
C 64734,3 Next random number
C 64737,3 A=random byte
C 64740,2 Bit 4: 0 or 16
C 64742,3 Point HL at the door sprites at 60910
C 64745,1 DE=0 or 16
C 64746,2 D=0 so that DE=the offset
C 64748,1 Choose one of the two
C 64749,1 Save it
C 64750,3 A=random byte
C 64753,2 Bit 3: 0 or 8
C 64755,3 Point HL at the sprites at #R64782
C 64758,1 DE=0 or 8
C 64759,1 Choose one of the two
C 64760,2 A=5: the offset of the top sprite
C 64762,3 Work out its position
C 64765,3 Draw it
C 64768,2 A=4: the offset of the door
C 64770,3 Work out its position
C 64773,1 Save it
C 64774,3 Convert it to a cell
C 64777,3 A=scenery colour 2
C 64780,2 Colour and draw the door
b 64782 Feature 7 sprites
D 64782 Used by #R64734.
B 64782,16,8
c 64798 Feature 11: a tall window
D 64798 Sent by lines #LINK(BasicListing#l7012)(7012) and #LINK(BasicListing#l7029)(7029).
C 64798,3 A=scenery flags
C 64801,2 Bits 0 and 1: the style
C 64803,1 Times 16
C 64804,1 Second doubling
C 64805,1 Third doubling
C 64806,1 Fourth doubling: A=style*16
C 64807,1 DE=offset
C 64808,2 D=0 so that DE=the offset
C 64810,3 Point HL at the window sprites at #R60667
C 64813,1 Choose one
C 64814,1 Save it
C 64815,2 A=7: the offset
C 64817,3 Work out the position
C 64820,1 A=y
C 64821,2 Two cells higher
C 64823,1 B=y
C 64824,1 Save the position
C 64825,3 Convert it to a cell
C 64828,3 A=scenery colour 1
N 64831 This entry point is used by the routine at #R64734.
C 64831,3 D=2 rows, E=1 column
C 64834,1 H=row
C 64835,1 L=column
C 64836,3 Colour the cells and clear them
C 64839,1 Restore the position
C 64840,1 Restore the sprite address
C 64841,1 Save it again
C 64842,1 Save the position
C 64843,3 Draw the top sprite
C 64846,1 Restore the position
C 64847,1 Restore the sprite address
C 64848,1 A=y
C 64849,2 One cell lower
C 64851,1 B=y
C 64852,3 Eight bytes per sprite
C 64855,1 Point HL at the next sprite
C 64856,3 Draw the bottom sprite
c 64859 Feature 10: a small window
D 64859 Sent by lines #LINK(BasicListing#l7029)(7029) and #LINK(BasicListing#l7035)(7035).
C 64859,3 A=drawing x coordinate
C 64862,2 Move it one cell right
C 64864,3 Store it
C 64867,3 A=scenery flags
C 64870,2 Bits 0 and 1: the style
C 64872,1 Times 8
C 64873,1 Second doubling
C 64874,1 Third doubling: A=style*8
C 64875,1 DE=offset
C 64876,2 D=0 so that DE=the offset
C 64878,3 Point HL at the window sprites at #R60635
C 64881,1 Choose one
C 64882,1 Save it
C 64883,2 A=4: the offset
C 64885,3 Work out the position
C 64888,1 Save it
C 64889,3 Convert it to a cell
C 64892,3 A=scenery colour 1
C 64895,3 D=1 row, E=1 column
C 64898,1 H=row
C 64899,1 L=column
C 64900,3 Colour the cell and clear it
C 64903,1 Restore the position
C 64904,1 Restore the sprite address
C 64905,3 Draw the window
N 64908 This entry point is used by the routines at #R64582, #R64608, #R64652 and #R64690.
C 64908,1 L=column offset of the gate
C 64909,3 A=building column
C 64912,1 Add the offset
C 64913,1 Times 8...
C 64914,1 Second doubling
C 64915,1 Third doubling: A=column*8
C 64916,3 ...gives the drawing x coordinate
c 64919 Feature 12: a portcullis
D 64919 Draws one of three portcullis pictures (60942, #R60979 or 61016), chosen by the scenery flags.
C 64919,2 A=4: the offset
C 64921,3 Work out the position
C 64924,3 Convert it to a cell
C 64927,1 H=row
C 64928,1 L=column
C 64929,3 D=2 rows, E=2 columns
C 64932,3 A=scenery colour 2
C 64935,3 Colour the cells and clear them
C 64938,3 HL=64323
C 64941,1 Return to #R64323 to draw the sprite list
C 64942,3 A=scenery flags
C 64945,2 Bits 0 and 1: the style
C 64947,2 Is it 2?
C 64949,2 Jump if it is less
C 64951,2 Jump if it is 3
C 64953,3 Style 2: the list at #R60979
C 64956,1 Draw it
C 64957,3 Styles 0 and 1: the list at 60942
C 64960,1 Draw it
C 64961,3 Style 3: the list at 61016
C 64964,1 Draw it
c 64965 Feature 6: a shut cupboard
D 64965 A hall with a cupboard draws it shut (feature 6) when the player arrives. When the cupboard is opened or closed, line #LINK(BasicListing#l1980)(1980) sends the old state and then the new one. The cupboard pictures clear their area before drawing, so the second picture simply replaces the first.
C 64965,2 A=3: the offset
C 64967,3 Work out the position
C 64970,3 Convert it to a cell
C 64973,1 H=row
C 64974,1 L=column
C 64975,3 A=scenery colour 1
C 64978,3 D=2 rows, E=2 columns
C 64981,1 Save the cell
C 64982,3 Colour the cells and clear them
C 64985,3 Select OR mode
C 64988,1 Restore the cell
C 64989,3 D=2 rows, E=1 column
C 64992,3 A=scenery colour 2
C 64995,3 Colour the door
C 64998,3 HL=64323
C 65001,1 Return to #R64323 to draw the sprite list
C 65002,3 A=scenery flags
C 65005,2 Bits 0 and 1: the style
C 65007,2 Style 0?
C 65009,1 Style 1?
C 65010,2 Jump if so
C 65012,1 Style 2?
C 65013,2 Jump if so
C 65015,3 Style 3: the list at 60788
C 65018,1 Draw it
C 65019,3 Style 0: the list at #R60731
C 65022,1 Draw it
C 65023,3 Style 1: the list at 60750
C 65026,1 Draw it
C 65027,3 Style 2: the list at 60769
C 65030,1 Draw it
c 65031 Feature 5: an open cupboard
D 65031 See #R64965.
C 65031,2 A=3: the offset
C 65033,3 Work out the position
C 65036,3 Convert it to a cell
C 65039,1 H=row
C 65040,1 L=column
C 65041,3 D=2 rows, E=2 columns
C 65044,3 A=scenery colour 2
C 65047,3 Colour the cells and clear them
C 65050,3 Select OR mode
C 65053,3 HL=64323
C 65056,1 Return to #R64323 to draw the sprite list
C 65057,3 A=scenery flags
C 65060,2 Bits 0 and 1: the style
C 65062,2 Style 0?
C 65064,1 Style 1?
C 65065,2 Jump if so
C 65067,1 Style 2?
C 65068,2 Jump if so
C 65070,3 Style 3: the list at #R60891
C 65073,1 Draw it
C 65074,3 Style 0: the list at 60798
C 65077,1 Draw it
C 65078,3 Style 1: the list at 60826
C 65081,1 Draw it
C 65082,3 Style 2: the list at 60863
C 65085,1 Draw it
c 65086 Graphics command 14: build a character sprite
D 65086 Called by line #LINK(BasicListing#l6260)(6260) after a saved game has been loaded ("Please wait for characters to be re-created...").
C 65086,1 Point HL at the command number in x$
C 65087,2 Change it to 9 (arm down), which the code at #R63320 reads from x$
C 65089,1 Point HL at g
C 65090,1 B=character number
C 65091,1 Point HL at the next character
C 65092,3 Return to BASIC if the number is 64 or more
C 65095,3 Find the character record and sprite definition
C 65098,3 HL=address of the character record
C 65101,1 Move to the second byte
C 65102,1 Point HL at the third byte
C 65103,2 No first-list sprites shown yet
C 65105,4 Point IX at the graphics command flags
C 65109,4 Flag 1: do not draw the character
C 65113,3 Put the arm down and set up the sprites (in #R63291)
t 65116 Author credit
D 65116 The text "Jas.Learmont" just before the interrupt routine.
T 65116,12,12
B 65128,1,1
c 65129 Interrupt routine
D 65129 Interrupt mode 2 with I=9 reads the vector #R65129 from ROM addresses 2559 and 2560. The byte at #R65129 is 255 (the second byte of the JR instruction at #R65128). So the interrupt starts with RST 56, the standard ROM interrupt routine, which scans the keyboard and returns to #R65130. The rest of the routine saves the print system variables and flashes the cursor every 16 frames. Unless a command is waiting, it passes a new keypress to the line editor (#R54571). It then redraws the input line and restores the system variables.
C 65129,1 Call the ROM interrupt routine (keyboard scan and frame counter)
C 65130,1 Disable interrupts again (the ROM routine enabled them)
C 65131,1 Save AF
C 65132,1 Switch to AF'
C 65133,1 Save AF'
C 65134,1 Save the main BC
C 65135,1 Save the main DE
C 65136,1 Save the main HL
C 65137,2 Save the index register
C 65139,1 Switch to the alternate registers
C 65140,1 Save BC'
C 65141,1 Save the alternate DE
C 65142,1 Save the alternate HL
C 65143,3 A=ATTR-T
C 65146,3 Keep ATTR-T
C 65149,3 A=MASK-T
C 65152,3 Keep MASK-T
C 65155,3 A=P-FLAG
C 65158,3 Keep P-FLAG
C 65161,3 HL=CURCHL
C 65164,3 Keep CURCHL
C 65167,3 HL=RAMTOP
C 65170,3 Keep RAMTOP
C 65173,3 HL=FLAGS2 and DF-SZ
C 65176,3 Keep FLAGS2 and DF-SZ
C 65179,3 HL=COORDS
C 65182,3 Keep COORDS
C 65185,3 A=low byte of FRAMES
C 65188,2 Is it a multiple of 16?
C 65190,2 Jump if not
C 65192,3 Save FLAGS
C 65195,1 Keep FLAGS
C 65196,3 Flip bit 6 of the line editor flags (cursor on or off)
C 65199,2 Flip the cursor bit
C 65201,3 Store the new cursor state in the line editor flags
C 65204,3 Draw or remove the cursor
C 65207,1 Restore FLAGS
C 65208,3 Put FLAGS back
C 65211,4 Has a new key been pressed (bit 5 of FLAGS)?
C 65215,2 Jump if not
C 65217,3 A=input flags (fad)
C 65220,2 Is a command already waiting for the BASIC program?
C 65222,2 Ignore the key if so
C 65224,3 A=the key code (LAST-K)
C 65227,3 Pass it to the line editor
C 65230,1 Disable interrupts again
C 65231,4 Does the input line need to be redrawn (bit 5 of FLAGS)?
C 65235,2 Jump if not
C 65237,4 C=cursor position, B=line length
C 65241,3 Point HL at the input line
C 65244,1 Push the address and length of the text for #R54477
C 65245,1 Push the cursor position and line length
C 65246,2 B=2: line 2 of the lower screen
C 65248,3 Redraw the input line
C 65251,1 Drop the parameters
C 65252,1 Drop the line address
C 65253,3 A=saved ATTR-T
C 65256,3 Put ATTR-T back
C 65259,3 A=saved MASK-T
C 65262,3 Put MASK-T back
C 65265,3 A=saved P-FLAG
C 65268,3 Put P-FLAG back
C 65271,3 HL=saved CURCHL
C 65274,3 Put CURCHL back
C 65277,3 HL=saved RAMTOP
C 65280,3 Put RAMTOP back
C 65283,3 HL=saved FLAGS2 and DF-SZ
C 65286,3 Put FLAGS2 and DF-SZ back
C 65289,3 HL=saved COORDS
C 65292,3 Put COORDS back
C 65295,1 Restore HL'
C 65296,1 Restore DE'
C 65297,1 Restore BC'
C 65298,1 Switch back to the main registers
C 65299,2 Restore the index register
C 65301,1 Restore the main HL
C 65302,1 Restore the main DE
C 65303,1 Restore the main BC
C 65304,1 Restore the alternate AF
C 65305,1 Switch back to AF
C 65306,1 Restore AF
C 65307,4 Clear the "new key" flag
C 65311,1 Enable interrupts
C 65312,1 Return to the interrupted code
b 65313 Unused memory and the UDG area
D 65313 Zeros and leftover bytes up to the end of memory, including the user-defined graphics area from 65368. The game does not use UDGs.
B 65313,223,16*13,15
