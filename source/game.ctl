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
B 23755,4 Line number 1 and length 99
B 23759,1 REM token
c 23760 Scroll the text window buffer
D 23760 Called by RANDOMIZE USR 23760 at line 5010 before a new line of text is stored. Copies characters 33-640 of n$ down by 32 characters, so the oldest line is lost and the last line is free for the new text. (n$ is the 20-line text window buffer, the first variable in the variables area.)
  23760 HL=VARS, the start of the variables area
  23763 n$ is the first variable; its text starts 6 bytes in
  23766 HL=address of n$(1)
  23767 DE=address of n$(1)
  23768 DE=address of n$(1)
  23769 BC=32: one line of the text window
  23772 HL=address of n$(33)
  23773 BC=608 characters (19 lines of 32)
  23776 Move text rows 2-20 up into rows 1-19
  23778 Return to BASIC
b 23779 Padding in the REM line
D 23779 Thirteen "x" characters.
T 23779,13
c 23792 Save the game position
D 23792 Called by RANDOMIZE USR 23792 at line 6050 ("save"). Saves the first 6378 bytes of the variables area to tape as a headerless block. While the ROM save routine runs, the low byte of the error return address on the machine stack is changed to 37. The address then points to 55845 instead of the error handler at #R55868. It is put back afterwards. See #LINK(Bugs#breaksave)(BREAK during save or load).
  23792 HL=address of the error return address on the stack
  23795 DE=the error return address (normally #R55868)
  23796 Point HL at the high byte
  23797 D=high byte
  23798 Point HL at the low byte
  23799 Change its low byte to 37 (see the bug note in the description)
  23801 Keep the original address at 65530
  23805 A=255: a data block (no header)
  23807 IX=VARS: save from the start of the variables
  23811 DE=6378 bytes
  23814 Save the block with the ROM SA-BYTES routine
  23817 Restore the error return address and return
c 23819 Load a saved game position
D 23819 Called by RANDOMIZE USR 23819 at line 6255 ("load"). Loads 6378 bytes into the variables area, the reverse of #R23792, with the same change to the error return address.
  23819 HL=address of the error return address on the stack
  23822 DE=the error return address (normally #R55868)
  23823 Point HL at the high byte
  23824 D=high byte
  23825 Point HL at the low byte
  23826 Change its low byte to 37, as in #R23792
  23828 Keep the original address at 65530
  23832 Set the carry flag: LOAD rather than VERIFY
  23833 A=255: a data block (no header)
  23835 IX=VARS: load over the variables
  23839 DE=6378 bytes
  23842 Load the block with the ROM LD-BYTES routine
  23845 Pick up the original error return address
  23849 HL=address of the error return address on the stack
  23852 Put the original address back
  23853 Point HL at the high byte
  23854 Put the high byte back
  23855 Return to BASIC
b 23856 End of the REM line
D 23856 Two leftover bytes and the ENTER character that ends line 1.
B 23856,2
b 23858 BASIC line 10
D 23858 #HTML[<code>10 REM LEGEND © 1983 021083</code>]
D 23858 A credit: LEGEND, 1983, and what may be a date (021083).
B 23858,4 Line number 10 and length 22
B 23862,22,16
b 23884 BASIC line 15
D 23884 #HTML[<code>15 LET x$=STR$ USR gi: RETURN </code>]
D 23884 The graphics subroutine (gx): x$ holds a graphics command, which the machine code at gi (#R63407) carries out. See the #LINK(GraphicsCommands)(graphics commands page).
B 23884,4 Line number 15 and length 11
B 23888,11,16
b 23899 BASIC line 30
D 23899 #HTML[<code>30 DEF FN w$(n)=d$(n,z TO CODE d$(n)+l): DEF FN n$(x,y)=CHR$ (x*l6+y): DEF FN d$(x)=VAL$ &quot;CHR$ INT (x/256)+CHR$ (x-INT (x/256)*256)&quot;: DEF FN u(x$)=INT (CODE x$/l6): DEF FN n(x$)=CODE x$-(INT (CODE x$/l6))*l6</code>]
D 23899 Lines 30-64 define the functions used throughout the program. FN w$ gives a word from d$, FN t$ a name with "the", and FN a$ a name with "a", "an" or "some". The others read the fields of the character records c$, the object properties p$ and the map m$.
B 23899,4 Line number 30 and length 160
B 23903,160,16
b 24063 BASIC line 32
D 24063 #HTML[<code>32 DEF FN t$(x)=(&quot;the &quot; AND (d$(x,z)&gt;&quot;Z&quot; AND x&gt;lc AND x&lt;&gt;mt))+((STR$ ca+&quot; &quot;) AND x=mt)+FN w$(x)+(&quot;s&quot; AND x=mt)</code>]
D 24063 FN t$(x): the word for x with "the" in front when x is an object whose word starts with a lower-case letter. For money (mt), the word is the amount ca, a space, and "crown" with "s" added.
B 24063,4 Line number 32 and length 81
B 24067,81,16
b 24148 BASIC line 35
D 24148 #HTML[<code>35 DEF FN a$(x$)=(&quot;some&quot; AND (x$=&quot;food&quot; OR x$=&quot;wine&quot; OR x$=&quot;lightning&quot;))+(&quot;a&quot; AND (x$&lt;&gt;&quot;food&quot; AND x$&lt;&gt;&quot;wine&quot; AND x$&lt;&gt;&quot;lightning&quot; AND x$&gt;&quot;Z&quot; AND x$&lt;&gt;&quot;you&quot;))+(&quot;n&quot; AND (x$(l)=&quot;a&quot; OR x$(l)=&quot;e&quot; OR x$(l)=&quot;i&quot; OR x$(l)=&quot;o&quot;))+(&quot; &quot; AND (x$&gt;&quot;Z&quot; AND x$&lt;&gt;&quot;you&quot;))+x$</code>]
D 24148 FN a$(x$): the word with "a", "an" or "some" in front ("some" for food, wine and lightning).
B 24148,4 Line number 35 and length 194
B 24152,194,16
b 24346 BASIC line 36
D 24346 #HTML[<code>36 DEF FN b$(n)=FN a$(FN w$(n))</code>]
D 24346 FN b$(n): the name of object or character n with an indefinite article.
B 24346,4 Line number 36 and length 25
B 24350,25,16
b 24375 BASIC line 37
D 24375 #HTML[<code>37 DEF FN h$(n)=FN w$(n)+(&quot; have&quot; AND n=l)+(&quot; has&quot; AND n&gt;l): DEF FN i$(n)=FN w$(n)+(&quot; are&quot; AND n=l)+(&quot; is&quot; AND n&gt;l)</code>]
D 24375 FN h$(n) and FN i$(n): the name of n followed by "have" or "has", and by "are" or "is" (the player takes the plural form).
B 24375,4 Line number 37 and length 92
B 24379,92,16
b 24471 BASIC line 38
D 24471 #HTML[<code>38 DEF FN a(n,t)=CODE c$(n,l)=t OR CODE c$(n,z)=t OR CODE c$(n,k3)=t OR CODE c$(n,k4)=t OR CODE c$(n,k5)=t OR CODE c$(n,k6)=t OR CODE c$(n,k7)=t OR CODE c$(n,k8)=t OR CODE c$(n,k9)=t OR CODE c$(n,l0)=t OR CODE c$(n,l1)=t OR CODE c$(n,l2)=t</code>]
D 24471 FN a is true if character n holds object t in any of its carrying slots.
B 24471,4 Line number 38 and length 162
B 24475,162,16
b 24637 BASIC line 39
D 24637 #HTML[<code>39 DEF FN v(h,t)=m$(h,k6)=CHR$ t OR m$(h,k8)=CHR$ t OR m$(h,l0)=CHR$ t OR m$(h,l2)=CHR$ t OR m$(h,l4)=CHR$ t OR m$(h,l6)=CHR$ t</code>]
D 24637 FN v is true if object t is on the floor of location h.
B 24637,4 Line number 39 and length 92
B 24641,92,16
b 24733 BASIC line 42
D 24733 #HTML[<code>42 DEF FN r(x)=INT (RND*x)+l: DEF FN s(n)=CODE p$(n): DEF FN w(n)=CODE p$(n,z): DEF FN j(n)=CODE p$(n,k3): DEF FN t(n)=FN s(n): DEF FN l(n)=CODE c$(n,l3): DEF FN x(n)=CODE c$(n,l4)</code>]
D 24733 FN r(x) is a random whole number from 1 to x. FN s, FN w and FN j read the first, second and third fields of a p$ record, and FN t calls FN s. FN l reads the location field of a character record, and FN x its position on the screen. FN t is never called, so FN s is never used.
B 24733,4 Line number 42 and length 145
B 24737,145,16
b 24882 BASIC line 50
D 24882 #HTML[<code>50 DEF FN m(n)=VAL &quot;CODE c$(n,15)*256+CODE c$(n,16)&quot;: DEF FN g(n)=FN u(c$(n,l7)): DEF FN h(n)=FN n(c$(n,l7)): DEF FN y(n)=FN u(c$(n,l8)): DEF FN b(n)=FN n(c$(n,l8)): DEF FN i(n)=FN u(c$(n,l9)): DEF FN p(n)=FN n(c$(n,l9))</code>]
D 24882 FN m(n) is the money held by character n (a two-byte number in fields 15 and 16 of its record). The other functions on this line read further fields of the character record.
B 24882,4 Line number 50 and length 189
B 24886,189,16
b 25075 BASIC line 57
D 25075 #HTML[<code>57 DEF FN q(h)=VAL &quot;CODE m$(h,4)*256+CODE m$(h,5)&quot;</code>]
D 25075 FN q(h): the amount of money on the floor of location h.
B 25075,4 Line number 57 and length 37
B 25079,37,16
b 25116 BASIC line 59
D 25116 #HTML[<code>59 DEF FN o()=NOT b OR im OR so OR c OR ex: DEF FN f(x,y)=ABS (FN g(x)-FN g(y))/co: DEF FN z()=b OR im OR so OR c OR ex</code>]
D 25116 FN o is true when the object is missing, or when an instrument, source, recipient or exchange item is present. FN z is true when any of those parts, or the object, is present. FN f is the difference between the high nibbles of field 17 of characters x and y, divided by co.
B 25116,4 Line number 59 and length 75
B 25120,75,16
b 25195 BASIC line 62
D 25195 #HTML[<code>62 DEF FN k(n)=CODE c$(n,z0)</code>]
D 25195 FN k(n): the strength of character n.
B 25195,4 Line number 62 and length 22
B 25199,22,16
b 25221 BASIC line 63
D 25221 #HTML[<code>63 DEF FN s$(n)=CHR$ (FN y(n)*l6+l5)</code>]
D 25221 FN s$(n): a one-character string built from the high nibble of field 18 of the record, times 16, plus 15.
B 25221,4 Line number 63 and length 28
B 25225,28,16
b 25253 BASIC line 64
D 25253 #HTML[<code>64 DEF FN v$(n,x$)=FN w$(n)+&quot; &quot;+x$+(&quot;e&quot; AND (x$=&quot;go&quot; AND n&gt;l))+(&quot;s&quot; AND n&gt;l)</code>]
D 25253 FN v$ gives the name of n and the verb x$, with "es" added to "go" and "s" to any verb when n is not the player.
B 25253,4 Line number 64 and length 66
B 25257,66,16
b 25323 BASIC line 100
D 25323 #HTML[<code>100 LET e=USR syntad: POKE fad,o: LET sc=PEEK (rad+l0): IF sc THEN LET n=l: GO TO VAL &quot;sc*50-700&quot;</code>]
D 25323 The parser (synt): USR syntad (#R53363) sorts the typed words into the parser results, and a special command (class 7 word) such as "save" or "list" goes to line sc*50-700.
B 25323,4 Line number 100 and length 55
B 25327,55,16
b 25382 BASIC line 110
D 25382 #HTML[<code>110 IF NOT e THEN LET s=PEEK rad: LET v=PEEK (rad+l): LET b=PEEK (rad+z): LET im=PEEK (rad+k3): LET so=PEEK (rad+k4): LET c=PEEK (rad+k5): LET ex=PEEK (rad+k6): LET ca=PEEK (rad+k8)+256*PEEK (rad+k9): LET e=s=b OR s=c OR s=so: IF NOT e THEN RETURN </code>]
D 25382 Copies the parser results into s (subject), v (verb), b (object), im (instrument), so (source), c (recipient), ex (item exchanged) and ca (number).
B 25382,4 Line number 110 and length 147
B 25386,147,16
b 25533 BASIC line 115
D 25533 #HTML[<code>115 IF e&lt;&gt;k4 THEN LET x$=&quot;what?&quot;: GO TO pr</code>]
D 25533 Any error other than 4 prints "what?".
B 25533,4 Line number 115 and length 22
B 25537,22,16
b 25559 BASIC line 120
D 25559 #HTML[<code>120 LET n=VAL &quot;23&quot;: LET x$=&quot;Mary is not amused...&quot;: GO SUB pr: LET g=n: LET x=FN x(n): LET y=FN x(l): LET d=x&lt;y: LET x2=y-d+NOT d: IF h&lt;&gt;FN l(n) THEN GO SUB efi: LET x2=y-d+NOT d: LET y=o: GO SUB gp</code>]
D 25559 Error 4 from the parser means a rude word: Mary arrives and is not amused.
B 25559,4 Line number 120 and length 116
B 25563,116,16
b 25679 BASIC line 122
D 25679 #HTML[<code>122 LET y=o: LET x1=x: GO SUB gm: LET x=x2: GO SUB garmo: BEEP l/l0,-l0: GO SUB garmd: LET t=x: LET g=l: LET x=FN x(l): GO SUB gemb: LET x2=x1: LET x1=t: LET g=n: GO SUB gm: LET d=NOT d: IF h&lt;&gt;FN l(n) THEN LET x=x2: GO SUB gp</code>]
D 25679 The "not amused" scene: the player is moved (gm), an arm is raised and lowered (garmo, garmd) with a beep, the embarrassment effect (gemb) is drawn and the player is then moved again.
B 25679,4 Line number 122 and length 117
B 25683,117,16
b 25800 BASIC line 125
D 25800 #HTML[<code>125 RETURN </code>]
D 25800 End of the subroutine.
B 25800,4 Line number 125 and length 2
B 25804,2,16
b 25806 BASIC line 200
D 25806 #HTML[<code>200 LET e=o: IF iv OR s=ll THEN LET iv=l: RETURN </code>]
D 25806 A character asks another to do something (rf).
B 25806,4 Line number 200 and length 22
B 25810,22,16
b 25832 BASIC line 210
D 25832 #HTML[<code>210 LET n1=s: LET s=ll: LET x$=&quot;ask&quot;+(&quot;s&quot; AND s&gt;l)+&quot; &quot;+FN w$(n1): GO SUB rp2: LET s=n1: LET iv=l: PAUSE ww: IF RND&lt;l/k3 OR (ll=l AND (s=la AND RND&gt;l/k8)) OR FN f(ll,s)-FN h(ll)/z&gt;z THEN LET la=s: GO SUB rp2-k5: LET m=k4: GO TO csa</code>]
D 25832 The character asks another to act: "ask" or "asks" and the other character's name are printed (rp2). After a pause, the request is refused if a random test fails, if the player repeats a request to the same character, or if the difference between the two characters is too big. A refusal sets la, prints the refusal (rp2-5) and ends through csa with m=k4.
B 25832,4 Line number 210 and length 139
B 25836,139,16
b 25975 BASIC line 215
D 25975 #HTML[<code>215 LET la=s: RETURN </code>]
D 25975 The character that was asked is remembered in la.
B 25975,4 Line number 215 and length 8
B 25979,8,16
b 25987 BASIC line 600
D 25987 #HTML[<code>600 LET e=o: LET g=n: LET x1=FN x(g): FOR j=x1 TO l STEP -l: IF CODE g$(l,j) THEN NEXT j: LET e=l: RETURN </code>]
D 25987 Lines 600-630 move a character one step left or right; "l" and "r" come here through lines 5900 and 5950.
B 25987,4 Line number 600 and length 51
B 25991,51,16
b 26042 BASIC line 610
D 26042 #HTML[<code>610 LET x2=j-l: LET y=o: LET c$(g,l4)=CHR$ x2: GO TO gm</code>]
D 26042 Sets the new position (j-1) in the character record and redraws the character with gm.
B 26042,4 Line number 610 and length 31
B 26046,31,16
b 26077 BASIC line 620
D 26077 #HTML[<code>620 LET e=o: LET g=n: LET x1=FN x(g): FOR j=x1+z TO ww: IF CODE g$(l,j) THEN NEXT j: LET e=l: RETURN </code>]
D 26077 Looks for a free place to the right of the character, failing with e=1 if there is none.
B 26077,4 Line number 620 and length 51
B 26081,51,16
b 26132 BASIC line 630
D 26132 #HTML[<code>630 GO TO VAL &quot;610&quot;</code>]
D 26132 Jumps to line 610.
B 26132,4 Line number 630 and length 8
B 26136,8,16
b 26144 BASIC line 1055
D 26144 #HTML[<code>1055 IF c AND NOT t THEN LET t=c: LET b=t: LET c=o</code>]
D 26144 The verb "go" (code 101). Each verb is handled from line 50*v-4000 (see the #LINK(BasicCommands)(commands page)).
B 26144,4 Line number 1055 and length 21
B 26148,21,16
b 26169 BASIC line 1057
D 26169 #HTML[<code>1057 IF FN o() OR t&gt;ln THEN GO TO ver</code>]
D 26169 An extra part to the command, or a target above ln, gives the verb error.
B 26169,4 Line number 1057 and length 16
B 26173,16,16
b 26189 BASIC line 1060
D 26189 #HTML[<code>1060 LET c=t: LET b=o: IF t&lt;=lc THEN IF FN l(t)&lt;&gt;h THEN LET e=k6: GO TO de</code>]
D 26189 If the target is a character, that character must be in the same location, or error 6 results.
B 26189,4 Line number 1060 and length 35
B 26193,35,16
b 26228 BASIC line 1062
D 26228 #HTML[<code>1062 IF c&gt;=CODE &quot;(&quot; AND c&lt;=CODE &quot;/&quot; THEN LET c=c+CODE &quot;0&quot;: LET t=c</code>]
D 26228 Adds 48 to a target code in the range 40 to 47 (CODE "(" to CODE "/").
B 26228,4 Line number 1062 and length 30
B 26232,30,16
b 26262 BASIC line 1063
D 26262 #HTML[<code>1063 GO SUB rf: IF e THEN RETURN </code>]
D 26262 Calls rf, the request test (line 200: another character may refuse; the player never does), and returns if that failed.
B 26262,4 Line number 1063 and length 9
B 26266,9,16
b 26275 BASIC line 1065
D 26275 #HTML[<code>1065 IF t&lt;nn OR t&gt;nw THEN GO TO 1080</code>]
D 26275 Directions are the codes nn to nw; anything else is handled from line 1080.
B 26275,4 Line number 1065 and length 23
B 26279,23,16
b 26302 BASIC line 1067
D 26302 #HTML[<code>1067 LET dir=t: GO SUB cango: IF e THEN RETURN </code>]
D 26302 Checks that the way is open (cango, line 3860).
B 26302,4 Line number 1067 and length 19
B 26306,19,16
b 26325 BASIC line 1070
D 26325 #HTML[<code>1070 GO SUB mnex: IF e THEN RETURN </code>]
D 26325 Finds the next location (mnex).
B 26325,4 Line number 1070 and length 11
B 26329,11,16
b 26340 BASIC line 1077
D 26340 #HTML[<code>1077 GO SUB rep: IF s=l THEN LET ph=h: LET h=nx: GO SUB nloc: LET e=l: RETURN </code>]
D 26340 Moves the player to the next location if the player is the one moving; otherwise the character departs.
B 26340,4 Line number 1077 and length 35
B 26344,35,16
b 26379 BASIC line 1078
D 26379 #HTML[<code>1078 LET e=l: GO TO dep</code>]
D 26379 Another character departs towards the next location (dep).
B 26379,4 Line number 1078 and length 10
B 26383,10,16
b 26393 BASIC line 1080
D 26393 #HTML[<code>1080 LET x1=FN x(n): LET y=l: IF t&lt;=lc THEN LET x=FN x(t): GO TO 1086</code>]
D 26393 Walking towards a character or an object rather than a direction.
B 26393,4 Line number 1080 and length 42
B 26397,42,16
b 26439 BASIC line 1082
D 26439 #HTML[<code>1082 GO SUB mfi: IF e THEN RETURN </code>]
D 26439 Finds the nearest such object on the floor (mfi).
B 26439,4 Line number 1082 and length 10
B 26443,10,16
b 26453 BASIC line 1086
D 26453 #HTML[<code>1086 LET d1=x1&gt;x: LET d1=d1-NOT d1: LET x2=x+d1: LET p=CODE g$(l,x2+l): IF p=n OR NOT p THEN GO TO 1095</code>]
D 26453 Works out the step to take and the free place beside the target.
B 26453,4 Line number 1086 and length 64
B 26457,64,16
b 26521 BASIC line 1087
D 26521 #HTML[<code>1087 LET w=x2+l</code>]
D 26521 Starts the search for a free place just past the first step.
B 26521,4 Line number 1087 and length 8
B 26525,8,16
b 26533 BASIC line 1088
D 26533 #HTML[<code>1088 LET w=w+d1: IF w&lt;l OR w&gt;ww THEN LET d1=-d1: LET w=w+d1+d1</code>]
D 26533 Moves one place further; at either end of the row the direction is reversed.
B 26533,4 Line number 1088 and length 37
B 26537,37,16
b 26574 BASIC line 1089
D 26574 #HTML[<code>1089 IF CODE g$(l,w) THEN GO TO VAL &quot;1088&quot;</code>]
D 26574 Keeps going while a character stands in the place.
B 26574,4 Line number 1089 and length 19
B 26578,19,16
b 26597 BASIC line 1090
D 26597 #HTML[<code>1090 LET x2=w-l</code>]
D 26597 The free place found becomes the destination x2.
B 26597,4 Line number 1090 and length 8
B 26601,8,16
b 26609 BASIC line 1095
D 26609 #HTML[<code>1095 LET y=o: GO SUB gm: LET x=x2: GO TO mo</code>]
D 26609 Draws the move (gm) and updates the position.
B 26609,4 Line number 1095 and length 19
B 26613,19,16
b 26632 BASIC line 1102
D 26632 #HTML[<code>1102 IF s&gt;l THEN GO TO rp2-k5</code>]
D 26632 Only the player may offer: any other character is sent to the reply routine.
B 26632,4 Line number 1102 and length 13
B 26636,13,16
b 26649 BASIC line 1103
D 26649 #HTML[<code>1103 IF b&lt;=lc AND c&gt;lc THEN LET t=c: LET c=b: LET b=t</code>]
D 26649 Swaps the object and the recipient if they were typed in the other order.
B 26649,4 Line number 1103 and length 26
B 26653,26,16
b 26679 BASIC line 1104
D 26679 #HTML[<code>1104 IF im OR so THEN GO TO ver</code>]
D 26679 An instrument or a source is not valid with "offer".
B 26679,4 Line number 1104 and length 12
B 26683,12,16
b 26695 BASIC line 1105
D 26695 #HTML[<code>1105 LET pt=b: IF NOT neg THEN GO TO VAL &quot;1120&quot;</code>]
D 26695 The object typed is the offered item (pt). With no trade under way (neg=0), line 1120 starts one.
B 26695,4 Line number 1105 and length 21
B 26699,21,16
b 26720 BASIC line 1107
D 26720 #HTML[<code>1107 IF NOT b THEN GO TO ver</code>]
D 26720 Without an object the sentence is not understood.
B 26720,4 Line number 1107 and length 9
B 26724,9,16
b 26733 BASIC line 1109
D 26733 #HTML[<code>1109 IF c AND c&lt;&gt;ven THEN LET e=l: LET x$=&quot;You are dealing with &quot;+FN w$(ven)+&quot;, not &quot;+FN w$(c)+&quot;.&quot;: GO TO pr</code>]
D 26733 When a trade is already under way, the player must keep dealing with the same character.
B 26733,4 Line number 1109 and length 75
B 26737,75,16
b 26812 BASIC line 1110
D 26812 #HTML[<code>1110 IF ex AND ex&lt;&gt;vt THEN LET e=l: LET x$=&quot;You are trying to buy &quot;+FN t$(vt)+&quot;, not &quot;+FN t$(ex)+&quot;.&quot;: GO TO pr</code>]
D 26812 The player must also keep to the same item for the trade.
B 26812,4 Line number 1110 and length 77
B 26816,77,16
b 26893 BASIC line 1115
D 26893 #HTML[<code>1115 GO TO VAL &quot;1130&quot;</code>]
D 26893 A trade is already under way: jump to the price test at line 1130.
B 26893,4 Line number 1115 and length 9
B 26897,9,16
b 26906 BASIC line 1120
D 26906 #HTML[<code>1120 IF NOT c THEN GO TO ver</code>]
D 26906 Starting a new trade needs a recipient.
B 26906,4 Line number 1120 and length 9
B 26910,9,16
b 26919 BASIC line 1121
D 26919 #HTML[<code>1121 IF NOT ex THEN GO TO VAL &quot;1750&quot;</code>]
D 26919 Without an exchange item this is a plain gift, handled by the "give" code at line 1750.
B 26919,4 Line number 1121 and length 14
B 26923,14,16
b 26937 BASIC line 1122
D 26937 #HTML[<code>1122 LET ven=c: LET vt=ex: IF vt=mt THEN LET e=l: LET x$=&quot;You can&&#35;x27;t buy money.&quot;: GO TO pr</code>]
D 26937 Money cannot be bought.
B 26937,4 Line number 1122 and length 57
B 26941,57,16
b 26998 BASIC line 1126
D 26998 #HTML[<code>1126 IF ven&gt;lc OR vt&lt;=lc THEN LET x$=&quot;Don&&#35;x27;t be silly.&quot;: LET e=l: GO TO pr</code>]
D 26998 Only objects can be bought, from characters.
B 26998,4 Line number 1126 and length 45
B 27002,45,16
b 27047 BASIC line 1127
D 27047 #HTML[<code>1127 IF FN l(ven)&lt;&gt;h THEN LET t=ven: LET e=k6: GO TO de</code>]
D 27047 The seller must be in the same location.
B 27047,4 Line number 1127 and length 28
B 27051,28,16
b 27079 BASIC line 1128
D 27079 #HTML[<code>1128 IF NOT FN a(ven,vt) THEN LET n=ven: LET t=vt: LET e=k3: GO TO de</code>]
D 27079 The seller must hold the item.
B 27079,4 Line number 1128 and length 36
B 27083,36,16
b 27119 BASIC line 1129
D 27119 #HTML[<code>1129 LET la=ven: LET f=FN f(l,ven): LET vtv=FN j(vt)*(l+f/ww): IF RND*f&gt;k9 THEN LET e=l: LET neg=o: LET x$=FN w$(ven)+&quot; refuses to sell.&quot;: GO TO pr</code>]
D 27119 The price is the value of the item, raised by a factor that grows with f (see FN f). A random test can make the seller refuse, and a refusal is more likely when f is larger.
B 27119,4 Line number 1129 and length 99
B 27123,99,16
b 27222 BASIC line 1130
D 27222 #HTML[<code>1130 LET neg=l: LET ptv=o: IF pt THEN LET ptv=FN j(pt): IF pt=mt THEN LET ptv=ca</code>]
D 27222 Works out the value of what the player offered, using the amount when money is offered.
B 27222,4 Line number 1130 and length 45
B 27226,45,16
b 27271 BASIC line 1131
D 27271 #HTML[<code>1131 IF NOT pt THEN LET x$=&quot;You must offer something.&quot;: LET e=l: GO TO pr</code>]
D 27271 Nothing was offered.
B 27271,4 Line number 1131 and length 46
B 27275,46,16
b 27321 BASIC line 1132
D 27321 #HTML[<code>1132 IF ptv&lt;vtv THEN LET e=l: LET x$=FN w$(ven)+&quot; says: &quot;+FN t$(pt)+&quot; is not enough&quot;: GO TO np</code>]
D 27321 The offer is lower than the price, so the seller says it is not enough.
B 27321,4 Line number 1132 and length 66
B 27325,66,16
b 27391 BASIC line 1135
D 27391 #HTML[<code>1135 LET x$=FN w$(ven)+&quot; accepts.&quot;: LET neg=o: GO SUB pr: GO SUB v0: LET s=l: LET b=pt: LET c=ven: LET ca=ptv: LET v=CODE &quot;s&quot;: GO SUB dov: IF e THEN RETURN </code>]
D 27391 The offer is accepted: the offered item goes to the seller through verb 115 ("give").
B 27391,4 Line number 1135 and length 84
B 27395,84,16
b 27479 BASIC line 1140
D 27479 #HTML[<code>1140 LET v=CODE &quot;s&quot;: LET s=ven: LET b=vt: LET ca=vtv: LET c=l: GO SUB dov: IF e THEN LET ep=o: LET v=CODE &quot;s&quot;: LET s=ven: LET c=l: LET b=pt: LET ca=ptv: GO SUB dov: LET ep=l: RETURN </code>]
D 27479 The bought item goes to the player; if that fails the first transfer is reversed.
B 27479,4 Line number 1140 and length 95
B 27483,95,16
b 27578 BASIC line 1145
D 27578 #HTML[<code>1145 RETURN </code>]
D 27578 End of the subroutine.
B 27578,4 Line number 1145 and length 2
B 27582,2,16
b 27584 BASIC line 1201
D 27584 #HTML[<code>1201 LET v$=&quot;get&quot;: LET gr=gget</code>]
D 27584 The verbs "get" and "take" share this code; the graphics routine is gget.
B 27584,4 Line number 1201 and length 19
B 27588,19,16
b 27607 BASIC line 1202
D 27607 #HTML[<code>1202 IF so AND so=ct THEN IF NOT op THEN LET e=l: LET x$=FN t$(ct)+&quot; is shut&quot;: GO TO np</code>]
D 27607 A container that is shut cannot be reached.
B 27607,4 Line number 1202 and length 47
B 27611,47,16
b 27658 BASIC line 1203
D 27658 #HTML[<code>1203 IF so=ct THEN LET so=o</code>]
D 27658 The container is no longer the source.
B 27658,4 Line number 1203 and length 13
B 27662,13,16
b 27675 BASIC line 1204
D 27675 #HTML[<code>1204 IF FN o() THEN GO TO ver</code>]
D 27675 Wrong sentence structure gives the verb error.
B 27675,4 Line number 1204 and length 11
B 27679,11,16
b 27690 BASIC line 1205
D 27690 #HTML[<code>1205 IF t&lt;=lc THEN LET e=l7: GO TO de</code>]
D 27690 A character cannot be picked up.
B 27690,4 Line number 1205 and length 16
B 27694,16,16
b 27710 BASIC line 1206
D 27710 #HTML[<code>1206 GO SUB rf: IF e THEN RETURN </code>]
D 27710 Calls rf and returns if that failed.
B 27710,4 Line number 1206 and length 9
B 27714,9,16
b 27723 BASIC line 1209
D 27723 #HTML[<code>1209 IF t=mt THEN GO TO VAL &quot;1231&quot;</code>]
D 27723 Money is handled from line 1231.
B 27723,4 Line number 1209 and length 15
B 27727,15,16
b 27742 BASIC line 1210
D 27742 #HTML[<code>1210 GO SUB mfi: IF e THEN RETURN </code>]
D 27742 Finds the nearest such object (mfi).
B 27742,4 Line number 1210 and length 10
B 27746,10,16
b 27756 BASIC line 1212
D 27756 #HTML[<code>1212 LET n1=n: LET n=CODE g$(l,x+l): IF n AND n&lt;&gt;n1 THEN GO SUB VAL &quot;600&quot;: IF e THEN GO SUB VAL &quot;620&quot;</code>]
D 27756 If another character stands on the object, the character is pushed aside.
B 27756,4 Line number 1212 and length 47
B 27760,47,16
b 27807 BASIC line 1213
D 27807 #HTML[<code>1213 LET n=n1: LET g=n: LET w=x: LET x1=FN x(n): LET d1=(x1&lt;w)-(x1&gt;w): LET x2=w-d1: IF d&gt;l AND CODE g$(l,x2+l) THEN LET x2=w</code>]
D 27807 Works out where the player must stand to reach the object.
B 27807,4 Line number 1213 and length 76
B 27811,76,16
b 27887 BASIC line 1214
D 27887 #HTML[<code>1214 LET y=o: GO SUB gm: LET x=x2: GO SUB mo</code>]
D 27887 Draws the walk to the object.
B 27887,4 Line number 1214 and length 19
B 27891,19,16
b 27910 BASIC line 1216
D 27910 #HTML[<code>1216 IF x=w THEN GO TO VAL &quot;1240&quot;</code>]
D 27910 If the player is already at the object, goes to line 1240.
B 27910,4 Line number 1216 and length 14
B 27914,14,16
b 27928 BASIC line 1220
D 27928 #HTML[<code>1220 IF (x&lt;w)&lt;&gt;d(n) THEN GO SUB gturn</code>]
D 27928 Turns to face the object if needed.
B 27928,4 Line number 1220 and length 19
B 27932,19,16
b 27951 BASIC line 1222
D 27951 #HTML[<code>1222 LET x=w: IF in THEN LET x=con</code>]
D 27951 When the object is in a container, the position is that of the container.
B 27951,4 Line number 1222 and length 16
B 27955,16,16
b 27971 BASIC line 1225
D 27971 #HTML[<code>1225 GO SUB mget: IF v$=&quot;get&quot; THEN GO SUB bput: IF e THEN GO SUB mput: LET e=l: RETURN </code>]
D 27971 Takes the object off the floor (mget) and gives it to the player (bput), undoing the first step if that fails.
B 27971,4 Line number 1225 and length 38
B 27975,38,16
b 28013 BASIC line 1226
D 28013 #HTML[<code>1226 LET x=w: LET y=o: IF in THEN LET z$=g$(z,x+l): LET g=t: LET d=o: GO SUB gp</code>]
D 28013 Redraws object t at x.
B 28013,4 Line number 1226 and length 42
B 28017,42,16
b 28059 BASIC line 1227
D 28059 #HTML[<code>1227 LET x=x2: LET g=n: GO SUB gr: IF in THEN LET g$(z,w+l)=z$</code>]
D 28059 Carries out the graphics routine for the verb (gr).
B 28059,4 Line number 1227 and length 33
B 28063,33,16
b 28096 BASIC line 1228
D 28096 #HTML[<code>1228 RETURN </code>]
D 28096 End of the subroutine.
B 28096,4 Line number 1228 and length 2
B 28100,2,16
b 28102 BASIC line 1231
D 28102 #HTML[<code>1231 LET m=ca: GO SUB moms: IF e THEN RETURN </code>]
D 28102 Picks up money from the floor (moms) and adds it to the player (moba).
B 28102,4 Line number 1231 and length 17
B 28106,17,16
b 28123 BASIC line 1232
D 28123 #HTML[<code>1232 GO TO moba</code>]
D 28123 Gives the money to the player (moba).
B 28123,4 Line number 1232 and length 6
B 28127,6,16
b 28133 BASIC line 1240
D 28133 #HTML[<code>1240 IF in THEN LET x=con</code>]
D 28133 The player is already beside the object.
B 28133,4 Line number 1240 and length 11
B 28137,11,16
b 28148 BASIC line 1241
D 28148 #HTML[<code>1241 GO SUB mget: IF v$=&quot;get&quot; THEN GO SUB bput: IF e THEN GO SUB mput: LET e=l: RETURN </code>]
D 28148 Takes the object off the floor and gives it to the player.
B 28148,4 Line number 1241 and length 38
B 28152,38,16
b 28190 BASIC line 1242
D 28190 #HTML[<code>1242 LET x=w: LET y=o: LET g=t: IF in THEN LET z$=g$(z,x+l): LET g=t: LET d=o: GO SUB gp</code>]
D 28190 Redraws the player.
B 28190,4 Line number 1242 and length 47
B 28194,47,16
b 28241 BASIC line 1243
D 28241 #HTML[<code>1243 LET p=x+d(n)-NOT d(n): LET p=p+(p&lt;o)*ww: LET d=CODE g$(z,x+l,z): GO SUB gp: LET x$=CHR$ z+CHR$ g+CHR$ p+CHR$ o+CHR$ d: GO SUB gx</code>]
D 28241 Builds the graphics command for the player and draws it.
B 28241,4 Line number 1243 and length 73
B 28245,73,16
b 28318 BASIC line 1244
D 28318 #HTML[<code>1244 IF in THEN LET g$(z,x+l)=z$</code>]
D 28318 Restores the container contents.
B 28318,4 Line number 1244 and length 18
B 28322,18,16
b 28340 BASIC line 1247
D 28340 #HTML[<code>1247 IF v$=&quot;get&quot; THEN LET x$=CHR$ k7+CHR$ n+CHR$ t+CHR$ x+CHR$ o+CHR$ d: GO TO gx</code>]
D 28340 The graphics command for picking up (command 7).
B 28340,4 Line number 1247 and length 37
B 28344,37,16
b 28381 BASIC line 1249
D 28381 #HTML[<code>1249 LET x$=CHR$ (k6-(v$=&quot;eat&quot;))+CHR$ n+CHR$ x+CHR$ o+CHR$ d: GO TO gx</code>]
D 28381 The graphics command for eating (5) or drinking (6).
B 28381,4 Line number 1249 and length 37
B 28385,37,16
b 28422 BASIC line 1351
D 28422 #HTML[<code>1351 IF NOT b OR so OR c OR ex THEN GO TO ver</code>]
D 28422 The fight verbs "hit", "attack" and "kill" share this code: only a character can be the target.
B 28422,4 Line number 1351 and length 17
B 28426,17,16
b 28443 BASIC line 1352
D 28443 #HTML[<code>1352 IF b&gt;lc THEN GO TO ver</code>]
D 28443 The target must be a character.
B 28443,4 Line number 1352 and length 11
B 28447,11,16
b 28458 BASIC line 1353
D 28458 #HTML[<code>1353 IF FN l(b)&lt;&gt;h THEN LET t=b: LET e=k6: GO TO de</code>]
D 28458 The target must be in the same location.
B 28458,4 Line number 1353 and length 24
B 28462,24,16
b 28486 BASIC line 1354
D 28486 #HTML[<code>1354 IF im THEN IF NOT FN a(n,im) THEN LET t=im: LET e=k3: GO TO de</code>]
D 28486 An instrument that the attacker does not hold gives error 3.
B 28486,4 Line number 1354 and length 31
B 28490,31,16
b 28521 BASIC line 1355
D 28521 #HTML[<code>1355 LET v=CODE &quot;j&quot;: GO SUB rf: IF e THEN RETURN </code>]
D 28521 Calls rf and returns if that failed.
B 28521,4 Line number 1355 and length 17
B 28525,17,16
b 28542 BASIC line 1356
D 28542 #HTML[<code>1356 IF ll=l THEN GO SUB rep: IF RND&lt;l/z THEN LET d=FN g(b)&lt;k8: LET d=d-NOT d: LET x=d*l6+CODE c$(s,l7): IF x AND x&lt;CODE &quot; COPY &quot; THEN LET c$(s,l7)=CHR$ x</code>]
D 28542 When the attacker is the player (ll=1), the action is announced (rep prints the sentence, such as "You attack Loki."). Then, by a random chance, the high nibble of field 17 of the attacker's record moves by one: up if FN g(b) is below k8, and down otherwise.
B 28542,4 Line number 1356 and length 79
B 28546,79,16
b 28625 BASIC line 1360
D 28625 #HTML[<code>1360 LET a$=&quot;&quot;: GO SUB gap: IF NOT CODE c$(s) OR NOT CODE c$(b) OR p$(s)&gt;&quot;9&quot; OR p$(b)&gt;&quot;9&quot; THEN GO SUB VAL &quot;4600&quot;</code>]
D 28625 Prepares the fight with gap, which puts the two fighters two places apart, facing each other. The attacker then steps next to the defender (line 4600) if either fighter has an empty weapon slot (a zero first byte in its c$ record) or a p$ record above "9" (Gore, Raven, Nidhog and Nasher). The step changes only the picture.
B 28625,4 Line number 1360 and length 58
B 28629,58,16
b 28687 BASIC line 1362
D 28687 #HTML[<code>1362 LET y$=&quot;(w&gt;o)*40+(w&gt;66)*40&quot;: LET w=im: LET sa=FN k(s)+VAL y$: LET w=CODE c$(b): LET sd=FN k(b)+VAL y$: LET x=b: LET y=o: IF sa&lt;sd THEN LET x=s</code>]
D 28687 The attack strength sa and the defence strength sd are each the strength of the character, plus 40 if w is not 0, and another 40 if w is above 66. For the attacker, w is the instrument. For the defender, it is the first byte of its record.
B 28687,4 Line number 1362 and length 91
B 28691,91,16
b 28782 BASIC line 1363
D 28782 #HTML[<code>1363 IF CODE c$(x,z) THEN LET y=y+ww</code>]
D 28782 The weaker side (x) gets y increased by ww when the second byte of its record is not 0.
B 28782,4 Line number 1363 and length 18
B 28786,18,16
b 28804 BASIC line 1364
D 28804 #HTML[<code>1364 IF CODE c$(x,k3) THEN LET y=y+ww+ww</code>]
D 28804 It gets a further 2*ww when the third byte of its record is not 0.
B 28804,4 Line number 1364 and length 22
B 28808,22,16
b 28830 BASIC line 1365
D 28830 #HTML[<code>1365 IF NOT CODE c$(x) THEN GO TO VAL &quot;1368&quot;</code>]
D 28830 A zero first byte skips the bonus.
B 28830,4 Line number 1365 and length 18
B 28834,18,16
b 28852 BASIC line 1366
D 28852 #HTML[<code>1366 IF x=s THEN LET sa=sa+y</code>]
D 28852 The attacker adds the bonus to its attack strength.
B 28852,4 Line number 1366 and length 14
B 28856,14,16
b 28870 BASIC line 1367
D 28870 #HTML[<code>1367 IF x=b THEN LET sd=sd+y</code>]
D 28870 The defender adds the bonus to its defending strength.
B 28870,4 Line number 1367 and length 14
B 28874,14,16
b 28888 BASIC line 1370
D 28888 #HTML[<code>1370 FOR r=l TO z+(RND&gt;l/z): LET n=s: GO SUB VAL &quot;1380&quot;: LET n=b: GO SUB VAL &quot;1380&quot;: NEXT r: LET w=s: LET d=b: IF sa&lt;sd THEN LET w=d: LET d=s</code>]
D 28888 Draws one or two rounds of blows (line 1380) for each fighter, chosen at random. The winner is then w and the loser d.
B 28888,4 Line number 1370 and length 73
B 28892,73,16
b 28965 BASIC line 1372
D 28965 #HTML[<code>1372 LET m=ABS (sa-sd): IF m&lt;z0 THEN LET m=ww: LET n=w: GO SUB css: LET n=d: GO SUB css: LET x$=&quot;The fight is drawn.&quot;: LET s=n: GO SUB pr: GO SUB gturn: GO SUB VAL &quot;4600&quot;: GO SUB VAL &quot;4600&quot;: LET e=l: RETURN </code>]
D 28965 If sa and sd differ by less than z0, the fight is drawn: both lose ww strength and "The fight is drawn." is printed.
B 28965,4 Line number 1372 and length 111
B 28969,111,16
b 29080 BASIC line 1374
D 29080 #HTML[<code>1374 IF d&gt;l AND m&lt;ww+ww THEN LET n=w: LET m=ww: GO SUB css: LET n=d: LET m=ww+ww: GO SUB css: LET x$=FN v$(w,&quot;defeat&quot;)+&quot; &quot;+FN w$(d): GO SUB np: LET e=l: GO TO VAL &quot;4110&quot;</code>]
D 29080 When the loser is not the player and the difference is small, the winner loses ww and the loser loses twice ww. The message says that the winner defeats the loser, and the loser is sent away (line 4110).
B 29080,4 Line number 1374 and length 97
B 29084,97,16
b 29181 BASIC line 1376
D 29181 #HTML[<code>1376 LET m=ww: LET n=w: GO SUB css: LET n=d: LET x$=FN v$(w,&quot;kill&quot;)+&quot; &quot;+FN w$(d): GO SUB np: LET e=l: GO TO VAL &quot;5615&quot;</code>]
D 29181 Otherwise the winner loses ww, the message says that the winner kills the loser, and the loser dies (line 5615).
B 29181,4 Line number 1376 and length 68
B 29185,68,16
b 29253 BASIC line 1380
D 29253 #HTML[<code>1380 LET x=FN x(n): LET g=n: LET x$=CHR$ l1+CHR$ g+CHR$ FN r(k3)+CHR$ x: GO SUB gx: LET y$=CHR$ z+CHR$ n+CHR$ x+CHR$ o+CHR$ d(n): LET x$=y$: GO SUB gx: LET x1=x: LET x=x+d(n)-NOT d(n): LET y$(k3)=CHR$ x: LET x$=y$: GO SUB gx: GO SUB garmd: BEEP .01,o: GO SUB garmo: LET x$=y$: GO SUB gx: LET x=x1: LET y$(k3)=CHR$ x: LET x$=y$: GO SUB gx</code>]
D 29253 Draws one blow of the fight with graphics command 11.
B 29253,4 Line number 1380 and length 183
B 29257,183,16
b 29440 BASIC line 1390
D 29440 #HTML[<code>1390 RETURN </code>]
D 29440 End of the subroutine.
B 29440,4 Line number 1390 and length 2
B 29444,2,16
b 29446 BASIC line 1402
D 29446 #HTML[<code>1402 IF FN o() THEN GO TO ver</code>]
D 29446 Verb "drop": the sentence must have only an object.
B 29446,4 Line number 1402 and length 11
B 29450,11,16
b 29461 BASIC line 1403
D 29461 #HTML[<code>1403 GO SUB rf: IF e THEN RETURN </code>]
D 29461 Calls rf and returns if that failed.
B 29461,4 Line number 1403 and length 9
B 29465,9,16
b 29474 BASIC line 1405
D 29474 #HTML[<code>1405 IF t=mt THEN GO TO VAL &quot;1430&quot;</code>]
D 29474 Money is handled from line 1430.
B 29474,4 Line number 1405 and length 15
B 29478,15,16
b 29493 BASIC line 1410
D 29493 #HTML[<code>1410 GO SUB bget: IF e THEN RETURN </code>]
D 29493 Takes the object from the character (bget).
B 29493,4 Line number 1410 and length 11
B 29497,11,16
b 29508 BASIC line 1411
D 29508 #HTML[<code>1411 LET y=o</code>]
D 29508 The y position is the ground.
B 29508,4 Line number 1411 and length 5
B 29512,5,16
b 29517 BASIC line 1412
D 29517 #HTML[<code>1412 LET d1=d(n)-NOT d(n): LET w=FN x(n)+d1: IF w&lt;l OR w&gt;ww-z THEN GO SUB gturn: GO TO VAL &quot;1412&quot;</code>]
D 29517 Works out the place in front of the character. A place too near the edge makes the character turn (gturn) and try again.
B 29517,4 Line number 1412 and length 55
B 29521,55,16
b 29576 BASIC line 1413
D 29576 #HTML[<code>1413 IF NOT CODE g$(z,w+l) THEN GO TO VAL &quot;1418&quot;</code>]
D 29576 If that place holds no object, it is used (line 1418).
B 29576,4 Line number 1413 and length 22
B 29580,22,16
b 29602 BASIC line 1414
D 29602 #HTML[<code>1414 LET w=w+l</code>]
D 29602 Otherwise the search moves along the floor.
B 29602,4 Line number 1414 and length 7
B 29606,7,16
b 29613 BASIC line 1415
D 29613 #HTML[<code>1415 LET w=w+d1: IF w&lt;l OR w&gt;ww THEN LET d1=-d1: LET w=w+d1+d1</code>]
D 29613 Moves along the floor, bouncing off the ends.
B 29613,4 Line number 1415 and length 37
B 29617,37,16
b 29654 BASIC line 1416
D 29654 #HTML[<code>1416 IF CODE g$(z,w) OR CODE g$(l,w-d1) THEN GO TO VAL &quot;1415&quot;</code>]
D 29654 Skips places that already hold an object or a character.
B 29654,4 Line number 1416 and length 31
B 29658,31,16
b 29689 BASIC line 1417
D 29689 #HTML[<code>1417 LET w=w-l: LET x1=FN x(n): LET x2=w-d1: GO SUB gm: LET x=x2: GO SUB mo</code>]
D 29689 Walks the character to the place beside the free one.
B 29689,4 Line number 1417 and length 40
B 29693,40,16
b 29733 BASIC line 1418
D 29733 #HTML[<code>1418 LET x=FN x(n): LET d=d(n): GO SUB gdrop: LET x=w: GO TO mput</code>]
D 29733 Draws the drop (gdrop) and places the object on the floor (mput).
B 29733,4 Line number 1418 and length 35
B 29737,35,16
b 29772 BASIC line 1430
D 29772 #HTML[<code>1430 LET m=ca: GO SUB mobs: IF e THEN RETURN </code>]
D 29772 Puts money on the floor (mobs takes it from the character).
B 29772,4 Line number 1430 and length 17
B 29776,17,16
b 29793 BASIC line 1435
D 29793 #HTML[<code>1435 GO TO moma</code>]
D 29793 Adds the money to the floor (moma).
B 29793,4 Line number 1435 and length 6
B 29797,6,16
b 29803 BASIC line 1452
D 29803 #HTML[<code>1452 GO SUB VAL &quot;1455&quot;: IF NOT e AND c&lt;=lc THEN LET v=CODE &quot;j&quot;: LET b=s: LET s=c: LET c=o: LET im=CODE c$(s): GO SUB rep: GO TO VAL &quot;1350&quot;</code>]
D 29803 Verb "throw": runs the throw (line 1455). If it hit a character, that character hits back. It becomes the attacker, the thrower becomes the target, and the fight starts at line 1350.
B 29803,4 Line number 1452 and length 66
B 29807,66,16
b 29873 BASIC line 1454
D 29873 #HTML[<code>1454 RETURN </code>]
D 29873 End of the subroutine.
B 29873,4 Line number 1454 and length 2
B 29877,2,16
b 29879 BASIC line 1455
D 29879 #HTML[<code>1455 IF NOT b OR NOT c OR im OR so OR ex OR c=mt OR b=mt THEN GO TO ver</code>]
D 29879 The sentence needs an object and a target, and no extras.
B 29879,4 Line number 1455 and length 31
B 29883,31,16
b 29914 BASIC line 1460
D 29914 #HTML[<code>1460 GO SUB bget: IF e THEN RETURN </code>]
D 29914 Takes the object from the thrower.
B 29914,4 Line number 1460 and length 11
B 29918,11,16
b 29929 BASIC line 1462
D 29929 #HTML[<code>1462 IF c&lt;=lc THEN IF FN l(c)&lt;&gt;h THEN GO SUB bput: LET e=k6: LET t=c: GO TO de</code>]
D 29929 The target character must be present.
B 29929,4 Line number 1462 and length 36
B 29933,36,16
b 29969 BASIC line 1463
D 29969 #HTML[<code>1463 GO SUB rf: IF e THEN RETURN </code>]
D 29969 Calls rf.
B 29969,4 Line number 1463 and length 9
B 29973,9,16
b 29982 BASIC line 1464
D 29982 #HTML[<code>1464 IF c&lt;=lc THEN LET x=FN x(c)</code>]
D 29982 The target position.
B 29982,4 Line number 1464 and length 15
B 29986,15,16
b 30001 BASIC line 1465
D 30001 #HTML[<code>1465 IF c&gt;lc THEN LET t=c: GO SUB mfi: IF e THEN RETURN </code>]
D 30001 An object target is found on the floor.
B 30001,4 Line number 1465 and length 21
B 30005,21,16
b 30026 BASIC line 1471
D 30026 #HTML[<code>1471 LET x1=FN x(n): LET x2=x: IF (x1&lt;x2)&lt;&gt;d(n) THEN GO SUB gturn</code>]
D 30026 Turns the thrower to face the target.
B 30026,4 Line number 1471 and length 37
B 30030,37,16
b 30067 BASIC line 1472
D 30067 #HTML[<code>1472 LET m=VAL &quot;(b=67 OR b=69)*10+(b=63 OR b=64)*20+(b=66)*30+(b=87)*40&quot;: IF NOT m THEN LET m=z</code>]
D 30067 The damage depends on the object thrown (axes, swords, lightning and fireballs have different values).
B 30067,4 Line number 1472 and length 65
B 30071,65,16
b 30136 BASIC line 1473
D 30136 #HTML[<code>1473 IF c&lt;=lc THEN LET n=c: GO SUB css</code>]
D 30136 A character target loses strength (css).
B 30136,4 Line number 1473 and length 16
B 30140,16,16
b 30156 BASIC line 1475
D 30156 #HTML[<code>1475 IF b=CODE &quot;B&quot; OR b=CODE &quot;W&quot; THEN LET w=b=CODE &quot;B&quot;: GO TO gfire</code>]
D 30156 Lightning (B) and fireball (W) go to the fire routine.
B 30156,4 Line number 1475 and length 32
B 30160,32,16
b 30192 BASIC line 1482
D 30192 #HTML[<code>1482 IF ABS (x2-x1)&lt;z THEN LET x$=FN i$(s)+&quot; too close to throw &quot;+FN t$(b): LET e=l: GO TO np</code>]
D 30192 A target that is too close cannot be thrown at.
B 30192,4 Line number 1482 and length 62
B 30196,62,16
b 30258 BASIC line 1484
D 30258 #HTML[<code>1484 LET x=x1: LET d=(x&lt;x2)-(x&gt;x2): LET x1=x1+d: LET d=d&gt;o: LET y=l: LET t=b: GO SUB gdrop: LET g=t: IF NOT CODE g$(z,x2+l) THEN GO SUB gm: BEEP l/l0,-l0: LET x=x2: GO SUB gp: LET y=o: GO SUB gp: GO TO mput</code>]
D 30258 The object flies and lands (gdrop).
B 30258,4 Line number 1484 and length 114
B 30262,114,16
b 30376 BASIC line 1486
D 30376 #HTML[<code>1486 LET a=d-NOT d: LET w=x2+l</code>]
D 30376 Looks along the floor for a place for the object to land.
B 30376,4 Line number 1486 and length 16
B 30380,16,16
b 30396 BASIC line 1487
D 30396 #HTML[<code>1487 LET w=w+a: IF w&gt;ww OR NOT w THEN LET a=-a-SGN a: GO TO VAL &quot;1487&quot;</code>]
D 30396 Moves along, bouncing off the ends.
B 30396,4 Line number 1487 and length 34
B 30400,34,16
b 30434 BASIC line 1488
D 30434 #HTML[<code>1488 IF CODE g$(z,w) THEN LET a=-a-SGN a: GO TO VAL &quot;1487&quot;</code>]
D 30434 Skips places that are already occupied.
B 30434,4 Line number 1488 and length 28
B 30438,28,16
b 30466 BASIC line 1495
D 30466 #HTML[<code>1495 LET w=w-l: LET d=x2&lt;w: LET z$=g$(z,x2+l): GO SUB gm: BEEP l/l0,-l0: LET x1=x2: LET x2=w: GO SUB gm: LET g$(z,x1+l)=z$: LET x=x2: GO SUB gp: LET y=o: GO SUB gp: GO TO mput</code>]
D 30466 Moves the thrown object to the free place with gm and a beep, redraws it and puts it on the floor (mput).
B 30466,4 Line number 1495 and length 101
B 30470,101,16
b 30571 BASIC line 1505
D 30571 #HTML[<code>1505 IF FN z() THEN GO TO ver</code>]
D 30571 Verb "jump": the sentence must have no other parts.
B 30571,4 Line number 1505 and length 11
B 30575,11,16
b 30586 BASIC line 1510
D 30586 #HTML[<code>1510 LET t=CODE &quot;U&quot;: IF NOT FN a(n,t) THEN LET e=k3: GO TO de</code>]
D 30586 The character must hold the object with code U.
B 30586,4 Line number 1510 and length 28
B 30590,28,16
b 30618 BASIC line 1512
D 30618 #HTML[<code>1512 GO SUB rf: IF e THEN RETURN </code>]
D 30618 Calls rf.
B 30618,4 Line number 1512 and length 9
B 30622,9,16
b 30631 BASIC line 1515
D 30631 #HTML[<code>1515 IF NOT wh THEN LET e=l: LET x$=&quot;There is no ringway here.&quot;: GO TO pr</code>]
D 30631 There must be a ringway in this location.
B 30631,4 Line number 1515 and length 46
B 30635,46,16
b 30681 BASIC line 1520
D 30681 #HTML[<code>1520 LET nx=wh: GO TO VAL &quot;1077&quot;</code>]
D 30681 Moves through the ringway like a normal move (line 1077).
B 30681,4 Line number 1520 and length 16
B 30685,16,16
b 30701 BASIC line 1605
D 30701 #HTML[<code>1605 IF NOT b OR NOT c OR im OR so OR ex THEN GO TO ver</code>]
D 30701 Verb "put": needs an object and a container, and no extras.
B 30701,4 Line number 1605 and length 21
B 30705,21,16
b 30726 BASIC line 1610
D 30726 #HTML[<code>1610 IF c&lt;&gt;CODE &quot;D&quot; AND c&lt;&gt;CODE &quot;I&quot; THEN LET e=k5: GO TO de</code>]
D 30726 The container must have one of the two container codes (68 and 73).
B 30726,4 Line number 1610 and length 25
B 30730,25,16
b 30755 BASIC line 1612
D 30755 #HTML[<code>1612 IF b&lt;=lc OR b=mt THEN LET e=l7: GO TO de</code>]
D 30755 Characters and money cannot be put in a container.
B 30755,4 Line number 1612 and length 21
B 30759,21,16
b 30780 BASIC line 1613
D 30780 #HTML[<code>1613 IF ct AND NOT op THEN LET x$=FN t$(c)+&quot; is shut&quot;: LET e=l: GO TO np</code>]
D 30780 A shut container cannot be used.
B 30780,4 Line number 1613 and length 39
B 30784,39,16
b 30823 BASIC line 1615
D 30823 #HTML[<code>1615 GO SUB rf: IF e THEN RETURN </code>]
D 30823 Calls rf.
B 30823,4 Line number 1615 and length 9
B 30827,9,16
b 30836 BASIC line 1616
D 30836 #HTML[<code>1616 IF NOT FN a(n,b) THEN LET e=k3: GO TO de</code>]
D 30836 The character must hold the object.
B 30836,4 Line number 1616 and length 20
B 30840,20,16
b 30860 BASIC line 1617
D 30860 #HTML[<code>1617 LET t=c: GO SUB VAL &quot;1080&quot;: IF e THEN RETURN </code>]
D 30860 Walks to the container.
B 30860,4 Line number 1617 and length 19
B 30864,19,16
b 30883 BASIC line 1620
D 30883 #HTML[<code>1620 LET t=b: LET x=con: GO SUB mput: IF e THEN RETURN </code>]
D 30883 Puts the object in the container.
B 30883,4 Line number 1620 and length 23
B 30887,23,16
b 30910 BASIC line 1625
D 30910 #HTML[<code>1625 GO SUB bget: LET x$=CHR$ k8+CHR$ n+CHR$ t+CHR$ FN x(n)+CHR$ o+CHR$ d(n): GO SUB gx: LET x$=CHR$ z+CHR$ t+CHR$ (FN x(n)+d(n)-NOT d(n))+CHR$ o+CHR$ d(n): GO TO gx</code>]
D 30910 Takes the object off the character and draws the action.
B 30910,4 Line number 1625 and length 83
B 30914,83,16
b 30997 BASIC line 1705
D 30997 #HTML[<code>1705 LET x=CODE &quot;F&quot;: IF NOT t THEN LET t=x: LET b=t</code>]
D 30997 Verb "drink": the object defaults to wine (F).
B 30997,4 Line number 1705 and length 22
B 31001,22,16
b 31023 BASIC line 1707
D 31023 #HTML[<code>1707 IF t&lt;&gt;x THEN LET e=l7: GO TO de</code>]
D 31023 Only wine can be drunk.
B 31023,4 Line number 1707 and length 15
B 31027,15,16
b 31042 BASIC line 1708
D 31042 #HTML[<code>1708 GO SUB rf: IF e THEN RETURN </code>]
D 31042 Calls rf.
B 31042,4 Line number 1708 and length 9
B 31046,9,16
b 31055 BASIC line 1710
D 31055 #HTML[<code>1710 IF FN a(n,t) THEN GO SUB bget: LET x=FN x(n): GO TO gdrink</code>]
D 31055 If the character has the wine, it is drunk (gdrink).
B 31055,4 Line number 1710 and length 32
B 31059,32,16
b 31091 BASIC line 1715
D 31091 #HTML[<code>1715 LET gr=gdrinkp: LET v$=&quot;drink&quot;: GO TO VAL &quot;1202&quot;</code>]
D 31091 Otherwise it is fetched from a container first.
B 31091,4 Line number 1715 and length 33
B 31095,33,16
b 31128 BASIC line 1752
D 31128 #HTML[<code>1752 IF t&lt;=lc AND c&gt;lc THEN LET t=c: LET c=b: LET b=t</code>]
D 31128 Verb "give": the object and the recipient may be typed in either order.
B 31128,4 Line number 1752 and length 26
B 31132,26,16
b 31158 BASIC line 1755
D 31158 #HTML[<code>1755 IF NOT b OR NOT c OR b&lt;=lc OR c&gt;lc OR im OR so OR ex THEN GO TO ver</code>]
D 31158 Needs an object and a character as recipient.
B 31158,4 Line number 1755 and length 31
B 31162,31,16
b 31193 BASIC line 1757
D 31193 #HTML[<code>1757 GO SUB rf: IF e THEN RETURN </code>]
D 31193 Calls rf.
B 31193,4 Line number 1757 and length 9
B 31197,9,16
b 31206 BASIC line 1760
D 31206 #HTML[<code>1760 IF t&lt;&gt;mt THEN IF NOT FN a(n,t) THEN LET e=k3: GO TO de</code>]
D 31206 The giver must hold the object, unless it is money.
B 31206,4 Line number 1760 and length 26
B 31210,26,16
b 31236 BASIC line 1765
D 31236 #HTML[<code>1765 IF FN l(c)&lt;&gt;h THEN LET t=c: LET e=k6: GO TO de</code>]
D 31236 The recipient must be present.
B 31236,4 Line number 1765 and length 24
B 31240,24,16
b 31264 BASIC line 1770
D 31264 #HTML[<code>1770 LET b2=b: LET b=c: GO SUB gap: LET b=b2</code>]
D 31264 Calls gap with the recipient as the object (b is kept in b2 meanwhile).
B 31264,4 Line number 1770 and length 22
B 31268,22,16
b 31290 BASIC line 1786
D 31290 #HTML[<code>1786 LET s2=s: LET c2=c: LET c=o: LET v=CODE &quot;l&quot;: GO SUB dov: IF e THEN RETURN </code>]
D 31290 The giver drops the object.
B 31290,4 Line number 1786 and length 35
B 31294,35,16
b 31329 BASIC line 1790
D 31329 #HTML[<code>1790 LET s=c2: LET c=o: LET v=CODE &quot;h&quot;: GO SUB dov: IF e THEN LET e2=ep: LET ep=o: LET s=s2: GO SUB dov: LET ep=e2</code>]
D 31329 The recipient takes it; if that fails, the giver takes it back.
B 31329,4 Line number 1790 and length 58
B 31333,58,16
b 31391 BASIC line 1795
D 31391 #HTML[<code>1795 RETURN </code>]
D 31391 End of the subroutine.
B 31391,4 Line number 1795 and length 2
B 31395,2,16
b 31397 BASIC line 1805
D 31397 #HTML[<code>1805 IF s&gt;l THEN GO TO VAL &quot;1820&quot;</code>]
D 31397 When the buyer is not the player, jump to line 1820.
B 31397,4 Line number 1805 and length 14
B 31401,14,16
b 31415 BASIC line 1807
D 31415 #HTML[<code>1807 IF im OR c OR NOT b OR NOT so THEN GO TO ver</code>]
D 31415 The player needs an object and a seller; anything else gives the verb error.
B 31415,4 Line number 1807 and length 18
B 31419,18,16
b 31437 BASIC line 1810
D 31437 #HTML[<code>1810 LET vt=b: LET pt=ex: LET ven=so: GO TO VAL &quot;1125&quot;</code>]
D 31437 Sets up the trade (item, payment, seller) and joins the trade code at line 1125.
B 31437,4 Line number 1810 and length 30
B 31441,30,16
b 31471 BASIC line 1820
D 31471 #HTML[<code>1820 IF so=me OR NOT so THEN LET so=l</code>]
D 31471 A character that buys defaults to the player as the seller (so=1).
B 31471,4 Line number 1820 and length 17
B 31475,17,16
b 31492 BASIC line 1824
D 31492 #HTML[<code>1824 GO SUB rf: IF e THEN RETURN </code>]
D 31492 Calls rf.
B 31492,4 Line number 1824 and length 9
B 31496,9,16
b 31505 BASIC line 1825
D 31505 #HTML[<code>1825 IF so&gt;l THEN GO TO rp2-k5</code>]
D 31505 Any seller other than the player goes to the reply routine.
B 31505,4 Line number 1825 and length 14
B 31509,14,16
b 31523 BASIC line 1827
D 31523 #HTML[<code>1827 IF FN l(s)&lt;&gt;h THEN LET n=s: LET e=k6: GO TO de</code>]
D 31523 The buyer must be present.
B 31523,4 Line number 1827 and length 24
B 31527,24,16
b 31551 BASIC line 1828
D 31551 #HTML[<code>1828 IF NOT FN a(l,t) THEN LET n=l: LET e=k3: GO TO de</code>]
D 31551 The player must hold the item.
B 31551,4 Line number 1828 and length 25
B 31555,25,16
b 31580 BASIC line 1829
D 31580 #HTML[<code>1829 LET ven=s: LET vt=mt: LET pt=b: LET ptv=o</code>]
D 31580 Sets up the trade the other way round: the character pays money (vt=mt) for the item (pt=b).
B 31580,4 Line number 1829 and length 27
B 31584,27,16
b 31611 BASIC line 1830
D 31611 #HTML[<code>1830 LET f=FN f(l,ven): LET vtv=INT (FN j(pt)*(l-f/ww)): GO TO VAL &quot;1135&quot;</code>]
D 31611 The price is the value of the item, reduced by a factor that grows with f.
B 31611,4 Line number 1830 and length 46
B 31615,46,16
b 31661 BASIC line 1856
D 31661 #HTML[<code>1856 IF b&lt;=lc AND c&gt;lc THEN LET b=c: LET c=t: LET t=b</code>]
D 31661 Verb "sell": the object and the buyer may be typed in either order.
B 31661,4 Line number 1856 and length 26
B 31665,26,16
b 31691 BASIC line 1858
D 31691 #HTML[<code>1858 IF s=c OR b&lt;=lc OR c&gt;lc OR (ex AND ex&lt;=lc) OR im OR so THEN GO TO ver</code>]
D 31691 Checks the parts of the sentence.
B 31691,4 Line number 1858 and length 37
B 31695,37,16
b 31732 BASIC line 1860
D 31732 #HTML[<code>1860 IF s=l THEN LET s=c: LET c=o: LET v=CODE &quot;t&quot;: LET so=l: GO TO VAL &quot;1820&quot;</code>]
D 31732 When the player sells, the command becomes a purchase by the buyer, with the player as the seller (line 1820).
B 31732,4 Line number 1860 and length 38
B 31736,38,16
b 31774 BASIC line 1865
D 31774 #HTML[<code>1865 IF c AND c&lt;&gt;l THEN GO TO ver</code>]
D 31774 Only the player may be the seller.
B 31774,4 Line number 1865 and length 12
B 31778,12,16
b 31790 BASIC line 1867
D 31790 #HTML[<code>1867 GO SUB rf: IF e THEN RETURN </code>]
D 31790 Calls rf.
B 31790,4 Line number 1867 and length 9
B 31794,9,16
b 31803 BASIC line 1870
D 31803 #HTML[<code>1870 LET vt=b: LET pt=ex: LET ven=s: GO TO VAL &quot;1125&quot;</code>]
D 31803 Sets up the trade.
B 31803,4 Line number 1870 and length 29
B 31807,29,16
b 31836 BASIC line 1905
D 31836 #HTML[<code>1905 LET x=CODE &quot;£&quot;: IF NOT t THEN LET t=x: LET b=t</code>]
D 31836 Verb "eat": the object defaults to food (the pound sign).
B 31836,4 Line number 1905 and length 22
B 31840,22,16
b 31862 BASIC line 1907
D 31862 #HTML[<code>1907 IF t&lt;&gt;x THEN LET e=l7: GO TO de</code>]
D 31862 Only food can be eaten.
B 31862,4 Line number 1907 and length 15
B 31866,15,16
b 31881 BASIC line 1908
D 31881 #HTML[<code>1908 GO SUB rf: IF e THEN RETURN </code>]
D 31881 Calls rf.
B 31881,4 Line number 1908 and length 9
B 31885,9,16
b 31894 BASIC line 1910
D 31894 #HTML[<code>1910 IF FN a(n,t) THEN GO SUB bget: LET x=FN x(n): GO TO geat</code>]
D 31894 If the character has the food, it is eaten (geat).
B 31894,4 Line number 1910 and length 30
B 31898,30,16
b 31928 BASIC line 1915
D 31928 #HTML[<code>1915 LET iv=l: LET gr=geatp: LET v$=&quot;eat&quot;: GO TO VAL &quot;1202&quot;</code>]
D 31928 Otherwise it is fetched from a container first.
B 31928,4 Line number 1915 and length 35
B 31932,35,16
b 31967 BASIC line 1920
D 31967 #HTML[<code>1920 RETURN </code>]
D 31967 End of the subroutine.
B 31967,4 Line number 1920 and length 2
B 31971,2,16
b 31973 BASIC line 1955
D 31973 #HTML[<code>1955 LET im=CODE &quot;P&quot;: IF NOT FN a(n,im) THEN LET t=im: LET e=k3: GO TO de</code>]
D 31973 Verb "open": the instrument is the object P, which the character must hold.
B 31973,4 Line number 1955 and length 36
B 31977,36,16
b 32013 BASIC line 1960
D 32013 #HTML[<code>1960 LET im=o: IF FN o() THEN GO TO ver</code>]
D 32013 The instrument is cleared before the sentence is checked.
B 32013,4 Line number 1960 and length 17
B 32017,17,16
b 32034 BASIC line 1965
D 32034 #HTML[<code>1965 IF b&lt;&gt;CODE &quot;D&quot; AND b&lt;&gt;CODE &quot;I&quot; THEN LET e=l7: GO TO de</code>]
D 32034 Only an object with one of the two container codes (68 and 73) can be opened.
B 32034,4 Line number 1965 and length 25
B 32038,25,16
b 32063 BASIC line 1966
D 32063 #HTML[<code>1966 IF ct&lt;&gt;b THEN LET e=k6: GO TO de</code>]
D 32063 It must be the container of this location.
B 32063,4 Line number 1966 and length 16
B 32067,16,16
b 32083 BASIC line 1967
D 32083 #HTML[<code>1967 IF op THEN LET x$=FN t$(b)+&quot; is already open&quot;: LET e=l: GO TO np</code>]
D 32083 It must not be open already.
B 32083,4 Line number 1967 and length 43
B 32087,43,16
b 32130 BASIC line 1968
D 32130 #HTML[<code>1968 GO SUB rf: IF e THEN RETURN </code>]
D 32130 Calls rf.
B 32130,4 Line number 1968 and length 9
B 32134,9,16
b 32143 BASIC line 1969
D 32143 #HTML[<code>1969 IF VAL &quot;(35-sp)*6&quot;&gt;FN k(n) THEN LET x$=FN i$(n)+&quot; not strong enough to open &quot;+FN t$(b): LET e=l: GO TO np</code>]
D 32143 The strength of the character must be at least (35-sp)*6 to open it; otherwise the message says it is not strong enough.
B 32143,4 Line number 1969 and length 77
B 32147,77,16
b 32224 BASIC line 1970
D 32224 #HTML[<code>1970 LET op=l: GO SUB VAL &quot;1080&quot;</code>]
D 32224 Marks the container as open and finds it.
B 32224,4 Line number 1970 and length 15
B 32228,15,16
b 32243 BASIC line 1980
D 32243 #HTML[<code>1980 LET x$=VAL$ &quot;CHR$ 18+CHR$ ((5+(ct=68)*3+op)*16+INT (cx/z))&quot;: GO SUB gx: LET x$=VAL$ &quot;CHR$ 18+CHR$ ((5+(ct=68)*3+NOT op)*16+INT (cx/z))&quot;: BEEP VAL &quot;.05&quot;,-l5: GO TO gx</code>]
D 32243 Draws the container open or shut with graphics command 18 and plays a short beep.
B 32243,4 Line number 1980 and length 105
B 32247,105,16
b 32352 BASIC line 2002
D 32352 #HTML[<code>2002 LET e=l: IF FN o() OR b&gt;lc THEN GO TO ver</code>]
D 32352 Verb "summon": needs a character as the object, and nothing else.
B 32352,4 Line number 2002 and length 21
B 32356,21,16
b 32377 BASIC line 2004
D 32377 #HTML[<code>2004 IF s&gt;l THEN GO TO rp2-k5</code>]
D 32377 Only the player may summon.
B 32377,4 Line number 2004 and length 13
B 32381,13,16
b 32394 BASIC line 2005
D 32394 #HTML[<code>2005 IF a$=&quot;&quot; OR LEN a$&gt;k6 THEN LET x$=&quot;Sorry..&quot;: GO TO np</code>]
D 32394 The message "Sorry.." is printed if no character other than the player is present (a$ is empty) or if more than k6 are.
B 32394,4 Line number 2005 and length 32
B 32398,32,16
b 32430 BASIC line 2010
D 32430 #HTML[<code>2010 GO SUB rep: IF FN l(b)&lt;&gt;h THEN LET n=b: GO TO arr</code>]
D 32430 Builds the reply "You summon X." (rep, line 5050). There is no request test, so the call is never refused. The summoned character arrives if it is elsewhere.
B 32430,4 Line number 2010 and length 24
B 32434,24,16
b 32458 BASIC line 2015
D 32458 #HTML[<code>2015 RETURN </code>]
D 32458 End of the subroutine.
B 32458,4 Line number 2015 and length 2
B 32462,2,16
b 32464 BASIC line 2102
D 32464 #HTML[<code>2102 IF im AND im&lt;&gt;CODE &quot;P&quot; THEN GO TO ver</code>]
D 32464 Verbs "close" and "shut": only the instrument P is allowed.
B 32464,4 Line number 2102 and length 17
B 32468,17,16
b 32485 BASIC line 2105
D 32485 #HTML[<code>2105 LET im=o: IF FN o() THEN GO TO ver</code>]
D 32485 The instrument is cleared before the sentence is checked.
B 32485,4 Line number 2105 and length 17
B 32489,17,16
b 32506 BASIC line 2115
D 32506 #HTML[<code>2115 IF b&lt;&gt;CODE &quot;D&quot; AND b&lt;&gt;CODE &quot;I&quot; THEN LET e=l7: GO TO de</code>]
D 32506 Only an object with one of the two container codes (68 and 73) can be shut.
B 32506,4 Line number 2115 and length 25
B 32510,25,16
b 32535 BASIC line 2116
D 32535 #HTML[<code>2116 IF ct&lt;&gt;b THEN LET e=k6: GO TO de</code>]
D 32535 It must be the container of this location.
B 32535,4 Line number 2116 and length 16
B 32539,16,16
b 32555 BASIC line 2117
D 32555 #HTML[<code>2117 IF NOT op THEN LET x$=FN t$(b)+&quot; is already shut&quot;: LET e=l: GO TO np</code>]
D 32555 It must not be shut already.
B 32555,4 Line number 2117 and length 44
B 32559,44,16
b 32603 BASIC line 2118
D 32603 #HTML[<code>2118 GO SUB rf: IF e THEN RETURN </code>]
D 32603 Calls rf.
B 32603,4 Line number 2118 and length 9
B 32607,9,16
b 32616 BASIC line 2120
D 32616 #HTML[<code>2120 LET op=o: GO SUB VAL &quot;1080&quot;: GO TO VAL &quot;1980&quot;</code>]
D 32616 Marks the container as shut and redraws it.
B 32616,4 Line number 2120 and length 24
B 32620,24,16
b 32644 BASIC line 2125
D 32644 #HTML[<code>2125 RETURN </code>]
D 32644 End of the subroutine.
B 32644,4 Line number 2125 and length 2
B 32648,2,16
b 32650 BASIC line 2150
D 32650 #HTML[<code>2150 GO TO VAL &quot;1950&quot;</code>]
D 32650 Verb "unlock": handled by the "open" code.
B 32650,4 Line number 2150 and length 9
B 32654,9,16
b 32663 BASIC line 2200
D 32663 #HTML[<code>2200 GO TO VAL &quot;2100&quot;</code>]
D 32663 Verb "lock": handled by the "shut" code.
B 32663,4 Line number 2200 and length 9
B 32667,9,16
b 32676 BASIC line 2900
D 32676 #HTML[<code>2900 LET e=l: LET x$=&quot;This doesn&&#35;x27;t make sense:-&quot;: GO SUB pr: GO TO rep</code>]
D 32676 The reply to a sentence that the verb handler cannot use (ver).
B 32676,4 Line number 2900 and length 46
B 32680,46,16
b 32726 BASIC line 3110
D 32726 #HTML[<code>3110 LET e=o: IF NOT FN w(t) OR FN w(t)+FN w(n)&gt;FN k(n) THEN LET e=l: GO TO de</code>]
D 32726 bput: character n takes object t, if it can carry the weight and has a free hand or slot.
B 32726,4 Line number 3110 and length 40
B 32730,40,16
b 32770 BASIC line 3112
D 32770 #HTML[<code>3112 LET j=VAL &quot;(t=63 OR t=64 OR t=67 OR t=69)+(2 AND (t=65 OR t=72))+(3 AND (t=82 OR t=83))&quot;: IF NOT j THEN GO TO VAL &quot;3120&quot;</code>]
D 32770 Works out which carrying slot the object needs: 1 for a weapon (codes 63, 64, 67 and 69), 2 for a shield (65 and 72), 3 for a helmet (82 and 83). Other objects get 0 and are placed in line 3120.
B 32770,4 Line number 3112 and length 73
B 32774,73,16
b 32847 BASIC line 3114
D 32847 #HTML[<code>3114 IF NOT CODE c$(n,j) THEN GO TO VAL &quot;3130&quot;</code>]
D 32847 A free slot of that kind lets the object be taken (line 3130).
B 32847,4 Line number 3114 and length 20
B 32851,20,16
b 32871 BASIC line 3116
D 32871 #HTML[<code>3116 LET e=k7: GO TO de</code>]
D 32871 Error 7: the character already has a weapon, shield or helmet.
B 32871,4 Line number 3116 and length 10
B 32875,10,16
b 32885 BASIC line 3120
D 32885 #HTML[<code>3120 FOR j=k4 TO bs: IF CODE c$(n,j) THEN NEXT j: LET e=z: GO TO de</code>]
D 32885 Looks for a free ordinary slot (4 upwards); if there is none, error 2 (no room to carry).
B 32885,4 Line number 3120 and length 31
B 32889,31,16
b 32920 BASIC line 3130
D 32920 #HTML[<code>3130 LET c$(n,j)=CHR$ t: LET p$(n,z)=CHR$ (FN w(n)+FN w(t))</code>]
D 32920 Stores the object in the slot and adds its weight to the weight of the character.
B 32920,4 Line number 3130 and length 36
B 32924,36,16
b 32960 BASIC line 3135
D 32960 #HTML[<code>3135 RETURN </code>]
D 32960 End of bput.
B 32960,4 Line number 3135 and length 2
B 32964,2,16
b 32966 BASIC line 3152
D 32966 #HTML[<code>3152 LET e=o: LET j=VAL &quot;(t=63 OR t=64 OR t=67 OR t=69)+(2 AND (t=65 OR t=72))+(3 AND (t=82 OR t=83))&quot;: IF NOT j THEN GO TO VAL &quot;3160&quot;</code>]
D 32966 bget: character n gives up object t.
B 32966,4 Line number 3152 and length 78
B 32970,78,16
b 33048 BASIC line 3154
D 33048 #HTML[<code>3154 IF CODE c$(n,j)=t THEN GO TO VAL &quot;3170&quot;</code>]
D 33048 If the slot already holds the object, it is released at line 3170.
B 33048,4 Line number 3154 and length 21
B 33052,21,16
b 33073 BASIC line 3156
D 33073 #HTML[<code>3156 LET e=k3: GO TO de</code>]
D 33073 Otherwise error 3: the character has no such object.
B 33073,4 Line number 3156 and length 10
B 33077,10,16
b 33087 BASIC line 3160
D 33087 #HTML[<code>3160 FOR j=k4 TO bs: IF CODE c$(n,j)&lt;&gt;t THEN NEXT j: LET e=k3: GO TO de</code>]
D 33087 Searches the ordinary slots for the object; error 3 if it is not found.
B 33087,4 Line number 3160 and length 34
B 33091,34,16
b 33125 BASIC line 3170
D 33125 #HTML[<code>3170 LET c$(n,j)=CHR$ o: LET p$(n,z)=CHR$ (FN w(n)-FN w(t))</code>]
D 33125 Empties the slot and subtracts the weight of the object.
B 33125,4 Line number 3170 and length 36
B 33129,36,16
b 33165 BASIC line 3175
D 33165 #HTML[<code>3175 RETURN </code>]
D 33165 End of bget.
B 33165,4 Line number 3175 and length 2
B 33169,2,16
b 33171 BASIC line 3210
D 33171 #HTML[<code>3210 LET e=o: FOR j=k6 TO l6 STEP z: IF CODE m$(h,j) THEN NEXT j: LET y=x: GO TO VAL &quot;5300&quot;</code>]
D 33171 mput: object t is put on the floor at position x. If the location already has six objects, line 5300 sends Klepto.
B 33171,4 Line number 3210 and length 43
B 33175,43,16
b 33218 BASIC line 3220
D 33218 #HTML[<code>3220 LET m$(h,j TO j+l)=CHR$ t+CHR$ x: RETURN </code>]
D 33218 Stores the object code and its position in the floor slot j.
B 33218,4 Line number 3220 and length 21
B 33222,21,16
b 33243 BASIC line 3260
D 33243 #HTML[<code>3260 LET e=o: LET x$=CHR$ t+CHR$ x: FOR j=k6 TO l6 STEP z: IF m$(h,j TO j+l)&lt;&gt;x$ THEN NEXT j: LET e=k6: GO TO de</code>]
D 33243 mget: object t is taken from the floor.
B 33243,4 Line number 3260 and length 55
B 33247,55,16
b 33302 BASIC line 3280
D 33302 #HTML[<code>3280 LET m$(h,j TO j+l)=CHR$ o+CHR$ o: RETURN </code>]
D 33302 Clears the floor slot j.
B 33302,4 Line number 3280 and length 21
B 33306,21,16
b 33327 BASIC line 3287
D 33327 #HTML[<code>3287 LET e=o: LET in=o: LET x=-l: LET d=ww: LET w=FN x(n): FOR j=k6 TO l6 STEP z: IF CODE m$(h,j)&lt;&gt;t THEN GO TO VAL &quot;3295&quot;</code>]
D 33327 mfi: find the nearest object t on the floor.
B 33327,4 Line number 3287 and length 64
B 33331,64,16
b 33395 BASIC line 3288
D 33395 #HTML[<code>3288 LET y=CODE m$(h,j+l): IF y=con AND op THEN LET y=cx: IF ABS (w-y)&lt;d THEN LET in=l</code>]
D 33395 The position of floor slot j. An object inside the open container (position con) counts as being at the container, and the flag in is set when such an object is the nearest so far.
B 33395,4 Line number 3288 and length 46
B 33399,46,16
b 33445 BASIC line 3290
D 33445 #HTML[<code>3290 IF ABS (w-y)&lt;d THEN LET x=y: LET d=ABS (w-y)</code>]
D 33445 Keeps the nearest object found so far.
B 33445,4 Line number 3290 and length 25
B 33449,25,16
b 33474 BASIC line 3295
D 33474 #HTML[<code>3295 NEXT j: IF x&lt;o THEN LET e=k6: GO TO de</code>]
D 33474 Error 6 if no such object is on the floor.
B 33474,4 Line number 3295 and length 18
B 33478,18,16
b 33496 BASIC line 3296
D 33496 #HTML[<code>3296 RETURN </code>]
D 33496 End of mfi.
B 33496,4 Line number 3296 and length 2
B 33500,2,16
b 33502 BASIC line 3320
D 33502 #HTML[<code>3320 LET y=o: LET x$=FN h$(n)+&quot; &quot;: IF n=l THEN LET x$(l)=&quot;Y&quot;</code>]
D 33502 blist: list what a character carries ("list").
B 33502,4 Line number 3320 and length 36
B 33506,36,16
b 33542 BASIC line 3321
D 33542 #HTML[<code>3321 FOR j=l TO bs: LET x=CODE c$(n,j): IF NOT x THEN GO TO VAL &quot;3330&quot;</code>]
D 33542 Adds the name of each carried object to the list, starting a new text line when the text is longer than ln.
B 33542,4 Line number 3321 and length 33
B 33546,33,16
b 33579 BASIC line 3322
D 33579 #HTML[<code>3322 LET y=l: LET x$=x$+FN b$(x)+&quot;, &quot;: IF LEN x$&gt;ln THEN GO SUB pr: LET x$=&quot;&quot;</code>]
D 33579 Adds the name and a comma. When the text is longer than ln, it is printed and a new line is started.
B 33579,4 Line number 3322 and length 43
B 33583,43,16
b 33626 BASIC line 3330
D 33626 #HTML[<code>3330 NEXT j: LET x=FN m(n): LET y$=&quot;&quot;: IF x AND y THEN LET y$=&quot;and &quot;</code>]
D 33626 Then the money.
B 33626,4 Line number 3330 and length 35
B 33630,35,16
b 33665 BASIC line 3340
D 33665 #HTML[<code>3340 IF x THEN LET y=l: LET x$=x$+y$+STR$ x+&quot; crown&quot;+(&quot;s&quot; AND x&gt;l)</code>]
D 33665 The amount in crowns, with "and" before it when objects were listed.
B 33665,4 Line number 3340 and length 40
B 33669,40,16
b 33709 BASIC line 3341
D 33709 #HTML[<code>3341 IF y AND NOT x THEN LET x$=x$+&quot;and no money&quot;</code>]
D 33709 No objects and no money: "and no money" is added.
B 33709,4 Line number 3341 and length 28
B 33713,28,16
b 33741 BASIC line 3342
D 33741 #HTML[<code>3342 IF NOT y THEN LET x$=x$+&quot;nothing&quot;</code>]
D 33741 Nothing at all: the word "nothing".
B 33741,4 Line number 3342 and length 21
B 33745,21,16
b 33766 BASIC line 3344
D 33766 #HTML[<code>3344 LET x$=x$+&quot;.&quot;: GO TO pr</code>]
D 33766 Ends the list with a full stop and prints it.
B 33766,4 Line number 3344 and length 15
B 33770,15,16
b 33785 BASIC line 3355
D 33785 #HTML[<code>3355 LET q=FN k(n)+m: LET p=CODE FN s$(n): IF q&gt;p THEN LET q=p</code>]
D 33785 csa: add m to the strength of character n, up to its maximum.
B 33785,4 Line number 3355 and length 32
B 33789,32,16
b 33821 BASIC line 3360
D 33821 #HTML[<code>3360 LET c$(n,z0)=CHR$ q: RETURN </code>]
D 33821 Stores the new strength q in the record.
B 33821,4 Line number 3360 and length 15
B 33825,15,16
b 33840 BASIC line 3380
D 33840 #HTML[<code>3380 LET q=FN k(n)-m: IF q&lt;o THEN LET q=o</code>]
D 33840 css: take m from the strength of character n.
B 33840,4 Line number 3380 and length 21
B 33844,21,16
b 33865 BASIC line 3385
D 33865 #HTML[<code>3385 GO TO VAL &quot;3360&quot;</code>]
D 33865 Jumps to line 3360.
B 33865,4 Line number 3385 and length 9
B 33869,9,16
b 33878 BASIC line 3410
D 33878 #HTML[<code>3410 LET x=FN m(n)+n</code>]
D 33878 moba: give character n some money. This line adds n instead of m (see the bug "Picking up money adds the wrong amount").
B 33878,4 Line number 3410 and length 11
B 33882,11,16
b 33893 BASIC line 3420
D 33893 #HTML[<code>3420 LET c$(n,l5 TO l6)=FN d$(x): RETURN </code>]
D 33893 Stores the money as a two-byte value (fields 15 and 16).
B 33893,4 Line number 3420 and length 22
B 33897,22,16
b 33919 BASIC line 3455
D 33919 #HTML[<code>3455 LET e=o: IF NOT FN m(n) THEN LET e=l0: GO TO de</code>]
D 33919 mobs: take m crowns from character n.
B 33919,4 Line number 3455 and length 23
B 33923,23,16
b 33946 BASIC line 3460
D 33946 #HTML[<code>3460 LET x=FN m(n)-m: IF x&gt;=o THEN GO TO VAL &quot;3420&quot;</code>]
D 33946 The money left after paying m. If it is not negative, it is stored.
B 33946,4 Line number 3460 and length 25
B 33950,25,16
b 33975 BASIC line 3465
D 33975 #HTML[<code>3465 IF n=l THEN LET e=k9: GO TO de</code>]
D 33975 The player is short of money: error 9.
B 33975,4 Line number 3465 and length 15
B 33979,15,16
b 33994 BASIC line 3470
D 33994 #HTML[<code>3470 LET x$=&quot;refuses&quot;: LET e=l: GO TO rp2</code>]
D 33994 Any other character refuses.
B 33994,4 Line number 3470 and length 24
B 33998,24,16
b 34022 BASIC line 3510
D 34022 #HTML[<code>3510 LET x=FN q(h)+m</code>]
D 34022 moma: put m crowns on the floor of the location.
B 34022,4 Line number 3510 and length 11
B 34026,11,16
b 34037 BASIC line 3520
D 34037 #HTML[<code>3520 LET m$(h,k4 TO k5)=FN d$(x): RETURN </code>]
D 34037 Stores the money on the floor (fields 4 and 5 of the location record).
B 34037,4 Line number 3520 and length 22
B 34041,22,16
b 34063 BASIC line 3555
D 34063 #HTML[<code>3555 LET e=o: IF NOT FN q(h) THEN LET e=l2: GO TO de</code>]
D 34063 moms: take m crowns from the floor of the location.
B 34063,4 Line number 3555 and length 23
B 34067,23,16
b 34090 BASIC line 3560
D 34090 #HTML[<code>3560 LET x=FN q(h)-m: IF x&lt;o THEN LET e=l3: GO TO de</code>]
D 34090 The money left on the floor after taking m. If it would be negative, error 13.
B 34090,4 Line number 3560 and length 26
B 34094,26,16
b 34120 BASIC line 3570
D 34120 #HTML[<code>3570 GO TO VAL &quot;3520&quot;</code>]
D 34120 Otherwise stores it (line 3520).
B 34120,4 Line number 3570 and length 9
B 34124,9,16
b 34133 BASIC line 3610
D 34133 #HTML[<code>3610 LET c$(n,l3 TO l4)=CHR$ h+CHR$ x: RETURN </code>]
D 34133 Stores the new location h and position x in the character record.
B 34133,4 Line number 3610 and length 21
B 34137,21,16
b 34158 BASIC line 3760
D 34158 #HTML[<code>3760 LET sp=o: LET te=CODE m$(h): LET wh=CODE m$(h,k3): LET x=CODE m$(h,z): DIM c(k8): FOR j=k8 TO l STEP -l: LET x=x/z: LET c(j)=(x&gt;INT x): LET x=INT x: IF x THEN NEXT j</code>]
D 34158 mprop: read the terrain, exits and ringway of location h, and the details of a special location (a hall or building) from s$.
B 34158,4 Line number 3760 and length 93
B 34162,93,16
b 34255 BASIC line 3762
D 34255 #HTML[<code>3762 IF NOT te THEN LET te=k3</code>]
D 34255 An unset terrain becomes terrain 3.
B 34255,4 Line number 3762 and length 12
B 34259,12,16
b 34271 BASIC line 3765
D 34271 #HTML[<code>3765 LET w=CODE &quot;(0x80)&quot;: IF te&gt;w THEN LET sp=te-w: LET te=CODE s$(sp): LET o1=CODE s$(sp,k3): LET o2=CODE s$(sp,k4): LET x=CODE s$(sp,k5): DIM k(k8): FOR j=k8 TO l STEP -l: LET x=x/z: LET k(j)=(x&gt;INT x): LET x=INT x: IF x THEN NEXT j</code>]
D 34271 A terrain code above 128 marks a special location (a hall or a building): its number sp is the code minus 128, and its record in s$ supplies the terrain te, the conditions o1 and o2 and further bytes.
B 34271,4 Line number 3765 and length 129
B 34275,129,16
b 34404 BASIC line 3770
D 34404 #HTML[<code>3770 LET tb=k3: IF h&lt;=mb*mb-mb THEN LET tb=CODE m$(h+mb): IF tb&gt;w THEN LET tb=CODE s$(tb-w)</code>]
D 34404 The far terrain tb comes from the location to the north (h+mb), looked up in s$ if it is above 128. In the top row it stays 3.
B 34404,4 Line number 3770 and length 53
B 34408,53,16
b 34461 BASIC line 3771
D 34461 #HTML[<code>3771 IF tb=k8 THEN LET tb=k6</code>]
D 34461 Far terrain 8 is replaced by 6.
B 34461,4 Line number 3771 and length 14
B 34465,14,16
b 34479 BASIC line 3772
D 34479 #HTML[<code>3772 IF NOT tb THEN LET tb=k3</code>]
D 34479 An unset far terrain becomes 3.
B 34479,4 Line number 3772 and length 12
B 34483,12,16
b 34495 BASIC line 3775
D 34495 #HTML[<code>3775 RETURN </code>]
D 34495 End of mprop.
B 34495,4 Line number 3775 and length 2
B 34499,2,16
b 34501 BASIC line 3810
D 34501 #HTML[<code>3810 LET e=o: LET x=dir: LET nx=h+mb*((x=nn OR x=nw OR x=ne)-(x=ss OR x=sw OR x=se))+(x=ea OR x=ne OR x=se)-(x=we OR x=nw OR x=sw): IF nx&lt;l OR nx&gt;mb*mb THEN LET e=l4: LET tb=k3: GO TO de</code>]
D 34501 mnex: the location next to h in direction dir. It checks only that the number is from 1 to 81 (error 14 otherwise). So moving east from the east edge gives the first location of the next row. The exits are checked separately, at line 3860.
B 34501,4 Line number 3810 and length 123
B 34505,123,16
b 34628 BASIC line 3830
D 34628 #HTML[<code>3830 RETURN </code>]
D 34628 End of the subroutine.
B 34628,4 Line number 3830 and length 2
B 34632,2,16
b 34634 BASIC line 3860
D 34634 #HTML[<code>3860 LET e=o: IF c(dir-nn+l) THEN RETURN </code>]
D 34634 cango: can character n go in direction dir? An exit in the map array c is always open.
B 34634,4 Line number 3860 and length 20
B 34638,20,16
b 34658 BASIC line 3865
D 34658 #HTML[<code>3865 IF (NOT sp) OR (sp AND NOT k(dir-nn+l)) THEN LET e=l4: GO TO de</code>]
D 34658 Otherwise the way is open only through a special location. With none, or when its exit array k has no exit that way, the error is 14 ("the way ... is blocked").
B 34658,4 Line number 3865 and length 35
B 34662,35,16
b 34697 BASIC line 3870
D 34697 #HTML[<code>3870 IF o1&gt;lc THEN IF NOT FN a(n,o1) THEN LET e=l4: GO TO de</code>]
D 34697 A special exit may need an object o1, which the character must hold.
B 34697,4 Line number 3870 and length 28
B 34701,28,16
b 34729 BASIC line 3872
D 34729 #HTML[<code>3872 IF o1 AND o1&lt;=lc THEN IF FN l(o1)&lt;&gt;h THEN LET e=l4: GO TO de</code>]
D 34729 Or a character o1, who must be present.
B 34729,4 Line number 3872 and length 30
B 34733,30,16
b 34763 BASIC line 3873
D 34763 #HTML[<code>3873 IF o2&gt;lc THEN IF FN a(n,o2) THEN LET e=l4: GO TO de</code>]
D 34763 It may forbid an object o2: the character must not hold it.
B 34763,4 Line number 3873 and length 27
B 34767,27,16
b 34794 BASIC line 3874
D 34794 #HTML[<code>3874 IF o2 AND o2&lt;=lc THEN IF FN l(o2)=h THEN LET e=l4: GO TO de</code>]
D 34794 Or forbid a character o2, who must not be present.
B 34794,4 Line number 3874 and length 30
B 34798,30,16
b 34828 BASIC line 3879
D 34828 #HTML[<code>3879 RETURN </code>]
D 34828 End of the subroutine.
B 34828,4 Line number 3879 and length 2
B 34832,2,16
b 34834 BASIC line 3902
D 34834 #HTML[<code>3902 GO SUB lf: LET x$=FN i$(l)+&quot; in &quot;</code>]
D 34834 mdesc: describe the location ("You are in ...").
B 34834,4 Line number 3902 and length 22
B 34838,22,16
b 34860 BASIC line 3905
D 34860 #HTML[<code>3905 IF sp THEN LET p=CODE s$(sp,z): IF p THEN LET z$=FN w$(p): IF z$&gt;&quot;&quot; THEN LET x$=x$+z$+(&quot; hall&quot; AND z$(LEN z$-l)=&quot;&&#35;x27;&quot;)+&quot;, which is in &quot;</code>]
D 34860 The name of a special location, with " hall" added when the second last letter of the name is an apostrophe, and then ", which is in ".
B 34860,4 Line number 3905 and length 89
B 34864,89,16
b 34953 BASIC line 3910
D 34953 #HTML[<code>3910 IF te&lt;k8 THEN LET x$=x$+(&quot;an icy waste&quot; AND te=l)+(&quot;a marsh&quot; AND te=z)+(&quot;a plain&quot; AND te=k3)+(&quot;an area of lakes&quot; AND te=k4)+(&quot;a forest&quot; AND te=k5)+(&quot;the mountains&quot; AND te=k6)+(&quot;a cave&quot; AND te=k7)+&quot; in &quot;</code>]
D 34953 The terrain name.
B 34953,4 Line number 3910 and length 165
B 34957,165,16
b 35122 BASIC line 3915
D 35122 #HTML[<code>3915 LET y$=&quot;Hell&quot;: IF h&gt;CODE &quot;-&quot; THEN LET y$=&quot;Midgard&quot;: IF (h-l)-INT ((h-l)/mb)*mb&gt;k4 THEN LET y$=&quot;Asgard&quot;</code>]
D 35122 The region: Hell for locations up to 45; above that, Asgard for the four columns on the right, and Midgard for the rest.
B 35122,4 Line number 3915 and length 71
B 35126,71,16
b 35197 BASIC line 3922
D 35197 #HTML[<code>3922 LET x$=x$+y$: GO TO np</code>]
D 35197 Prints the sentence.
B 35197,4 Line number 3922 and length 14
B 35201,14,16
b 35215 BASIC line 3980
D 35215 #HTML[<code>3980 IF ep THEN RESTORE VAL &quot;9900+e&quot;: READ x$: GO TO np</code>]
D 35215 de: print error message e from the DATA statements at lines 9901-9918.
B 35215,4 Line number 3980 and length 23
B 35219,23,16
b 35242 BASIC line 3990
D 35242 #HTML[<code>3990 RETURN </code>]
D 35242 End of the subroutine.
B 35242,4 Line number 3990 and length 2
B 35246,2,16
b 35248 BASIC line 4010
D 35248 #HTML[<code>4010 LET n=FN r(lc-l)+l: LET p=CODE p$(n,k3): IF FN l(n)&lt;&gt;h THEN LET f=FN f(l,n): IF (FN l(n)=ph AND FN p(n)&gt;RND*k8 AND (f&lt;k5 OR f&gt;l1)) OR p=h THEN GO TO arr</code>]
D 35248 Lines 4000-4620 are the actions of the other characters. Line 4010 may bring a character into the location. Lines 4030-4057 choose one of the characters present, an object on the floor, an object that the character carries, and two other characters.
B 35248,4 Line number 4010 and length 91
B 35252,91,16
b 35343 BASIC line 4020
D 35343 #HTML[<code>4020 LET x=LEN a$: IF NOT x THEN RETURN </code>]
D 35343 No other character is present: return.
B 35343,4 Line number 4020 and length 13
B 35347,13,16
b 35360 BASIC line 4030
D 35360 #HTML[<code>4030 GO SUB v0: LET iv=l: LET s=CODE a$(FN r(x)): LET ll=s: LET b=CODE m$(h,k4+FN r(k6)*z): LET t=CODE c$(s,FN r(k9)+k3)</code>]
D 35360 Clears the parse variables, then picks a random acting character (s), a random object on the floor (b) and a random object held by the character (t).
B 35360,4 Line number 4030 and length 72
B 35364,72,16
b 35436 BASIC line 4035
D 35436 #HTML[<code>4035 IF b THEN IF d$(b,z)&lt;&quot;a&quot; THEN LET b=o</code>]
D 35436 The floor object must be an ordinary object (the name starts with a lower-case letter).
B 35436,4 Line number 4035 and length 21
B 35440,21,16
b 35461 BASIC line 4040
D 35461 #HTML[<code>4040 FOR j=l TO k3: LET n1=CODE a$(FN r(x)): LET n2=CODE a$(FN r(x)): IF n1=s OR n2=s THEN NEXT j: RETURN </code>]
D 35461 Picks two other characters (n1 and n2) at random, trying three times.
B 35461,4 Line number 4040 and length 54
B 35465,54,16
b 35519 BASIC line 4045
D 35519 #HTML[<code>4045 IF RND&lt;l/k4 THEN LET n1=l</code>]
D 35519 A random chance that n1 is the player.
B 35519,4 Line number 4045 and length 14
B 35523,14,16
b 35537 BASIC line 4050
D 35537 #HTML[<code>4050 IF FN f(s,n1)&gt;FN f(s,n2) THEN LET w=n1: LET n1=n2: LET n2=w</code>]
D 35537 Puts the character with the smaller f into n1.
B 35537,4 Line number 4050 and length 38
B 35541,38,16
b 35579 BASIC line 4055
D 35579 #HTML[<code>4055 LET f=FN i(s)&gt;k7: IF RND&lt;l/l0 THEN LET f=NOT f</code>]
D 35579 The flag f is set when FN i(s) is above 7, with a one in ten chance of reversing it.
B 35579,4 Line number 4055 and length 26
B 35583,26,16
b 35609 BASIC line 4057
D 35609 #HTML[<code>4057 IF f AND RND&lt;l/z THEN LET ll=CODE a$(FN r(x)): IF s&lt;&gt;ll THEN LET iv=o: LET f=o</code>]
D 35609 If f is set, there is a random chance of choosing another character from a$ as ll, which clears iv and f.
B 35609,4 Line number 4057 and length 41
B 35613,41,16
b 35654 BASIC line 4060
D 35654 #HTML[<code>4060 IF PEEK fad THEN RETURN </code>]
D 35654 Stops as soon as the player presses ENTER (PEEK fad).
B 35654,4 Line number 4060 and length 8
B 35658,8,16
b 35666 BASIC line 4070
D 35666 #HTML[<code>4070 RANDOMIZE : LET n=s: GO TO VAL &quot;4000+FN r(6)*100&quot;</code>]
D 35666 Picks one of six actions at random with GO TO 4000+FN r(6)*100. The actions are: leave (4105); pick up, drink or eat an object on the floor (4205); drop an object (4310); attack someone or throw something at them (4410); give an object away (4510); or step left or right (4610).
B 35666,4 Line number 4070 and length 26
B 35670,26,16
b 35696 BASIC line 4105
D 35696 #HTML[<code>4105 RANDOMIZE : IF RND&lt;l/z THEN RETURN </code>]
D 35696 A random chance that the character does nothing.
B 35696,4 Line number 4105 and length 11
B 35700,11,16
b 35711 BASIC line 4110
D 35711 #HTML[<code>4110 LET nx=FN r(mb*mb): IF nx=h THEN GO TO VAL &quot;4110&quot;</code>]
D 35711 Picks a random new location that is not the present one.
B 35711,4 Line number 4110 and length 29
B 35715,29,16
b 35744 BASIC line 4115
D 35744 #HTML[<code>4115 GO TO dep</code>]
D 35744 The character leaves (dep).
B 35744,4 Line number 4115 and length 5
B 35748,5,16
b 35753 BASIC line 4205
D 35753 #HTML[<code>4205 IF s=VAL &quot;24&quot; THEN IF (b=CODE &quot;?&quot; OR b=CODE &quot;C&quot;) THEN RETURN </code>]
D 35753 Klepto (character 24) never picks up an axe (63, "?") or a sword (67, "C").
B 35753,4 Line number 4205 and length 28
B 35757,28,16
b 35785 BASIC line 4210
D 35785 #HTML[<code>4210 IF NOT b THEN GO TO VAL &quot;4600&quot;</code>]
D 35785 No object on the floor: do something else (line 4600).
B 35785,4 Line number 4210 and length 13
B 35789,13,16
b 35802 BASIC line 4220
D 35802 #HTML[<code>4220 LET v=CODE &quot;g&quot;: IF b=CODE &quot;F&quot; THEN LET v=CODE &quot;r&quot;</code>]
D 35802 The verb is "get", or "drink" for wine, or "eat" for food.
B 35802,4 Line number 4220 and length 24
B 35806,24,16
b 35830 BASIC line 4222
D 35830 #HTML[<code>4222 IF b=CODE &quot;£&quot; THEN LET v=CODE &quot;v&quot;</code>]
D 35830 Food is eaten.
B 35830,4 Line number 4222 and length 16
B 35834,16,16
b 35850 BASIC line 4223
D 35850 #HTML[<code>4223 IF s=ll THEN LET ep=o</code>]
D 35850 Clears ep when the actor is ll.
B 35850,4 Line number 4223 and length 12
B 35854,12,16
b 35866 BASIC line 4225
D 35866 #HTML[<code>4225 GO SUB dov: LET ep=l: IF e THEN RETURN </code>]
D 35866 Performs the verb.
B 35866,4 Line number 4225 and length 16
B 35870,16,16
b 35886 BASIC line 4230
D 35886 #HTML[<code>4230 GO TO rep</code>]
D 35886 Repeats the action.
B 35886,4 Line number 4230 and length 5
B 35890,5,16
b 35895 BASIC line 4310
D 35895 #HTML[<code>4310 IF f OR NOT t THEN GO TO VAL &quot;4600&quot;</code>]
D 35895 When f is set, or the character holds nothing, it moves instead (line 4600).
B 35895,4 Line number 4310 and length 15
B 35899,15,16
b 35914 BASIC line 4320
D 35914 #HTML[<code>4320 LET v=CODE &quot;l&quot;: LET b=t: GO SUB dov: IF e THEN RETURN </code>]
D 35914 The verb is "drop".
B 35914,4 Line number 4320 and length 23
B 35918,23,16
b 35941 BASIC line 4330
D 35941 #HTML[<code>4330 GO TO rep</code>]
D 35941 Repeats the action.
B 35941,4 Line number 4330 and length 5
B 35945,5,16
b 35950 BASIC line 4410
D 35950 #HTML[<code>4410 LET b=n2: IF FN f(n,b)&lt;k7 OR ll=b THEN GO TO VAL &quot;4600&quot;</code>]
D 35950 The target is n2. If f is below 7, or the target is ll, line 4600 moves the character instead.
B 35950,4 Line number 4410 and length 32
B 35954,32,16
b 35986 BASIC line 4415
D 35986 #HTML[<code>4415 LET v=CODE &quot;j&quot;: IF s&lt;&gt;ll THEN GO TO dov</code>]
D 35986 The verb is "attack"; when the actor is not ll, it goes straight to the verb routine.
B 35986,4 Line number 4415 and length 19
B 35990,19,16
b 36009 BASIC line 4420
D 36009 #HTML[<code>4420 IF NOT t OR RND&gt;l/k3 THEN GO SUB rep: GO TO dov</code>]
D 36009 With no object, or by chance, a plain attack: the action is announced (rep) and then carried out (dov).
B 36009,4 Line number 4420 and length 21
B 36013,21,16
b 36034 BASIC line 4430
D 36034 #HTML[<code>4430 LET v=CODE &quot;m&quot;: LET c=b: LET b=t: GO SUB rep: GO TO dov</code>]
D 36034 Otherwise the character throws the object at the target.
B 36034,4 Line number 4430 and length 28
B 36038,28,16
b 36066 BASIC line 4510
D 36066 #HTML[<code>4510 LET c=n1: IF NOT t OR FN f(s,c)&gt;k3 THEN RETURN </code>]
D 36066 The recipient is n1. The character must hold something, and f must not exceed 3.
B 36066,4 Line number 4510 and length 23
B 36070,23,16
b 36093 BASIC line 4520
D 36093 #HTML[<code>4520 LET b=t: LET v=CODE &quot;s&quot;: IF s=ll THEN GO SUB rep</code>]
D 36093 The verb is "give".
B 36093,4 Line number 4520 and length 24
B 36097,24,16
b 36121 BASIC line 4530
D 36121 #HTML[<code>4530 GO TO dov</code>]
D 36121 Performs it.
B 36121,4 Line number 4530 and length 5
B 36125,5,16
b 36130 BASIC line 4610
D 36130 #HTML[<code>4610 GO SUB VAL &quot;600+20*d(s)&quot;: IF e THEN GO SUB VAL &quot;620-d(s)*20&quot;</code>]
D 36130 Moves the character one step left or right, depending on its facing, and the other way if that fails.
B 36130,4 Line number 4610 and length 35
B 36134,35,16
b 36169 BASIC line 4620
D 36169 #HTML[<code>4620 RETURN </code>]
D 36169 End of the subroutine.
B 36169,4 Line number 4620 and length 2
B 36173,2,16
b 36175 BASIC line 5007
D 36175 #HTML[<code>5007 LET x$=x$+&quot;.&quot;: IF x$(l)&gt;=&quot;a&quot; AND x$(l)&lt;=&quot;z&quot; THEN LET x$(l)=CHR$ (CODE x$(l)-ww)</code>]
D 36175 np and pr: print x$ in the text window, breaking it into lines of 32 characters (lines 5010-5021).
B 36175,4 Line number 5007 and length 52
B 36179,52,16
b 36231 BASIC line 5010
D 36231 #HTML[<code>5010 LET r=VAL &quot;609&quot;: IF LEN x$&lt;ww+l THEN RANDOMIZE USR VAL &quot;23760&quot;: LET n$(r TO )=x$: GO TO VAL &quot;5020&quot;</code>]
D 36231 A text shorter than the window width is printed at once. The machine code at 23760 (the first byte after the REM token) is called, and the text is copied into n$ at position 609 and printed (line 5020).
B 36231,4 Line number 5010 and length 51
B 36235,51,16
b 36286 BASIC line 5014
D 36286 #HTML[<code>5014 LET f=l: FOR k=ww+l TO z STEP -l: IF x$(k)&lt;&gt;&quot; &quot; THEN NEXT k: LET k=ww+l: LET f=o</code>]
D 36286 A longer text is broken at the last space within the width.
B 36286,4 Line number 5014 and length 45
B 36290,45,16
b 36335 BASIC line 5016
D 36335 #HTML[<code>5016 RANDOMIZE USR VAL &quot;23760&quot;: LET n$(r TO )=x$( TO k-l): LET x$=x$(k+f TO ): GO SUB VAL &quot;5020&quot;: GO TO pr</code>]
D 36335 Prints the first part and then the rest (which goes through pr again).
B 36335,4 Line number 5016 and length 54
B 36339,54,16
b 36393 BASIC line 5020
D 36393 #HTML[<code>5020 RANDOMIZE USR priad: IF pf THEN LPRINT n$(r TO )</code>]
D 36393 Shows the text window with priad, and sends the line to the printer if the printer flag pf is set.
B 36393,4 Line number 5020 and length 20
B 36397,20,16
b 36417 BASIC line 5021
D 36417 #HTML[<code>5021 RANDOMIZE : RETURN </code>]
D 36417 Reseeds the random number generator and returns.
B 36417,4 Line number 5021 and length 4
B 36421,4,16
b 36425 BASIC line 5030
D 36425 #HTML[<code>5030 LET x$=&quot;&quot;: GO TO pr</code>]
D 36425 Prints an empty line.
B 36425,4 Line number 5030 and length 11
B 36429,11,16
b 36440 BASIC line 5040
D 36440 #HTML[<code>5040 LET e=l: LET x$=&quot;refuses&quot;</code>]
D 36440 The sentence "<name> refuses to <verb>" is built from line 5045; e=1 signals the failure.
B 36440,4 Line number 5040 and length 19
B 36444,19,16
b 36463 BASIC line 5045
D 36463 #HTML[<code>5045 LET f=o: LET x$=FN w$(s)+&quot; &quot;+x$+&quot; to &quot;+FN w$(v): GO TO VAL &quot;5053&quot;</code>]
D 36463 Builds "<name> refuses to <verb>" (f=0).
B 36463,4 Line number 5045 and length 46
B 36467,46,16
b 36513 BASIC line 5050
D 36513 #HTML[<code>5050 LET f=l: LET x$=FN v$(s,FN w$(v))</code>]
D 36513 The sentence "<name> <verb>s" for a character that does something (FN v$).
B 36513,4 Line number 5050 and length 23
B 36517,23,16
b 36540 BASIC line 5053
D 36540 #HTML[<code>5053 LET y=VAL &quot;5060&quot;: LET x=b: LET y$=&quot;&quot;: GO SUB y: LET x=im: LET y$=&quot;with&quot;: GO SUB y: LET x=so: LET y$=&quot;from&quot;: GO SUB y: LET x=c: LET y$=&quot;to&quot;: IF v=CODE &quot;m&quot; THEN LET y$=&quot;at&quot;</code>]
D 36540 Adds the parts of the command to the sentence, each with a preposition: the object, "with" the instrument, "from" the source, "to" the recipient, and "for" the exchanged item.
B 36540,4 Line number 5053 and length 97
B 36544,97,16
b 36641 BASIC line 5054
D 36641 #HTML[<code>5054 IF v=CODE &quot;p&quot; THEN LET y$=&quot;in&quot;</code>]
D 36641 The verb "put" uses "in" instead of "to".
B 36641,4 Line number 5054 and length 17
B 36645,17,16
b 36662 BASIC line 5055
D 36662 #HTML[<code>5055 GO SUB y: LET x=ex: LET y$=&quot;for&quot;: GO SUB y: GO TO np</code>]
D 36662 Adds the recipient with its preposition, then the exchanged item with "for", and prints the sentence.
B 36662,4 Line number 5055 and length 26
B 36666,26,16
b 36692 BASIC line 5060
D 36692 #HTML[<code>5060 IF x THEN LET x$=x$+(&quot; &quot; AND y$&gt;&quot;&quot;)+y$+&quot; &quot;+FN t$(x)</code>]
D 36692 Appends one part, with a preposition when y$ is not empty.
B 36692,4 Line number 5060 and length 36
B 36696,36,16
b 36732 BASIC line 5065
D 36732 #HTML[<code>5065 RETURN </code>]
D 36732 End of the subroutine.
B 36732,4 Line number 5065 and length 2
B 36736,2,16
b 36738 BASIC line 5105
D 36738 #HTML[<code>5105 POKE fad,o: LET a$=&quot;&quot;: LET he=o: LET neg=o: LET ct=o: LET op=o: LET c$(l,l3 TO l4)=CHR$ h+CHR$ INT (RND*ww): GO SUB mprop: GO SUB gter: GO SUB mdesc: FOR k=l TO z: FOR j=l TO ww: LET g$(k,j)=o$: NEXT j: NEXT k</code>]
D 36738 nloc: the player arrives at a new location. Draws the scenery (gter), places the objects and characters, and prints the description.
B 36738,4 Line number 5105 and length 117
B 36742,117,16
b 36859 BASIC line 5110
D 36859 #HTML[<code>5110 LET y=o: FOR j=k6 TO l6 STEP z</code>]
D 36859 Goes through the six floor slots of the location.
B 36859,4 Line number 5110 and length 16
B 36863,16,16
b 36879 BASIC line 5112
D 36879 #HTML[<code>5112 LET g=CODE m$(h,j): LET x=CODE m$(h,j+l): IF NOT g AND RND&gt;z/k3 AND fo&lt;ln THEN LET x=FN r(z): LET m$(h,j TO j+l)=CHR$ VAL &quot;70+26*(x=1)&quot;+CHR$ INT (RND*ww): LET fo=fo+x: GO TO VAL &quot;5112&quot;</code>]
D 36879 While the counter fo is below ln, an empty slot may be filled at random with a new object: food (a pound sign, code 96) or wine (F, code 70).
B 36879,4 Line number 5112 and length 108
B 36883,108,16
b 36991 BASIC line 5113
D 36991 #HTML[<code>5113 IF x=con THEN GO TO VAL &quot;5120&quot;</code>]
D 36991 An object inside the container is skipped.
B 36991,4 Line number 5113 and length 16
B 36995,16,16
b 37011 BASIC line 5114
D 37011 #HTML[<code>5114 IF CODE g$(z,x+l) THEN LET m$(h,j+l)=CHR$ INT (RND*ww): GO TO VAL &quot;5112&quot;</code>]
D 37011 An occupied floor position gets a new random position.
B 37011,4 Line number 5114 and length 41
B 37015,41,16
b 37056 BASIC line 5116
D 37056 #HTML[<code>5116 IF NOT ct THEN IF g=CODE &quot;D&quot; OR g=CODE &quot;I&quot; THEN LET ct=g: LET cx=x: LET g$(z,x+l)=CHR$ g+CHR$ o: GO TO VAL &quot;5120&quot;</code>]
D 37056 The first object with container code 68 or 73 becomes the container of the location (ct, at position cx). It is put into the floor row, but it is not drawn here.
B 37056,4 Line number 5116 and length 58
B 37060,58,16
b 37118 BASIC line 5118
D 37118 #HTML[<code>5118 IF g THEN LET d=RND&gt;l/z: GO SUB gp</code>]
D 37118 Draws the object at a random facing.
B 37118,4 Line number 5118 and length 16
B 37122,16,16
b 37138 BASIC line 5120
D 37138 #HTML[<code>5120 NEXT j: LET y=o: FOR g=l TO lc: IF FN l(g)&lt;&gt;h THEN GO TO VAL &quot;5130&quot;</code>]
D 37138 Goes through the characters that are in this location.
B 37138,4 Line number 5120 and length 34
B 37142,34,16
b 37176 BASIC line 5121
D 37176 #HTML[<code>5121 LET x=FN x(g): IF CODE g$(l,x+l) THEN LET c$(g,l4)=CHR$ INT (RND*ww): GO TO VAL &quot;5121&quot;</code>]
D 37176 A character on an occupied position gets a new random position.
B 37176,4 Line number 5121 and length 49
B 37180,49,16
b 37229 BASIC line 5122
D 37229 #HTML[<code>5122 IF g&gt;l THEN LET c$(g,bs+k8)=FN s$(g)</code>]
D 37229 Characters other than the player have field bs+8 set from FN s$.
B 37229,4 Line number 5122 and length 25
B 37233,25,16
b 37258 BASIC line 5125
D 37258 #HTML[<code>5125 LET d=d(g): GO SUB gp</code>]
D 37258 Draws the character.
B 37258,4 Line number 5125 and length 12
B 37262,12,16
b 37274 BASIC line 5130
D 37274 #HTML[<code>5130 NEXT g: IF NOT PEEK fad THEN GO SUB VAL &quot;6200&quot;</code>]
D 37274 Unless ENTER was pressed, prints the list of what is here (line 6200).
B 37274,4 Line number 5130 and length 19
B 37278,19,16
b 37297 BASIC line 5135
D 37297 #HTML[<code>5135 IF h&lt;&gt;CODE &quot;P&quot; THEN RETURN </code>]
D 37297 Only location 80 (code P) goes on to line 5140.
B 37297,4 Line number 5135 and length 10
B 37301,10,16
b 37311 BASIC line 5140
D 37311 #HTML[<code>5140 GO SUB lf: FOR i=z TO lc-z: LET n=i: IF FN l(n)&lt;&gt;h THEN GO SUB arr</code>]
D 37311 In that location the characters from 2 to lc-z that are elsewhere arrive (arr), one after another.
B 37311,4 Line number 5140 and length 33
B 37315,33,16
b 37348 BASIC line 5142
D 37348 #HTML[<code>5142 LET x$=FN w$(n)+&quot; congratulates you.&quot;: GO SUB pr: RANDOMIZE : GO SUB VAL &quot;4110&quot;: IF NOT PEEK fad THEN NEXT i</code>]
D 37348 Each one prints "<name> congratulates you."
B 37348,4 Line number 5142 and length 58
B 37352,58,16
b 37410 BASIC line 5150
D 37410 #HTML[<code>5150 GO SUB lf: RETURN </code>]
D 37410 Leaves the screen with lf.
B 37410,4 Line number 5150 and length 6
B 37414,6,16
b 37420 BASIC line 5205
D 37420 #HTML[<code>5205 LET y=y+l: LET x=l: LET w=l: IF y&gt;l6 THEN LET w=-l: LET x=ww</code>]
D 37420 efi: finds an entry place for an arriving character. The target y moves up by one, and the entry place x starts at the left edge, or at the right edge when y is above 16.
B 37420,4 Line number 5205 and length 35
B 37424,35,16
b 37459 BASIC line 5210
D 37459 #HTML[<code>5210 IF CODE g$(l,x) OR ABS (x-y)&lt;z THEN LET x=x+w: GO TO VAL &quot;5210&quot;</code>]
D 37459 Skips places that are occupied or within two places of the target.
B 37459,4 Line number 5210 and length 35
B 37463,35,16
b 37498 BASIC line 5215
D 37498 #HTML[<code>5215 LET x=x-l: LET y=y-l: LET d=y&gt;x: RETURN </code>]
D 37498 Steps back one place; d is the facing of the entering character.
B 37498,4 Line number 5215 and length 23
B 37502,23,16
b 37525 BASIC line 5300
D 37525 #HTML[<code>5300 LET a$=&quot;&quot;: IF d$(t,z)&gt;&quot;Z&quot; THEN GO TO VAL &quot;5309&quot;</code>]
D 37525 Klepto steals an object when there is no room for it on the floor.
B 37525,4 Line number 5300 and length 29
B 37529,29,16
b 37558 BASIC line 5305
D 37558 #HTML[<code>5305 LET z$=CHR$ t+CHR$ y: FOR j=k6 TO l6 STEP z: LET t=CODE m$(h,j): LET y=CODE m$(h,j+l): IF t=ct OR d$(t,z)&lt;&quot;a&quot; THEN NEXT j: LET j=l6</code>]
D 37558 Klepto looks for a floor slot to take from. The slot must hold neither the container nor a named object; if no slot qualifies, the last slot is used. The new object is kept in z$ meanwhile.
B 37558,4 Line number 5305 and length 74
B 37562,74,16
b 37636 BASIC line 5306
D 37636 #HTML[<code>5306 LET m$(h,j TO j+l)=z$: IF y=con THEN LET y=cx</code>]
D 37636 The new object is put in that slot. An object that was in a container is put at the container position.
B 37636,4 Line number 5306 and length 29
B 37640,29,16
b 37669 BASIC line 5309
D 37669 #HTML[<code>5309 LET n=VAL &quot;24&quot;: LET g=n: LET x=FN x(n): LET x2=y-SGN (y-x): IF h&lt;&gt;FN l(n) THEN GO SUB efi: LET x2=y-d+NOT d: LET y=o: GO SUB gp</code>]
D 37669 Klepto (character 24) is made ready to walk to the object. If he is elsewhere, he enters first (efi).
B 37669,4 Line number 5309 and length 70
B 37673,70,16
b 37743 BASIC line 5310
D 37743 #HTML[<code>5310 LET e=k4: GO SUB de: LET y=o: LET x1=x: LET z$=g$(l,x2+l): GO SUB gm: LET x=x2: GO SUB gget: LET x2=x1: LET x1=x: LET g=n: GO SUB gm: LET g$(l,x1+l)=z$: LET x=x2: LET d=d(n): GO SUB gp</code>]
D 37743 Prints the Klepto message (error 4), then he walks to the object, picks it up (gget) and goes back.
B 37743,4 Line number 5310 and length 107
B 37747,107,16
b 37854 BASIC line 5312
D 37854 #HTML[<code>5312 GO SUB gdropo: RANDOMIZE : LET ep=o: LET oh=h</code>]
D 37854 Drops the object (gdropo) and reseeds the random number generator.
B 37854,4 Line number 5312 and length 22
B 37858,22,16
b 37880 BASIC line 5315
D 37880 #HTML[<code>5315 LET dir=nn+INT (RND*k8): GO SUB mnex: IF e OR oh=nx THEN GO TO VAL &quot;5315&quot;</code>]
D 37880 Picks a random direction and repeats while the way is blocked or leads back to the same location.
B 37880,4 Line number 5315 and length 40
B 37884,40,16
b 37924 BASIC line 5316
D 37924 #HTML[<code>5316 LET h=nx: FOR j=k6 TO l6 STEP z: IF CODE m$(h,j) THEN NEXT j: GO TO VAL &quot;5315&quot;</code>]
D 37924 The new location must have a free floor slot; if not, another direction is tried.
B 37924,4 Line number 5316 and length 39
B 37928,39,16
b 37967 BASIC line 5317
D 37967 #HTML[<code>5317 LET x=INT (RND*ww): FOR k=k7 TO l7 STEP z: IF CODE m$(h,k)=x THEN GO TO VAL &quot;5317&quot;</code>]
D 37967 A random position that is not already taken by an object in the container slots.
B 37967,4 Line number 5317 and length 43
B 37971,43,16
b 38014 BASIC line 5320
D 38014 #HTML[<code>5320 LET m$(h,j TO j+l)=CHR$ t+CHR$ x: LET n=VAL &quot;24&quot;: GO SUB mo: LET ep=l: LET h=oh: LET e=l: RETURN </code>]
D 38014 Puts the object in the new location, moves Klepto there (mo) and restores h.
B 38014,4 Line number 5320 and length 51
B 38018,51,16
b 38069 BASIC line 5405
D 38069 #HTML[<code>5405 LET s=o: LET v=o: LET b=o: LET im=o: LET so=o: LET c=o: LET ex=o: LET ca=o: LET qu=o: LET sc=o: RETURN </code>]
D 38069 Clears the parser variables s, v, b, im, so, c, ex, ca, qu and sc.
B 38069,4 Line number 5405 and length 58
B 38073,58,16
b 38131 BASIC line 5450
D 38131 #HTML[<code>5450 LET n=s: LET g=n: LET t=b: LET q=FN k(n): IF NOT q THEN LET y$=&quot;of hunger&quot;: GO TO die</code>]
D 38131 dov: carry out verb v for character s, by GO TO 50*v-4000 (line 5455).
B 38131,4 Line number 5450 and length 49
B 38135,49,16
b 38184 BASIC line 5455
D 38184 #HTML[<code>5455 LET m=k5: GO SUB css: LET h=FN l(n): GO TO VAL &quot;50*v-4000&quot;</code>]
D 38184 Takes strength off the character (css, m=k5) and then jumps to the verb routine at 50*v-4000.
B 38184,4 Line number 5455 and length 34
B 38188,34,16
b 38222 BASIC line 5456
D 38222 #HTML[<code>5456 RETURN </code>]
D 38222 End of dov.
B 38222,4 Line number 5456 and length 2
B 38226,2,16
b 38228 BASIC line 5500
D 38228 #HTML[<code>5500 IF a$&gt;&quot;&quot; THEN GO TO VAL &quot;5512&quot;</code>]
D 38228 Builds the list a$ of the characters present (excluding the player), unless it exists already.
B 38228,4 Line number 5500 and length 16
B 38232,16,16
b 38248 BASIC line 5502
D 38248 #HTML[<code>5502 LET a$=&quot;&quot;: FOR j=l TO ww: LET x=CODE g$(l,j): IF x&gt;l THEN LET a$=a$+CHR$ x</code>]
D 38248 Collects the character numbers above 1 from the character row of the floor array into a$.
B 38248,4 Line number 5502 and length 42
B 38252,42,16
b 38294 BASIC line 5505
D 38294 #HTML[<code>5505 IF PEEK fad THEN LET a$=&quot;&quot;: RETURN </code>]
D 38294 Stops when ENTER was pressed.
B 38294,4 Line number 5505 and length 15
B 38298,15,16
b 38313 BASIC line 5510
D 38313 #HTML[<code>5510 NEXT j</code>]
D 38313 Next position.
B 38313,4 Line number 5510 and length 3
B 38317,3,16
b 38320 BASIC line 5512
D 38320 #HTML[<code>5512 LET y=k3-LEN a$: IF RND&lt;l/z OR y=SGN y THEN RETURN </code>]
D 38320 Returns at random, or when two to four characters are present.
B 38320,4 Line number 5512 and length 24
B 38324,24,16
b 38348 BASIC line 5515
D 38348 #HTML[<code>5515 IF y&gt;o THEN GO TO VAL &quot;5524&quot;</code>]
D 38348 With none or one present, someone arrives (line 5524).
B 38348,4 Line number 5515 and length 14
B 38352,14,16
b 38366 BASIC line 5517
D 38366 #HTML[<code>5517 LET p=INT (RND*l1)+k3</code>]
D 38366 With five or more present, one of them leaves: p is a random number from 3 to 13.
B 38366,4 Line number 5517 and length 14
B 38370,14,16
b 38384 BASIC line 5518
D 38384 #HTML[<code>5518 FOR j=l TO k8: LET n=CODE a$(INT (RND*LEN a$)+l): IF FN p(n)&lt;p OR FN g(n)&gt;p THEN NEXT j</code>]
D 38384 Picks one of the characters present at random (up to eight tries), subject to the tests FN p(n)<p and FN g(n)>p.
B 38384,4 Line number 5518 and length 47
B 38388,47,16
b 38435 BASIC line 5519
D 38435 #HTML[<code>5519 LET h0=FN l(n)</code>]
D 38435 The location of the chosen character.
B 38435,4 Line number 5519 and length 10
B 38439,10,16
b 38449 BASIC line 5520
D 38449 #HTML[<code>5520 LET oh=h: LET dir=INT (RND*k8)+nn: LET h=h0: LET ep=o: GO SUB mnex: LET h=oh: IF e THEN GO TO VAL &quot;5520&quot;</code>]
D 38449 Picks a random direction and the neighbouring location in that direction (mnex, line 3810), and tries again until that location number is from 1 to 81. The exits of the location are not checked. So the character can leave through a wall, and from the east or west edge it comes out on the next row.
B 38449,4 Line number 5520 and length 58
B 38453,58,16
b 38511 BASIC line 5521
D 38511 #HTML[<code>5521 LET ep=l: IF h0=h THEN GO TO dep</code>]
D 38511 A character that is here departs (dep).
B 38511,4 Line number 5521 and length 17
B 38515,17,16
b 38532 BASIC line 5522
D 38532 #HTML[<code>5522 IF h=nx THEN GO TO arr</code>]
D 38532 A character whose destination is here arrives (arr).
B 38532,4 Line number 5522 and length 11
B 38536,11,16
b 38547 BASIC line 5523
D 38547 #HTML[<code>5523 LET c$(n,l3 TO l4)=CHR$ nx+CHR$ INT (RND*ww): RETURN </code>]
D 38547 Otherwise the character is moved to the new location without being shown.
B 38547,4 Line number 5523 and length 28
B 38551,28,16
b 38579 BASIC line 5524
D 38579 #HTML[<code>5524 IF PEEK fad THEN RETURN </code>]
D 38579 Stops when ENTER was pressed.
B 38579,4 Line number 5524 and length 8
B 38583,8,16
b 38591 BASIC line 5525
D 38591 #HTML[<code>5525 FOR j=l TO k9: LET n=INT (RND*lc)+l: IF FN l(n)=h THEN NEXT j: RETURN </code>]
D 38591 Tries up to nine random characters, looking for one that is not here.
B 38591,4 Line number 5525 and length 35
B 38595,35,16
b 38630 BASIC line 5526
D 38630 #HTML[<code>5526 GO TO arr</code>]
D 38630 That character arrives (arr).
B 38630,4 Line number 5526 and length 5
B 38634,5,16
b 38639 BASIC line 5610
D 38639 #HTML[<code>5610 LET x$=FN v$(n,&quot;die&quot;)+&quot; &quot;+y$: GO SUB np</code>]
D 38639 die: character n dies; its objects are scattered over the map.
B 38639,4 Line number 5610 and length 28
B 38643,28,16
b 38671 BASIC line 5615
D 38671 #HTML[<code>5615 FOR j=k4 TO bs: LET t=CODE c$(n,j): IF NOT t THEN GO TO VAL &quot;5619&quot;</code>]
D 38671 For each ordinary carrying slot (4 to bs) that holds an object:
B 38671,4 Line number 5615 and length 34
B 38675,34,16
b 38709 BASIC line 5616
D 38709 #HTML[<code>5616 LET q=FN r(mb*mb): IF q=h THEN GO TO VAL &quot;5616&quot;</code>]
D 38709 Picks a random location other than this one.
B 38709,4 Line number 5616 and length 27
B 38713,27,16
b 38740 BASIC line 5617
D 38740 #HTML[<code>5617 FOR k=k6 TO l6 STEP z: IF CODE m$(q,k) THEN NEXT k: GO TO VAL &quot;5616&quot;</code>]
D 38740 It must have a free floor slot (k).
B 38740,4 Line number 5617 and length 33
B 38744,33,16
b 38777 BASIC line 5618
D 38777 #HTML[<code>5618 GO SUB VAL &quot;3170&quot;: LET m$(q,k TO k+l)=CHR$ t+CHR$ INT (RND*ww)</code>]
D 38777 Takes the object off the character (line 3170) and puts it in that slot at a random position.
B 38777,4 Line number 5618 and length 34
B 38781,34,16
b 38815 BASIC line 5619
D 38815 #HTML[<code>5619 NEXT j</code>]
D 38815 Next slot.
B 38815,4 Line number 5619 and length 3
B 38819,3,16
b 38822 BASIC line 5620
D 38822 #HTML[<code>5620 LET a$=&quot;&quot;: LET y=-l2: BEEP l/z,y: PAUSE z: BEEP l/z,y: PAUSE z: BEEP l/k6,y: PAUSE z: BEEP l/z,y</code>]
D 38822 Clears the list a$ and plays the four beeps of the death jingle.
B 38822,4 Line number 5620 and length 52
B 38826,52,16
b 38878 BASIC line 5621
D 38878 #HTML[<code>5621 IF n=l THEN LET z$=VAL$ &quot;CHR$ 30+CHR$ 39+CHR$ 21&quot;: LET nx=CODE z$(FN r(k3)): IF nx=h THEN GO TO VAL &quot;5621&quot;</code>]
D 38878 The player returns at location 30, 39 or 21, chosen at random and never the current one.
B 38878,4 Line number 5621 and length 55
B 38882,55,16
b 38937 BASIC line 5622
D 38937 #HTML[<code>5622 IF n&gt;l THEN LET nx=FN r(mb*mb): IF nx=h THEN GO TO VAL &quot;5622&quot;</code>]
D 38937 Any other character goes to a random location.
B 38937,4 Line number 5622 and length 34
B 38941,34,16
b 38975 BASIC line 5625
D 38975 #HTML[<code>5625 LET g=n: LET x=FN x(n): LET y=o: LET d=d(n): GO SUB gp: GO SUB glie: PAUSE ww*k3</code>]
D 38975 Draws the body: the character, then lying down (glie), and a pause of ww*3 frames.
B 38975,4 Line number 5625 and length 44
B 38979,44,16
b 39023 BASIC line 5630
D 39023 #HTML[<code>5630 LET m=ww*ww: GO SUB csa: LET c$(n,l3)=CHR$ nx: LET e=l: IF n=l THEN LET ph=o: LET h=nx: GO TO nloc</code>]
D 39023 Restores the strength (csa with m=ww*ww) and stores the new location. For the player, the game then moves there (nloc).
B 39023,4 Line number 5630 and length 56
B 39027,56,16
b 39083 BASIC line 5640
D 39083 #HTML[<code>5640 GO SUB glie: RETURN </code>]
D 39083 Another character: the body is drawn again.
B 39083,4 Line number 5640 and length 8
B 39087,8,16
b 39095 BASIC line 5655
D 39095 #HTML[<code>5655 LET att=FN x(s): LET def=FN x(b): IF ABS (att-def)=z THEN LET x=ABS ((att+def)/z)+l: IF NOT CODE g$(l,x) AND NOT CODE g$(z,x) THEN GO TO VAL &quot;5690&quot;</code>]
D 39095 gap: brings a fighter and its target to the right distance. When they are exactly two places apart, with the place between them free, nothing moves (line 5690).
B 39095,4 Line number 5655 and length 86
B 39099,86,16
b 39185 BASIC line 5660
D 39185 #HTML[<code>5660 LET w=def+l: LET d=d(b)-NOT d(b)</code>]
D 39185 Starts looking for a place beside the defender, on the side it faces.
B 39185,4 Line number 5660 and length 23
B 39189,23,16
b 39212 BASIC line 5665
D 39212 #HTML[<code>5665 IF w+d&lt;z OR w+d&gt;ww-l THEN LET d=-d</code>]
D 39212 Bounces off the ends of the row.
B 39212,4 Line number 5665 and length 22
B 39216,22,16
b 39238 BASIC line 5670
D 39238 #HTML[<code>5670 IF (CODE g$(l,w) AND CODE g$(l,w)&lt;&gt;b) OR CODE g$(l,w+d) OR CODE g$(z,w+d) OR CODE g$(l,w+d+d) THEN LET w=w+d: GO TO VAL &quot;5665&quot;</code>]
D 39238 Skips places that are occupied.
B 39238,4 Line number 5670 and length 74
B 39242,74,16
b 39316 BASIC line 5675
D 39316 #HTML[<code>5675 LET y=o: LET g=b: LET x1=def: LET def=w-l: LET x2=def: GO SUB gm: LET c$(b,l4)=CHR$ x2: LET g=s: LET x1=att: LET att=def+d+d: LET x2=att: GO SUB gm: LET c$(s,l4)=CHR$ x2</code>]
D 39316 Moves the defender, then the attacker (two places further along), and stores their new positions.
B 39316,4 Line number 5675 and length 105
B 39320,105,16
b 39425 BASIC line 5690
D 39425 #HTML[<code>5690 IF d(s)&lt;&gt;(att&lt;def) THEN LET n=s: GO SUB gturn</code>]
D 39425 Turns the attacker to face the defender if needed.
B 39425,4 Line number 5690 and length 28
B 39429,28,16
b 39457 BASIC line 5692
D 39457 #HTML[<code>5692 IF d(b)&lt;&gt;(def&lt;att) THEN LET n=b: GO SUB gturn: LET n=s</code>]
D 39457 Turns the defender to face the attacker if needed.
B 39457,4 Line number 5692 and length 33
B 39461,33,16
b 39494 BASIC line 5694
D 39494 #HTML[<code>5694 RETURN </code>]
D 39494 End of gap.
B 39494,4 Line number 5694 and length 2
B 39498,2,16
b 39500 BASIC line 5705
D 39500 #HTML[<code>5705 LET a$=&quot;&quot;: LET y=FN x(n): GO SUB efi: LET x1=y: LET y=o: LET g=n: LET x2=x: GO SUB gm: LET d=d(n): GO SUB gp: LET c$(n,l3 TO l4)=CHR$ nx+CHR$ INT (RND*ww): LET x$=FN w$(n)+&quot; leaves.&quot;: GO TO pr</code>]
D 39500 dep: character n leaves the location.
B 39500,4 Line number 5705 and length 111
B 39504,111,16
b 39615 BASIC line 5750
D 39615 #HTML[<code>5750 LET y=INT (RND*ww): IF CODE g$(l,y+l) THEN GO TO arr</code>]
D 39615 arr: character n arrives at the location.
B 39615,4 Line number 5750 and length 28
B 39619,28,16
b 39647 BASIC line 5755
D 39647 #HTML[<code>5755 IF a$&gt;&quot;&quot; THEN LET a$=a$+CHR$ n</code>]
D 39647 Adds the arriving character to the list a$.
B 39647,4 Line number 5755 and length 17
B 39651,17,16
b 39668 BASIC line 5760
D 39668 #HTML[<code>5760 LET x$=FN w$(n)+&quot; arrives.&quot;: GO SUB pr: LET c$(n,bs+k8)=FN s$(n): GO SUB efi: LET g=n: LET x1=x: LET x2=y: LET y=o: LET d=d(n): GO SUB gp: GO SUB gm: LET c$(n,l3 TO l4)=CHR$ h+CHR$ x2: RETURN </code>]
D 39668 Prints " arrives.", draws the character at the entry place, moves it into position (gm), and stores its location and place.
B 39668,4 Line number 5760 and length 112
B 39672,112,16
b 39784 BASIC line 5900
D 39784 #HTML[<code>5900 GO TO VAL &quot;600&quot;</code>]
D 39784 The command "l": jumps to line 600.
B 39784,4 Line number 5900 and length 8
B 39788,8,16
b 39796 BASIC line 5950
D 39796 #HTML[<code>5950 GO TO VAL &quot;620&quot;</code>]
D 39796 The command "r": jumps to line 620.
B 39796,4 Line number 5950 and length 8
B 39800,8,16
b 39808 BASIC line 6020
D 39808 #HTML[<code>6020 GO SUB lf: LET x$=&quot;            VALHALLA&quot;: GO SUB pr: LET pa=l: GO SUB lf: LET x$=&quot;Enter any command to continue...&quot;: GO SUB pr: GO SUB lf</code>]
D 39808 "pause".
B 39808,4 Line number 6020 and length 92
B 39812,92,16
b 39904 BASIC line 6030
D 39904 #HTML[<code>6030 IF PEEK fad THEN GO TO synt</code>]
D 39904 When ENTER is pressed, the game parses the line again.
B 39904,4 Line number 6030 and length 12
B 39908,12,16
b 39920 BASIC line 6040
D 39920 #HTML[<code>6040 GO TO VAL &quot;6030&quot;</code>]
D 39920 Otherwise it keeps waiting.
B 39920,4 Line number 6040 and length 9
B 39924,9,16
b 39933 BASIC line 6050
D 39933 #HTML[<code>6050 RANDOMIZE USR VAL &quot;23792&quot;: LET x$=&quot;Game position saved.&quot;: GO TO pr</code>]
D 39933 "save" (#R23792).
B 39933,4 Line number 6050 and length 42
B 39937,42,16
b 39979 BASIC line 6100
D 39979 #HTML[<code>6100 LET n=l: GO TO blist</code>]
D 39979 Lists what the player carries (blist for character 1).
B 39979,4 Line number 6100 and length 12
B 39983,12,16
b 39995 BASIC line 6200
D 39995 #HTML[<code>6200 LET a=l</code>]
D 39995 The command "who": a=1 selects the row of characters in the floor array.
B 39995,4 Line number 6200 and length 5
B 39999,5,16
b 40004 BASIC line 6210
D 40004 #HTML[<code>6210 GO SUB lf: LET p=o: LET y=o: LET y$=&quot;                                &quot;: LET x$=y$: FOR j=l TO ww: LET x=CODE g$(a,j): IF x THEN LET y=l: GO SUB VAL &quot;6230&quot;</code>]
D 40004 Builds a line of text with the name of each character under its position, using line 6230.
B 40004,4 Line number 6210 and length 97
B 40008,97,16
b 40105 BASIC line 6220
D 40105 #HTML[<code>6220 NEXT j: IF p THEN GO SUB pr</code>]
D 40105 Prints the line.
B 40105,4 Line number 6220 and length 10
B 40109,10,16
b 40119 BASIC line 6221
D 40119 #HTML[<code>6221 IF a=l OR (NOT ct) OR (NOT op) THEN GO TO VAL &quot;6225&quot;</code>]
D 40119 For objects (a=2), if the location has an open container, its contents are listed.
B 40119,4 Line number 6221 and length 26
B 40123,26,16
b 40149 BASIC line 6222
D 40149 #HTML[<code>6222 LET x$=&quot;&quot;: FOR j=k6 TO l6 STEP z: LET x=CODE m$(h,j): IF x AND CODE m$(h,j+l)=con THEN LET y=l: LET x$=x$+&quot;, &quot;+FN b$(x)</code>]
D 40149 Lists the objects whose position is the container (position con).
B 40149,4 Line number 6222 and length 72
B 40153,72,16
b 40225 BASIC line 6223
D 40225 #HTML[<code>6223 NEXT j: IF x$=&quot;&quot; THEN LET x$=&quot;, nothing&quot;</code>]
D 40225 Nothing in the container: ", nothing".
B 40225,4 Line number 6223 and length 26
B 40229,26,16
b 40255 BASIC line 6224
D 40255 #HTML[<code>6224 LET x$=&quot;In the &quot;+FN w$(ct)+x$: GO SUB np</code>]
D 40255 Prints "In the <container>" and the list.
B 40255,4 Line number 6224 and length 29
B 40259,29,16
b 40288 BASIC line 6225
D 40288 #HTML[<code>6225 IF NOT y THEN LET x$=&quot;There is nothing here.&quot;: GO SUB pr</code>]
D 40288 If nothing was listed, "There is nothing here." is printed.
B 40288,4 Line number 6225 and length 37
B 40292,37,16
b 40329 BASIC line 6226
D 40329 #HTML[<code>6226 GO TO lf</code>]
D 40329 Leaves the screen with lf.
B 40329,4 Line number 6226 and length 4
B 40333,4,16
b 40337 BASIC line 6230
D 40337 #HTML[<code>6230 LET q=j: LET z$=&quot;↑&quot;+FN w$(x): IF q+LEN z$&gt;ww+l THEN LET z$=z$(z TO )+&quot;↑&quot;: LET q=j-LEN z$+l</code>]
D 40337 Builds the name with an arrow in front of it, moving it left if it would run off the end of the line.
B 40337,4 Line number 6230 and length 58
B 40341,58,16
b 40399 BASIC line 6232
D 40399 #HTML[<code>6232 IF q&lt;p THEN GO SUB pr: LET x$=y$: LET p=o</code>]
D 40399 A name that would overlap the previous one starts a new line.
B 40399,4 Line number 6232 and length 21
B 40403,21,16
b 40424 BASIC line 6235
D 40424 #HTML[<code>6235 LET x$(q TO )=z$: LET p=q+LEN z$: RETURN </code>]
D 40424 Puts the name at its place in the line.
B 40424,4 Line number 6235 and length 22
B 40428,22,16
b 40450 BASIC line 6255
D 40450 #HTML[<code>6255 LET x$=&quot;Play the tape.&quot;: GO SUB pr: RANDOMIZE USR VAL &quot;23819&quot;: LET x$=&quot;STOP THE TAPE. Please wait for characters to be re-created...&quot;: GO SUB pr</code>]
D 40450 "load" (#R23819); the character pictures are then rebuilt with graphics command 14.
B 40450,4 Line number 6255 and length 108
B 40454,108,16
b 40562 BASIC line 6260
D 40562 #HTML[<code>6260 GO SUB lf: FOR i=l TO lc: LET g=i: LET x$=CHR$ l4+CHR$ g: LET x$=STR$ USR gi: FOR j=l TO k3: LET t=CODE c$(g,j): IF t THEN GO SUB ggeto</code>]
D 40562 For each character g, sends graphics command 14 and fits its weapon, shield and helmet (ggeto).
B 40562,4 Line number 6260 and length 67
B 40566,67,16
b 40633 BASIC line 6265
D 40633 #HTML[<code>6265 NEXT j: LET n$(VAL &quot;609&quot; TO )=FN w$(g): RANDOMIZE USR priad: NEXT i: LET n$(VAL &quot;609&quot; TO )=&quot;&quot;</code>]
D 40633 Prints the name of each character in the text window as it is done.
B 40633,4 Line number 6265 and length 50
B 40637,50,16
b 40687 BASIC line 6290
D 40687 #HTML[<code>6290 LET h=FN l(l): GO TO nloc</code>]
D 40687 After a load, the game redraws the current location.
B 40687,4 Line number 6290 and length 15
B 40691,15,16
b 40706 BASIC line 6300
D 40706 #HTML[<code>6300 LET pf=l: RETURN </code>]
D 40706 Turns the printer flag on ("print").
B 40706,4 Line number 6300 and length 8
B 40710,8,16
b 40718 BASIC line 6350
D 40718 #HTML[<code>6350 LET pf=o: RETURN </code>]
D 40718 Turns the printer flag off ("noprint").
B 40718,4 Line number 6350 and length 8
B 40722,8,16
b 40730 BASIC line 6400
D 40730 #HTML[<code>6400 COPY : RETURN </code>]
D 40730 Copies the screen to the printer ("copy").
B 40730,4 Line number 6400 and length 4
B 40734,4,16
b 40738 BASIC line 6450
D 40738 #HTML[<code>6450 LET a=z: GO TO VAL &quot;6210&quot;</code>]
D 40738 The command "what": the same listing as "who" for the row of objects (a=2).
B 40738,4 Line number 6450 and length 14
B 40742,14,16
b 40756 BASIC line 6500
D 40756 #HTML[<code>6500 GO SUB mdesc</code>]
D 40756 Describes the location, then lists the exits.
B 40756,4 Line number 6500 and length 7
B 40760,7,16
b 40767 BASIC line 6510
D 40767 #HTML[<code>6510 LET x$=&quot;You can go &quot;: LET y$=&quot;&quot;: LET y=o: FOR j=nn TO nw: IF c(j-nn+l) THEN LET x$=x$+y$+(&quot;, &quot; AND y$&gt;&quot;&quot;): LET y$=FN w$(j): LET y=y+l</code>]
D 40767 Builds "You can go ..." from the open exits of the location.
B 40767,4 Line number 6510 and length 91
B 40771,91,16
b 40862 BASIC line 6515
D 40862 #HTML[<code>6515 NEXT j: GO SUB VAL &quot;6567&quot;</code>]
D 40862 Finishes the exits sentence (line 6567).
B 40862,4 Line number 6515 and length 12
B 40866,12,16
b 40878 BASIC line 6516
D 40878 #HTML[<code>6516 IF wh THEN LET x$=&quot;There is a ringway here.&quot;: GO SUB pr</code>]
D 40878 Mentions a ringway if there is one.
B 40878,4 Line number 6516 and length 39
B 40882,39,16
b 40921 BASIC line 6517
D 40921 #HTML[<code>6517 RETURN </code>]
D 40921 End of the subroutine.
B 40921,4 Line number 6517 and length 2
B 40925,2,16
b 40927 BASIC line 6550
D 40927 #HTML[<code>6550 IF he AND RND&gt;l/l0 OR RND&gt;l/z THEN LET x$=&quot;Sorry..&quot;: GO TO np</code>]
D 40927 With a random chance, "Sorry.." is printed instead of a hint.
B 40927,4 Line number 6550 and length 35
B 40931,35,16
b 40966 BASIC line 6555
D 40966 #HTML[<code>6555 LET he=l: IF NOT sp OR o1 AND o2 THEN GO TO VAL &quot;6571&quot;</code>]
D 40966 Sets the flag he. With no special location, or with both conditions o1 and o2 set, the hint is skipped (line 6571).
B 40966,4 Line number 6555 and length 26
B 40970,26,16
b 40996 BASIC line 6560
D 40996 #HTML[<code>6560 LET x$=&quot;&quot;: IF o1 THEN LET x$=&quot;You need &quot;+FN b$(o1)+&quot; &quot;: IF o1&lt;lc THEN LET x$=&quot;You need &quot;+FN w$(o1)+&quot;&&#35;x27;s help &quot;</code>]
D 40996 Starts the hint with "You need" and an object, or the help of a character (o1).
B 40996,4 Line number 6560 and length 81
B 41000,81,16
b 41081 BASIC line 6561
D 41081 #HTML[<code>6561 IF o2 THEN LET x$=((&quot;you must not have &quot;+FN b$(o2)+&quot; &quot;) AND o2&gt;lc)+((FN w$(o2)+&quot; must not be present &quot;) AND o2&lt;=lc)</code>]
D 41081 Adds "you must not have ..." for a forbidden object, or "... must not be present" for a forbidden character (o2).
B 41081,4 Line number 6561 and length 93
B 41085,93,16
b 41178 BASIC line 6562
D 41178 #HTML[<code>6562 IF o1 OR o2 THEN LET x$=x$+&quot;if you wish to go &quot;</code>]
D 41178 Adds "if you wish to go ".
B 41178,4 Line number 6562 and length 35
B 41182,35,16
b 41217 BASIC line 6563
D 41217 #HTML[<code>6563 IF NOT o1 THEN LET x$=&quot;You can go &quot;</code>]
D 41217 When no object or character is needed, the hint starts "You can go ".
B 41217,4 Line number 6563 and length 23
B 41221,23,16
b 41244 BASIC line 6564
D 41244 #HTML[<code>6564 LET y$=&quot;&quot;: LET y=o: FOR j=nn TO nw: IF k(j-nn+l) THEN LET x$=x$+y$+(&quot;, &quot; AND y$&gt;&quot;&quot;): LET y$=FN w$(j): LET y=y+l</code>]
D 41244 Lists the directions in which the special location has exits.
B 41244,4 Line number 6564 and length 73
B 41248,73,16
b 41321 BASIC line 6565
D 41321 #HTML[<code>6565 NEXT j: IF y THEN GO SUB VAL &quot;6568&quot;</code>]
D 41321 If any direction was listed, finishes the list (line 6568).
B 41321,4 Line number 6565 and length 15
B 41325,15,16
b 41340 BASIC line 6566
D 41340 #HTML[<code>6566 GO TO VAL &quot;6571&quot;</code>]
D 41340 Continues at line 6571.
B 41340,4 Line number 6566 and length 9
B 41344,9,16
b 41353 BASIC line 6567
D 41353 #HTML[<code>6567 IF NOT y THEN LET x$=&quot;there is no obvious way out&quot;</code>]
D 41353 No exits: "there is no obvious way out".
B 41353,4 Line number 6567 and length 38
B 41357,38,16
b 41395 BASIC line 6568
D 41395 #HTML[<code>6568 IF y=l THEN LET x$=x$+y$</code>]
D 41395 One exit: just its name.
B 41395,4 Line number 6568 and length 15
B 41399,15,16
b 41414 BASIC line 6569
D 41414 #HTML[<code>6569 IF y&gt;l THEN LET x$=x$+&quot;or &quot;+y$</code>]
D 41414 Several exits: the last is introduced with "or".
B 41414,4 Line number 6569 and length 21
B 41418,21,16
b 41439 BASIC line 6570
D 41439 #HTML[<code>6570 GO TO np</code>]
D 41439 Prints the sentence.
B 41439,4 Line number 6570 and length 4
B 41443,4,16
b 41447 BASIC line 6571
D 41447 #HTML[<code>6571 IF a$&gt;&quot;&quot; THEN LET n=CODE a$(FN r(LEN a$)): GO SUB blist</code>]
D 41447 May list what a random character present carries (blist).
B 41447,4 Line number 6571 and length 30
B 41451,30,16
b 41481 BASIC line 6575
D 41481 #HTML[<code>6575 IF wh THEN LET x$=&quot;The ringway leads to &quot;: LET h=wh: GO SUB mprop: GO SUB md2: LET h=FN l(l): GO SUB mprop</code>]
D 41481 Describes the place where the ringway leads.
B 41481,4 Line number 6575 and length 66
B 41485,66,16
b 41551 BASIC line 6595
D 41551 #HTML[<code>6595 RETURN </code>]
D 41551 End of the subroutine.
B 41551,4 Line number 6595 and length 2
B 41555,2,16
b 41557 BASIC line 6610
D 41557 #HTML[<code>6610 GO SUB VAL &quot;6630&quot;: LET x$=FN i$(n)+&quot; feeling&quot;+x$: GO TO np</code>]
D 41557 Prints the condition of character n, for example "... feeling very strong".
B 41557,4 Line number 6610 and length 38
B 41561,38,16
b 41599 BASIC line 6630
D 41599 #HTML[<code>6630 LET q=FN k(n)/CODE FN s$(n): LET x$=&quot; strong&quot;: IF q&lt;l/z THEN LET x$=&quot; weak&quot;</code>]
D 41599 The ratio of the strength of the character to its maximum: " strong", or " weak" when it is below one half.
B 41599,4 Line number 6630 and length 50
B 41603,50,16
b 41653 BASIC line 6632
D 41653 #HTML[<code>6632 IF q&gt;k3/k4 OR q&lt;l/k4 THEN LET x$=&quot; very&quot;+x$</code>]
D 41653 Adds " very" when the ratio is above three quarters or below one quarter.
B 41653,4 Line number 6632 and length 31
B 41657,31,16
b 41688 BASIC line 6635
D 41688 #HTML[<code>6635 RETURN </code>]
D 41688 End of the subroutine.
B 41688,4 Line number 6635 and length 2
B 41692,2,16
b 41694 BASIC line 6999
D 41694 #HTML[<code>6999 RETURN </code>]
D 41694 End of the subroutine.
B 41694,4 Line number 6999 and length 2
B 41698,2,16
b 41700 BASIC line 7010
D 41700 #HTML[<code>7010 RANDOMIZE h*ln*k5: IF VAL &quot;h&lt;46 OR h=56 OR h=57 OR h=65 OR h=66 OR h=81&quot; THEN LET x$=CHR$ l9: GO SUB gx</code>]
D 41700 gter: draw the scenery for location h (graphics commands 19, 1 and 18).
B 41700,4 Line number 7010 and length 55
B 41704,55,16
b 41759 BASIC line 7011
D 41759 #HTML[<code>7011 LET y$=CHR$ l8: LET x$=CHR$ l+CHR$ FN u(CHR$ h)+CHR$ FN n(CHR$ h)+CHR$ te+CHR$ tb: GO SUB gx</code>]
D 41759 Graphics command 1 for the terrain: the two nibbles of h, then te and tb.
B 41759,4 Line number 7011 and length 43
B 41763,43,16
b 41806 BASIC line 7012
D 41806 #HTML[<code>7012 IF te=k8 THEN FOR j=FN r(k3) TO l4: LET x$=y$+CHR$ (l1*l6+j): GO SUB gx: LET j=j+FN r(k4): NEXT j</code>]
D 41806 For terrain 8 (a hall), draws a few extra features (command 18, type 11).
B 41806,4 Line number 7012 and length 57
B 41810,57,16
b 41867 BASIC line 7015
D 41867 #HTML[<code>7015 LET x=CODE m$(h,l8): GO SUB VAL &quot;7020&quot;: IF NOT sp THEN RETURN </code>]
D 41867 Draws the feature recorded in field 18 of the location, and then those of a special location.
B 41867,4 Line number 7015 and length 29
B 41871,29,16
b 41900 BASIC line 7018
D 41900 #HTML[<code>7018 FOR j=k6 TO k9: LET x=CODE s$(sp,j): GO SUB VAL &quot;7020&quot;: NEXT j: RETURN </code>]
D 41900 The special location has four feature bytes (6 to 9).
B 41900,4 Line number 7018 and length 36
B 41904,36,16
b 41940 BASIC line 7020
D 41940 #HTML[<code>7020 IF x THEN LET x$=y$+CHR$ x: GO SUB gx</code>]
D 41940 Draws one feature (graphics command 18).
B 41940,4 Line number 7020 and length 17
B 41944,17,16
b 41961 BASIC line 7021
D 41961 #HTML[<code>7021 IF NOT x OR x&gt;CODE &quot;O&quot; THEN RETURN </code>]
D 41961 Nothing more for a missing feature or one above "O".
B 41961,4 Line number 7021 and length 13
B 41965,13,16
b 41978 BASIC line 7022
D 41978 #HTML[<code>7022 LET p=FN u(CHR$ x): LET x=FN n(CHR$ x): LET w=k4+k4*(p&gt;o): IF p=z THEN LET w=k5</code>]
D 41978 Works out how many decorations the feature has.
B 41978,4 Line number 7022 and length 46
B 41982,46,16
b 42028 BASIC line 7023
D 42028 #HTML[<code>7023 IF p=k4 THEN GO TO VAL &quot;7035&quot;</code>]
D 42028 The feature type 4 is handled at line 7035.
B 42028,4 Line number 7023 and length 15
B 42032,15,16
b 42047 BASIC line 7024
D 42047 #HTML[<code>7024 FOR k=l TO w: LET y=RND&lt;l/z: IF p&lt;z AND k=z THEN LET y=l</code>]
D 42047 Chooses each decoration at random.
B 42047,4 Line number 7024 and length 30
B 42051,30,16
b 42081 BASIC line 7025
D 42081 #HTML[<code>7025 IF (p=l AND (k=k3 OR k=k4)) OR (p=k3 AND k&gt;k3 AND k&lt;k7) THEN GO TO VAL &quot;7030&quot;</code>]
D 42081 Skips some decoration numbers for feature types 1 and 3.
B 42081,4 Line number 7025 and length 45
B 42085,45,16
b 42130 BASIC line 7026
D 42130 #HTML[<code>7026 IF p=z THEN LET y=o: IF k=z OR k=k3 THEN GO TO VAL &quot;7030&quot;</code>]
D 42130 For type 2, y is 0 and decorations 2 and 3 are skipped.
B 42130,4 Line number 7026 and length 29
B 42134,29,16
b 42163 BASIC line 7027
D 42163 #HTML[<code>7027 IF p=k3 THEN LET y=l: IF k=k3 OR k=k7 THEN LET y=o</code>]
D 42163 For type 3, y is 1 except for decorations 3 and 7, where it is 0.
B 42163,4 Line number 7027 and length 27
B 42167,27,16
b 42194 BASIC line 7028
D 42194 #HTML[<code>7028 IF p=l AND k=k5 THEN LET y=o</code>]
D 42194 For type 1, decoration 5 has y=0.
B 42194,4 Line number 7028 and length 15
B 42198,15,16
b 42213 BASIC line 7029
D 42213 #HTML[<code>7029 LET x$=CHR$ l8+CHR$ ((l0+y)*l6+k+x): GO SUB gx</code>]
D 42213 Draws the decoration with graphics command 18.
B 42213,4 Line number 7029 and length 29
B 42217,29,16
b 42246 BASIC line 7030
D 42246 #HTML[<code>7030 NEXT k: RETURN </code>]
D 42246 Next decoration.
B 42246,4 Line number 7030 and length 5
B 42250,5,16
b 42255 BASIC line 7035
D 42255 #HTML[<code>7035 IF RND&lt;l/z THEN LET x$=CHR$ l8+CHR$ VAL &quot;160+x&quot;: GO SUB gx</code>]
D 42255 Adds random decorations to the feature (command 18).
B 42255,4 Line number 7035 and length 29
B 42259,29,16
b 42288 BASIC line 7037
D 42288 #HTML[<code>7037 IF RND&lt;l/k4 THEN LET x$=CHR$ l8+CHR$ VAL &quot;112+x+l&quot;: GO SUB gx</code>]
D 42288 A one in four chance of one more decoration (command 18).
B 42288,4 Line number 7037 and length 32
B 42292,32,16
b 42324 BASIC line 7039
D 42324 #HTML[<code>7039 RETURN </code>]
D 42324 End of the subroutine.
B 42324,4 Line number 7039 and length 2
B 42328,2,16
b 42330 BASIC line 7050
D 42330 #HTML[<code>7050 LET x$=CHR$ z+CHR$ g+CHR$ x+CHR$ y+CHR$ d: GO SUB gx: LET q=(g&gt;lc)+l: LET g$(q,x+l)=CHR$ (g AND NOT CODE g$(q,x+l))+CHR$ d: RETURN </code>]
D 42330 Lines 7050-7820 build the graphics command strings for the machine code (gp, gm, glie, geat, gdrink, gget, gdrop, garmd, garmo, gemb, gfire, gturn).
B 42330,4 Line number 7050 and length 68
B 42334,68,16
b 42402 BASIC line 7100
D 42402 #HTML[<code>7100 IF x1=x2 THEN RETURN </code>]
D 42402 gm: character or object g moves from x1 to x2 (graphics command 3), and the floor arrays are updated.
B 42402,4 Line number 7100 and length 9
B 42406,9,16
b 42415 BASIC line 7101
D 42415 #HTML[<code>7101 LET x$=CHR$ k3+CHR$ g+CHR$ x1+CHR$ x2+CHR$ y+g$(z,x1+l,z): GO SUB gx: LET q=g&gt;lc: IF NOT q THEN LET d(g)=x1&lt;x2</code>]
D 42415 Draws the move, and for a character stores its new facing.
B 42415,4 Line number 7101 and length 63
B 42419,63,16
b 42482 BASIC line 7102
D 42482 #HTML[<code>7102 LET q=q+l: LET g$(q,x2+l)=g$(q,x1+l): LET g$(q,x1+l)=o$: RETURN </code>]
D 42482 Moves the entry in the floor array from x1 to x2.
B 42482,4 Line number 7102 and length 47
B 42486,47,16
b 42533 BASIC line 7120
D 42533 #HTML[<code>7120 LET x$=CHR$ k4+CHR$ g+CHR$ x+CHR$ y+CHR$ d: GO TO gx</code>]
D 42533 glie: graphics command 4, lay the character down.
B 42533,4 Line number 7120 and length 24
B 42537,24,16
b 42561 BASIC line 7150
D 42561 #HTML[<code>7150 LET x$=CHR$ k5+CHR$ g+CHR$ x: GO SUB gx</code>]
D 42561 geat: graphics command 5, eating, then the food counter fo goes down and the strength goes up (line 7160).
B 42561,4 Line number 7150 and length 18
B 42565,18,16
b 42583 BASIC line 7160
D 42583 #HTML[<code>7160 LET fo=fo-z: LET m=ww*z: LET n=g: GO TO csa</code>]
D 42583 The counter fo goes down by z, and the strength goes up by ww*z.
B 42583,4 Line number 7160 and length 27
B 42587,27,16
b 42614 BASIC line 7170
D 42614 #HTML[<code>7170 LET p=x+d(g)*z: LET d=CODE g$(z,p,z): LET x$=CHR$ k5+CHR$ g+CHR$ x+CHR$ y+CHR$ d: LET g$(z,p)=o$: GO SUB gx: GO TO VAL &quot;7160&quot;</code>]
D 42614 geatp: the same for food that was in a container.
B 42614,4 Line number 7170 and length 71
B 42618,71,16
b 42689 BASIC line 7200
D 42689 #HTML[<code>7200 LET x$=CHR$ k6+CHR$ g+CHR$ x: GO SUB gx</code>]
D 42689 gdrink: graphics command 6, drinking, then the counter fo goes down by 1 and the strength goes up by ww (line 7210).
B 42689,4 Line number 7200 and length 18
B 42693,18,16
b 42711 BASIC line 7210
D 42711 #HTML[<code>7210 LET fo=fo-l: LET m=ww: LET n=g: GO TO csa</code>]
D 42711 The counter fo goes down by 1 and the strength goes up by ww (csa).
B 42711,4 Line number 7210 and length 25
B 42715,25,16
b 42740 BASIC line 7220
D 42740 #HTML[<code>7220 LET p=x+d(g)*z: LET d=CODE g$(z,p,z): LET g$(z,p)=o$: LET x$=CHR$ k6+CHR$ g+CHR$ x+CHR$ y+CHR$ d: GO SUB gx: GO TO VAL &quot;7210&quot;</code>]
D 42740 gdrinkp: the same for wine that was in a container.
B 42740,4 Line number 7220 and length 71
B 42744,71,16
b 42815 BASIC line 7250
D 42815 #HTML[<code>7250 LET x$=CHR$ k7+CHR$ g+CHR$ t: GO TO gx</code>]
D 42815 gget: graphics command 7, picking up object t.
B 42815,4 Line number 7250 and length 18
B 42819,18,16
b 42837 BASIC line 7270
D 42837 #HTML[<code>7270 LET p=x+d(g)*z: LET d=CODE g$(z,p,z): LET g$(z,p)=o$: LET x$=CHR$ k7+CHR$ g+CHR$ t+CHR$ x+CHR$ y+CHR$ d: GO TO gx</code>]
D 42837 The variant of gget used when the object comes out of a container.
B 42837,4 Line number 7270 and length 65
B 42841,65,16
b 42906 BASIC line 7300
D 42906 #HTML[<code>7300 LET x$=CHR$ k8+CHR$ g+CHR$ t: GO TO gx</code>]
D 42906 gdrop: graphics command 8, putting object t down.
B 42906,4 Line number 7300 and length 18
B 42910,18,16
b 42928 BASIC line 7320
D 42928 #HTML[<code>7320 LET g$(z,x+d+d)=CHR$ t+CHR$ d: LET x$=CHR$ k8+CHR$ g+CHR$ t+CHR$ x+CHR$ y+CHR$ d: GO TO gx</code>]
D 42928 Records the object on the floor row and draws it.
B 42928,4 Line number 7320 and length 46
B 42932,46,16
b 42978 BASIC line 7350
D 42978 #HTML[<code>7350 RETURN </code>]
D 42978 End of gdrop.
B 42978,4 Line number 7350 and length 2
B 42982,2,16
b 42984 BASIC line 7370
D 42984 #HTML[<code>7370 LET x$=CHR$ k9+CHR$ g+CHR$ x: GO TO gx</code>]
D 42984 Graphics command 9 for character g at x.
B 42984,4 Line number 7370 and length 18
B 42988,18,16
b 43006 BASIC line 7400
D 43006 #HTML[<code>7400 RETURN </code>]
D 43006 End of the arm routine.
B 43006,4 Line number 7400 and length 2
B 43010,2,16
b 43012 BASIC line 7420
D 43012 #HTML[<code>7420 LET x$=CHR$ l0+CHR$ g+CHR$ x: GO TO gx</code>]
D 43012 Graphics command 10 for character g at x.
B 43012,4 Line number 7420 and length 18
B 43016,18,16
b 43034 BASIC line 7470
D 43034 #HTML[<code>7470 RETURN </code>]
D 43034 End of the arm routine.
B 43034,4 Line number 7470 and length 2
B 43038,2,16
b 43040 BASIC line 7550
D 43040 #HTML[<code>7550 LET x$=CHR$ l3+CHR$ x: GO TO gx</code>]
D 43040 gemb: graphics command 13, the colour change for the embarrassed character at x.
B 43040,4 Line number 7550 and length 15
B 43044,15,16
b 43059 BASIC line 7750
D 43059 #HTML[<code>7750 LET x$=CHR$ l7+CHR$ w+CHR$ x1+CHR$ x2+CHR$ l: GO TO gx</code>]
D 43059 gfire: graphics command 17 for a fireball or lightning from x1 to x2.
B 43059,4 Line number 7750 and length 26
B 43063,26,16
b 43089 BASIC line 7820
D 43089 #HTML[<code>7820 LET g=n: LET x=FN x(n): LET y=o: LET d=d(n): GO SUB gp: LET d=NOT d: LET d(n)=d: GO SUB gp: RETURN </code>]
D 43089 gturn: the character is drawn, its facing is reversed, and it is drawn again.
B 43089,4 Line number 7820 and length 51
B 43093,51,16
b 43144 BASIC line 8100
D 43144 #HTML[<code>8100 RANDOMIZE : FOR i=l TO l0: IF NOT PEEK fad THEN GO SUB VAL &quot;4000&quot;: NEXT i</code>]
D 43144 The main loop (mx=8000): up to ten actions by the other characters, a random flag wave (graphics command 20), and arrivals and departures (line 5500). All of this stops as soon as PEEK fad shows that the player has pressed ENTER.
B 43144,4 Line number 8100 and length 29
B 43148,29,16
b 43177 BASIC line 8110
D 43177 #HTML[<code>8110 IF RND&lt;l/z THEN LET x$=CHR$ z0: GO SUB gx</code>]
D 43177 A random chance of graphics command 20 (the flag wave).
B 43177,4 Line number 8110 and length 19
B 43181,19,16
b 43200 BASIC line 8120
D 43200 #HTML[<code>8120 GO SUB VAL &quot;5500&quot;: IF NOT PEEK fad THEN GO TO mx</code>]
D 43200 Calls the arrivals and departures (line 5500), and loops back to the main loop unless ENTER was pressed.
B 43200,4 Line number 8120 and length 20
B 43204,20,16
b 43224 BASIC line 8320
D 43224 #HTML[<code>8320 LET e=o: LET sen=o: GO SUB synt: IF e OR sc THEN GO TO mx</code>]
D 43224 The player's command: parse it (synt), then carry it out (line 8420).
B 43224,4 Line number 8320 and length 28
B 43228,28,16
b 43256 BASIC line 8330
D 43256 #HTML[<code>8330 IF b=me THEN LET b=l</code>]
D 43256 The word "me" as an object means the player.
B 43256,4 Line number 8330 and length 11
B 43260,11,16
b 43271 BASIC line 8335
D 43271 #HTML[<code>8335 IF c=me THEN LET c=l</code>]
D 43271 The same for the recipient.
B 43271,4 Line number 8335 and length 11
B 43275,11,16
b 43286 BASIC line 8337
D 43286 #HTML[<code>8337 IF s=b OR s=c OR s=so THEN LET x$=&quot;what?&quot;: GO SUB pr: GO TO mx</code>]
D 43286 A command whose subject is also its object, source or recipient gives "what?".
B 43286,4 Line number 8337 and length 34
B 43290,34,16
b 43324 BASIC line 8401
D 43324 #HTML[<code>8401 LET x=VAL &quot;175/4&quot;: LET n=l: LET q=FN k(l): IF INT (q/x)&lt;INT (lq/x) AND q&lt;CODE &quot;W&quot; THEN GO SUB VAL &quot;6630&quot;: LET x$=&quot;You are getting&quot;+x$+&quot; - you need to eat or drink.&quot;: GO SUB pr</code>]
D 43324 Warns the player when its strength drops into a lower band, and kills it when the strength reaches 0 ("of hunger").
B 43324,4 Line number 8401 and length 118
B 43328,118,16
b 43446 BASIC line 8402
D 43446 #HTML[<code>8402 LET lq=q: IF s=l AND NOT q THEN LET y$=&quot;of hunger&quot;: GO SUB die: GO TO mx</code>]
D 43446 Remembers the strength in lq. A player with no strength dies of hunger (die).
B 43446,4 Line number 8402 and length 39
B 43450,39,16
b 43489 BASIC line 8403
D 43489 #HTML[<code>8403 IF NOT v AND s&gt;lc THEN LET v=VAL &quot;101&quot;+neg: LET b=s: LET s=l</code>]
D 43489 An object word typed alone means "go" towards it (101), or "offer" (102) in a trade (neg=1).
B 43489,4 Line number 8403 and length 33
B 43493,33,16
b 43526 BASIC line 8405
D 43526 #HTML[<code>8405 IF NOT v THEN GO TO mx</code>]
D 43526 No verb: nothing happens.
B 43526,4 Line number 8405 and length 8
B 43530,8,16
b 43538 BASIC line 8406
D 43538 #HTML[<code>8406 IF s=l THEN GO TO VAL &quot;8420&quot;</code>]
D 43538 The player carries on at line 8420.
B 43538,4 Line number 8406 and length 14
B 43542,14,16
b 43556 BASIC line 8407
D 43556 #HTML[<code>8407 IF s&gt;lc THEN GO SUB ver: GO TO mx</code>]
D 43556 A subject that is not a character gives the verb error.
B 43556,4 Line number 8407 and length 15
B 43560,15,16
b 43575 BASIC line 8410
D 43575 #HTML[<code>8410 IF FN l(s)&lt;&gt;h THEN LET e=k6: LET t=s: GO SUB de: GO TO mx</code>]
D 43575 A character that is not here: error 6.
B 43575,4 Line number 8410 and length 28
B 43579,28,16
b 43607 BASIC line 8420
D 43607 #HTML[<code>8420 LET ll=l: LET iv=o: GO SUB dov: IF NOT e THEN GO SUB rep: LET a$=&quot;&quot;</code>]
D 43607 The player acts.
B 43607,4 Line number 8420 and length 33
B 43611,33,16
b 43644 BASIC line 8430
D 43644 #HTML[<code>8430 GO TO mx</code>]
D 43644 Back to the main loop.
B 43644,4 Line number 8430 and length 4
B 43648,4,16
b 43652 BASIC line 9800
D 43652 #HTML[<code>9800 POKE VAL &quot;23659&quot;,z: POKE fad,o: LET a$=&quot;&quot;: PAPER o: BORDER o: CLS : GO SUB v0: LET h=FN l(l): LET ph=h: RANDOMIZE USR ioad: POKE fad+l,o: RANDOMIZE USR priad: GO SUB nloc: GO TO mx</code>]
D 43652 The program starts here (the tape was saved with LINE 9800). It sets up the screen, calls ioad (#R54413) to start the line editor, prints the text window and describes the first location.
B 43652,4 Line number 9800 and length 87
B 43656,87,16
b 43743 BASIC line 9901
D 43743 #HTML[<code>9901 DATA FN w$(n)+&quot; can&&#35;x27;t carry &quot;+FN t$(t)</code>]
D 43743 Lines 9901-9918 are the error messages printed by line 3980, one DATA statement per error number.
B 43743,4 Line number 9901 and length 31
B 43747,31,16
b 43778 BASIC line 9902
D 43778 #HTML[<code>9902 DATA FN h$(n)+&quot; no room to carry &quot;+FN b$(t)</code>]
D 43778 Error 2: no room to carry the object.
B 43778,4 Line number 9902 and length 36
B 43782,36,16
b 43818 BASIC line 9903
D 43818 #HTML[<code>9903 DATA FN h$(n)+&quot; no &quot;+FN w$(t)</code>]
D 43818 Error 3: does not have the object.
B 43818,4 Line number 9903 and length 22
B 43822,22,16
b 43844 BASIC line 9904
D 43844 #HTML[<code>9904 DATA &quot;Klepto steals &quot;+FN t$(t)</code>]
D 43844 Error 4: the Klepto message.
B 43844,4 Line number 9904 and length 25
B 43848,25,16
b 43873 BASIC line 9905
D 43873 #HTML[<code>9905 DATA FN b$(c)+&quot; is not a container&quot;</code>]
D 43873 Error 5: not a container.
B 43873,4 Line number 9905 and length 30
B 43877,30,16
b 43907 BASIC line 9906
D 43907 #HTML[<code>9906 DATA ((FN w$(t)+&quot; is not here&quot;) AND t&lt;=lc)+((&quot;there is no &quot;+FN w$(t)+&quot; here&quot;) AND t&gt;lc)</code>]
D 43907 Error 6: the character or object is not here.
B 43907,4 Line number 9906 and length 71
B 43911,71,16
b 43982 BASIC line 9907
D 43982 #HTML[<code>9907 DATA VAL$ &quot;FN h$(n)+&quot;&quot; &quot;&quot;+(&quot;&quot;a weapon&quot;&quot; AND (t=63 OR t=64 OR t=67 OR t=69))+(&quot;&quot;a shield&quot;&quot; AND (t=65 OR t=72))+(&quot;&quot;a helmet&quot;&quot; AND (t=82 OR t=83))+&quot;&quot; already&quot;&quot;&quot;</code>]
D 43982 Error 7: already has a weapon, shield or helmet.
B 43982,4 Line number 9907 and length 121
B 43986,121,16
b 44107 BASIC line 9909
D 44107 #HTML[<code>9909 DATA FN h$(n)+&quot; only &quot;+STR$ FN m(n)+&quot; crowns&quot;</code>]
D 44107 Error 9: only so many crowns.
B 44107,4 Line number 9909 and length 34
B 44111,34,16
b 44145 BASIC line 9910
D 44145 #HTML[<code>9910 DATA FN h$(n)+&quot; no money&quot;</code>]
D 44145 Error 10: no money.
B 44145,4 Line number 9910 and length 20
B 44149,20,16
b 44169 BASIC line 9912
D 44169 #HTML[<code>9912 DATA &quot;there is no money here&quot;</code>]
D 44169 Error 12: no money here.
B 44169,4 Line number 9912 and length 26
B 44173,26,16
b 44199 BASIC line 9913
D 44199 #HTML[<code>9913 DATA &quot;there are only &quot;+STR$ FN q(h)+&quot; crowns here&quot;</code>]
D 44199 Error 13: only so many crowns on the floor.
B 44199,4 Line number 9913 and length 41
B 44203,41,16
b 44244 BASIC line 9914
D 44244 #HTML[<code>9914 DATA &quot;the way &quot;+FN w$(dir)+&quot; is blocked&quot;</code>]
D 44244 Error 14: the way is blocked.
B 44244,4 Line number 9914 and length 35
B 44248,35,16
b 44283 BASIC line 9917
D 44283 #HTML[<code>9917 DATA FN b$(n)+&quot; can&&#35;x27;t &quot;+FN w$(v)+&quot; &quot;+(FN b$(t) AND t&lt;&gt;mt)+(&quot;money&quot; AND t=mt)</code>]
D 44283 Error 17: cannot do that.
B 44283,4 Line number 9917 and length 58
B 44287,58,16
b 44345 BASIC line 9918
D 44345 #HTML[<code>9918 DATA FN i$(n)+&quot; not strong enough&quot;</code>]
D 44345 Error 18: not strong enough.
B 44345,4 Line number 9918 and length 29
B 44349,29,16
b 44378 Variable n$() (character array)
D 44378 The text window buffer: 640 characters, 20 lines of 32. New text is written to n$(609 TO) and printed by the machine code at priad (#R55019).
B 44378,6 Name, length and dimensions
B 44384,640,16
b 45024 Variable d$() (character array)
D 45024 The vocabulary and names of characters, objects and places: 255 entries of 11 characters. The first character of each entry is its length, then the word, then a flag.
B 45024,8 Name, length and dimensions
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
B 47837,6
b 47843 Variable o (number)
D 47843 The number 0, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 47843,6
b 47849 Variable z (number)
D 47849 The number 2, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 47849,6
b 47855 Variable p$() (character array)
D 47855 Properties: 100 entries of 3 characters. FN w and FN j (line 42) read the second and third characters. FN s reads the first, but it is used only by FN t, which is never called. For an object, p$(t,2) is its weight and p$(t,3) its value. For a character, p$(n,2) is the weight it is carrying, and p$(n,3) is its home, which line 4010 compares with the location. Line 1360 compares p$(n,1) with "9". If it is above "9", as it is for Gore, Raven, Nidhog and Nasher, the attacker steps next to the defender before a fight; the values 51 to 55 of the other characters do nothing. See the #LINK(Characters#p1)(Characters page).
B 47855,8 Name, length and dimensions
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
D 48163 Character records: 39 entries of 20 characters, read by the functions defined at lines 38-62. Characters 1-12 are the objects carried: 1 is a weapon, 2 a shield, 3 a helmet, and 4-12 anything else. Character 13 is the location (FN l), 14 the position on screen (FN x), and 15-16 the money (FN m). Characters 17-19 hold six values in their nibbles (FN g, FN h, FN y, FN b, FN i, FN p), which decide how the characters behave. Character 20 is the strength (FN k), whose maximum is FN y*16+15 (FN s$).
B 48163,8 Name, length and dimensions
B 48171,20,16 Character 1: you
B 48191,20,16 Character 2: Loki
B 48211,20,16 Character 3: Odin
B 48231,20,16 Character 4: Thor
B 48251,20,16 Character 5: Boldir
B 48271,20,16 Character 6: Saga
B 48291,20,16 Character 7: Kon
B 48311,20,16 Character 8: Kir
B 48331,20,16 Character 9: Thudd
B 48351,20,16 Character 10: Hel
B 48371,20,16 Character 11: Talis
B 48391,20,16 Character 12: Gore
B 48411,20,16 Character 13: Nidhog
B 48431,20,16 Character 14: Idun
B 48451,20,16 Character 15: Heimdal
B 48471,20,16 Character 16: Bragi
B 48491,20,16 Character 17: Drudge
B 48511,20,16 Character 18: Gripe
B 48531,20,16 Character 19: Alvin
B 48551,20,16 Character 20: Nasher
B 48571,20,16 Character 21: Rankle
B 48591,20,16 Character 22: Boogi
B 48611,20,16 Character 23: Mary
B 48631,20,16 Character 24: Klepto
B 48651,20,16 Character 25: Od
B 48671,20,16 Character 26: Tyr
B 48691,20,16 Character 27: Mistra
B 48711,20,16 Character 28: Snor
B 48731,20,16 Character 29: Glut
B 48751,20,16 Character 30: Grunt
B 48771,20,16 Character 31: Krank
B 48791,20,16 Character 32: Klout
B 48811,20,16 Character 33: Leer
B 48831,20,16 Character 34: Bug
B 48851,20,16 Character 35: Skadi
B 48871,20,16 Character 36: Frantic
B 48891,20,16 Character 37: Gastro
B 48911,20,16 Character 38: Snake
B 48931,20,16 Character 39: Raven
b 48951 Variable m$() (character array)
D 48951 The map: 81 locations (a 9x9 grid) of 18 characters. Character 1 is the terrain (above 128 for a special location in s$), 2 the exits (one bit per direction, line 3760), 3 the ringway destination, 4-5 the money on the floor (FN q), 6-17 six objects with their positions, and 18 a building feature for graphics command 18. Locations 1-45 are Hell; the rest are Midgard and, in the right-hand columns, Asgard (line 3915).
B 48951,8 Name, length and dimensions
B 48959,18,16 Location 1: special location 21, a cave, Hell
B 48977,18,16 Location 2: a cave, Hell
B 48995,18,16 Location 3: special location 20, inside a hall, Hell
B 49013,18,16 Location 4: special location 4, inside a hall, Hell
B 49031,18,16 Location 5: an icy waste, Hell
B 49049,18,16 Location 6: special location 2, a cave, Hell
B 49067,18,16 Location 7: an icy waste, Hell
B 49085,18,16 Location 8: special location 16, a marsh, Hell
B 49103,18,16 Location 9: a plain, Hell
B 49121,18,16 Location 10: a cave, Hell
B 49139,18,16 Location 11: special location 33, a cave, Hell
B 49157,18,16 Location 12: a cave, Hell
B 49175,18,16 Location 13: the mountains, Hell
B 49193,18,16 Location 14: special location 13 (Asnir), the mountains, Hell
B 49211,18,16 Location 15: special location 18, the mountains, Hell
B 49229,18,16 Location 16: an icy waste, Hell
B 49247,18,16 Location 17: special location 17, a plain, Hell
B 49265,18,16 Location 18: the mountains, Hell
B 49283,18,16 Location 19: special location 34, inside a hall, Hell
B 49301,18,16 Location 20: an icy waste, Hell
B 49319,18,16 Location 21: special location 32, an icy waste, Hell
B 49337,18,16 Location 22: a marsh, Hell
B 49355,18,16 Location 23: a marsh, Hell
B 49373,18,16 Location 24: special location 14, a cave, Hell
B 49391,18,16 Location 25: special location 15, a cave, Hell
B 49409,18,16 Location 26: a cave, Hell
B 49427,18,16 Location 27: special location 12, an area of lakes, Hell
B 49445,18,16 Location 28: special location 23 (Despair), inside a hall, Hell
B 49463,18,16 Location 29: an icy waste, Hell
B 49481,18,16 Location 30: special location 31 (Hel's), inside a hall, Hell
B 49499,18,16 Location 31: an icy waste, Hell
B 49517,18,16 Location 32: special location 22 (Klepto's), inside a hall, Hell
B 49535,18,16 Location 33: a marsh, Hell
B 49553,18,16 Location 34: a marsh, Hell
B 49571,18,16 Location 35: special location 36, a marsh, Hell
B 49589,18,16 Location 36: the mountains, Hell
B 49607,18,16 Location 37: special location 5, inside a hall, Hell
B 49625,18,16 Location 38: inside a hall, Hell
B 49643,18,16 Location 39: an icy waste, Hell
B 49661,18,16 Location 40: special location 35 (Rankle's), inside a hall, Hell
B 49679,18,16 Location 41: special location 19 (Trouble), inside a hall, Hell
B 49697,18,16 Location 42: a cave, Hell
B 49715,18,16 Location 43: an icy waste, Hell
B 49733,18,16 Location 44: special location 3, the mountains, Hell
B 49751,18,16 Location 45: a forest, Hell
B 49769,18,16 Location 46: a cave, Midgard
B 49787,18,16 Location 47: a marsh, Midgard
B 49805,18,16 Location 48: special location 24 (Hellgate), a marsh, Midgard
B 49823,18,16 Location 49: a marsh, Midgard
B 49841,18,16 Location 50: special location 30, the mountains, Midgard
B 49859,18,16 Location 51: special location 29, an area of lakes, Asgard
B 49877,18,16 Location 52: an area of lakes, Asgard
B 49895,18,16 Location 53: the mountains, Asgard
B 49913,18,16 Location 54: a marsh, Asgard
B 49931,18,16 Location 55: a forest, Midgard
B 49949,18,16 Location 56: special location 26, a plain, Midgard
B 49967,18,16 Location 57: inside a hall, Midgard
B 49985,18,16 Location 58: a plain, Midgard
B 50003,18,16 Location 59: inside a hall, Midgard
B 50021,18,16 Location 60: inside a hall, Asgard
B 50039,18,16 Location 61: a forest, Asgard
B 50057,18,16 Location 62: inside a hall, Asgard
B 50075,18,16 Location 63: special location 11, an area of lakes, Asgard
B 50093,18,16 Location 64: an area of lakes, Midgard
B 50111,18,16 Location 65: special location 25 (Krank's), inside a hall, Midgard
B 50129,18,16 Location 66: special location 10, inside a hall, Midgard
B 50147,18,16 Location 67: a forest, Midgard
B 50165,18,16 Location 68: a marsh, Midgard
B 50183,18,16 Location 69: special location 27, a forest, Asgard
B 50201,18,16 Location 70: the mountains, Asgard
B 50219,18,16 Location 71: special location 28 (Valheim), an area of lakes, Asgard
B 50237,18,16 Location 72: special location 8 (Loki's), inside a hall, Asgard
B 50255,18,16 Location 73: special location 6 (Krank's), inside a hall, Midgard
B 50273,18,16 Location 74: a marsh, Midgard
B 50291,18,16 Location 75: the mountains, Midgard
B 50309,18,16 Location 76: an area of lakes, Midgard
B 50327,18,16 Location 77: inside a hall, Midgard
B 50345,18,16 Location 78: inside a hall, Asgard
B 50363,18,16 Location 79: special location 9 (Thor's), inside a hall, Asgard
B 50381,18,16 Location 80: special location 7 (VALHALLA), inside a hall, Asgard
B 50399,18,16 Location 81: special location 1 (Ecstasy), inside a hall, Asgard
b 50417 Variable d() (numeric array)
D 50417 The direction each character is facing.
B 50417,3 Name and length
B 50420,198,16
b 50618 Variable g$() (character array)
D 50618 What is on screen: two rows of 32 positions, one for characters and one for objects.
B 50618,10 Name, length and dimensions
B 50628,128,2
b 50756 Variable s$() (character array)
D 50756 Special locations (halls and buildings): 36 entries of 9 characters.
B 50756,8 Name, length and dimensions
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
B 51088,6
b 51094 Variable g (number)
D 51094 Holds 1 when the game is loaded.
B 51094,6
b 51100 Variable x (number)
D 51100 Holds 1 when the game is loaded.
B 51100,6
b 51106 Variable y (number)
D 51106 Holds 0 when the game is loaded.
B 51106,6
b 51112 Variable a (number)
D 51112 Holds 0 when the game is loaded.
B 51112,6
b 51118 Variable d (number)
D 51118 Holds 0 when the game is loaded.
B 51118,6
b 51124 Variable w (number)
D 51124 Holds 0 when the game is loaded.
B 51124,6
b 51130 Variable s (number)
D 51130 Holds 0 when the game is loaded.
B 51130,6
b 51136 Variable v (number)
D 51136 Holds 0 when the game is loaded.
B 51136,6
b 51142 Variable b (number)
D 51142 Holds 0 when the game is loaded.
B 51142,6
b 51148 Variable c (number)
D 51148 Holds 0 when the game is loaded.
B 51148,6
b 51154 Variable so (number)
D 51154 Holds 0 when the game is loaded.
B 51154,7
b 51161 Variable im (number)
D 51161 Holds 0 when the game is loaded.
B 51161,7
b 51168 Variable ex (number)
D 51168 Holds 0 when the game is loaded.
B 51168,7
b 51175 Variable ca (number)
D 51175 Holds 0 when the game is loaded.
B 51175,7
b 51182 Variable sc (number)
D 51182 Holds 0 when the game is loaded.
B 51182,7
b 51189 Variable p (number)
D 51189 Holds 0 when the game is loaded.
B 51189,6
b 51195 Variable q (number)
D 51195 Holds 0 when the game is loaded.
B 51195,6
b 51201 Variable e (number)
D 51201 Holds 0 when the game is loaded.
B 51201,6
b 51207 Variable t (number)
D 51207 Holds 0 when the game is loaded.
B 51207,6
b 51213 Variable k3 (number)
D 51213 The number 3, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51213,7
b 51220 Variable k4 (number)
D 51220 The number 4, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51220,7
b 51227 Variable k5 (number)
D 51227 The number 5, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51227,7
b 51234 Variable k6 (number)
D 51234 The number 6, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51234,7
b 51241 Variable k7 (number)
D 51241 The number 7, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51241,7
b 51248 Variable k8 (number)
D 51248 The number 8, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51248,7
b 51255 Variable k9 (number)
D 51255 The number 9, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51255,7
b 51262 Variable l0 (number)
D 51262 The number 10, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51262,7
b 51269 Variable l1 (number)
D 51269 The number 11, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51269,7
b 51276 Variable l2 (number)
D 51276 The number 12, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51276,7
b 51283 Variable l3 (number)
D 51283 The number 13, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51283,7
b 51290 Variable l4 (number)
D 51290 The number 14, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51290,7
b 51297 Variable l5 (number)
D 51297 The number 15, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51297,7
b 51304 Variable l6 (number)
D 51304 The number 16, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51304,7
b 51311 Variable l7 (number)
D 51311 The number 17, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51311,7
b 51318 Variable l8 (number)
D 51318 The number 18, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51318,7
b 51325 Variable l9 (number)
D 51325 The number 19, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51325,7
b 51332 Variable z0 (number)
D 51332 The number 20, kept in a variable to save memory (a reference to a variable takes less space than the number itself).
B 51332,7
b 51339 Variable gi (number)
D 51339 Holds the address of #R63407, for use with USR.
B 51339,7
b 51346 Variable gx (number)
D 51346 Holds 15: GO SUB gx or GO TO gx goes to line 15.
B 51346,7
b 51353 Variable co (number)
D 51353 Holds 1 when the game is loaded.
B 51353,7
b 51360 Variable ww (number)
D 51360 Holds 32 when the game is loaded.
B 51360,7
b 51367 Variable bs (number)
D 51367 Holds 12 when the game is loaded.
B 51367,7
b 51374 Variable lc (number)
D 51374 Holds 39 when the game is loaded.
B 51374,7
b 51381 Variable ln (number)
D 51381 Holds 100 when the game is loaded.
B 51381,7
b 51388 Variable mb (number)
D 51388 Holds 9 when the game is loaded.
B 51388,7
b 51395 Variable ep (number)
D 51395 Holds 1 when the game is loaded.
B 51395,7
b 51402 Variable pf (number)
D 51402 Holds 0 when the game is loaded.
B 51402,7
b 51409 Variable neg (number)
D 51409 Holds 0 when the game is loaded.
B 51409,8
b 51417 Variable la (number)
D 51417 Holds 0 when the game is loaded.
B 51417,7
b 51424 Variable he (number)
D 51424 Holds 0 when the game is loaded.
B 51424,7
b 51431 Variable fo (number)
D 51431 Holds 230 when the game is loaded.
B 51431,7
b 51438 Variable gp (number)
D 51438 Holds 7050: GO SUB gp or GO TO gp goes to line 7050.
B 51438,7
b 51445 Variable gm (number)
D 51445 Holds 7100: GO SUB gm or GO TO gm goes to line 7100.
B 51445,7
b 51452 Variable mo (number)
D 51452 Holds 3600 when the game is loaded.
B 51452,7
b 51459 Variable np (number)
D 51459 Holds 5000 when the game is loaded.
B 51459,7
b 51466 Variable pr (number)
D 51466 Holds 5010: GO SUB pr or GO TO pr goes to line 5010.
B 51466,7
b 51473 Variable lf (number)
D 51473 Holds 5030: GO SUB lf or GO TO lf goes to line 5030.
B 51473,7
b 51480 Variable dov (number)
D 51480 Holds 5450: GO SUB dov or GO TO dov goes to line 5450.
B 51480,8
b 51488 Variable rf (number)
D 51488 Holds 200: GO SUB rf or GO TO rf goes to line 200.
B 51488,7
b 51495 Variable iv (number)
D 51495 Holds 0 when the game is loaded.
B 51495,7
b 51502 Variable de (number)
D 51502 Holds 3980: GO SUB de or GO TO de goes to line 3980.
B 51502,7
b 51509 Variable c() (numeric array)
B 51509,3 Name and length
B 51512,43,16
b 51555 Variable k() (numeric array)
B 51555,3 Name and length
B 51558,43,16
b 51601 Variable i (FOR-NEXT control variable)
B 51601,19
b 51620 Variable nn (number)
D 51620 Holds 88 when the game is loaded.
B 51620,7
b 51627 Variable ne (number)
D 51627 Holds 89 when the game is loaded.
B 51627,7
b 51634 Variable ea (number)
D 51634 Holds 90 when the game is loaded.
B 51634,7
b 51641 Variable se (number)
D 51641 Holds 91 when the game is loaded.
B 51641,7
b 51648 Variable ss (number)
D 51648 Holds 92 when the game is loaded.
B 51648,7
b 51655 Variable sw (number)
D 51655 Holds 93 when the game is loaded.
B 51655,7
b 51662 Variable we (number)
D 51662 Holds 94 when the game is loaded.
B 51662,7
b 51669 Variable nw (number)
D 51669 Holds 95 when the game is loaded.
B 51669,7
b 51676 Variable ll (number)
D 51676 Holds 1 when the game is loaded.
B 51676,7
b 51683 Variable a$ (string)
B 51683,3 Name and length
b 51686 Variable o1 (number)
D 51686 Holds 0 when the game is loaded.
B 51686,7
b 51693 Variable o2 (number)
D 51693 Holds 0 when the game is loaded.
B 51693,7
b 51700 Variable con (number)
D 51700 Holds 255 when the game is loaded.
B 51700,8
b 51708 Variable rad (number)
D 51708 Holds the address of the parser results (#R53350), for use with PEEK.
B 51708,8
b 51716 Variable syntad (number)
D 51716 Holds the address of #R53363, for use with USR.
B 51716,11
b 51727 Variable ioad (number)
D 51727 Holds the address of #R54413, for use with USR.
B 51727,9
b 51736 Variable priad (number)
D 51736 Holds the address of #R55019, for use with USR.
B 51736,10
b 51746 Variable fad (number)
D 51746 Holds the address of the input flags (#R53939), for use with PEEK and POKE.
B 51746,8
b 51754 Variable tokad (number)
D 51754 Holds the address of the token buffer (#R54113), for use with PEEK and POKE.
B 51754,10
b 51764 Variable brkad (number)
D 51764 Holds the address of #R54749, for use with USR.
B 51764,10
b 51774 Variable mt (number)
D 51774 Holds 97 when the game is loaded.
B 51774,7
b 51781 Variable me (number)
D 51781 Holds 99 when the game is loaded.
B 51781,7
b 51788 Variable mx (number)
D 51788 Holds 8000 when the game is loaded.
B 51788,7
b 51795 Variable synt (number)
D 51795 Holds 100: GO SUB synt or GO TO synt goes to line 100.
B 51795,9
b 51804 Variable ver (number)
D 51804 Holds 2900: GO SUB ver or GO TO ver goes to line 2900.
B 51804,8
b 51812 Variable bput (number)
D 51812 Holds 3100 when the game is loaded.
B 51812,9
b 51821 Variable bget (number)
D 51821 Holds 3150 when the game is loaded.
B 51821,9
b 51830 Variable mput (number)
D 51830 Holds 3200 when the game is loaded.
B 51830,9
b 51839 Variable mget (number)
D 51839 Holds 3250 when the game is loaded.
B 51839,9
b 51848 Variable mfi (number)
D 51848 Holds 3285 when the game is loaded.
B 51848,8
b 51856 Variable blist (number)
D 51856 Holds 3300 when the game is loaded.
B 51856,10
b 51866 Variable csa (number)
D 51866 Holds 3350 when the game is loaded.
B 51866,8
b 51874 Variable css (number)
D 51874 Holds 3375 when the game is loaded.
B 51874,8
b 51882 Variable moba (number)
D 51882 Holds 3400 when the game is loaded.
B 51882,9
b 51891 Variable mobs (number)
D 51891 Holds 3450 when the game is loaded.
B 51891,9
b 51900 Variable moma (number)
D 51900 Holds 3500 when the game is loaded.
B 51900,9
b 51909 Variable o$() (character array)
B 51909,6 Name, length and dimensions
B 51915,12,12
b 51927 Variable moms (number)
D 51927 Holds 3550 when the game is loaded.
B 51927,9
b 51936 Variable gter (number)
D 51936 Holds 7010: GO SUB gter or GO TO gter goes to line 7010.
B 51936,9
b 51945 Variable glie (number)
D 51945 Holds 7120: GO SUB glie or GO TO glie goes to line 7120.
B 51945,9
b 51954 Variable geat (number)
D 51954 Holds 7150: GO SUB geat or GO TO geat goes to line 7150.
B 51954,9
b 51963 Variable geatp (number)
D 51963 Holds 7170 when the game is loaded.
B 51963,10
b 51973 Variable gdrink (number)
D 51973 Holds 7200: GO SUB gdrink or GO TO gdrink goes to line 7200.
B 51973,11
b 51984 Variable gdrinkp (number)
D 51984 Holds 7220 when the game is loaded.
B 51984,12
b 51996 Variable ggeto (number)
D 51996 Holds 7250: GO SUB ggeto or GO TO ggeto goes to line 7250.
B 51996,10
b 52006 Variable gget (number)
D 52006 Holds 7270: GO SUB gget or GO TO gget goes to line 7270.
B 52006,9
b 52015 Variable gdropo (number)
D 52015 Holds 7300: GO SUB gdropo or GO TO gdropo goes to line 7300.
B 52015,11
b 52026 Variable gdrop (number)
D 52026 Holds 7320: GO SUB gdrop or GO TO gdrop goes to line 7320.
B 52026,10
b 52036 Variable garmd (number)
D 52036 Holds 7370: GO SUB garmd or GO TO garmd goes to line 7370.
B 52036,10
b 52046 Variable garmo (number)
D 52046 Holds 7420: GO SUB garmo or GO TO garmo goes to line 7420.
B 52046,10
b 52056 Variable gemb (number)
D 52056 Holds 7550: GO SUB gemb or GO TO gemb goes to line 7550.
B 52056,9
b 52065 Variable gfire (number)
D 52065 Holds 7750: GO SUB gfire or GO TO gfire goes to line 7750.
B 52065,10
b 52075 Variable gturn (number)
D 52075 Holds 7820: GO SUB gturn or GO TO gturn goes to line 7820.
B 52075,10
b 52085 Variable mprop (number)
D 52085 Holds 3750 when the game is loaded.
B 52085,10
b 52095 Variable mnex (number)
D 52095 Holds 3800 when the game is loaded.
B 52095,9
b 52104 Variable cango (number)
D 52104 Holds 3850 when the game is loaded.
B 52104,10
b 52114 Variable mdesc (number)
D 52114 Holds 3900 when the game is loaded.
B 52114,10
b 52124 Variable md2 (number)
D 52124 Holds 3905: GO SUB md2 or GO TO md2 goes to line 3905.
B 52124,8
b 52132 Variable rep (number)
D 52132 Holds 5050: GO SUB rep or GO TO rep goes to line 5050.
B 52132,8
b 52140 Variable rp2 (number)
D 52140 Holds 5045: GO SUB rp2 or GO TO rp2 goes to line 5045.
B 52140,8
b 52148 Variable v0 (number)
D 52148 Holds 5400 when the game is loaded.
B 52148,7
b 52155 Variable gap (number)
D 52155 Holds 5650 when the game is loaded.
B 52155,8
b 52163 Variable nloc (number)
D 52163 Holds 5100 when the game is loaded.
B 52163,9
b 52172 Variable efi (number)
D 52172 Holds 5200 when the game is loaded.
B 52172,8
b 52180 Variable die (number)
D 52180 Holds 5600 when the game is loaded.
B 52180,8
b 52188 Variable dep (number)
D 52188 Holds 5700 when the game is loaded.
B 52188,8
b 52196 Variable arr (number)
D 52196 Holds 5750: GO SUB arr or GO TO arr goes to line 5750.
B 52196,8
b 52204 Variable lq (number)
D 52204 Holds 255 when the game is loaded.
B 52204,7
i 52211
@ 53350 org
b 53350 Parser results
D 53350 Written by #R53363 and read by line 110 of the BASIC program (rad=53350).
B 53350,1 Subject
B 53351,1 Verb
B 53352,1 Object
B 53353,1 Instrument ("with")
B 53354,1 Source ("from")
B 53355,1 Recipient ("to")
B 53356,1 Item exchanged ("for")
B 53357,1 Special command word
W 53358,2 Number
B 53360,1 Special command number
B 53361,1 Previous word code
B 53362,1 End-of-sentence flag
c 53363 Parse the tokenised command
D 53363 Called by LET e=USR syntad at line 100. Reads the word codes stored in the token buffer at #R54113 by the ENTER handler (#R55172) and sorts them into the sentence slots at #R53350 (subject, verb, object, instrument, source, recipient, item exchanged, number). The BASIC program then copies these into s, v, b, im, so, c, ex and ca.
  53363 Point HL at the parser results
  53366 There are 13 bytes to clear
  53368 A=0
  53369 Clear the parser results
  53370 Next byte
  53371 Clear all 13
  53373 Point HL at the token buffer
  53376 Fetch the next word: B=word code, C=word class
  53379 Has the end of the sentence been reached?
  53382 Is it set?
  53384 Finish (at #R53699) if so
  53387 Is the word "crown" (97)?
  53388 Is it 97?
  53390 Jump if not
  53392 Was the previous word "crown" too?
  53395 Is it 97?
  53397 Ignore a repeated "crown"
  53399 E=3 (error: "crown" in the wrong place)
  53401 Finish with error 3
  53404 Is this entry a number (class 255)?
  53405 Is the class 255?
  53407 Jump if not
  53409 A=low byte of any number already stored
  53412 D=it
  53413 A=high byte of any number already stored
  53416 Combine them (this tests 255 as "no number")
  53417 Is the result 0 (no number yet)?
  53419 E=1 (error: too many numbers)
  53421 Finish with error 1 if there is already a number
  53424 Store the number and treat it as "crown"
  53427 A=word class
  53428 Class 1: a name or object?
  53430 Jump if so
  53432 Class 2: a verb?
  53434 Jump if so
  53436 Class 3: a preposition?
  53438 Jump if so
  53440 Class 4? (no word in the vocabulary has this class)
  53442 Jump if so
  53445 Class 7: a command such as "save" or "list"?
  53447 Jump if so
  53450 Class 6: a rude word?
  53452 Ignore other words (class 5: "the", "please" and so on)
  53454 E=4: a rude word (line 115 sends this to line 120, where Mary appears)
  53456 Finish with error 4
  53459 A name or object: has a verb been seen yet?
  53462 Is there one?
  53464 Jump if so
  53466 No verb yet: is there already a subject?
  53469 E=5 (error: two subjects)
  53471 Is there one?
  53473 Finish with error 5 if so
  53476 Otherwise the word is the subject ("Odin, go north")
  53477 Store the subject
  53480 Next word
  53482 After the verb: is there an object yet?
  53485 Is there one?
  53487 Jump if so
  53489 Otherwise the word is the object
  53490 Store the object
  53493 Next word
  53496 Is there a recipient yet?
  53499 Is there one?
  53501 E=1 (error: too many nouns)
  53503 Finish with error 1 if so
  53506 Otherwise a second noun is the recipient ("give Odin wine")
  53507 Store the recipient
  53510 Next word
  53513 A verb: is there one already?
  53516 Is there one?
  53518 E=1 (error: two verbs)
  53520 Finish with error 1 if so
  53523 Store the verb
  53524 Store the verb
  53527 Next word
  53530 A preposition: fetch the word after it
  53533 Was there one?
  53536 Is it set?
  53538 E=2 (error: preposition at the end)
  53540 Finish with error 2 if not
  53542 Save the token buffer pointer
  53543 A=the preposition
  53546 Point HL at the instrument slot
  53549 Is the preposition "with" (153)?
  53551 Jump if so
  53553 Point HL at the source slot
  53556 Is the preposition "from" (155)?
  53558 Jump if so
  53560 Point HL at the recipient slot
  53563 Is the preposition "to" (154)?
  53565 Jump if not (treat it as "for")
  53567 Is the preposition "with"?
  53569 Jump if not
  53571 A=verb
  53574 Is it "buy" (116)?
  53576 "buy ... with" means "for", so jump
  53578 Is it "sell" (117)?
  53580 "sell ... with" means "for", so jump
  53582 Store the word in the slot
  53583 Restore the token buffer pointer
  53584 A=class of the word after the preposition
  53585 E=6 (error: preposition not followed by a noun)
  53587 Was it a noun (class 1)?
  53589 Finish with error 6 if not
  53591 Next word
  53594 The "for" slot: is the word a number?
  53595 Is the class 255?
  53597 Point HL at the exchanged item slot
  53600 Store the word there if it is not a number
  53602 A=low byte of any number already stored
  53605 D=it
  53606 A=high byte of any number already stored
  53609 Combine them
  53610 Is the result 0 (no number yet)?
  53612 E=1 (error: too many numbers)
  53614 Finish with error 1 if there is already a number
  53616 Restore the token buffer pointer
  53617 Store the number and treat it as "crown"
  53620 Save the token buffer pointer again
  53621 Point HL at the exchanged item slot
  53624 Store "crown" there
  53626 A special word: is there one already?
  53629 Is there one?
  53631 E=1 (error: two special words)
  53633 Finish with error 1 if so
  53635 Store the special word
  53636 Store the special word
  53639 Next word
  53642 A command word: store its code as the special command number
  53643 Store it as the special command number (sc)
  53646 Finish without an error
  53648 B=0
  53650 C=error number (0 if none); USR syntad returns BC
  53651 Return to BASIC
c 53652 Fetch the next word from the token buffer
D 53652 Used by #R53363. Each token buffer entry is five bytes long: the position of the word in the line, a flag, the word class, 0, and the word code. For a number (stored by #R55123), the class is 255 and the last two bytes hold its value. The routine skips entries of class 5 and entries whose code is 255. It stores the previous word code in #R53361, and sets the end-of-sentence flag at #R53362 when it reaches an empty entry.
  53652 D=code of this word (to become the previous word)
  53653 Skip the position and flag bytes
  53654 (two bytes)
  53655 C=word class
  53656 Skip the zero byte
  53657 (two bytes)
  53658 B=word code
  53659 Point HL at the next entry
  53660 A=word class
  53661 Is it class 5 (words to ignore)?
  53663 Skip the word if so
  53665 A=word code
  53666 Is it 255?
  53668 Skip the word if so
  53670 A=code of the previous word
  53671 Store it
  53674 A=word class
  53675 Is it 0 (an empty entry: the end of the buffer)?
  53677 Return if not
  53678 A=255
  53680 Set the end-of-sentence flag
  53683 Return
c 53684 Handle a number in the command
D 53684 Used by #R53363. Stores the two-byte number in #R53358 and returns the word code 97 ("crown") so that "5" is read like "5 crowns".
  53684 Back to the number in this entry
  53685 (two bytes)
  53686 E=low byte
  53687 Next byte
  53688 D=high byte
  53689 Point HL at the next entry
  53690 Store the number
  53694 B=97: treat the number as the word "crown"
  53696 C=1: a noun
  53698 Return
  53699 End of sentence: is there a subject?
  53702 Is there one?
  53704 Jump if so
  53706 Otherwise the subject is 1 ("you")
  53708 Store it
  53711 BC=0: no error
  53714 Return to BASIC
b 53715 Line editor and parser workspace
D 53715 Variables used by the line editor, the interrupt routine and the word lookup, followed by the input line, the current word and the token buffer. fad=53939 and tokad=54113 in the BASIC program.
B 53715,224,16 Unused (leftover text and zeros)
B 53939,1,16 Input flags (fad)
B 53940,1,16 Line editor flags
B 53941,1,16 Cursor position
B 53942,1,16 Line length
B 53943,1,16 Word count flag
B 53944,2,16 Saved stack pointer
B 53946,1,16 Saved cursor position
B 53947,1,16 Saved line length
B 53948,2,16 Display file address of the bottom text line
B 53950,2,16 Number being read
B 53952,2,16 Token buffer pointer
B 53954,5,16 Workspace for the word search
B 53959,2,16 Word length counter
B 53961,2,16 Address of the text window buffer (n$)
B 53963,7,16 Workspace for the word search
B 53970,11,16 Saved system variables
B 53981,68,16 Input line buffer
B 54049,64,16 Current word buffer
B 54113,300,16 Token buffer (five bytes per word)
c 54413 Initialise the line editor and interrupts
D 54413 Called by RANDOMIZE USR ioad at line 9800. Selects L mode with caps lock off, sets DF-SZ to 7 (a seven-line lower screen), and points the error return address at #R55868. It then switches to interrupt mode 2 with I=9, so that interrupts go through the vector in ROM at 2559, which points to #R65129.
  54413 Disable interrupts while setting up
  54414 Set bit 3 of FLAGS (L mode)
  54418 Reset bit 3 of FLAGS2: caps lock off
  54422 MODE=0
  54424 MODE=0 (L mode)
  54427 Bit 7 of the line editor flags: interrupt mode 2 active
  54429 Store the line editor flags
  54432 DF-SZ=7: seven lines for the lower screen
  54434 Set DF-SZ
  54437 HL=address of the error return address on the stack
  54440 BC=#R55868
  54443 Make errors go to #R55868
  54444 Point HL at the high byte
  54445 Store it
  54446 A=9
  54448 I=9: the interrupt vector is read from ROM address 2559
  54450 Switch to interrupt mode 2
  54452 Enable interrupts
  54453 Return to BASIC
c 54454 Redraw the input line
D 54454 Used by the interrupt routine (#R65129) and #R55496. Opens channel K (the lower screen), clears the line first if bit 0 of 53963 is set, and falls through to #R54477.
  54454 A=0: channel K (the lower screen)
  54455 Save the line number
  54456 Open channel K
  54459 Restore the line number
  54460 Does the input line need clearing first (bit 0 of 53963)?
  54464 Jump if not
  54466 Clear the bottom lines with the ROM CL-LINE routine
  54469 Reset the clearing flag
  54473 The cursor is no longer on screen
c 54477 Print text in the lower screen
D 54477 Moves the print position to line B of the lower screen with the ROM CL-SET routine and prints the characters whose address and count were pushed on the stack by the caller.
  54477 A=17
  54479 Add the line number
  54480 B=line for CL-SET (17 is the top of the lower screen)
  54481 C=33: column 0
  54483 Set the print position with the ROM CL-SET routine
  54486 Save the stack pointer
  54490 Point IX at the stack
  54494 B=number of characters (pushed by the caller)
  54497 L=low byte of the address of the text (pushed by the caller)
  54500 H=high byte of the address of the text
  54503 Point IX at the line editor flags again
  54507 A=number of characters
  54508 Is it 0?
  54509 Print the characters if not
  54512 Return
c 54513 Toggle the cursor
D 54513 Prints the five bytes at #R54556 (OVER 1, an underscore and OVER 0, as control codes) at the cursor position, so that printing them twice removes the cursor. The interrupt routine calls this every 16 frames after flipping bit 6 of the line editor flags, which makes the cursor flash.
  54513 Save BC
  54514 Save HL
  54515 A=0: channel K
  54516 Open channel K
  54519 HL=4897 (screen row 19, column 33 in CL-SET terms)
  54522 C=cursor position
  54526 B=0
  54528 Clear the carry flag
  54529 Count back from the start of the input line
  54531 A=the line part
  54532 Has the column part gone past the start of a line?
  54534 Jump if not
  54536 A=column part
  54537 Correct it for the line above
  54539 L=the corrected column
  54540 BC=the print position for the cursor
  54541 C=the column
  54542 Set the print position with the ROM CL-SET routine
  54545 B=5 characters
  54547 Point HL at the cursor codes
  54550 Print the cursor (OVER 1, "_", OVER 0)
  54553 Restore HL
  54554 Restore BC
  54555 Return
b 54556 The cursor
D 54556 Printed by #R54513: OVER 1, an underscore (95) and OVER 0. Because it is printed with OVER 1, printing it a second time removes it.
B 54556,5 OVER 1, "_", OVER 0
c 54561 Print B characters from HL
D 54561 Used by #R54477 and #R54513.
R 54561 Input:B Number of characters
R 54561 Input:HL Address of the characters
  54561 A=next character
  54562 Move the pointer on
  54563 Save the pointer
  54564 Save the counter
  54565 Print the character
  54566 Restore the counter
  54567 Restore the pointer
  54568 Loop until all the characters have been printed
  54570 Return
c 54571 Handle a keypress in the line editor
D 54571 Called by the interrupt routine (#R65129) with the new key code from LAST-K. Control keys (EDIT, the cursor keys, DELETE and ENTER) go to their handlers. Letters, digits and a few punctuation marks are inserted at the cursor. Anything else makes a low beep.
R 54571 Input:A Key code
  54571 Point IX at the line editor flags
  54575 Clear the "new key" flag in FLAGS
  54579 Make the key handlers return via 54711 (the key click)
  54582 Push it as the return address
  54583 Is it CAPS SHIFT+2 (code 6)?
  54585 Recall the last line if so
  54588 Is it EDIT (7)?
  54590 Clear the input line if so
  54593 Is it cursor left (8)?
  54595 Move the cursor left if so
  54598 Is it cursor right (9)?
  54600 Move the cursor right if so
  54603 Is it cursor down (10)?
  54605 Move the cursor down a screen line if so
  54608 Is it cursor up (11)?
  54610 Move the cursor up a screen line if so
  54613 Is it DELETE (12)?
  54615 Delete a character if so
  54618 Is it ENTER (13)?
  54620 Look up the words of the line if so
  54623 Is it NOT (SYMBOL SHIFT+S, 195)?
  54625 Switch back to interrupt mode 1 if so
  54628 Is it <= (SYMBOL SHIFT+Q, 199)?
  54630 Scroll the text window back if so
  54633 Is it STOP (SYMBOL SHIFT+A, 226)?
  54635 Scroll the text window forward if so
  54638 Is it ":" (SYMBOL SHIFT+Z)?
  54640 Reprint the latest text if so
  54643 A new character means the saved line can no longer be recalled
  54647 Codes below 32 are not allowed
  54649 Beep if so
  54651 Allow space, "!" and the quote mark (32-34)
  54653 Insert the character if so
  54656 Codes 35-43 are not allowed
  54658 Beep if so
  54660 Allow ",", "-" and "." (44-46)
  54662 Insert the character if so
  54665 Code 47 ("/") is not allowed
  54667 Beep if so
  54669 Allow digits (48-57)
  54671 Insert the character if so
  54674 Allow ";"
  54676 Insert the character if so
  54679 Allow "?"
  54681 Insert the character if so
  54684 Codes 64 and below are not allowed
  54686 Beep if so
  54688 Allow capital letters
  54690 Insert the character if so
  54693 Codes 91-96 are not allowed
  54695 Beep if so
  54697 Allow small letters
  54699 Insert the character if so
  54702 Discard the return address to the key click
  54703 DE=40: duration of the error beep
  54706 HL=1064: pitch of the error beep
  54709 Make the beep
  54711 DE=7: duration of the key click
  54714 HL=407: pitch of the key click
  54717 Make the sound with the ROM BEEPER routine
  54720 The ROM routine enabled interrupts; disable them again
  54721 Point IX at the line editor flags again
  54725 Return
b 54726 Unused byte
D 54726 One zero byte between two routines.
B 54726,1,16
c 54727 Clear the current word buffer
D 54727 Fills the 64 bytes at #R54049 with zero, copying from the zero byte at #R55282 with LDI one byte at a time.
  54727 Save BC
  54728 Save DE
  54729 Save HL
  54730 Point DE at the current word buffer
  54733 HL=a zero byte
  54736 BC=64 bytes
  54739 Copy the zero byte
  54741 Point HL back at it
  54742 Loop until BC is 0
  54745 Restore HL
  54746 Restore DE
  54747 Restore BC
  54748 Return
c 54749 Key SYMBOL SHIFT+S (NOT): back to interrupt mode 1
D 54749 Also called from BASIC as brkad. If interrupt mode 2 is active (bit 7 of the line editor flags), switches to interrupt mode 1, which stops the line editor.
  54749 Is interrupt mode 2 active?
  54753 Return if not
  54754 Switch to interrupt mode 1 (the line editor stops)
  54756 Return
c 54757 Key CAPS SHIFT+5: cursor left
D 54757 Moves the cursor one character left unless it is at the start of the line, removing it from the screen while it moves.
  54757 A=0
  54758 Is the cursor at the start of the line?
  54761 Return if so
  54762 Is the cursor showing?
  54766 Remove it if so
  54769 Move the cursor left
  54772 Was the cursor showing?
  54776 Show it in its new place if so
  54779 Return
c 54780 Key CAPS SHIFT+8: cursor right
D 54780 Moves the cursor one character right unless it is at the end of the line.
  54780 D=length of the input line
  54783 A=cursor position
  54786 Is the cursor at the end of the line?
  54787 Return if so
  54788 Is the cursor showing?
  54792 Remove it if so
  54795 Move the cursor right
  54798 Was the cursor showing?
  54802 Show it in its new place if so
  54805 Return
c 54806 Key CAPS SHIFT+1 (EDIT): clear the input line
D 54806 Saves the cursor position and line length so that the line can be recalled with CAPS SHIFT+2 (#R54993), then empties the line. Also used after the words of a line have been stored.
  54806 A=cursor position
  54809 Save it for recall
  54812 A=length of the input line
  54815 Save it for recall
  54818 Bit 0: there is a line to recall
  54822 A=0
  54824 Empty the input line
  54827 Cursor at the start
  54830 Bit 5 of FLAGS: redraw the input line
  54834 Bit 0 of 53963: clear it first
  54838 Was a number being read?
  54842 Store it in the token buffer if so
  54845 Return
c 54846 Key CAPS SHIFT+0 (DELETE): delete the character before the cursor
D 54846 Also used by #R55496 to remove the colour codes it inserted.
  54846 A=length of the input line
  54849 L=cursor position
  54852 Is the cursor at the start of the line?
  54853 Return if so
  54854 The line is one character shorter
  54857 Move the cursor left
  54860 L=old cursor position
  54861 Bit 5 of FLAGS: redraw the input line
  54865 Bit 0 of 53963: clear it first
  54869 HL=old cursor position
  54871 A=number of characters after the cursor
  54872 Return if there are none
  54873 BC=start of the input line
  54876 HL=address of the character after the deleted one
  54877 DE=HL-1
  54878 E=the offset of the deleted character
  54879 DE=the address of the deleted character
  54880 BC=number of characters to move
  54881 BC=the number of characters to move
  54883 Close the gap
  54885 Return
c 54886 Insert a character at the cursor
D 54886 Used by #R54571 for normal keys and by #R55283.
  54886 B=the character
  54887 Bit 5 of FLAGS: redraw the input line
  54891 L=length of the input line
  54894 A=length
  54895 HL=length
  54897 Is the line 63 characters long already?
  54899 Return if so (the line is full)
  54900 Save the character
  54901 A=cursor position
  54904 Subtract the length
  54905 A=number of characters after the cursor
  54907 Plus one
  54908 BC=start of the input line
  54911 HL=address of the end of the line
  54912 DE=HL
  54913 E=the offset of the end of the line
  54914 DE=HL+1
  54915 BC=number of characters to move
  54916 BC=the number of characters to move
  54918 Are there any?
  54920 Jump if not
  54922 Open a gap at the cursor
  54924 The cursor has been overwritten
  54928 The line is one character longer
  54931 Move the cursor right
  54934 A=the character
  54935 Put it in the gap
  54936 Return
c 54937 Key CAPS SHIFT+7: cursor up one screen line
D 54937 Moves the cursor back 32 characters, or to the start of the line.
  54937 Is the cursor showing?
  54941 Remove it if so
  54944 A=cursor position
  54947 Move it back one screen line
  54949 Jump unless that is before the start of the line
  54951 Otherwise go to the start of the line
  54952 Store the new cursor position
  54955 Was the cursor showing?
  54959 Show it in its new place if so
  54962 Return
c 54963 Key CAPS SHIFT+6: cursor down one screen line
D 54963 Moves the cursor forward 32 characters, or to the end of the line.
  54963 Is the cursor showing?
  54967 Remove it if so
  54970 A=cursor position
  54973 Move it forward one screen line
  54975 B=length of the input line
  54978 Is that past the end of the line?
  54979 Jump if not
  54981 Otherwise go to the end of the line
  54982 Store the new cursor position
  54985 Was the cursor showing?
  54989 Show it in its new place if so
  54992 Return
c 54993 Key CAPS SHIFT+2: recall the last line
D 54993 Restores the line cleared by EDIT (#R54806) if bit 0 of the line editor flags shows that one was saved.
  54993 Is there a line to recall?
  54997 Return if not
  54998 Restore the cursor position
  55001 Make it the cursor position
  55004 Restore the length of the line
  55007 Make it the length of the input line
  55010 Bit 5 of FLAGS: redraw the input line
  55014 The cursor is not on screen
  55018 Return
c 55019 Print the text window
D 55019 Called by RANDOMIZE USR priad after each new line of text, and by the line editor when SYMBOL SHIFT+Z (:) is pressed. Points the view at the last five lines of the 20-line buffer n$, and prints those 160 characters in the lower screen.
  55019 Disable interrupts while printing
  55020 HL=VARS
  55023 n$ is the first variable; its text starts 6 bytes in
  55026 HL=address of n$(1)
  55027 Store it as the top of the text window buffer
  55030 Text row 16 of the 20 in the buffer...
  55033 ...is the first of the last five lines
  55034 Show the text from there
  55037 Save the alternate registers
  55038 Save the address of the text to show
  55039 Save the line length
  55040 Save the cursor position
  55041 A=0: channel K
  55042 Open channel K
  55045 L=P-FLAG
  55048 Save it
  55049 Set bit 2 of P-FLAG while printing
  55053 HL=address of the first line to show
  55056 BC=160 characters (five lines)
  55059 Push the address of the text
  55060 Push the number of characters (the low byte is read)
  55061 B=7: line 7 of the lower screen
  55063 Print the five lines
  55066 Drop the parameters
  55067 Recover the saved P-FLAG
  55068 Restore P-FLAG
  55069 Put P-FLAG back
  55072 Restore the alternate registers
  55073 Restore the third alternate register
  55074 Restore the second alternate register
  55075 Switch back to the main registers
  55076 Enable interrupts
  55077 Return
c 55078 Key SYMBOL SHIFT+Q: scroll the text window back
D 55078 Moves the view of the text window buffer back one line (32 characters), unless it is already at the first line, and prints it. This lets the player read up to 15 lines that have scrolled away.
  55078 HL=address of the first line shown
  55081 One line is 32 characters
  55084 Clear the carry flag
  55085 HL=address of the line before
  55087 Save it
  55088 DE=address of the first line in the buffer
  55092 Clear the carry flag
  55093 Would the new address be outside the buffer?
  55095 HL=new address
  55096 Reprint without moving if so
  55099 Otherwise show the text from the new line
  55102 Reprint the text window
c 55104 Key SYMBOL SHIFT+A: scroll the text window forward
D 55104 Moves the view forward one line, unless it already shows the last five lines, and prints it.
  55104 HL=address of the first line shown
  55107 One line is 32 characters
  55110 HL=address of the line after
  55111 Save it
  55112 DE=address of the first line in the buffer
  55116 HL=address of the first line in the buffer, DE=new address
  55117 The last five lines start 480 characters in
  55120 HL=address of the last five lines (the limit)
  55121 Check the new address against the limit and reprint
c 55123 Store a number in the token buffer
D 55123 Used when a number has been read from the input line. Writes a five-byte entry: the position after the number in the line, the word count, 255 (the number marker) and the two-byte value.
  55123 Save HL
  55124 Save BC
  55125 Save DE
  55126 E=position of the number in the line
  55129 Plus one
  55130 BC=the number
  55134 HL=0
  55137 Reset the number for the next one
  55140 HL=next free entry in the token buffer
  55143 D=word count flag
  55146 Store the position
  55147 Move to the flag byte of the entry
  55148 Store the flag
  55149 Move to the class byte of the entry
  55150 Store 255: the class of a number
  55152 Move to the first code byte of the entry
  55153 Store the low byte of the number
  55154 Move to the second code byte of the entry
  55155 Store the high byte
  55156 Move on to the next free entry
  55157 Store the token buffer pointer
  55160 Restore DE
  55161 Restore BC
  55162 Restore HL
  55163 No number is being read now
  55167 Reset the letter count
  55171 Return
c 55172 Key ENTER: look up the words of the input line
D 55172 Does nothing if the line is empty or input is locked (bit 0 of fad). Otherwise it sets bit 1 of fad and clears the token buffer at #R54113. It then copies each word of the line in lower case into #R54049, and looks it up in the vocabulary (#R55607). Numbers are read digit by digit (#R55283). Each word found is stored as a five-byte entry in the token buffer. An unknown word is shown in red (#R55496).
  55172 A=length of the input line
  55175 Is the line empty?
  55177 Ignore ENTER if so
  55178 Is the cursor showing?
  55182 Remove it if so
  55185 Is input locked (bit 0 of fad)?
  55189 Ignore ENTER if so
  55190 Set bit 1 of fad: a command is waiting
  55194 Point the token buffer pointer at the start
  55197 The buffer is now empty
  55201 BC=300 bytes
  55204 HL=a zero byte
  55207 Clear the token buffer, copying the same zero byte each time
  55209 Point HL back at the zero byte
  55210 Loop until BC is 0
  55213 Point HL at the input line
  55216 B=0: position in the line
  55218 Start one byte before the line
  55219 Point DE at the current word buffer
  55222 A=0
  55224 Word length=0
  55227 Is a number being read?
  55231 Jump if not
  55233 A=1
  55234 Store the word count flag
  55237 Clear the current word buffer
  55240 No letters in the word yet
  55244 Start one byte before the word buffer
  55245 A=position in the line
  55246 Has the end of the line been reached?
  55249 Finish the last word if so
  55251 Finished with the line: clear it (at #R54806)
  55254 Next character of the line
  55255 Next byte of the word buffer
  55256 Is the character a letter?
  55258 Compare the character with 64: letters are above it
  55259 Jump if not (it ends a word, or is a digit)
  55261 Was a number being read?
  55265 Store it in the token buffer if so
  55268 A=the letter
  55269 Convert it to lower case
  55271 Store it in the word buffer
  55272 Next position in the line
  55273 Count the letter
  55276 Bit 2: a word is being read
  55280 Next character
b 55282 Zero byte
D 55282 Used by #R54727 and #R55172 as the source when clearing buffers.
B 55282,1,16
c 55283 Add a digit to the number being read
D 55283 Multiplies the number at 53950 by 10 (#R55808) and adds the digit at HL.
  55283 Save the line position
  55284 Remember the position of the number in the line
  55287 Bit 5: a number is being read
  55291 Multiply the number so far by 10
  55294 A=the digit character
  55295 Convert it to 0-9
  55297 BC=the number so far
  55301 Add the digit
  55302 C=low byte
  55303 A=high byte
  55304 Add the carry
  55306 B=high byte
  55307 Store the new number
  55311 Restore the line position
  55312 Return
  55313 Not a letter: is it a digit?
  55315 Is the character "/" or lower?
  55316 Jump if it is below "0"
  55318 A=58
  55320 Is it "9" or lower?
  55321 Add it to the number if it is a digit
  55324 Step back over the character in the word buffer
  55325 Next position in the line
  55326 Has a word been collected (bit 2)?
  55330 Carry on along the line if not
  55332 Save the line pointer
  55333 HL=VARS
  55336 d$ is the second variable; its first entry is 654 bytes in
  55339 HL=address of d$(1)
  55340 Start the vocabulary search there
  55343 A=0
  55345 Entry counter=0
  55348 Best match=none
  55351 DE=address of d$(1)
  55352 Save the line position
  55353 Search the vocabulary for the word
  55356 Restore the line position
  55357 Was the word found?
  55359 Jump if so
  55361 Restore the line pointer
  55362 Show the unknown word in red and stop
  55365 A=word count flag
  55368 HL=address of the vocabulary entry found
  55371 The word class is the 11th byte
  55374 HL=address of the class byte
  55375 C=word class
  55376 E=word code
  55379 B=position of the end of the word
  55380 HL=next free entry in the token buffer
  55383 Store the position
  55384 Move to the flag byte of the entry
  55385 Store the word count flag
  55386 Move to the class byte of the entry
  55387 Store the word class
  55388 Move to the first code byte of the entry
  55389 Store 0
  55391 Move to the second code byte of the entry
  55392 Store the word code
  55393 Move on to the next entry
  55394 E=255 for a second entry
  55396 Did the word end in "s" (bit 1)?
  55400 Clear the flag
  55404 Store a second entry with code 255 if so
  55406 Restore the line position
  55407 Store the token buffer pointer
  55410 Restore the line pointer
  55411 Collect the next word
c 55414 Unreferenced routine
D 55414 No instruction, table or BASIC line refers to this code. It recalls the last input line (#R54993). It then puts the cursor on the word whose number is the operand of the LD L,0 instruction at 55437, using the position stored in the token buffer. It shows that word in red with the second half of #R55496, and saves and restores the print system variables as the interrupt routine does. It may have been meant to let the BASIC program point at a word that it could not use. The last seven instructions of #R55496 are NOPs, perhaps where a call was removed.
  55414 Disable interrupts
  55415 Save the alternate registers
  55416 Save the first alternate register pair
  55417 Save the second alternate register pair
  55418 Save the third alternate register pair
  55419 Save ATTR-T
  55422 Keep the colour attribute for later
  55425 Save MASK-T
  55428 Keep the colour mask for later
  55431 Save P-FLAG
  55434 Keep the print flags for later
  55437 L=word number (this operand would have been set beforehand)
  55439 H=0
  55441 Minus one
  55442 Save it
  55443 Times 4...
  55444 HL=four times the word number
  55445 ...plus one...
  55446 ...is times 5
  55447 BC=54113, the token buffer...
  55450 ...so HL points at the entry for the word
  55451 Recall the last line
  55454 Save the result
  55455 A=position of the word
  55456 Put the cursor there
  55459 Next byte
  55460 A=flag byte
  55461 Store it as the letter count
  55464 Point IX at the line editor flags
  55468 Restore the result
  55469 Show the word in red if a line was recalled
  55472 Restore ATTR-T
  55475 Put the colour attribute back
  55478 Restore MASK-T
  55481 Put the colour mask back
  55484 Restore P-FLAG
  55487 Put the print flags back
  55490 Restore the alternate registers
  55491 Restore the second alternate register pair
  55492 Restore the first alternate register pair
  55493 Switch back to the main registers
  55494 Enable interrupts
  55495 Return
c 55496 Show an unknown word
D 55496 Puts the cursor on the unknown word and inserts the control codes PAPER 0 and PAPER 2 around it. It redraws the input line, so that the word appears on a red background, and then deletes the control codes again. Clears bit 1 of fad so that the BASIC program waits for the corrected line.
  55496 BC=start of the input line
  55499 Is the character at HL a letter?
  55501 Compare the character with 64: letters are above it
  55502 Save the result
  55503 Clear the carry flag
  55504 L=position of HL in the line
  55506 Restore the result
  55507 Jump if it is not a letter
  55509 A letter: move one character on
  55510 Put the cursor after the unknown word
  55513 Save DE
  55514 Save BC
  55515 Save HL
  55516 Is the cursor showing?
  55520 Remove it if so
  55523 Clear bit 1 of fad: no command for the BASIC program
  55527 Insert PAPER (17)...
  55529 Insert it
  55532 ...0 (black) after the word
  55534 Insert it
  55537 A=cursor position
  55540 Save it
  55541 B=length of the word
  55544 Move back over the word
  55545 and over the two codes just inserted
  55546 Back one more
  55547 Put the cursor before the word
  55550 Insert PAPER (17)...
  55552 Insert it
  55555 ...2 (red) before the word
  55557 Insert it
  55560 C=cursor position, B=line length
  55564 Point HL at the input line
  55567 Push the address and length of the text for #R54477
  55568 Push the line length for #R54477
  55569 B=2: line 2 of the lower screen
  55571 Redraw the input line with the word in red
  55574 Drop the parameters
  55575 Drop the other parameter
  55576 Delete the PAPER 2 codes before the word
  55579 Delete the second code
  55582 Restore the cursor position after the word
  55583 Restore the cursor position
  55586 Delete the PAPER 0 codes after the word
  55589 Delete the second code
  55592 Do not redraw the line again (the red word stays on screen)
  55596 Seven NOPs
  55597 Do nothing
  55598 Do nothing
  55599 Do nothing
  55600 Do nothing
  55601 Do nothing
  55602 Do nothing
  55603 Restore HL
  55604 Restore BC
  55605 Restore DE
  55606 Return
c 55607 Search the vocabulary for a word
D 55607 Compares the word in #R54049 with every entry of d$ (11 bytes each, starting at VARS+654), and keeps the entry that matches the most letters. As it goes, it allows for a letter that is missing, extra or different; bits 3-5 of 53963 record which allowance has been used. When two entries match the same number of letters, the earlier one is kept. The entry number is the word code. It is returned in A if the number of letters matched differs from the length of the typed word by less than 3; otherwise A is 0. In the simulator, "look" (not a word the game knows) was read as "lock" (124), and "lok" as "Loki" (2), which comes before "lock".
  55607 A=0
  55609 Matched letters=0
  55612 Letter position=0
  55615 A=search flags
  55618 Clear the mismatch allowances (bits 3-5)
  55620 Store the flags
  55623 A=length of this vocabulary entry
  55624 Point DE at its first letter
  55625 C=length
  55626 B=0
  55628 Point HL at the typed word
  55631 Count the entry
  55634 A=next letter of the entry, in lower case
  55635 Convert it to lower case
  55637 Keep it in A'
  55638 A=number of letters matched
  55641 Have all the letters of the typed word been matched?
  55644 Check the match if so
  55646 A=the letter of the entry
  55647 Is it 27?
  55649 Treat it as the end of the entry if so
  55651 A=number of letters matched
  55652 Have as many letters matched as the entry has?
  55653 Check the match if so
  55655 B=letters matched
  55656 A=position in the entry
  55659 Has the end of the entry been reached?
  55660 A=letters matched
  55661 Check the match if so
  55663 A=the letter of the entry
  55664 Does it match the typed letter?
  55665 Jump if so
  55667 B=the letter of the entry
  55668 A=position in the entry
  55671 Is this the first letter?
  55673 Try the next entry if so (the first letter must match)
  55676 Has a mismatch been seen already in this entry?
  55680 Mark that one has
  55684 If not, skip this letter of the entry (an extra letter)
  55686 A=letters matched
  55687 Have none been matched?
  55689 A=the letter of the entry
  55690 Skip the next test if so
  55692 Has a doubled typed letter been allowed already (bit 3)?
  55696 Jump if so
  55698 Back to the previous typed letter
  55699 Does the entry letter match it?
  55700 Forward again
  55701 Mark the allowance as used
  55705 Carry on if it matched
  55707 Has a missing letter been allowed already (bit 4)?
  55711 Jump if so
  55713 Next typed letter
  55714 Does the entry letter match it?
  55715 Mark the allowance as used
  55719 Count it as matched if so
  55721 Has a second missing letter been allowed already (bit 5)?
  55725 Try the next entry if so
  55727 Next typed letter
  55728 Does the entry letter match it?
  55729 Mark the allowance as used
  55733 Count it as matched if so
  55735 Otherwise try the next entry
  55737 Next typed letter
  55738 Count a matched letter
  55741 Next letter of the entry
  55742 Next position in the entry
  55745 Next letter
  55747 A=letters matched
  55750 Is it the whole entry?
  55751 Jump if so (an exact match)
  55753 Mark the match as not exact
  55757 A=letters matched by the best entry so far
  55760 Has this entry matched more?
  55763 Try the next entry if not
  55766 A=next typed letter
  55767 Is it "s"?
  55769 Bit 1: the word ends in "s"
  55773 Jump if so
  55775 Bit 1 reset: no "s"
  55779 A=letters matched
  55782 This is the best match so far
  55785 A=entry counter
  55788 Store it as the code of the best entry
  55791 HL=address of this entry
  55794 Store it
  55797 Was the match exact?
  55801 Keep searching if not
  55804 A=code of the best entry
  55807 Return
c 55808 Multiply the number being read by 10
D 55808 Used by #R55283. Continues at 55825 with the end of the vocabulary search loop (#R55607).
  55808 Save BC
  55809 Save HL
  55810 HL=the number so far
  55813 Times 2
  55814 Save it
  55815 Times 4...
  55816 ...is times 8
  55817 BC=number times 2
  55818 HL=number times 10
  55819 Store it
  55822 Restore HL
  55823 Restore BC
  55824 Return
  55825 Each entry is 11 bytes
  55828 HL=address of this entry
  55831 Move to the next entry
  55832 Store its address
  55835 DE=address of the next entry
  55836 Clear the mismatch flag
  55840 A=entry counter
  55843 Have all 255 entries been tried?
  55845 Try the next entry if not
  55848 A=letters matched by the best entry
  55851 Subtract the length of the typed word
  55854 Jump if the difference is not negative
  55857 Make it positive
  55859 Is the difference 3 or more?
  55861 A=code of the best entry
  55864 Return it if the difference is less than 3
  55866 Otherwise return 0 (not found)
  55867 Return
c 55868 Error handler
D 55868 The error return address on the stack points here (it is set by #R54413). If the error is "L BREAK into program" (code 20) and interrupt mode 2 is active, the error is ignored, and the BASIC program carries on (ROM STMT-RET). Any other error switches back to interrupt mode 1 and goes to the ROM error report.
  55868 A=error code (ERR-NR)
  55871 Is it 20 (L BREAK into program)?
  55873 Jump if not
  55875 Save IX
  55877 Point IX at the line editor flags
  55881 Is interrupt mode 2 active?
  55885 If so, ignore the BREAK
  55887 Back to interrupt mode 1
  55889 Restore IX (on the way from #R55873 nothing was pushed, so this drops a word from the stack instead)
  55891 Report the error in the usual way
  55894 Put the error return address back on the stack
  55898 Restore IX (and keep the return address)
  55900 Carry on with the next statement (ROM STMT-RET)
b 55903 Leftover bytes
D 55903 A copy of 54558-54568: the last three bytes of the cursor codes at #R54556 and the first eight bytes of #R54561. Nothing refers to them.
B 55903,11,16
c 55914 Dither the top six rows of the picture
D 55914 Sets D=6 rows and E=32 columns and falls through to #R55917.
  55914 D=6 rows, E=32 columns
c 55917 Fill part of the picture with a dither pattern
D 55917 Masks the display bytes from the start address in HL with alternating 01010101/10101010 patterns, for the number of rows in D. Used by the forest (#R57783) and a hall interior (#R59234).
  55917 A=left column
  55918 Write it into the LD L,0 instruction at 55957
  55921 Add the width
  55922 Write the right edge into the CP 32 instruction at 55952
  55925 A=top row
  55926 Add the height
  55927 Write the bottom edge into the CP 6 instruction at 55961
  55930 B=row
  55931 C=column
  55932 DE=display file address of the cell
  55935 HL=that address
  55936 B=8 pixel rows
  55938 C=01010101
  55940 A=display byte
  55941 Mask it with the pattern
  55942 Store it
  55943 A=pattern
  55944 Invert it for the next pixel row
  55945 C=new pattern
  55946 Next pixel row
  55947 Do all eight rows of the cell
  55949 Restore the row and column
  55950 Next column
  55951 A=column
  55952 Past the right edge? (the operand is written by the instruction at 55922)
  55954 Next cell if not
  55957 Back to the left column (the operand is written by the instruction at 55918)
  55959 Next row
  55960 A=row
  55961 Past the bottom edge? (the operand is written by the instruction at 55927)
  55963 Next row of cells if not
  55965 Return
c 55966 Convert row and column into a display file address
D 55966 Input: B is the row and C the column. Returns the display file address in DE.
R 55966 Input:B Row
R 55966 Input:C Column
R 55966 Output:DE Display file address
  55966 A=row
  55967 Save it
  55968 Bits 3-4: the third of the screen
  55970 Add the display file base
  55972 D=high byte of the display file address
  55973 A=row
  55974 Move bits 0-2 to bits 5-7
  55975 Second step of the rotation
  55976 Third step: bits 0-2 are now in bits 5-7
  55977 Keep them
  55979 E=row part of the low byte
  55980 A=column
  55981 Add the column
  55982 E=low byte of the display file address
  55983 Return
b 55984 Scenery random number generator
D 55984 Four bytes of shift register state, seeded by #R56885 from the location and advanced by #R55988.
B 55984,1 Byte 1
B 55985,1 Byte 2
B 55986,1 Byte 3
B 55987,1 Byte 4
c 55988 Generate a random number
D 55988 Advances the shift register at #R55984 (four bytes, with bit 7 of the fourth always 0, so 31 bits) by 16 steps, feeding back bits 3 and 6 of the fourth byte. Used by the scenery routines.
  55988 B=16 steps
  55990 Point HL at the fourth byte of the state
  55993 A=fourth byte
  55994 Move bit 3...
  55995 Second step of the shift
  55996 Third step: bit 3 is now in bit 0
  55997 ...to bit 0
  55999 C=bit 3
  56000 A=fourth byte
  56001 Move bit 6 to bit 0
  56002 Second step: bit 6 is now in bit 0
  56003 Keep it
  56005 Combine it with bit 3
  56006 Put the result in the carry flag
  56007 Point HL at the third byte
  56008 Point HL at the second byte
  56009 Point HL at the first byte
  56010 Save the step counter
  56011 B=3 bytes
  56013 Shift the carry in at the bottom
  56015 Next byte
  56016 Do the first three bytes
  56018 Restore the step counter
  56019 A=fourth byte
  56020 Shift the carry in
  56021 Keep bit 7 reset
  56023 Store the fourth byte
  56024 Do 16 steps
  56026 Return
c 56027 Scatter random strokes (six inline parameter bytes)
D 56027 Called with six parameter bytes after the CALL instruction, which give the area and the stroke heights. Reads them by pointing the stack pointer at them. Uses the random number generator (#R55988) to place short vertical strokes, such as grass and reeds, across the area.
  56027 HL=address of the parameters (the return address)
  56028 Copy it to DE
  56029 DE=the address of the parameters
  56030 The parameters are 6 bytes long
  56033 HL=the real return address
  56034 Put it on the stack
  56035 HL=address of the parameters
  56036 Save the stack pointer
  56040 Point the stack pointer at the parameters
  56041 HL=first two parameters
  56042 BC=next two
  56043 DE=last two
  56044 Restore the stack pointer
  56048 A=H
  56049 Write it into the CP 10 instruction at 56105 (the widest gap)
  56052 Make a mask from it
  56055 Write it into the AND 15 instruction at 56103
  56058 A=B
  56059 Plus one
  56060 Write it into the CP 156 instructions at 56130...
  56063 ...and 56191 (the top limit)
  56066 A=C
  56067 Write it into the CP 129 instructions at 56134...
  56070 ...and 56195 (the bottom limit)
  56073 A=D
  56074 Starting row
  56077 A=E
  56078 Half of it
  56080 Write it into the SUB 1 instruction at 56120
  56083 A=E
  56084 Write it into the CP 3 instruction at 56116
  56087 Make a mask from it
  56090 Write it into the AND 3 instruction at 56114
  56093 A=L: starting column
  56094 Write it into the LD D,3 instruction at 56141 (the stroke length)
  56097 Next random number
  56100 A=random byte
  56103 Mask it (the operand is written by the instruction at 56055)
  56105 Within range? (the operand is written by the instruction at 56049)
  56107 Try again if not
  56109 Plus one
  56110 E=gap to the next stroke
  56111 A=random byte
  56114 Mask it (the operand is written by the instruction at 56090)
  56116 Within range? (the operand is written by the instruction at 56084)
  56118 Try again if not
  56120 Make it a step up or down (the operand is written by the instruction at 56080)
  56122 Write it into the ADD A,1 instruction at 56189
  56125 D=step
  56126 A=stroke row
  56129 Move it up or down
  56130 Above the top limit? (operand changed by 56060)
  56132 Try again if so
  56134 Below the bottom limit? (operand changed by 56067)
  56136 Try again if so
  56138 Store the new row
  56141 D=stroke length (the operand is written by the instruction at 56094)
  56143 A=stroke row
  56146 Save the counters
  56147 B=row
  56148 A=column
  56151 C=column
  56152 Draw a stroke or plot a dot (the address is written by #R56815)
  56155 Restore the counters
  56156 Point HL at the column
  56159 Next column
  56160 Return at the right edge of the screen
  56161 Count the stroke length
  56162 Change the row when the stroke is done
  56164 Count the gap
  56165 Carry on
  56167 Start a new stroke
b 56170 Stroke position
D 56170 Used by #R56027: the row and column of the current stroke.
B 56170,1 Row
B 56171,1 Column
c 56172 Make a left-filled pixel mask
D 56172 Returns a byte in A in which bit 0 and every bit up to the highest set bit of the original A are set.
  56172 Save BC
  56173 C=11111111
  56175 Move the next bit of A into the carry flag
  56176 Jump when the highest set bit has been found
  56178 Drop a bit from the mask
  56180 Try the next bit
  56183 A=the mask
  56184 Restore BC
  56185 Return
  56186 A=stroke row
  56189 Up one pixel (operand changed by 56122)
  56191 Above row 155? (operand changed by 56063)
  56193 Start a new stroke if so
  56195 Below row 129? (operand changed by 56070)
  56197 Start a new stroke if so
  56199 Store the new row
  56202 Count down the stroke length
  56203 Carry on if there is more to draw
  56205 Start a new stroke
c 56208 Plot a pixel, with the horizontal pixel mask set
D 56208 Sets D=128 and falls through to #R56210.
  56208 D=stroke height (the operand is changed by the terrain routines)
c 56210 Draw a vertical line down to row 127
D 56210 Used by #R59234.
  56210 A=C
  56211 Write it into the LD C,255 instruction at 56224
  56214 D=D-1
  56215 A=D
  56216 Write it into the CP 127 instruction at 56228
  56219 Save the row in H
  56220 Plot a pixel
  56223 Restore the row
  56224 C=column (the operand is written by the instruction at 56211)
  56226 Down one pixel
  56227 A=row
  56228 Has the bottom been reached? (the operand is written by the instruction at 56216)
  56230 Plot the next pixel if not
  56233 Return
c 56234 Plot a pixel
D 56234 Converts the pixel position into a display file address and changes that pixel with the instructions at 56280-56282, which are set by #R56682 (XOR), #R56689 (OR) or #R56694 (AND).
R 56234 Input:B Pixel row (0-175, counted from the bottom)
R 56234 Input:C Pixel column
  56234 DE=0
  56237 Flip the pixel row: 0 at the bottom becomes 175 at the top
  56239 A=the pixel row counted from the top of the screen
  56240 E=screen pixel row
  56241 Bits 0-2: pixel line within the character row
  56243 Add the display file base (64*256)
  56245 B=high byte so far
  56246 A=screen pixel row
  56247 Bits 6-7: the third of the screen
  56249 Move them to bits 3-4
  56250 Second step of the shift
  56251 Third step: bits 6-7 are now in bits 3-4
  56252 Add them to the high byte
  56253 D=high byte of the display file address
  56254 A=screen pixel row
  56255 Bits 3-5: the character row within the third
  56257 Move them to bits 5-7
  56258 Second step: the bits are now in bits 6-7 and the rest in 5
  56259 E=character row part of the low byte
  56260 A=pixel column
  56261 Bits 3-7: the character column
  56263 Move them to bits 0-4
  56264 Second step of the shift
  56265 Third step: bits 3-7 are now in bits 0-4
  56266 Add the character column to the low byte
  56267 E=low byte of the display file address
  56268 A=pixel column
  56269 Bits 0-2: the pixel within the byte
  56271 Turn it into a SET 0,A..SET 7,A opcode (bit number in bits 3-5, inverted)
  56272 Second step of the rotation
  56273 Third step: the bit number is now in bits 3-5
  56274 Invert it (SET 7,A is used for the leftmost pixel)
  56275 Write the bit number into the SET instruction at 56279
  56278 A=0
  56279 Set the pixel bit (the operand is written by the instruction at 56275)
  56281 HL=display file address
  56282 Combine with the screen byte (XOR, OR or AND; see #R56682)
  56283 Write the screen byte back
  56284 Restore HL
  56285 Return
c 56286 Fill an area with random dots (six inline parameter bytes)
D 56286 Like #R56027, reads six parameter bytes after the CALL instruction, then continues at #R56307.
  56286 HL=address of the parameters (the return address)
  56287 Copy it to DE
  56288 DE=the address of the parameters
  56289 The parameters are 6 bytes long
  56292 HL=the real return address
  56293 Put it on the stack
  56294 HL=address of the parameters
  56295 Save the stack pointer
  56299 Point the stack pointer at the parameters
  56300 HL=number of dots
  56301 BC=corner of the area
  56302 DE=size of the area
  56303 Restore the stack pointer and continue at #R56307
c 56307 Plot random dots in an area
D 56307 Plots HL dots at random positions inside the area given by D, E, B and C, using the random number generator (#R55988). Used for textures in the scenery and for stippled walls (#R57421).
  56307 A=D
  56308 Write it into the CP 8 instruction at 56345
  56311 Make a mask from it
  56314 Write it into the AND 15 instruction at 56343
  56317 A=E
  56318 Write it into the CP 8 instruction at 56357
  56321 Make a mask from it
  56324 Write it into the AND 15 instruction at 56355
  56327 A=B
  56328 Write it into the ADD A,192 instruction at 56349
  56331 A=C
  56332 Write it into the ADD A,152 instruction at 56361
  56335 Save the dot counter
  56336 Next random number
  56339 Restore the counter
  56340 A=random byte
  56343 Mask it (the operand is written by the instruction at 56314)
  56345 Within the width? (the operand is written by the instruction at 56308)
  56347 Try again if not
  56349 Add the left edge (the operand is written by the instruction at 56328)
  56351 C=x
  56352 A=random byte
  56355 Mask it (the operand is written by the instruction at 56324)
  56357 Within the height? (the operand is written by the instruction at 56318)
  56359 Try again if not
  56361 Add the bottom edge (the operand is written by the instruction at 56332)
  56363 B=y
  56364 Plot the dot (or call the routine written here by #R56377 or #R56525)
  56367 DE=1
  56370 Clear the carry flag
  56371 Count the dot
  56373 Do them all
  56376 Return
c 56377 Draw a stretch of water
D 56377 Draws random short lines (ripples) across an area with the ROM DRAW-LINE routine. Used by the plain and lake scenery.
  56377 A=ATTR-T
  56380 Save it
  56383 Save HL'
  56384 Keep the alternate HL while the dots are being drawn
  56387 Switch back to the main registers
  56388 A=L
  56389 Write it into the CP 3 instruction at 56465
  56392 Half of it
  56394 Write it into the SUB 1 instruction at 56469
  56397 A=L
  56398 Make a mask from it
  56401 Write it into the AND 3 instruction at 56463
  56404 A=H
  56405 Plus one
  56406 Write it into the CP 6 instruction at 56502
  56409 Make a mask from it
  56412 Write it into the AND 7 instruction at 56500
  56415 Save IX (the number of ripples)
  56417 A=B
  56418 Write it into the CP 0 instruction at 56493
  56421 Add D
  56422 Write it into the CP 254 instruction at 56489
  56425 HL=#R56456
  56428 Make #R56307 call it instead of plotting a dot
  56431 HL=number of ripples
  56432 Draw them at random positions
  56435 HL=#R56234
  56438 Make #R56307 plot dots again
  56441 Restore HL'
  56442 Get the alternate HL back
  56445 Switch back to the main registers
  56446 Restore ATTR-T
  56449 Put the colour attribute back
  56452 Return
b 56453 Saved registers for drawing water
D 56453 Used by #R56377 to keep HL' and ATTR-T.
B 56453,2 Saved HL'
B 56455,1 Saved ATTR-T
c 56456 Draw a ripple
D 56456 Written into the CALL at 56364 by #R56377, so that #R56307 draws a short line with the ROM DRAW-LINE routine at each random position instead of plotting a dot.
  56456 Set the start of the line (COORDS)
  56460 A=random byte
  56463 Mask it (the operand is written by the instruction at 56401)
  56465 Within range? (the operand is written by the instruction at 56389)
  56467 Give up on this ripple if not
  56469 Centre it on 0 (the operand is written by the instruction at 56394)
  56471 D=vertical step
  56472 Jump if it is negative
  56475 E=1: to the right
  56477 Join the common code
  56480 E=255: to the left
  56482 Make the step positive
  56484 C=length
  56485 A=start y
  56488 Add the step
  56489 Above the limit? (the operand is written by the instruction at 56422)
  56491 Give up if so
  56493 Below the limit? (the operand is written by the instruction at 56418)
  56495 Give up if so
  56497 A=random byte
  56500 Mask it (the operand is written by the instruction at 56412)
  56502 Within range? (the operand is written by the instruction at 56406)
  56504 Give up if not
  56506 Plus one
  56507 B=height
  56508 D=1
  56510 Save the counter
  56511 A=32: green paper, black ink
  56513 Set ATTR-T
  56516 Draw the line with the ROM DRAW-LINE routine
  56519 Restore the counter
  56520 Return
  56521 Discard the return address
  56522 Try another position (in #R56307)
c 56525 Draw a random texture
D 56525 Draws random short horizontal runs of pixels across an area.
  56525 Plus one
  56526 Write it into the CP 6 instruction at 56563
  56529 Make a mask from it
  56532 Write it into the AND 7 instruction at 56561
  56535 Save the number of runs
  56536 A=B
  56537 Add D
  56538 Write it into the CP 254 instruction at 56578
  56541 HL=56558
  56544 Make #R56307 call 56558 instead of plotting a dot
  56547 HL=number of runs
  56548 Draw them at random positions
  56551 HL=#R56234
  56554 Make #R56307 plot dots again
  56557 Return
  56558 A=random byte
  56561 Mask it (the operand is written by the instruction at 56532)
  56563 Within range? (the operand is written by the instruction at 56526)
  56565 Give up on this run if not
  56567 A=length of the run
  56568 Save the length
  56569 Save the position
  56570 Plot a pixel
  56573 Restore the position
  56574 A=x
  56575 Next pixel to the right
  56576 Stop at the edge of the screen
  56578 Past the limit? (the operand is written by the instruction at 56538)
  56580 Stop if so
  56582 C=new x
  56583 Restore the length
  56584 Count the pixel
  56585 Do the whole run
  56588 Return
  56589 Discard the length
  56590 Discard the return address
  56591 Try another position (in #R56307)
c 56594 Draw a sprite
D 56594 Draws the eight-byte sprite at HL with its bottom left corner at the pixel position in BC (C=x, B=y counted up from the bottom of the screen). The last byte of the sprite is the bottom row. Each set bit is plotted with #R56234, so the drawing mode (#R56682, #R56689 or #R56694) decides whether pixels are set, flipped or cleared.
  56594 DE=7
  56597 Point HL at the last byte of the sprite (the bottom row)
  56598 E=8 rows
  56599 Save the row counter
  56600 D=the pixels of this row
  56601 E=128: start with the leftmost pixel
  56603 A=the pixels of this row
  56604 Is this pixel set?
  56605 Jump if not
  56607 Save the row and the mask
  56608 Save the position
  56609 Plot the pixel
  56612 Restore the position
  56613 Restore the row and the mask
  56614 Move the mask to the next pixel
  56616 Jump when all eight pixels have been done
  56618 Next x coordinate
  56619 Do the next pixel
  56622 A=x coordinate
  56623 Back to the left edge
  56625 C=x coordinate of the left edge
  56626 Up one pixel row
  56627 Point HL at the row above
  56628 Restore the row counter
  56629 Count the row
  56630 Loop until all eight rows have been drawn
  56633 Return
c 56634 Fill the attributes of rows 6-16
D 56634 Sets D=11 rows and E=32 columns and falls through to #R56637.
  56634 D=11 rows, E=32 columns
c 56637 Fill attributes from row 6
D 56637 Sets H=6 and L=0 and falls through to #R56640.
  56637 H=row 6, L=column 0
c 56640 Fill a rectangle of attributes
D 56640 Fills a rectangle of the attribute file with the colour in A. H and L give the row and column of the corner, D and E the height and width.
  56640 C=colour
  56641 Save the size
  56642 A=row
  56643 D=22 (the attribute file starts at 22*256)
  56646 A=row*8
  56647 Second doubling
  56648 Third doubling: A=row*8
  56649 Clear the carry flag
  56650 Shift row*32 into D and A
  56651 Carry the top bit into D
  56653 Shift in the second bit
  56654 Carry the second bit into D
  56656 Add the column
  56657 DE=attribute address of the corner
  56658 HL=size (H=height, L=width)
  56659 Exchange: HL=address, DE=size
  56660 B=height
  56661 DE=width
  56663 A=width
  56664 Set the colour of a cell
  56665 Count the cells in this row
  56666 Jump at the end of the row
  56668 Next cell
  56669 Do the rest of the row
  56672 E=width
  56673 Back to the start of the row
  56675 E=33
  56677 Down one row
  56678 E=width
  56679 Do all the rows
  56681 Return
c 56682 Select drawing mode: XOR
D 56682 Writes 174 and 119 (XOR (HL): LD (HL),A) into the pixel-plotting instructions at 56282, so that drawing flips pixels.
  56682 HL=XOR (HL): LD (HL),A
  56685 Write the instructions into the pixel plotter at 56282
  56688 Return
c 56689 Select drawing mode: OR
D 56689 Writes 182 and 119 (OR (HL): LD (HL),A) into the pixel-plotting instructions at 56282, so that drawing sets pixels.
  56689 HL=OR (HL): LD (HL),A
  56692 Write them
c 56694 Select drawing mode: AND
D 56694 Writes 166 and 0 (AND (HL): NOP) into the pixel-plotting instructions at 56282, so that drawing clears pixels outside the shape.
  56694 HL=AND (HL): NOP
  56697 Write them
c 56699 Fill between outlines
D 56699 Works across the columns from H to L. In each column it goes down from row E to row 84, testing each pixel (#R56234 in AND mode). Every pixel that is already set switches the fill on or off, and while the fill is on, the pixels are set (OR mode). A gives the starting state. Used by the forest (#R57783) and two of the hall interiors.
  56699 Store the starting fill state...
  56702 ...and keep a copy for each new column
  56705 L=right column+1
  56706 A=L
  56707 Write it into the CP 255 instruction at 56766
  56710 A=E: the top row
  56711 Write it into the LD B,98 instruction at 56762
  56714 B=top row
  56715 C=left column
  56716 A=D
  56717 Write it into the CP 83 instruction at 56747
  56720 Save the position
  56721 HL=AND (HL): NOP
  56724 Select AND mode (to test the pixel)
  56727 Test the pixel: A is non-zero if it is set
  56730 HL=OR (HL): LD (HL),A
  56733 Select OR mode again
  56736 Restore the position
  56737 Switch the fill state if the pixel was set
  56739 A=fill state
  56742 Is the fill on?
  56743 Set the pixel if so
  56745 A=row
  56746 Down one row
  56747 Has the bottom been reached? (the operand is written by the instruction at 56717)
  56749 Jump if so
  56751 B=new row
  56752 Next pixel
  56755 A=starting fill state
  56758 Reset the fill state for the next column
  56761 A=column
  56762 B=top row (the operand is written by the instruction at 56711)
  56764 Next column
  56765 Return at the edge of the screen
  56766 Past the right column? (the operand is written by the instruction at 56707)
  56768 Return if so
  56769 C=new column
  56770 Do the next column
  56773 A=fill state
  56776 Switch it
  56777 Store it
  56780 Carry on
  56783 Save the position
  56784 Set the pixel
  56787 Restore the position
  56788 Carry on down the column
b 56791 Variables for fill between outlines
D 56791 Used by #R56699.
B 56791,2,16
c 56793 Mirror a sprite
D 56793 Reverses the bits of each byte so that a character can face the other way.
  56793 B=number of sprites...
  56795 ...times 8...
  56797 ...is the number of bytes
  56799 Save the counter
  56800 A=next byte
  56801 B=8 bits, C=0
  56804 Move the top bit of A...
  56805 ...into the top of C
  56807 Do all eight bits
  56809 Store the reversed byte
  56810 Next byte
  56811 Restore the counter
  56812 Do all the bytes
  56814 Return
c 56815 Switch the scatter routine between strokes and dots
D 56815 Changes the CALL at 56152 used by #R56027 between #R56208 and #R56234.
  56815 A=low byte of #R56208 (from 56832)
  56818 H=A
  56819 A=low byte of the address in the CALL at 56152
  56822 Is it #R56208 (strokes)?
  56823 Switch to dots if so
  56825 HL=#R56208
  56828 Make the CALL draw strokes
  56831 Return
w 56832 Address of the stroke routine
D 56832 Used by #R56815 to tell whether the scatter routine is drawing strokes (#R56208) or dots.
W 56832,2 #R56208
c 56834 Switch the scatter routine to dots
D 56834 The second half of #R56815, after the address at #R56832.
  56834 HL=#R56234
  56837 Make the CALL plot dots
  56840 Return
c 56841 Clear the pixels of a rectangle
D 56841 Used by #R57131. H and L give the row and column of the corner, D and E the height and width (in character cells).
  56841 A=left column
  56842 Write it into the LD L,26 instruction at 56875
  56845 Add the width
  56846 Write the right edge into the CP 27 instruction at 56870
  56849 A=top row
  56850 Add the height
  56851 Write the bottom edge into the CP 7 instruction at 56879
  56854 B=row
  56855 C=column
  56856 DE=display file address of the cell
  56859 HL=that address
  56860 B=8 pixel rows
  56862 A=0
  56863 Clear the byte
  56864 Next pixel row
  56865 Do all eight rows of the cell
  56867 Restore the row and column
  56868 Next column
  56869 A=column
  56870 Past the right edge? (the operand is written by the instruction at 56846)
  56872 Next cell if not
  56875 Back to the left column (the operand is written by the instruction at 56842)
  56877 Next row
  56878 A=row
  56879 Past the bottom edge? (the operand is written by the instruction at 56851)
  56881 Next row of cells if not
  56884 Return
c 56885 Seed the scenery random number generator
D 56885 Used by graphics command 1 (#R58051). Sets the four bytes at #R55984 from the two nibbles of the location number (B and C), so that each location always gets the same picture.
  56885 A=high nibble of the location number
  56886 Clear the carry flag
  56887 Mix it into a seed
  56888 Shift the row again
  56889 Subtract the row to scramble the bits
  56890 Jump unless the result is zero
  56892 Use 10 instead of 0
  56894 Store byte 1 of the generator state
  56897 Byte 3 is its complement
  56898 Store byte 3 of the generator state
  56901 A=low nibble of the location number
  56902 Mix it into a seed
  56903 Rotate the column bits through the carry
  56904 Add the column to scramble the bits
  56905 Jump unless the result is zero
  56907 Use 237 instead of 0
  56909 Store byte 2 of the generator state
  56912 Byte 4 is its complement, without bit 7
  56913 Drop bit 7
  56915 Store byte 4
  56918 Generate the first number
c 56921 Clear the picture area
D 56921 Fills the top 17 rows of the attribute file with 56 (black ink on white paper) and clears their pixels (#R57131).
  56921 H=row 0, L=column 0
  56924 A=56: black ink on white paper
  56926 D=17 rows, E=32 columns
  56929 Colour the area and clear it
c 56932 Return to BASIC from the graphics interpreter
D 56932 Restores the stack pointer saved by #R63407 and returns. Every graphics command handler jumps here when it has finished or when the command string is the wrong length.
  56932 Restore the stack pointer saved by #R63407
  56936 BC=1, the value returned by USR gi
  56939 Return to BASIC
b 56940 Saved stack pointers
B 56940,2 Stack pointer saved by #R63407
B 56942,2 Stack pointer saved by the inline parameter readers
c 56944 Get the attribute address of a character cell
D 56944 Returns in DE the attribute file address for row B, column C, and its contents in A.
  56944 D=22 (the attribute file starts at 22*256)
  56947 A=row
  56948 A=row*8
  56949 Second doubling
  56950 Third doubling: A=row*8
  56951 Clear the carry flag
  56952 Shift row*32 into D and A
  56953 Carry the top bit into D
  56955 Shift in the second bit
  56956 Carry the second bit into D
  56958 Add the column
  56959 DE=attribute address
  56960 A=attribute
  56961 Return
c 56962 Convert pixel coordinates to a character cell
D 56962 Converts the pixel position in BC to a row and column.
  56962 A=x
  56963 Ignore the pixel within the cell
  56965 Divide by 8
  56966 Second division by 2
  56967 Third division by 2: A=x/8
  56968 C=column
  56969 A=y (0 at the bottom)
  56970 A=-y
  56972 A=168-y
  56974 Ignore the pixel within the cell
  56976 Divide by 8
  56977 Second division by 2
  56978 Third division by 2: A=(168-y)/8
  56979 B=row
  56980 Return
c 56981 Convert a character cell to pixel coordinates
D 56981 Converts row B, column C into the pixel coordinates of the bottom left corner of the cell: C=8*column and B=168-8*row.
  56981 A=column
  56982 Times 8
  56983 Second doubling
  56984 Third doubling: A=8*column
  56985 C=x
  56986 A=row
  56987 Times 8
  56988 Second doubling
  56989 Third doubling: A=8*row
  56990 A=-8*row
  56992 A=168-8*row
  56994 Clear the carry flag
  56995 B=y
  56996 Return
c 56997 Mirror the left half of the picture
D 56997 Copies the left 16 columns of each pixel row in the top third of the screen to the right 16 columns, reversing the bits, so that the hall interiors are symmetrical.
  56997 DE=start of the display file
  57000 HL=31
  57003 HL=address of the last byte of this pixel row
  57004 HL=start of the row, DE=end of the row
  57005 C=16 bytes (B is cleared below)
  57008 A=0
  57009 B=8 bits
  57011 Take the top bit of the byte on the left...
  57013 ...and put it at the top of A, so the bits are reversed
  57014 Do all eight bits
  57016 Store the reversed byte on the right
  57017 Next byte from the right
  57018 Next byte from the left
  57019 Count the bytes
  57020 Do half the row
  57023 A=low byte of the address
  57024 Back to the start of the row
  57026 L=start of the row
  57027 BC=32
  57029 Point HL at the next row (in the display file order)
  57030 DE=start of the next row
  57031 A=high byte
  57032 Still in the top third of the screen?
  57034 Do the next row if so
  57037 Return
b 57038 Saved ATTR-T
D 57038 Used by #R57060.
B 57038,2,16
c 57040 Draw a line (four inline parameter bytes)
D 57040 Called with four bytes after the CALL instruction: the start and end coordinates. Plots the start point with the ROM PLOT-SUB routine and draws the line with the ROM DRAW-LINE routine, using a temporary ATTR-T. The hall interiors (#R58993) use it 24 times.
  57040 HL=address of the parameters (the return address)
  57041 Copy it to DE
  57042 DE=the address of the parameters
  57043 The parameters are 4 bytes long
  57046 HL=the real return address, after the parameters
  57047 Put it on the stack
  57048 HL=address of the parameters
  57049 Save the stack pointer
  57053 Point the stack pointer at the parameters
  57054 BC=start point (C=x, B=y)
  57055 HL=end point (L=x, H=y)
  57056 Restore the stack pointer
c 57060 Draw a line from BC to HL
D 57060 The second entry point of #R57040, for coordinates in registers.
  57060 Save the start point
  57061 Convert it to a character cell
  57064 A=attribute of that cell
  57067 B=the attribute
  57068 Save ATTR-T
  57071 Save ATTR-T
  57074 Draw in the colour already in that cell
  57075 Set ATTR-T to the colour of the cell
  57078 Restore the start point
  57079 Save HL' (the ROM DRAW-LINE routine changes it)
  57080 Save HL'
  57081 Switch back to the main registers
  57082 Save the start and end points
  57083 Save the end point
  57084 Plot the start point with the ROM PLOT-SUB routine
  57087 Restore the end point
  57088 Restore the start point
  57089 A=end y-start y
  57090 A=end y-start y
  57091 Jump if it is positive
  57093 D=255: draw downwards
  57095 Make the difference positive
  57097 Join the common code
  57099 D=1: draw upwards
  57101 B=vertical distance
  57102 A=end x
  57103 A=end x-start x
  57104 Jump if it is positive
  57106 E=255: draw to the left
  57108 Make the difference positive
  57110 Join the common code
  57112 E=1: draw to the right
  57114 C=horizontal distance
  57115 Draw the line with the ROM DRAW-LINE routine
  57118 Restore HL'
  57119 Restore HL'
  57120 Switch back to the main registers
  57121 Restore ATTR-T
  57124 Restore ATTR-T
  57127 Return
c 57128 Unreferenced LD HL,0
D 57128 An LD HL,0 instruction after the RET of #R57060 that nothing jumps to.
  57128 H=row 0, L=column 0 (never reached)
c 57131 Fill a rectangle of attributes and clear its pixels
D 57131 Calls #R56640 and then clears the matching part of the display file.
  57131 Save the position
  57132 Save the size
  57133 Fill the attributes
  57136 Restore the size
  57137 Restore the position
  57138 Clear the pixels
b 57141 Drawing variables
D 57141 Used by the character and scenery drawing routines.
B 57141,2 Address of the current limb sprite set
B 57143,1 Number of sprites in the set
B 57144,1 Drawing x coordinate
B 57145,1 Drawing y coordinate
B 57146,2 Flag position
B 57148,1 Scenery colour 1
B 57149,1 Scenery colour 2
B 57150,1 Scenery colour 3
B 57151,1 Scenery flags (bit 2: Hell colours; bit 6: the picture has a flag; bit 7: building colours chosen)
c 57152 Pick random scenery colours
D 57152 Used by #R64523. Does nothing if bit 7 of the scenery flags is set; otherwise picks a random colour scheme (#R57163).
  57152 A=scenery flags
  57155 Have the building colours been chosen (bit 7)?
  57157 Return if so
  57158 Next random number
  57161 B=128: set bit 7 when choosing the colours
c 57163 Choose the scenery colours
D 57163 Sets the low bits of the scenery flags from B and the random number generator, and sets the three scenery colours at 57148-57150. Normally colour 3 is 48 or 56 (black ink on yellow or white paper), colour 2 is the same, and colour 1 is the other of the two. When bit 2 of the scenery flags is set (by graphics command 19, for Hell), colour 1 is 2 (red ink on black paper) and colour 2 is 6 or 7 (yellow or white ink on black). The bit is then reset.
  57163 A=scenery flags
  57166 Keep bit 2 (the Hell colours)
  57168 C=bit 2
  57169 A=random byte
  57172 Keep bits 0 and 1
  57174 Add B
  57175 Add bit 2
  57176 Store the new scenery flags
  57179 A=random byte
  57182 Bit 3: 0 or 8
  57184 A=48 (yellow paper) or 56 (white paper)
  57186 Store colour 3
  57189 A=scenery flags
  57192 Is bit 2 set (Hell)?
  57194 Jump if so
  57196 A=colour 3
  57199 Colour 2 is the same
  57202 Switch between yellow and white
  57204 Colour 1 is the other
  57207 Return
  57208 A=2: red ink on black paper
  57210 Store colour 1
  57213 A=random byte
  57216 Bit 0
  57218 A=6 (yellow ink) or 7 (white ink) on black paper
  57220 Store colour 2
  57223 A=scenery flags
  57226 Reset bit 2
  57228 Store the flags
  57231 Return
b 57232 Building block graphics
D 57232 Ten eight-byte building blocks, drawn by #R57312 (which can also mirror or invert them). #HTML[<br>]#UDGARRAY10,56,4(57232-57304-8)(building_blocks)
B 57232,8 Block 0
B 57240,8 Block 1
B 57248,8 Block 2
B 57256,8 Block 3
B 57264,8 Block 4
B 57272,8 Block 5
B 57280,8 Block 6
B 57288,8 Block 7
B 57296,8 Block 8
B 57304,8 Block 9
c 57312 Draw a building block character
D 57312 Copies eight bytes of the building graphics at #R57232 (indexed by A) to the printer buffer at 23416. It can mirror them (bit 6 of A) or invert them (bit 7 of A). It then copies them to the character cell at row B, column C.
  57312 Write the block number and flags into the LD A,5 instruction at 57335
  57315 Bits 0-4: block number
  57317 Times 8
  57318 Second doubling
  57319 Third doubling: A=block number*8
  57320 Point HL at the building blocks
  57323 Save the position
  57324 B=0
  57326 BC=offset
  57327 Point HL at the block
  57328 C=8 bytes
  57330 DE=a workspace in the printer buffer
  57333 Copy the block there
  57335 A=block number and flags (the operand is written by the instruction at 57312)
  57337 Save them
  57338 Bit 6 set?
  57340 Jump if not
  57342 Point HL at the copy
  57345 B=1 sprite
  57347 Mirror it
  57350 Restore the flags
  57351 Bit 7 set?
  57353 Jump if not
  57355 Point HL at the copy
  57358 B=8 bytes
  57360 A=byte
  57361 Invert it
  57362 Store it
  57363 Next byte
  57364 Do all eight
  57366 Restore the position
  57367 Save it again
  57368 DE=display file address of the cell
  57371 Point HL at the copy
  57374 A=8 rows
  57376 Copy a byte to the screen
  57378 Back to the same column
  57379 Next pixel row
  57380 Count the rows
  57381 Do all eight
  57383 Restore the position
  57384 Return
c 57385 Work out the window area of a wall section
D 57385 Used by #R57471 before it stipples or fills part of a wall.
  57385 B=E
  57386 A=0
  57387 Add D, E times
  57388 A=D*E
  57390 Times 4: the number of dots
  57391 Second doubling: A=the number of dots
  57392 Write it into the LD HL,36 instruction at 57417
  57395 A=top row
  57396 Add the height
  57397 Minus one: the bottom row
  57398 B=bottom row
  57399 C=column
  57400 A=height
  57401 Times 8...
  57402 Second doubling
  57403 Third doubling: A=height*8
  57404 D=width
  57405 E=height in pixels
  57406 A=width
  57407 Times 8...
  57408 Second doubling
  57409 Third doubling: A=width*8
  57410 D=width in pixels
c 57411 Get the pixel position of a cell for stippling
D 57411 Used by #R57421: converts the cell in BC to pixel coordinates (#R56981) and sets HL=36.
  57411 Convert the cell to pixel coordinates
  57414 A=y
  57415 B=x
  57416 C=y
  57417 HL=number of dots (the operand is written by the instruction at 57392)
  57420 Return
c 57421 Stipple a character cell
D 57421 Plots four random dots in the cell (#R56307).
  57421 Save the position
  57422 Get the pixel position of the cell
  57425 HL=4 dots
  57428 D=8, E=8: the size of the cell
  57431 Plot the dots
  57434 Restore the position
  57435 Return
c 57436 Draw and colour a building block
D 57436 Draws block A at row B, column C (#R57312), gives it scenery colour 1, stipples it (#R57421) if bit 4 of 57462 is set, and moves C to the next column.
  57436 Draw building block A at row B, column C
  57439 Save the position
  57440 DE=attribute address of the cell
  57443 A=scenery colour 1
  57446 Colour the cell
  57447 Restore the position
  57448 A=stipple flag
  57451 Is bit 4 set?
  57453 Stipple the cell if so
  57456 Next column
  57457 Return
b 57458 Building variables
D 57458 Used by #R57471.
B 57458,2 Width and height
B 57460,2 Position
B 57462,1 Stipple flag
c 57463 Draw a building wall (three inline parameter bytes)
D 57463 Reads the width (E), height (D) and position (B: column in bits 0-4, flags in bits 5-7) after the CALL instruction, and continues at #R57471.
  57463 HL=address of the parameters (the return address)
  57464 E=width
  57465 Next parameter
  57466 D=height
  57467 Next parameter
  57468 B=position and flags
  57469 HL=the real return address
  57470 Put it on the stack
c 57471 Draw a building wall
D 57471 The second entry point of #R57463. Draws the battlements along the top (block 71), the wall body (blocks 7, 8 and 9), and stipples parts of it.
  57471 A=31
  57473 Bits 0-4 of B: the column offset
  57474 L=building column
  57477 Add the offset
  57478 L=column of the wall
  57479 A=224
  57481 Bits 5-7 of B: flags
  57482 Write them into the LD A,64 instruction at 57595
  57485 A=12
  57487 Minus the height
  57488 H=top row of the wall
  57489 Store the position
  57492 Save it
  57493 Store the width and height
  57497 A=scenery colour 1
  57500 Colour the area and clear its pixels
  57503 BC=position
  57504 Block 71: the left edge, mirrored
  57506 Draw it
  57509 Next row down
  57510 A=row
  57511 Down to row 11?
  57513 Draw the whole left edge
  57515 BC=position
  57519 A=width
  57522 Minus one
  57523 Add the column
  57524 C=right column
  57525 Block 7: the right edge
  57527 Draw it
  57530 Next row down
  57531 A=row
  57532 Down to row 11?
  57534 Draw the whole right edge
  57536 A=width
  57539 Is it 9 or more?
  57541 No top edge if so
  57543 BC=position
  57547 Block 8: the top left corner
  57549 Draw it
  57552 A=width
  57555 Minus the two corners
  57557 D=number of top blocks
  57558 Next column
  57559 Save the counter
  57560 Block 9: the top edge
  57562 Draw it
  57565 Restore the counter
  57566 Next column
  57567 Count the blocks
  57568 Do the whole top edge
  57570 Block 72: the top right corner (block 8 mirrored)
  57572 Draw it
  57575 A=stipple flag
  57578 Is bit 4 set?
  57580 Jump if not
  57582 DE=width and height
  57586 HL=position
  57589 Work out the area
  57592 Stipple it
  57595 A=flags (the operand is written by the instruction at 57482)
  57597 Save them
  57598 Bits 6 and 7...
  57600 ...moved to bits 0 and 1
  57601 Second rotation: bits 6-7 are now in bits 0-1
  57602 Jump if both are 0
  57604 DE=width and height
  57608 E=the value of bits 6 and 7
  57609 HL=position
  57612 Work out the area
  57615 Stipple it
  57618 Restore the flags
  57619 Is bit 5 set?
  57621 Return if not
  57622 DE=width and height
  57626 B=width
  57627 E=1
  57629 HL=position
  57632 A=width
  57633 Minus one
  57634 Add the column
  57635 L=right column
  57636 Work out the area
  57639 Stipple it
b 57642 Building column
D 57642 The column of the current building feature, set by #R64207.
B 57642,2,16
c 57644 Set up a building
D 57644 Chooses the colours of the building and whether it has stippled walls.
  57644 D=building number
  57645 A=scenery flags
  57648 Keep the Hell colours flag
  57650 Set bit 7: building colours chosen
  57652 Add the building number
  57653 Store the flags
  57656 Next random number
  57659 A=random byte
  57662 Bit 4: stippled walls or not
  57664 Store the stipple flag
  57667 Choose the colours
c 57670 Draw a row of battlements (two inline parameter bytes)
D 57670 Reads two parameter bytes after the CALL instruction. The first holds the column (bits 0-4) and the width minus 1 (bits 5-7), and the second holds the row (bits 0-6). Draws two rows of battlement blocks (3 and 9). If bit 7 of the second byte is set, it draws another group of blocks (69, 4, 6 and 5) below them. It then stipples three cells.
  57670 HL=address of the parameters (the return address)
  57671 C=first parameter
  57672 Move to the second parameter
  57673 B=second parameter
  57674 HL=the real return address
  57675 Put it on the stack
  57676 A=first parameter
  57677 Bits 5-7...
  57679 ...moved to bits 0-2
  57680 Second rotation
  57681 Third rotation: bits 5-7 are now in bits 0-2
  57682 Plus one: the width
  57683 Write it into the LD D,3 instruction at 57745
  57686 D=width
  57687 A=second parameter
  57688 Write it into the LD A,129 instruction at 57729
  57691 Bits 0-6: the row
  57693 B=row
  57694 A=building column
  57697 E=building column
  57698 A=first parameter
  57699 Bits 0-4: the column offset
  57701 Add the building column
  57702 C=column
  57703 Store the position
  57707 Block 3
  57709 Save the counter
  57710 Draw it
  57713 Down one row
  57714 Block 9
  57716 Draw it
  57719 Back up a row
  57720 Restore the counter
  57721 Count the width
  57722 Do the whole row
  57724 Block 3 at the end
  57726 Draw it
  57729 A=second parameter (the operand is written by the instruction at 57688)
  57731 Is bit 7 set?
  57733 Jump if not
  57735 BC=position
  57739 Down one row
  57740 Block 69 (block 5 mirrored)
  57742 Draw it
  57745 D=width (the operand is written by the instruction at 57683)
  57747 Save the counter
  57748 Block 4
  57750 Draw it
  57753 Block 6
  57755 Draw it
  57758 Restore the counter
  57759 Count the width
  57760 Do the whole row
  57762 Back one column
  57763 Block 5
  57765 Draw it
  57768 BC=position
  57772 Stipple the cell
  57775 Down one row
  57776 Stipple that cell
  57779 Next column
  57780 Stipple that cell
c 57783 Terrain 5: forest
D 57783 Entry 5 in the terrain table at #R58192 (the BASIC program calls terrain 5 "a forest"). Draws the ground, then a row of randomly sized trees (#R56699).
  57783 A=32: black ink on green paper for the forest floor
  57785 Fill rows 6-16
  57788 A=40
  57790 Write the stroke height into the LD D,128 instruction at 56208
  57793 Scatter strokes over the ground
B 57796,6 Parameters: L=1, H=1, C=45, B=51, E=7, D=50
  57802 H=row 14, L=column 0: the foreground band
  57805 D=3 rows, E=32 columns
  57808 Dither the area
  57811 Switch the scatter routine to dots
  57814 Scatter dots
B 57817,6 Parameters: L=3, H=6, C=119, B=127, E=3, D=126
  57823 Scatter dots
B 57826,6 Parameters: L=3, H=6, C=119, B=127, E=3, D=123
  57832 Scatter dots
B 57835,6 Parameters: L=3, H=6, C=119, B=127, E=3, D=120
  57841 Scatter dots
B 57844,6 Parameters: L=3, H=6, C=95, B=97, E=3, D=96
  57850 H=0: the left edge of the first tree
  57852 E=98: the base row
  57854 Save the position
  57855 Next random number
  57858 Restore the position
  57859 A=random byte
  57862 Keep bits 0-3
  57864 Plus 10: the gap to the next tree
  57866 Add it to the position
  57867 Finish at the right edge of the screen
  57869 H=left edge of the tree
  57870 A=random byte
  57873 Keep bits 0 and 1
  57875 Plus one: the width of the trunk
  57876 B=width
  57877 Add it to the position
  57878 Finish at the right edge of the screen
  57880 L=right edge of the tree
  57881 A=width
  57882 Times 2...
  57883 ...plus the width...
  57884 ...plus 3: the height
  57886 Negate it
  57888 Subtract it from the base row
  57889 D=top row of the tree
  57890 Save the position
  57891 Save the rows
  57892 A=0: start with the fill off
  57893 Fill the tree
  57896 Restore the rows
  57897 Restore the position
  57898 Next tree
  57901 Switch the scatter routine back
  57904 B=93: the row of the tree tops
  57906 C=0: start at the left
  57908 Select AND mode (to test pixels)
  57911 Save the position
  57912 Test the pixel
  57915 Restore the position
  57916 Is it set (a tree)?
  57917 Jump if so
  57919 Next column
  57920 Carry on to the right edge
  57922 Select OR mode
  57925 Finish the picture
  57928 H=0: width of this tree
  57930 Save the position
  57931 Test the pixel
  57934 Restore the position
  57935 Is it set?
  57936 Jump at the end of the tree
  57938 Count the width
  57939 Next column
  57940 Carry on
  57942 Save the position
  57943 A=width
  57944 Select OR mode
  57947 Half the width
  57948 Clear the carry flag
  57949 Negate it
  57951 Add the column after the tree
  57952 L=start of the leaves
  57953 A=width
  57954 Times 2
  57955 H=width of the leaves
  57956 Add the start
  57957 Write it into the LD B,236 instruction at 57981
  57960 A=width of the leaves
  57961 Minus 8
  57963 Minus the start
  57964 B=left edge of the leaves
  57965 Clear the carry flag
  57966 Plus 8
  57968 Skip the left side if it is off the screen
  57970 C=100: the bottom row of the leaves
  57972 D=8, E=24: the size of the area
  57975 HL=45 dots
  57978 Draw the leaves on the left
  57981 B=right edge of the leaves (the operand is written by the instruction at 57957)
  57983 A=B
  57984 Plus 8
  57986 Skip the right side if it is off the screen
  57988 C=100: the bottom row of the leaves
  57990 D=8, E=24: the size of the area
  57993 HL=45 dots
  57996 Draw the leaves on the right
  57999 Restore the position
  58000 Look for the next tree
  58003 Fill an area with random dots
B 58006,6 Parameters: L=200, H=0, C=97, B=0, E=24, D=255
  58012 Fill an area with random dots
B 58015,6 Parameters: L=0, H=3, C=92, B=0, E=8, D=255
  58021 A=39: white ink on green paper for the top rows of the hill
  58023 D=2 rows, E=32 columns: the top of the hill
  58026 Colour the area
  58029 A=37: cyan ink on green paper
  58031 H=row 8, L=column 0
  58034 D=1 row, E=32 columns
  58037 Colour the area
  58040 A=33: blue ink on green paper
  58042 H=row 9, L=column 0
  58045 D=3 rows, E=32 columns
  58048 Colour the area
c 58051 Graphics command 1: draw the scenery for a location
D 58051 Called by line 7011 with x$=CHR$ 1+CHR$ INT (h/16)+CHR$ (h-16*INT (h/16))+CHR$ te+CHR$ tb, where te is the terrain type of the location and tb the terrain of the location to the north (line 3770). Seeds the random number generator from the two nibbles of h (#R56885), clears the picture, and jumps to the routine for terrain te in the table at #R58192. On return (at 58124) it may add a band of colour. It then draws the far terrain for tb from the second half of the table. This is a skyline in the top six rows of the picture, which shows the terrain of the location to the north. It is drawn only when te is below 6 and tb is not below te.
  58051 Is the command string x$ exactly 5 characters long?
  58053 Return to BASIC if x$ is not 5 characters long
  58056 B=high nibble of the location number h
  58057 Move to the map column byte
  58058 C=low nibble of h
  58059 Save the parameter pointer
  58060 Seed the random number generator from the row and column
  58063 Clear the picture area
  58066 Select OR mode
  58069 B=40: pixel row 40, the bottom edge of the picture
  58071 C=0: start at the left (256 pixels)
  58073 Save the position
  58074 Plot a pixel
  58077 Restore the position
  58078 Next pixel to the left (C wraps round from 0 to 255)
  58079 Draw the whole bottom edge
  58081 Restore the parameter pointer
  58082 Point HL at te
  58083 A=terrain type (te)
  58084 Keep the low four bits
  58086 Return if it is 0
  58087 Store te
  58090 C=te
  58091 A=scenery flags
  58094 Keep bits 0-2 (the Hell colours flag survives)
  58096 Store the flags
  58099 Point HL at tb
  58100 A=far terrain tb (from the location to the north)
  58101 Keep bits 0-2
  58103 Return if it is 0
  58104 Store tb
  58107 C=te*2
  58109 B=0
  58111 Point HL at the terrain table (entry 0 is te and tb)
  58114 Point HL at the entry for te
  58115 E=low byte of the address
  58116 Move to the high byte of the address
  58117 D=high byte
  58118 HL=address of the terrain routine
  58119 Return to 58124 when it has finished
  58122 Push the return address
  58123 Draw the terrain
  58124 A=random number
  58127 One time in four (by these bits)...
  58129 ...add a yellow band: jump if not
  58131 A=te
  58134 Is it an icy waste?
  58136 No band if so
  58138 Is it a cave?
  58140 No band if so
  58142 A=48: yellow paper, black ink
  58144 H=13, L=0: row 13, column 0
  58147 D=3 rows, E=32 columns
  58150 Fill the band
  58153 A=te
  58156 Is it 6 (mountains) or more?
  58158 No far terrain if so
  58159 Clear the carry flag for the later subtraction
  58160 B=te
  58161 A=tb
  58164 Is tb less than te?
  58165 No far terrain if so
  58166 A=tb-1
  58167 Two bytes per entry
  58168 C=offset
  58169 B=0 so that BC=the offset
  58171 Point HL at the far terrain table (entries 9-16 of #R58192)
  58174 Point HL at the entry for tb
  58175 E=low byte of the address
  58176 Move to the high byte of the address
  58177 D=high byte
  58178 HL=address of the far terrain routine
  58179 Save it
  58180 A=60: the colour of the far terrain
  58182 Colour the top six rows of the picture
  58185 Restore the routine address
  58186 A=128
  58188 Set the stroke height used by #R56027
  58191 Draw the far terrain
b 58192 Terrain drawing routine table
D 58192 Sixteen addresses after an unused word, indexed by terrain type.
W 58192,2 Unused
W 58194,2 Terrain 1 (icy waste): #R58226
W 58196,2 Terrain 2 (marsh): #R58309
W 58198,2 Terrain 3 (plain): #R58471
W 58200,2 Terrain 4 (lakes): #R58538
W 58202,2 Terrain 5 (forest): #R57783
W 58204,2 Terrain 6 (mountains): #R58647
W 58206,2 Terrain 7 (cave): #R58754
W 58208,2 Terrain 8 (hall): #R58867
W 58210,2 Far terrain 1 (icy waste): #R58296
W 58212,2 Far terrain 2 (marsh): #R58461
W 58214,2 Far terrain 3 (plain): #R58527
W 58216,2 Far terrain 4 (lakes): #R58612
W 58218,2 Far terrain 5 (forest): #R58739
W 58220,2 Far terrain 6 (mountains): #R58704
W 58222,2 Far terrain 7 (cave): #R58704 (the mountains skyline)
W 58224,2 Far terrain 8 (hall): #R58704 (the mountains skyline)
c 58226 Terrain 1: icy waste
D 58226 Entry 1 in the terrain table at #R58192. Draws a cyan sky over white ice with blue and cyan lines (see the #LINK(Pictures)(pictures)).
  58226 A=56: black ink on white paper for the ice
  58228 Fill rows 6-16
  58231 A=57: blue ink on white paper for the lower sky
  58233 D=6 rows, E=32 columns
  58236 Colour the area
  58239 A=61: cyan ink on white paper for the upper sky
  58241 D=2 rows, E=32 columns
  58244 Colour the area
  58247 A=24: the longest run
  58249 HL=32 runs
  58252 B=0, C=81: the corner of the area
  58255 D=254, E=47: the size of the area
  58258 Draw lines across the ice
  58261 Switch the scatter routine to dots
  58264 Scatter dots
B 58267,6 Parameters: L=7, H=17, C=120, B=127, E=3, D=125
  58273 Scatter dots
B 58276,6 Parameters: L=3, H=10, C=87, B=91, E=3, D=90
  58282 Switch the scatter routine back
c 58285 Set the far-terrain colour
D 58285 Sets A to 47 and falls through.
  58285 A=47: white ink on cyan paper
c 58287 Fill the far-terrain attributes
D 58287 Sets DE to 1568 and falls through to #R58290.
  58287 D=6 rows, E=32 columns
c 58290 Fill attributes from the top left
D 58290 Sets HL to 0 and jumps to #R56640.
  58290 H=row 0, L=column 0
  58293 Colour the area
c 58296 Far terrain 1
D 58296 Entry 9 in the table at #R58192, used for the skyline at the top of the picture when the location to the north has terrain 1.
  58296 Set the far-terrain colour
  58299 Scatter strokes
B 58302,6 Parameters: L=5, H=10, C=136, B=140, E=3, D=138
  58308 Return
c 58309 Terrain 2: marsh
D 58309 Entry 2 in the terrain table at #R58192. Draws green ground with dark stippling and small pools.
  58309 A=32: black ink on green paper for the ground
  58311 Fill rows 6-16
  58314 A=37: cyan ink on green paper for the pools
  58316 D=1 row, E=32 columns
  58319 Colour the area
  58322 Switch the scatter routine to dots
  58325 Scatter dots
B 58328,6 Parameters: L=1, H=1, C=45, B=51, E=7, D=50
  58334 Scatter dots
B 58337,6 Parameters: L=1, H=1, C=98, B=103, E=3, D=100
  58343 Switch the scatter routine back
  58346 Fill an area with random dots
B 58349,6 Parameters: L=40, H=0, C=127, B=0, E=1, D=255
  58355 Fill an area with random dots
B 58358,6 Parameters: L=44, H=1, C=80, B=0, E=47, D=255
  58364 Fill an area with random dots
B 58367,6 Parameters: L=113, H=2, C=81, B=0, E=15, D=254
  58373 A=0
  58374 Start with no pool
  58377 Start at column 0
  58380 Next random number
  58383 A=column
  58386 B=column
  58387 Has the right edge been reached?
  58389 Return if so
  58390 A=random byte
  58393 Keep bits 0-2
  58395 Plus one: the width
  58396 C=width
  58397 Add the column
  58398 Write it into the LD A,0 instruction at 58415
  58401 Past column 31?
  58403 Try again if so
  58405 A=pool flag
  58408 Switch between pool and grass
  58410 Store it
  58413 Draw a pool if the flag was set
  58415 A=next column (the operand is written by the instruction at 58398)
  58417 Store it
  58420 Next stretch
  58422 E=width
  58423 D=1 row
  58425 L=column
  58426 H=row 10
  58428 Save the column and width
  58429 A=37: cyan ink on green paper
  58431 Colour the cells and clear their pixels
  58434 Restore the column and width
  58435 A=width
  58436 Times 8
  58437 Second doubling
  58438 Third doubling: A=width*8
  58439 D=width in pixels
  58440 A=column
  58441 Times 8
  58442 Second doubling
  58443 Third doubling: A=column*8
  58444 B=x in pixels
  58445 C=88: the row
  58447 E=8: the height
  58449 A=width in pixels
  58450 Half of it
  58451 L=number of runs
  58452 H=0
  58454 Draw the ripples of the pool
  58457 Next stretch
b 58459 Variables for terrain 2: marsh
D 58459 Used by #R58309.
B 58459,2,16
c 58461 Far terrain 2
D 58461 Entry 10 in the table at #R58192.
  58461 Scatter strokes
B 58464,6 Parameters: L=3, H=2, C=128, B=131, E=3, D=129
  58470 Return
c 58471 Terrain 3: plain
D 58471 Entry 3 in the terrain table at #R58192. Draws green ground with scattered tufts (#R56377).
  58471 A=32: black ink on green paper for the ground
  58473 Fill rows 6-16
  58476 IX=150 lines
  58480 H=4, L=3: the line size limits
  58483 B=0, C=83: the corner of the area
  58486 D=254, E=8: the size of the area
  58489 Draw short lines across the plain
  58492 IX=125 lines
  58496 H=7, L=3: the line size limits
  58499 B=0, C=40: the corner of the area
  58502 D=254, E=8: the size of the area
  58505 Draw more lines nearer the front
  58508 Fill an area with random dots
B 58511,6 Parameters: L=160, H=0, C=88, B=0, E=39, D=255
  58517 Fill an area with random dots
B 58520,6 Parameters: L=160, H=0, C=84, B=0, E=10, D=255
  58526 Return
c 58527 Far terrain 3
D 58527 Entry 11 in the table at #R58192.
  58527 A=32: black ink on green paper for the near ground
  58529 H=row 4, L=column 0
  58532 D=2 rows, E=32 columns
  58535 Colour the area
c 58538 Terrain 4: lakes
D 58538 Entry 4 in the terrain table at #R58192. Draws blue water with ripples (#R56377) beyond a green shore.
  58538 A=32: black ink on green paper for the shore
  58540 Fill rows 6-16
  58543 A=12: green ink on blue paper for the water
  58545 D=6 rows, E=32 columns
  58548 Colour the area
  58551 A=13: cyan ink on blue paper for the ripples
  58553 D=2 rows, E=32 columns
  58556 Colour the area
  58559 Fill an area with random dots
B 58562,6 Parameters: L=244, H=1, C=115, B=0, E=12, D=255
  58568 A=5: the longest run
  58570 HL=256 runs
  58573 B=0, C=88: the corner of the area
  58576 D=254, E=40: the size of the area
  58579 Draw the water
  58582 A=80
  58584 Write the stroke height into the LD D,128 instruction at 56208
  58587 Scatter strokes
B 58590,6 Parameters: L=4, H=2, C=81, B=95, E=5, D=87
  58596 H=5, L=3: the line size limits
  58599 B=0, C=40: the corner of the area
  58602 D=254, E=8: the size of the area
  58605 IX=100 lines
  58609 Draw short lines on the shore
c 58612 Far terrain 4
D 58612 Entry 12 in the table at #R58192.
  58612 A=15: white ink on blue paper for the near water
  58614 H=row 4, L=column 0
  58617 D=2 rows, E=32 columns
  58620 Colour the area
  58623 B=0, C=128: the corner of the area
  58626 D=254, E=16: the size of the area
  58629 A=5: the longest run
  58631 HL=25 runs
  58634 Draw ripples
  58637 Fill an area with random dots
B 58640,6 Parameters: L=32, H=3, C=128, B=0, E=16, D=255
  58646 Return
c 58647 Terrain 6: mountains
D 58647 Entry 6 in the terrain table at #R58192. Draws stippled grey mountains with a dark foot over green ground.
  58647 A=32: black ink on green paper for the foot of the mountains
  58649 Fill rows 6-16
  58652 A=4: green ink on black paper for the dark foot
  58654 D=3 rows, E=32 columns
  58657 Colour the area
  58660 A=104
  58662 Write the stroke height into the LD D,128 instruction at 56208
  58665 Scatter strokes
B 58668,6 Parameters: L=2, H=8, C=104, B=127, E=3, D=115
  58674 Fill an area with random dots
B 58677,6 Parameters: L=128, H=0, C=85, B=0, E=10, D=255
  58683 Switch the scatter routine to dots
  58686 B=3 times
  58688 Save the counter
  58689 Scatter dots
B 58692,6 Parameters: L=3, H=8, C=40, B=50, E=7, D=45
  58698 Restore the counter
  58699 Do it three times
  58701 Switch the scatter routine back
c 58704 Far terrain 6
D 58704 Entries 14-16 in the table at #R58192.
  58704 A=56: black ink on white paper for the far terrain
  58706 Colour the far terrain
  58709 A=128
  58711 Write the stroke height into the LD D,128 instruction at 56208
  58714 Scatter strokes
B 58717,6 Parameters: L=2, H=4, C=138, B=174, E=3, D=151
  58723 HL=0: from the top left
  58726 Dither the top six rows
  58729 Scatter strokes
B 58732,6 Parameters: L=3, H=10, C=129, B=155, E=3, D=140
  58738 Return
c 58739 Far terrain 5
D 58739 Entry 13 in the table at #R58192.
  58739 A=60: green ink on white paper for the far terrain
  58741 Colour the far terrain
  58744 Scatter strokes
B 58747,6 Parameters: L=10, H=3, C=140, B=150, E=5, D=145
  58753 Return
c 58754 Terrain 7: cave
D 58754 Entry 7 in the terrain table at #R58192. Draws jagged yellow rock walls under a black roof.
  58754 A=random byte
  58757 Keep bits 0 and 1
  58759 Store them as the scenery flags
  58762 A=48: black ink on yellow paper
  58764 Store scenery colour 1
  58767 Store scenery colour 2
  58770 Fill rows 6-16
  58773 A=6: yellow ink on black paper
  58775 Colour the top of the picture
  58778 Fill an area with random dots
B 58781,6 Parameters: L=132, H=3, C=80, B=0, E=48, D=255
  58787 B=255: start at the right edge
  58789 Save the position
  58790 Next random number
  58793 A=random byte
  58796 Keep bits 3 and 4
  58798 Try again if they are 0
  58800 Plus 10: the width of this patch
  58802 Restore the position
  58803 D=width
  58804 A=position
  58805 Move left by the width
  58806 Finish at the left edge
  58808 B=new position
  58809 C=80: the bottom row
  58811 D=9, E=48: the size of the area
  58814 HL=80 dots
  58817 Save the position
  58818 Plot the dots
  58821 Next patch
  58823 A=128
  58825 Write the stroke height into the LD D,128 instruction at 56208
  58828 Scatter strokes (the rock edges)
B 58831,6 Parameters: L=1, H=4, C=137, B=158, E=7, D=140
  58837 HL=0: from the top left
  58840 Dither the top six rows
  58843 Scatter strokes
B 58846,6 Parameters: L=1, H=4, C=128, B=147, E=7, D=130
  58852 A=40
  58854 Write the stroke height into the LD D,128 instruction at 56208
  58857 Scatter strokes
B 58860,6 Parameters: L=4, H=16, C=48, B=55, E=3, D=51
  58866 Return
c 58867 Terrain 8: inside a hall
D 58867 Entry 8 in the terrain table at #R58192. The BASIC program uses terrain 8 for the inside of a hall, and line 3910 gives no terrain words for it. The routine picks one of four interiors with the random number generator: a ceiling beam (#R58993), a vaulted ceiling (#R59056), rafters (#R59121) or an arched ceiling (#R59234). See the #LINK(Pictures)(pictures).
  58867 Next random number
  58870 And another
  58873 B=0
  58875 Choose the scenery colours
  58878 A=scenery flags
  58881 Bits 0 and 1: the hall style
  58883 HL=58900
  58886 Style 0: jump straight to the common part
  58888 Return to 58900 after the other styles
  58889 Is it style 1?
  58890 Draw a vaulted ceiling if so
  58893 Is it style 2?
  58894 Draw rafters if so
  58897 Draw an arched ceiling
  58900 A=random byte
  58903 Bit 0
  58905 Jump if it is set
  58907 Fill an area with random dots
B 58910,6 Parameters: L=190, H=0, C=80, B=0, E=56, D=255
  58916 H=row 16, L=column 0
  58919 D=1 row, E=32 columns
  58922 A=0: black
  58923 Colour the bottom row of the picture
  58926 A=scenery colour 3
  58929 H=row 12, L=column 0
  58932 D=4 rows, E=32 columns
  58935 Colour the floor
  58938 A=scenery colour 1
  58941 D=12 rows, E=32 columns
  58944 Colour the walls
  58947 A=random byte
  58950 Bit 0
  58952 Jump if it is set
  58954 A=3: the longest run
  58956 HL=20 runs
  58959 B=0, C=48: the corner of the area
  58962 D=255, E=8: the size of the area
  58965 Draw marks on the floor
  58968 A=scenery flags
  58971 Keep bits 0 and 1
  58973 Store the flags
  58976 Is the style 2 or 3?
  58978 Jump if so
  58980 Is it style 0?
  58981 Draw the ceiling beam if so
  58984 A=0: black
  58985 D=1 row, E=32 columns
  58988 Colour the top row
  58991 Discard the return address to 58124, so no far terrain is drawn inside a hall
  58992 Return
c 58993 Hall style 0: a ceiling beam
D 58993 Used by #R58867. Draws the beam with inline line-drawing calls (#R57040), mirrors the picture (#R56997) and adds a random texture.
  58993 A=7: white ink on black paper
  58995 D=3 rows, E=32 columns
  58998 H=row 0, L=column 0
  59001 Colour the top three rows and clear them
  59004 Draw the beam
B 59007,4 Line from x=0, y=160 to x=255, y=160
  59011 A=0: building block 0
  59012 B=row 3, C=column 0
  59015 Draw the block
  59018 A=0: building block 0
  59019 B=row 4, C=column 1
  59022 Draw the block
  59025 Draw a line
B 59028,4 Line from x=8, y=151 to x=8, y=144
  59032 Draw a line
B 59035,4 Line from x=247, y=144 to x=8, y=144
  59039 Mirror the left half onto the right
  59042 A=4: the longest run
  59044 HL=200 runs
  59047 D=240, E=8: the size of the area
  59050 B=8, C=144: the corner of the area
  59053 Draw the texture of the beam
c 59056 Hall style 1: a vaulted ceiling
D 59056 Reached from #R58867.
  59056 A=1: building block 1
  59058 B=row 1, C=column 0
  59061 Draw the block
  59064 A=2: building block 2
  59066 B=row 1, C=column 1
  59069 Draw the block
  59072 Draw a line
B 59075,4 Line from x=8, y=167 to x=31, y=144
  59079 Draw a line
B 59082,4 Line from x=40, y=167 to x=47, y=152
  59086 Draw a line
B 59089,4 Line from x=47, y=152 to x=130, y=152
  59093 B=152, C=0: the start of the first rib
  59096 H=175, L=47: its end
  59099 Save the start
  59100 Save the end
  59101 Draw the rib
  59104 Restore the end
  59105 Restore the start
  59106 A=end x
  59107 Move it 16 pixels right
  59109 L=new end x
  59110 A=start y
  59111 Move it 8 pixels down
  59113 B=new start y
  59114 Is it below row 127?
  59116 Draw the next rib if not
  59118 Mirror the left half onto the right
c 59121 Hall style 2: rafters
D 59121 Reached from #R58867.
  59121 Draw a rafter edge
B 59124,4 Line from x=0, y=159 to x=40, y=175
  59128 Draw a rafter edge
B 59131,4 Line from x=0, y=152 to x=55, y=174
  59135 Draw a rafter edge
B 59138,4 Line from x=0, y=143 to x=103, y=175
  59142 Draw a rafter edge
B 59145,4 Line from x=0, y=128 to x=63, y=151
  59149 Draw a rafter edge
B 59152,4 Line from x=95, y=160 to x=128, y=174
  59156 Draw a rafter edge
B 59159,4 Line from x=95, y=160 to x=127, y=160
  59163 Draw a rafter edge
B 59166,4 Line from x=63, y=151 to x=127, y=151
  59170 Draw a rafter edge
B 59173,4 Line from x=40, y=175 to x=55, y=175
  59177 Draw a rafter edge
B 59180,4 Line from x=104, y=175 to x=127, y=175
  59184 Draw a rafter edge
B 59187,4 Line from x=95, y=158 to x=96, y=158
  59191 H=0, L=127: the columns to fill
  59194 D=128, E=175: the rows to fill
  59197 A=0: start with the fill off
  59198 Fill between the rafter edges
  59201 Draw a line
B 59204,4 Line from x=0, y=167 to x=31, y=152
  59208 Draw a line
B 59211,4 Line from x=31, y=175 to x=47, y=160
  59215 A=1: building block 1
  59217 B=row 0, C=column 0
  59220 Draw the block
  59223 A=2: building block 2
  59225 B=row 0, C=column 1
  59228 Draw the block
  59231 Mirror the left half onto the right
c 59234 Hall style 3: an arched ceiling
D 59234 Reached from #R58867.
  59234 Draw a line
B 59237,4 Line from x=8, y=143 to x=24, y=159
  59241 Draw a line
B 59244,4 Line from x=24, y=159 to x=63, y=175
  59248 A=255: start with the fill on
  59250 H=0, L=62: the columns to fill
  59253 D=136, E=175: the rows to fill
  59256 Fill the arch
  59259 H=row 0, L=column 0
  59262 D=5 rows, E=8 columns
  59265 Dither the corner
  59268 Draw a line
B 59271,4 Line from x=15, y=128 to x=15, y=135
  59275 Draw a line
B 59278,4 Line from x=16, y=136 to x=40, y=151
  59282 Draw a line
B 59285,4 Line from x=40, y=151 to x=79, y=167
  59289 Draw a line
B 59292,4 Line from x=79, y=167 to x=127, y=170
  59296 A=0: building block 0
  59297 B=row 5, C=column 1
  59300 Draw the block
  59303 A=0: building block 0
  59304 B=row 6, C=column 0
  59307 Draw the block
  59310 D=144: the first line height
  59312 B=175, C=0: the first column
  59315 Save the position
  59316 Save D
  59317 Draw a vertical line
  59320 Restore D
  59321 Restore the position
  59322 Next line height
  59323 Next column
  59324 A=column
  59325 Has column 31 been reached?
  59327 Draw the next line if not
  59329 Mirror the left half onto the right
b 59332 Limb sprite set addresses
D 59332 Eight addresses used by #R61420; each set ends where the next begins, and the last address marks the end of the sets.
W 59332,2
W 59334,2
W 59336,2
W 59338,2
W 59340,2
W 59342,2
W 59344,2
W 59346,2
b 59348 Character body definition addresses
D 59348 Seven addresses used by #R61369 (indexed by the body type in a character record).
W 59348,2
W 59350,2
W 59352,2
W 59354,2
W 59356,2
W 59358,2
W 59360,2
b 59362 Character body definitions
D 59362 Seven definitions, at 59362, 59406, 59435, 59480, 59509, 59530 and 59546, that list the sprites of each body type: a header, the first list (fixed sprites from the pool at #R60348) and the second list (limb sprites).
B 59362,200,16
b 59562 Character graphics records
D 59562 Five bytes for each of the 39 characters, searched by #R61369, followed by a zero byte. A record holds the character number, the body type and facing, the first-list sprites shown, the limb positions, and the walking speed (bits 6 and 7 of the fifth byte). The zero byte at the end is also the first byte of the first limb sprite set, which starts at 59757.
B 59562,5 Character 1
B 59567,5 Character 2
B 59572,5 Character 3
B 59577,5 Character 4
B 59582,5 Character 5
B 59587,5 Character 6
B 59592,5 Character 7
B 59597,5 Character 8
B 59602,5 Character 9
B 59607,5 Character 10
B 59612,5 Character 11
B 59617,5 Character 12
B 59622,5 Character 13
B 59627,5 Character 14
B 59632,5 Character 15
B 59637,5 Character 16
B 59642,5 Character 17
B 59647,5 Character 18
B 59652,5 Character 19
B 59657,5 Character 20
B 59662,5 Character 21
B 59667,5 Character 22
B 59672,5 Character 23
B 59677,5 Character 24
B 59682,5 Character 25
B 59687,5 Character 26
B 59692,5 Character 27
B 59697,5 Character 28
B 59702,5 Character 29
B 59707,5 Character 30
B 59712,5 Character 31
B 59717,5 Character 32
B 59722,5 Character 33
B 59727,5 Character 34
B 59732,5 Character 35
B 59737,5 Character 36
B 59742,5 Character 37
B 59747,5 Character 38
B 59752,5 Character 39
B 59757,1 End marker
b 59758 Limb sprites
D 59758 Eight-byte sprites for the limbs of each body type. The sets start at the addresses in #R59332; the first set starts at 59757, so the sprites below are taken from there. #HTML[<br>]#UDGARRAY22,56,3(59757-60277-8)(limb_sprites)
B 59758,528,8
b 60286 Hand position table
D 60286 Seven addresses used by #R62189 when a character picks up or puts down an object.
W 60286,2
W 60288,2
W 60290,2
W 60292,2
W 60294,2
W 60296,2
W 60298,2
b 60300 Sprite pool index
D 60300 One byte per sprite in the pool at #R60348: bits 1-7 identify the sprite (for an object, twice its code minus 62) and bit 0 holds its facing. Searched by #R62040.
B 60300,48,16
b 60348 Sprite pool
D 60348 Eight-byte sprites for the objects and the fixed parts of the characters, in the same order as the index at #R60300. #HTML[<br>]#UDGARRAY17,56,3(60348-60476-8)(sprite_pool)
B 60348,136,8
b 60484 Lying-down sprites
D 60484 Used by #R62469.
B 60484,151,8
b 60635 Building feature sprites
D 60635 Used by the building feature routines (#R64798, #R64859, #R64919, #R64965, #R65031 and #R64734).
B 60635,436,8
c 61071 Walk a character
D 61071 Reached from graphics command 3 (#R62878) when the character number is below 63. Moves the character one pixel at a time from x1 to x2 (eight pixels per position). For each step it copies the sprite definition to the printer buffer, draws it in XOR mode, advances the animation frames of the legs, waits, and draws it again to remove it. The delay is 20 times one more than bits 6 and 7 of the fifth byte of the character record, so some characters walk faster than others. The 20 is the operand of the ADD A,20 instruction at 61145, which graphics command 21 (#R63497) can change.
  61071 B=character number (g)
  61072 Point HL at x1
  61073 Return to BASIC if the number is 64 or more
  61076 Find the character record and sprite definition
  61079 Point HL at x1 again
  61080 A=x1 (start position)
  61081 Point HL at x2
  61082 A=x1-x2
  61083 Return to BASIC if the character does not move
  61086 Bit 0: 1 if moving left, 0 if moving right
  61087 A=1 if moving left, else 0
  61089 Write the facing into the LD A,1 instruction at 61168
  61092 Point HL at x1
  61093 A=x1
  61094 Times 8...
  61095 Second doubling
  61096 Third doubling: A=x1*8
  61097 ...gives the starting x coordinate in pixels
  61100 A=x1
  61101 Point HL at x2
  61102 A=x1-x2
  61103 Jump if moving left
  61105 B=1: move right one pixel per step
  61107 A=x2-x1
  61109 Join the common code
  61111 B=255: move left one pixel per step
  61113 Clear the carry flag
  61114 A=distance in pixels (8 per position)
  61115 Second doubling
  61116 Third doubling: A=distance*8
  61117 Store the number of steps
  61120 A=step (1 or 255)
  61121 Write it into the ADD A,1 instruction at 61302
  61124 Choose which body parts are shown
  61127 Select XOR mode
  61130 HL=address of the character record
  61133 Move to the second byte
  61134 Move to the third byte, then on to the fourth
  61135 Move to the fifth byte
  61136 Point HL at the fifth byte
  61137 A=fifth byte of the record
  61138 Bits 6 and 7...
  61139 Second rotation: bits 6-7 are now in bits 0-1
  61140 ...give the walking speed (0-3)
  61142 B=speed+1
  61143 B=the number of pixels moved per step
  61144 A=0
  61145 Add 20 for each speed step (the operand is changed by graphics command 21)
  61147 Loop
  61149 Write the delay into the LD B,40 instruction at 61272
  61152 Choose which limb positions are shown
  61155 HL=address of the character record
  61158 Point HL at the second byte
  61159 A=second byte
  61160 Bit 0: the facing of the character now
  61162 Make the sprites face that way
  61165 Erase the character at its old position (XOR)
  61168 A=facing for the walk (the operand is written by the instruction at 61089)
  61170 Turn the sprites to face the way the character walks
  61173 A=step
  61176 B=step
  61177 A=x coordinate
  61180 Move one pixel
  61181 Store the new x coordinate
  61184 HL=address of the sprite definition
  61187 Copy it (55 bytes) into the printer buffer
  61190 The definition is 55 bytes long
  61193 Copy the definition into the buffer
  61195 Point HL at the copy
  61198 Draw the character (XOR)
  61201 Copy the definition to a second buffer at 23356
  61204 The second buffer is at 23356
  61207 The definition is 55 bytes long
  61210 Copy the definition into the second buffer
  61212 Point HL at the second copy
  61215 Point HL at the sprite count
  61216 A=number of body parts
  61217 Two bytes per part
  61218 C=the size of the body part entries in bytes
  61219 B=0 so that BC=the size of the entries
  61221 Skip the body part entries
  61222 Next entry of the list after the body parts
  61223 A=entry type (bits 0 and 1)
  61224 Is it 0 (the end of the list)?
  61226 Finish the step if so
  61228 Is it type 1?
  61229 Leave type 1 entries alone
  61231 Point HL at the byte holding two frame numbers (one per nibble)
  61232 Move on to the second frame byte
  61233 A=0
  61234 Rotate the frame nibbles (RLD): A=the high nibble
  61236 C=A
  61237 Compare A with C (always equal)
  61238 So this always jumps
  61240 Not reached
  61241 Not reached
  61243 Skip the rest of this entry
  61244 Skip the last byte of the entry
  61245 Next entry
b 61247 Walking variables
D 61247 Used by #R61071.
B 61247,1 Steps left
B 61248,1 Facing direction
c 61249 Walk a character (continued)
D 61249 Part of #R61071, after its two variables at #R61247.
  61249 A=0
  61250 Rotate the nibbles back
  61252 Point HL two bytes on
  61253 Move on to the next byte
  61254 Rotate the frame nibbles: A=the high nibble
  61256 C=that frame number
  61257 Rotate again: A=the next nibble
  61259 Are the two frame numbers the same?
  61260 Jump if so
  61262 Otherwise increase A
  61263 and rotate it back in
  61265 Next entry
  61267 A=0
  61268 Rotate 0 in
  61270 Next entry
  61272 B=delay (the operand is written by the instruction at 61149)
  61274 Save the outer counter
  61275 B=0: 256 times round the inner loop
  61277 Do nothing
  61278 Inner delay loop
  61280 Restore the outer counter
  61281 Do nothing
  61282 Outer delay loop
  61284 Point HL at the first copy (the frame on screen)
  61287 Erase it (XOR)
  61290 A=steps left
  61293 Is this the last one?
  61294 Finish if so
  61296 Store the steps left
  61299 A=x coordinate
  61302 Move one pixel (the operand is written by the instruction at 61121)
  61304 Store the new x coordinate
  61307 Copy the second buffer (the next frame) to the first
  61310 The first buffer is at 23296
  61313 The definition is 55 bytes long
  61316 Copy the next frame into the first buffer
  61318 Draw the next step
  61321 Draw the character at its final position
  61324 B=character number (g)
  61325 Point HL at x
  61326 Return to BASIC if the number is 64 or more
  61329 Find the character record and sprite definition
  61332 Point HL at x
  61333 Set the sprite position from x and y
  61336 A=direction (d)
  61337 Bit 0: facing left or right
  61339 Turn the sprites that way
  61342 Choose which body parts are shown
  61345 Choose which limb positions are shown
  61348 Select XOR mode
  61351 Draw the character
c 61354 Check a character or object number
D 61354 Returns to BASIC (#R56932) if B is 64 or more.
  61354 A=character or object number
  61355 Point HL back at it
  61356 Is it 64 or more?
  61358 Return to BASIC if so
  61361 Clear the carry flag
  61362 Store the number
  61365 Return
b 61366 Character variables
B 61366,1 Current character or object number
B 61367,2 Saved parameter pointer
c 61369 Find the record of a character
D 61369 Searches the five-byte records at 59562 for the number in A. Stores the address of the record in #R61418, and the address of its sprite definition (from the table at 59348) in #R61416. Returns to BASIC if the number is not found.
  61369 Save the parameter pointer
  61372 C=character number
  61373 Each record is 5 bytes
  61376 Point HL at the first character graphics record
  61379 Do nothing
  61380 A=character number in this record
  61381 Is it the one?
  61382 Jump if so
  61384 Next record
  61385 Was this the zero byte at the end?
  61386 Keep looking if not
  61388 Return to BASIC if the character has no record
  61391 Store the address of the record
  61394 Point HL at its second byte
  61395 A=second byte
  61396 Bits 1-7: body type times 2
  61398 Point HL at the body definition addresses
  61401 BC=offset
  61402 B=0 so that BC=the offset
  61404 Point HL at the entry for this body type
  61405 C=low byte of the address
  61406 Move to the high byte of the address
  61407 B=high byte
  61408 Store the address of the body definition
  61412 Restore the parameter pointer
  61415 Return
b 61416 Current character pointers
D 61416 Set by #R61369.
B 61416,2 Address of the sprite definition
B 61418,2 Address of the record
c 61420 Get the limb sprite set for a body type
D 61420 Looks up entry A of the table at #R59332 and stores the address of the set at 57141 and the number of sprites in it at 57143.
  61420 Two bytes per entry
  61421 Save HL
  61422 BC=offset
  61423 B=0 so that BC=the offset
  61425 Point HL at the sprite set addresses
  61428 Point HL at the entry
  61429 DE=start of this set
  61430 Move to the high byte of the start
  61431 D=high byte of the start of this set
  61432 BC=start of the next set
  61433 C=low byte of the start of the next set
  61434 Move to the high byte of the next start
  61435 B=high byte of the start of the next set
  61436 HL=start of this set
  61437 Store it
  61440 DE=start of the next set
  61441 E=low byte of the start of the next set
  61442 HL=start of the next set, DE=start of this set
  61443 Clear the carry flag
  61444 HL=size of the set in bytes
  61446 Divide by 8...
  61448 Second halving: L=L/2
  61450 Halve the size again
  61452 Third halving: L=L/4
  61454 Halve the size a third time
  61456 Fourth halving: HL=the size of the set divided by 8
  61458 ...H=entry number
  61459 A=number of sprites in the set
  61460 Store it
  61463 Restore HL
  61464 Return
c 61465 Turn a character to face left or right
D 61465 Mirrors the sprites of the character (#R56793) if its facing direction differs from C.
  61465 C=facing wanted
  61466 Save the parameter pointer
  61469 HL=address of the sprite definition
  61472 Point HL at the number of entries in the first list
  61473 B=that number
  61474 Next entry
  61475 Skip the offset byte
  61476 E=object sprite number
  61477 Point IX at the object sprite table
  61481 D=0
  61483 Point IX at the entry for this sprite
  61485 A=1
  61487 A=facing of this sprite (bit 0)
  61490 Is it facing the right way already?
  61491 Jump if so
  61493 Save the pointer
  61494 Save the counter
  61495 A=254
  61497 Keep bits 1-7
  61500 Set bit 0 to the new facing
  61501 Store it
  61504 Point HL at the sprite pool
  61507 DE=sprite number*4
  61509 Shift the sprite number into D
  61511 Shift the sprite number left again
  61513 Shift the top bit into D
  61515 Point HL at the sprite (8 bytes each)
  61516 Add the sprite number again: DE*8 in total, so HL points at the sprite
  61517 B=1 sprite
  61519 Mirror it
  61522 Restore the counter
  61523 Restore the pointer
  61524 Do the whole first list
  61526 B=facing wanted
  61527 HL=address of the character record
  61530 Point HL at the second byte
  61531 A=second byte
  61532 Bit 0: the facing it had
  61534 Remember it
  61537 A=second byte
  61538 Keep bits 1-7
  61540 Set bit 0 to the new facing
  61541 Store it
  61542 HL=address of the sprite definition
  61545 A=first byte
  61546 Save the facing
  61547 A=body type
  61548 Get the limb sprite set for it
  61551 Restore the facing
  61552 A=first byte of the definition
  61553 Bit 0: the facing of the limb sprites
  61555 Is it the facing wanted?
  61556 Jump if not
  61558 Restore the parameter pointer
  61561 Return
  61562 A=254
  61564 Keep bits 1-7
  61565 Set bit 0 to the new facing
  61566 Store it
  61567 Point HL at the number of body parts
  61568 B=that number
  61569 A=128
  61571 Point HL at the offset of the next part
  61572 Flip the sign of its x offset
  61573 Store it
  61574 Skip the sprite number
  61575 Do all the body parts
  61577 Next entry of the second (limb) list
  61578 A=3
  61580 A=entry type
  61581 Point HL at the offset
  61582 Jump at the end of the list
  61584 Is it type 1?
  61585 A=128
  61587 Jump if not
  61589 Flip the sign of the x offset
  61590 Store it
  61591 Next byte
  61592 Next entry
  61595 Flip the sign of the x offset
  61596 Store it
  61597 Skip the extra bytes of this entry
  61598 Skip the next byte
  61599 Next entry
  61601 A=number of sprites in the set
  61604 B=that number
  61605 HL=address of the set
  61608 Mirror all the limb sprites
  61611 Finish
c 61613 Choose which first-list sprites are shown
D 61613 A character sprite definition has two lists. Each entry of the first list has an offset byte (bit 3 is set if the sprite is shown) and a sprite number in the sprite pool at #R60348. These sprites include the objects that a character holds. This routine sets bit 3 of each entry from the bits of the third byte of the character record.
  61613 HL=address of the character record
  61616 Move to the second byte
  61617 Point HL at the third byte
  61618 C=first-list sprites shown
  61619 HL=address of the sprite definition
  61622 Point HL at the length of the first list
  61623 B=number of entries
  61624 D=1: the mask for the first entry
  61626 Next entry
  61627 A=sprites shown
  61628 Is this one shown?
  61629 A=offset byte
  61630 Jump if so
  61632 Hide it (reset bit 3)
  61634 Skip the sprite number
  61635 Mask for the next entry
  61637 Do the whole list
  61639 Return
  61640 Show it (set bit 3)
  61642 Next entry
c 61644 Choose which limb positions are shown
D 61644 The second list of a character sprite definition holds limb sprites from the set for the body type. Entries with bit 7 set are optional, and bit 6 says whether they are shown. This routine sets bit 6 from the bits of the fourth and fifth bytes of the character record.
  61644 HL=address of the character record
  61647 Point HL at the fourth byte
  61648 Move to the fourth byte
  61649 Point HL at the fourth byte
  61650 D=fourth byte (limb positions)
  61651 Point HL at the fifth byte
  61652 A=fifth byte
  61653 Keep bits 0-5 (bits 6 and 7 are the walking speed)
  61655 E=more limb positions
  61656 HL=address of the sprite definition
  61659 Point HL at the length of the first list
  61660 C=number of entries
  61661 Two bytes each
  61663 B=0
  61665 Skip the first list
  61666 Point HL at the second list
  61667 C=1: the mask for the first optional entry
  61669 A=entry type and flags
  61670 Is it 0 (the end of the list)?
  61671 Return if so
  61672 Is it optional (bit 7)?
  61674 Jump if so
  61676 A=3
  61678 A=entry type
  61679 Is it type 1?
  61680 Jump if so
  61682 Skip the extra bytes of an animated entry
  61683 Skip the second extra byte
  61684 Skip the flags, offset and sprite number
  61685 Skip the offset byte
  61686 Skip the sprite number byte
  61687 Next entry
  61689 Hide it (reset bit 6)
  61691 Next mask
  61693 A=limb positions
  61694 Is this one shown?
  61695 Jump if not
  61697 Show it (set bit 6)
  61699 Mask for the next optional entry
  61701 Carry on until all eight bits of D have been used
  61703 C=1
  61705 Then use the bits of E
  61706 Carry on
c 61708 Convert a sprite offset to screen coordinates
D 61708 Adds the offset in A to the drawing position. Returns with the carry flag set if the result is off the picture.
  61708 D=offset byte
  61709 Bits 0-2: the y offset in cells
  61711 Times 8
  61712 Second doubling
  61713 Third doubling: A=y offset*8
  61714 B=y offset in pixels
  61715 A=drawing y coordinate
  61718 Add the offset
  61719 B=y
  61720 A=offset byte
  61721 Bit 7 set (a negative x offset)?
  61723 Jump if so
  61725 Bits 4-6: the x offset in cells
  61727 Times 8 (it is in bits 3-5 now)
  61728 C=x offset in pixels
  61729 A=drawing x coordinate
  61732 Add the offset
  61733 C=x
  61734 Off the right edge if it overflowed
  61736 Is x 249 or more?
  61738 Off the picture if so
  61740 A=0, carry clear: on the picture
  61741 Return
  61742 Carry set: off the picture
  61743 Return
  61744 Bits 4-6: the x offset in cells
  61746 Treat a zero offset as positive
  61748 Times 8 (it is in bits 3-5 now)
  61749 C=x offset in pixels
  61750 A=drawing x coordinate
  61753 Subtract the offset
  61754 Check the result
c 61756 Draw a sprite from the sprite pool
D 61756 Draws sprite A of the pool at #R60348 (eight bytes each) at BC, keeping HL.
  61756 Save HL
  61759 DE=sprite number
  61760 D=0 so that DE=the sprite number
  61762 Point HL at the sprite pool
  61765 DE=sprite number*4
  61767 Shift the top bit into D
  61769 Shift the sprite number left again
  61771 Shift the top bit into D
  61773 Point HL at the sprite (8 bytes each)
  61774 Add the sprite number again, so that HL points at the sprite
  61775 Draw it
  61778 Restore HL
  61781 Return
  61782 Enable interrupts (the exit of #R61784)
  61783 Return
c 61784 Draw a character
D 61784 Draws the shown sprites of both lists of the character sprite definition at HL (#R61756 and #R61880). Interrupts are disabled while drawing.
  61784 Disable interrupts while drawing
  61785 Point HL at the length of the first list
  61786 B=number of entries
  61787 Next entry
  61788 Save the counter
  61789 Is this sprite shown (bit 3)?
  61791 Skip it if not
  61793 A=offset byte
  61794 Work out the screen position
  61797 Skip it if it is off the picture
  61799 Point HL at the sprite number
  61800 A=sprite number
  61801 Draw the sprite from the pool
  61804 Restore the counter
  61805 Do the whole first list
  61807 Go on to the second list
  61809 Skip the sprite number
  61810 Next entry
  61812 Next entry of the second list
  61813 A=entry type and flags
  61814 Is it 0 (the end of the list)?
  61815 Enable interrupts and return if so
  61817 Is bit 5 set?
  61819 Skip the entry if so
  61821 Is it optional (bit 7)?
  61823 Jump if so
  61825 A=entry type (bits 0 and 1)
  61827 Is it type 1?
  61828 Point HL at the offset
  61829 Jump if not (an animated limb)
  61831 A=offset byte
  61832 Work out the screen position
  61835 Point HL at the sprite number
  61836 Skip it if it is off the picture
  61838 A=sprite number
  61839 Draw the limb sprite
  61842 Next entry
  61844 Is the optional entry shown (bit 6)?
  61846 Skip it if not
  61848 Draw it
  61850 A=entry type
  61852 Is it type 1?
  61853 Jump if so (a two-byte entry)
  61855 Skip the extra bytes of an animated entry
  61856 Skip the second extra byte
  61857 Skip the offset and sprite number
  61858 Skip the sprite number byte
  61859 Next entry
  61861 A=offset byte
  61862 Work out the screen position
  61865 Skip it if it is off the picture
  61867 Point HL at the first sprite number
  61868 Point HL at the sprite number
  61869 D=first sprite number
  61870 Point HL at the frame numbers
  61871 A=frame numbers
  61872 Bits 0-3: the current frame
  61874 A=sprite number for this frame
  61875 Draw the limb sprite
  61878 Next entry
c 61880 Draw a limb sprite
D 61880 Draws sprite A of the current limb set (whose address is at 57141) at BC, keeping HL.
  61880 Save HL
  61883 DE=sprite number
  61884 D=0 so that DE=the sprite number
  61886 DE=sprite number*4
  61888 Shift the top bit into D
  61890 Shift the sprite number left again
  61892 Shift the top bit into D
  61894 HL=address of the limb sprite set
  61897 Point HL at the sprite (8 bytes each)
  61898 Add the sprite number again, so that HL points at the sprite
  61899 Draw it
  61902 Restore HL
  61905 Return
c 61906 Draw a character (with interrupts enabled)
D 61906 Like #R61784, but for the sprite definition of the current character and without disabling interrupts.
  61906 HL=address of the sprite definition
  61909 Point HL at the length of the first list
  61910 B=number of entries
  61911 Next entry
  61912 Save the counter
  61913 Is this sprite shown (bit 3)?
  61915 Skip it if not
  61917 A=offset byte
  61918 Work out the screen position
  61921 Skip it if it is off the picture
  61923 Point HL at the sprite number
  61924 A=sprite number
  61925 Draw the sprite from the pool
  61928 Restore the counter
  61929 Do the whole first list
  61931 Go on to the second list
  61933 Skip the sprite number
  61934 Next entry
  61936 Next entry of the second list
  61937 A=entry type and flags
  61938 Is it 0 (the end of the list)?
  61939 Return if so
  61940 Is bit 4 set?
  61942 Skip the entry if not (only bit-4 entries are drawn here)
  61944 Is it optional (bit 7)?
  61946 Jump if so
  61948 Point HL at the offset
  61949 A=offset byte
  61950 Work out the screen position
  61953 Point HL at the sprite number
  61954 Skip it if it is off the picture
  61956 A=sprite number
  61957 Draw the limb sprite
  61960 Next entry
  61962 Is the optional entry shown (bit 6)?
  61964 Draw it if so
  61966 A=entry type
  61968 Is it type 1?
  61969 Jump if so (a two-byte entry)
  61971 Skip the extra bytes of an animated entry
  61972 Skip the second extra byte
  61973 Skip the offset and sprite number
  61974 Skip the sprite number byte
  61975 Next entry
c 61977 Graphics command 2: place a character or object
D 61977 Called by line 7050 (gp) with x$=CHR$ 2+CHR$ g+CHR$ x+CHR$ y+CHR$ d. A number below 63 is a character (#R61324); 63 and above are objects, drawn with their own sprite.
  61977 Is the command string x$ exactly 5 characters long?
  61979 Return to BASIC if x$ is not 5 characters long
  61982 A=character or object number (g)
  61983 Is it a character (below 63)?
  61985 Place the character if so
  61988 Find the sprite of the object
  61991 Set the sprite position from x and y
  61994 A=direction (d)
  61995 Bit 0: facing left or right
  61997 Turn the sprite to face that way
  62000 BC=sprite position
  62004 Select XOR mode
  62007 HL=address of the sprite
  62010 Draw the object
c 62013 Move an object to the hand
D 62013 Moves the sprite x coordinate 8 pixels left or right, depending on which way the character faces.
  62013 HL=address of the character record
  62016 Point HL at the second byte
  62017 A=second byte
  62018 Bit 0: facing
  62020 Jump if it is 0
  62022 A=16
  62024 A=-8 or +8
  62026 B=offset
  62027 A=sprite x coordinate
  62030 Add the offset
  62031 Store the new x coordinate
  62034 Return
b 62035 Current object pointers
D 62035 Set by #R62040.
B 62035,2 Address of the entry in the object table
B 62037,2 Address of the sprite
B 62039,1 Facing direction
c 62040 Find the sprite of an object
D 62040 Some objects share a sprite: Felstrong (64) is drawn as an axe, Skalir (69) as a sword, Skornir (72) as a shield, Grimnir (82) as a helmet, Drapnir (78) as a ring and Ofnir (79) as a key. Returns to BASIC if the object has no sprite.
  62040 A=object code
  62041 Is it Felstrong (64)?
  62043 Jump if not
  62045 Use the axe (63)
  62046 Is it Skalir (69)?
  62048 Jump if not
  62050 Use the sword (67)
  62052 Is it Skornir (72)?
  62054 Jump if not
  62056 Use the shield (65)
  62058 Is it Grimnir (82)?
  62060 Jump if not
  62062 Use the helmet (83)
  62063 Is it Drapnir (78)?
  62065 Jump if not
  62067 Use the ring (85)
  62069 Is it Ofnir (79)?
  62071 Jump if not
  62073 Use the key (80)
  62074 Subtract 62
  62076 Keep bits 0-6
  62078 Times 2: the identifier in the sprite pool index
  62080 B=0: position in the index
  62082 Save the parameter pointer
  62085 Point HL at the sprite pool index
  62088 C=identifier
  62089 A=254
  62091 A=identifier of this entry
  62092 Is it the object?
  62093 Jump if so
  62095 Is it 0 (the end of the index)?
  62096 Return to BASIC if so: the object has no sprite
  62099 Next entry
  62100 Count it
  62101 Keep looking
  62103 Store the address of the entry
  62106 A=entry
  62107 Bit 0: the facing of the sprite
  62109 Store it
  62112 C=position in the index
  62113 B=0
  62115 Point HL at the sprite pool
  62118 BC=position*4
  62120 Shift the top bit into B
  62122 Shift the position left again
  62124 Shift the top bit into B
  62126 Point HL at the sprite (8 bytes each)
  62127 Add the position*4 again, so that HL points at the sprite
  62128 Store its address
  62131 Restore the parameter pointer
  62134 Point HL at the next parameter
  62135 Return
b 62136 Sprite position
D 62136 Set by #R62138.
B 62136,1 x coordinate
B 62137,1 y coordinate
c 62138 Set the sprite position
D 62138 Reads the screen column and row from the command string.
  62138 A=x
  62139 Keep bits 0-4
  62141 Times 8...
  62142 Second doubling
  62143 Third doubling: A=x*8
  62144 ...gives the drawing x coordinate
  62147 and the sprite x coordinate
  62150 Point HL at y
  62151 A=y
  62152 Keep bits 0 and 1
  62154 Times 8
  62155 Second doubling
  62156 Third doubling: A=y*8
  62157 C=y offset
  62158 A=drawing y coordinate
  62161 Add the offset
  62162 Store the sprite y coordinate
  62165 Point HL at the next parameter
  62166 Return
c 62167 Turn an object sprite to face left or right
D 62167 Mirrors the object sprite (#R56793) and flips its facing bit if the facing differs from A.
  62167 HL=address of the entry in the sprite pool index
  62170 B=facing wanted
  62171 A=entry
  62172 Bit 0: the facing now
  62174 Is it the facing wanted?
  62175 Return if so
  62176 A=entry
  62177 Flip the facing bit
  62179 Store it
  62180 HL=address of the sprite
  62183 B=1 sprite
  62185 Mirror it
b 62188 Graphics command flags
D 62188 IX points here in several command handlers. Bit 0 is set for "put down" (command 8) and for arm commands; bit 1 controls redrawing.
B 62188,1,16
c 62189 Graphics commands 7 and 8: pick up or put down an object
D 62189 Called by lines 7250-7320. (62189 is also the operand of the CALL at 63442 in the snapshot, left there by the last command before the game was saved.)
  62189 Point IX at the graphics command flags
  62193 Is x$ 6 characters long (an object on the floor too)?
  62195 Jump if so
  62197 Is it 3 characters long (only the character)?
  62199 Return to BASIC if not
  62202 Bit 0 set: nothing to draw on the floor
  62206 Join the common code
  62208 Bit 0 reset: draw the object on the floor too
  62212 B=character number (g)
  62213 Point HL at the object number (t)
  62214 C=object number
  62215 Return to BASIC if the character number is 64 or more
  62218 Find the character record and sprite definition
  62221 Point HL at the next parameter
  62222 Find the sprite of the object
  62225 Set the sprite position from x and y
  62228 A=direction (d)
  62229 Bit 0: facing
  62231 Turn the object sprite that way
  62234 Move it next to the hand
  62237 Select XOR mode
  62240 BC=sprite position
  62244 HL=address of the object sprite
  62247 Point IX at the flags again
  62251 Is there an object on the floor to draw or remove?
  62255 Flip it on or off the floor if so (XOR)
  62258 HL=address of the character record
  62261 Point HL at the second byte
  62262 A=second byte
  62263 Bit 0: facing
  62265 Turn the character that way
  62268 Choose which body parts are shown
  62271 Choose which limb positions are shown
  62274 Point IX at the flags
  62278 Is the character drawn too?
  62282 Erase the character (XOR) if so
  62285 HL=DEST: the command string
  62288 A=command number
  62289 0 for get (7), 1 for drop (8)
  62291 Write it into the LD A,1 instruction at 62342
  62294 HL=address of the entry in the object sprite table
  62297 D=entry
  62298 D=the sprite number
  62300 HL=address of the sprite definition
  62303 A=first byte
  62304 Bits 1-7: body type times 2
  62306 BC=offset
  62307 B=0 so that BC=the offset
  62309 Point HL at the second byte
  62310 E=number of hand positions
  62311 Point HL at the hand position table
  62314 Point HL at the entry for this body type
  62315 BC=address of the hand positions for this body type
  62316 Move to the high byte of the address
  62317 B=high byte of the hand position table
  62318 Write it into the LD HL instruction at 62322
  62322 HL=address of the hand positions (the operand is written by the instruction at 62318)
  62325 B=number of entries
  62326 C=sprite number
  62327 Four bytes per entry
  62330 A=sprite number in this entry
  62331 Is it 0 (the end of the list)?
  62332 Finish if so
  62334 Is it this object?
  62335 Jump if so
  62337 Next entry
  62338 Try them all
  62340 Not found: just redraw the character
  62342 A=0 for get or 1 for drop (the operand is written by the instruction at 62291)
  62344 Point HL at the bit masks in the entry
  62345 Point IX at the flags
  62349 Is this a drop?
  62350 Jump if so
  62352 DE=address of the masks
  62353 HL=address of the character record
  62356 Point HL at the third byte (which first-list sprites are shown)
  62357 Point HL at the third byte
  62358 A=first-list sprites shown
  62359 HL=address of the masks
  62360 Show the sprites for the object
  62361 Next mask
  62362 HL=address of the third byte of the record
  62363 Is bit 1 of the flags set?
  62367 Skip the store if so
  62369 Store the first-list sprites shown
  62370 Point HL at the fourth byte (the limb positions)
  62371 B=limb positions
  62372 HL=address of the masks
  62373 A=mask of limb positions to set
  62374 Set them
  62375 B=result
  62376 Next mask
  62377 A=mask of limb positions to clear
  62378 Invert it
  62379 Clear them
  62380 HL=address of the fourth byte of the record
  62381 Store the limb positions
  62382 Redraw the character
  62384 Drop: DE=address of the masks
  62385 HL=address of the character record
  62388 Point HL at the second byte
  62389 A=second byte
  62390 Bits 1-7: body type
  62392 Point HL at the third byte
  62393 Jump unless body type 0
  62395 BC=address of the object entry
  62399 A=entry
  62400 A=sprite number
  62401 Is it sprite 3?
  62403 Jump if so
  62405 Is it sprite 21?
  62407 Jump if so
  62409 B=250: the mask to keep
  62411 Join the common code
  62413 B=63: the mask to keep
  62415 A=first-list sprites shown
  62416 Keep the bits in B
  62417 Jump if none are left
  62419 A=bits outside the mask
  62420 Invert it
  62421 Clear those parts
  62422 Skip the first mask
  62423 Join the common code
  62425 B=first-list sprites shown
  62426 HL=address of the masks
  62427 A=mask
  62428 Invert it
  62429 Clear the parts for the object
  62430 Next mask
  62431 HL=address of the third byte of the record
  62432 Is bit 1 of the flags set?
  62436 Skip the store if so
  62438 Store the first-list sprites shown
  62439 Point HL at the fourth byte (the limb positions)
  62440 B=limb positions
  62441 HL=address of the masks
  62442 A=mask of limb positions to set
  62443 Invert it
  62444 Clear them
  62445 B=result
  62446 Next mask
  62447 A=mask of limb positions to clear
  62448 Set those again
  62449 HL=address of the fourth byte of the record
  62450 Store the limb positions
  62451 Choose which body parts are shown
  62454 Choose which limb positions are shown
  62457 Point IX at the flags
  62461 Is the character drawn too?
  62465 Draw the character (XOR) if so
  62468 Return
c 62469 Graphics command 4: lay a character down
D 62469 Called by line 7120 (glie) when a character dies. Finds the lying-down picture for the character's body type in the table at #R60484. Each picture has a header byte, with the number of sprites in bits 0-3 and the facing in bit 7, followed by the sprites. The routine mirrors the picture if the facing differs, and draws the sprites in a row, eight pixels apart, skipping any that would be off the picture.
  62469 Is the command string x$ exactly 5 characters long?
  62471 Return to BASIC if x$ is not 5 characters long
  62474 B=character number (g)
  62475 Point HL at x
  62476 C=x
  62477 Return to BASIC if the number is 64 or more
  62480 Find the character record and sprite definition
  62483 Point HL at x
  62484 Set the sprite position from x and y
  62487 A=direction (d)
  62488 Bit 0: facing
  62490 D=facing
  62491 HL=address of the character record
  62494 Point HL at the second byte
  62495 A=second byte
  62496 A=body type
  62498 E=body type
  62499 Point HL at the lying-down pictures
  62502 B=0: picture counter
  62504 A=counter
  62505 Is this the picture for the body type?
  62506 Jump if so
  62508 Count the picture
  62509 A=header byte
  62510 Save the counter
  62511 Bits 0-3: number of sprites
  62513 Times 8...
  62514 Second doubling
  62515 Third doubling: A=number of sprites*8
  62516 ...plus the header byte
  62517 B=0
  62519 BC=size of the picture
  62520 Point HL at the next picture
  62521 Restore the counter
  62522 Keep looking
  62524 A=header byte
  62525 Bit 7: the facing of the picture
  62526 Keep bit 0: the facing
  62528 Is it the facing wanted?
  62529 Jump if so
  62531 Flip bit 7
  62533 Flip the facing bit of the header
  62534 Store the flipped header
  62535 Save the address
  62536 Point HL at the sprites
  62537 Bits 0-3: number of sprites
  62539 B=number of sprites
  62540 Mirror them
  62543 Restore the address
  62544 A=header byte
  62545 Point IX at the lying-down variables
  62549 Bit 7: facing...
  62550 Keep bit 0: the facing
  62552 ...stored as a flag
  62555 A=header byte
  62556 Bits 0-3: number of sprites
  62558 D=number of sprites
  62559 A=header byte
  62560 Bits 4-6...
  62562 ...times 8 (shifted down by one): the x offset
  62563 E=x offset
  62564 A=drawing x coordinate
  62567 Facing the other way?
  62571 Jump if so
  62573 Subtract the offset
  62574 Set the off-picture flag if the result went below 0
  62577 C=x
  62578 A=sprite y coordinate
  62581 B=y
  62582 Store the position
  62586 Point HL at the first sprite
  62587 Store its address
  62590 Store the number of sprites
  62593 Is this sprite off the picture?
  62597 Skip it if so
  62599 BC=position
  62603 HL=address of the sprite
  62606 Draw it
  62609 A=x coordinate
  62612 Facing the other way?
  62616 Jump if so
  62618 Eight pixels to the right
  62620 Off the right edge if it overflowed
  62622 Store the new x coordinate
  62625 Eight bytes per sprite
  62628 HL=address of the sprite
  62631 Point HL at the next sprite
  62632 Store it
  62635 Count the sprites
  62638 Draw the next one
  62640 Return
c 62641 Lying-down helpers
D 62641 Small pieces of #R62469 that set the off-picture flag (bit 1 of #R62664), clear it again, and step the x coordinate.
  62641 Set the off-picture flag
  62645 Return
  62646 Was the sprite off the picture?
  62650 Return if not (the rest are off the right edge)
  62651 Back on the picture: clear the flag
  62655 Carry on
  62657 Add the offset (facing the other way)
  62658 Join the common code
  62660 Eight pixels to the left
  62662 Join the common code
b 62664 Lying-down variables
D 62664 Used by #R62469.
B 62664,1 Flags
B 62665,1 Rows left
B 62666,2 Position
B 62668,2 Sprite address
c 62670 Graphics command 12: fade a character
D 62670 Not used by the BASIC program. Changes the colours of the character cells step by step (#R62754), patching a JP instruction into 62847 for the last step.
  62670 Is the command string x$ exactly 3 characters long?
  62672 Return to BASIC if x$ is not 3 characters long
  62675 B=character number
  62676 Point HL at x
  62677 Save the pointer
  62678 C=x
  62679 Return to BASIC if the number is 64 or more
  62682 Find the character record and sprite definition
  62685 HL=address of the character record
  62688 Point HL at the second byte
  62689 A=second byte
  62690 Bit 0: facing
  62692 Turn the sprites that way
  62695 Choose which first-list sprites are shown
  62698 Choose which limb positions are shown
  62701 Restore the pointer
  62702 A=x
  62703 Write it into 62877
  62706 Times 8...
  62707 Second doubling
  62708 Third doubling: A=x*8
  62709 ...gives the drawing x coordinate
  62712 H=7 steps
  62714 Fade the colours one step
  62717 Count the steps
  62718 Do all seven
  62720 Erase the character (XOR)
  62723 A=195: the opcode of JP
  62725 Write it at 62847
  62728 HL=#R62747
  62731 Write JP 62747 into the NOPs at 62847
  62734 Clear the inks of the cells
  62737 HL=0
  62740 Put the NOPs back
  62743 (all three bytes)
  62746 Return
c 62747 Clear the ink of a cell
D 62747 Reached only through the JP instruction that graphics command 12 (#R62670) writes into 62847 for the last fading step. Keeps the paper and brightness bits of the attribute and sets the ink to black.
  62747 A=attribute
  62748 Keep the paper (bits 3-5)
  62750 Store it with black ink
  62751 Return via #R62837
c 62754 Fade the colours of a character one step
D 62754 Used by graphics command 12 (#R62670). Moves the ink of each visible body part one step towards its paper (#R62837), then pauses.
  62754 Save HL
  62757 HL=address of the sprite definition
  62760 Point HL at the length of the first list
  62761 B=number of entries
  62762 Next entry
  62763 Save the counter
  62764 Is this sprite shown?
  62766 Skip it if not
  62768 A=offset byte
  62769 Work out the screen position
  62772 Skip it if it is off the picture
  62774 Fade the cell
  62777 Skip the sprite number
  62778 Restore the counter
  62779 Do the whole first list
  62781 Next entry of the second list
  62782 A=entry type and flags
  62783 Is it 0 (the end of the list)?
  62784 Point HL at the offset
  62785 Finish if so
  62787 Is it optional (bit 7)?
  62789 Jump if so
  62791 A=entry type
  62793 Is it type 1?
  62794 A=offset byte
  62795 Jump if not
  62797 Work out the screen position
  62800 Skip it if it is off the picture
  62802 Fade the cell
  62805 Next entry
  62807 Skip the extra bytes of an animated entry
  62808 Skip the second extra byte
  62809 Skip the sprite number byte
  62810 Next entry
  62812 Is the optional entry shown?
  62814 Fade it if so
  62816 A=entry type
  62818 Is it type 1?
  62819 Jump if not
  62821 Next entry
  62823 B=100
  62825 Save the outer counter
  62826 B=0
  62828 Inner delay loop
  62830 Restore the outer counter
  62831 Outer delay loop
  62833 Restore HL
  62836 Return
c 62837 Move the ink of a cell one step towards its paper
D 62837 Uses the cell at the pixel position in BC.
  62837 Convert the pixel position to a cell
  62840 DE=attribute address, A=attribute
  62843 Save HL
  62846 HL=attribute address
  62847 Three NOPs, replaced by JP 62747 for the last step of command 12
  62848 Second byte of the patch area (operand changed by 62731, 62743)
  62849 Third byte of the patch area
  62850 A=7
  62852 A=ink
  62853 D=ink
  62854 Clear the ink bits
  62855 Keep the paper
  62857 Move it to bits 0-2
  62858 Second rotation
  62859 Third rotation: the paper colour is now in bits 0-2
  62860 Is the ink the same as the paper?
  62861 Jump if not
  62863 Restore HL
  62866 Return
  62867 Jump if the paper is lower than the ink
  62869 Increase the ink
  62870 Finish
  62872 Decrease the ink
  62873 Finish
b 62875 Saved address
D 62875 Used by #R62837.
B 62875,3,16
c 62878 Graphics command 3: move a character or object
D 62878 Called by line 7101 (gm) with x$=CHR$ 3+CHR$ g+CHR$ x1+CHR$ x2+CHR$ y+CHR$ d. Characters walk (#R61071); objects slide (#R62900), for example when thrown.
  62878 Is x$ 7 characters long or more?
  62880 Return to BASIC if so
  62883 A=character or object number (g)
  62884 Is it a character (below 63)?
  62886 Walk the character if so
  62889 Point IX at the move command flag
  62893 Flag 1: an object is moving
  62897 Find the sprite of the object
c 62900 Slide an object across the screen
D 62900 Also used by graphics command 17 (#R63128).
  62900 HL=parameter pointer
  62903 Point HL at x1
  62904 Store the pointer
  62907 Point HL at x2
  62908 Set the sprite position (x1 from the pointer)
  62911 HL=pointer to x1
  62914 A=x1
  62915 Point HL at x2
  62916 A=x1-x2
  62917 Return to BASIC if the object does not move
  62920 Bit 0: 1 if moving left
  62921 A=1 if moving left, else 0
  62923 Write it into the LD A,0 instruction at 63000
  62926 Is the object being moved (rather than fired)?
  62930 Turn its sprite to face the way it moves if so
  62933 HL=pointer to x1
  62936 A=x1
  62937 Times 8...
  62938 Second doubling
  62939 Third doubling: A=x1*8
  62940 ...gives the starting x coordinate
  62943 A=x1
  62944 Point HL at x2
  62945 A=x1-x2
  62946 Jump if moving left
  62948 B=1: one pixel to the right per step
  62950 A=x2-x1
  62952 Join the common code
  62954 B=255: one pixel to the left per step
  62956 Clear the carry flag
  62957 A=distance in pixels
  62958 Second doubling
  62959 Third doubling: A=distance*8
  62960 Plus one
  62961 Store the number of steps
  62964 A=step
  62965 Write it into the ADD A,255 instruction at 63046
  62968 BC=sprite position
  62972 Point IX at the move command flag
  62976 Is the object being moved?
  62980 Jump if not
  62982 Point HL at the direction parameter
  62983 Move to the direction byte
  62984 A=direction
  62985 Bit 0: facing
  62987 Turn the sprite that way
  62990 BC=sprite position
  62994 HL=address of the object sprite
  62997 Remove it from its old place (XOR)
  63000 A=direction of movement (the operand is written by the instruction at 62923)
  63002 Turn the sprite that way
  63005 BC=sprite position
  63009 Save it
  63010 HL=address of the object sprite
  63013 Draw it (XOR)
  63016 B=delay (graphics command 17 halves it) (operand changed by 63172, 63189)
  63018 Save the outer counter
  63019 B=0
  63021 Do nothing
  63022 Inner delay loop
  63024 Restore the outer counter
  63025 Outer delay loop
  63027 Restore the position
  63028 HL=address of the object sprite
  63031 Remove it (XOR)
  63034 A=steps left
  63037 Is this the last one?
  63038 Finish if so
  63040 Store the steps left
  63043 A=x coordinate
  63046 Move one pixel (the operand is written by the instruction at 62965)
  63048 Store the new x coordinate
  63051 Draw the next step
  63054 HL=address of the object sprite
  63057 BC=final position
  63061 Is the object being moved (rather than fired)?
  63065 Return if not: a fireball or lightning bolt disappears
  63066 Otherwise draw it at its new place
c 63069 Graphics command 16: set a character's walking speed
D 63069 Not used by the BASIC program. Sets bits 6 and 7 of the fifth byte of the character record to 3 minus the parameter; #R61071 uses those bits to set the delay between steps.
  63069 Is the command string x$ exactly 3 characters long?
  63071 Return to BASIC if x$ is not 3 characters long
  63074 B=character number
  63075 Save the parameter pointer
  63076 Point HL at the next parameter
  63077 C=parameter
  63078 Return to BASIC if the number is 64 or more
  63081 Find the character record
  63084 HL=address of the record
  63087 Move to the second byte
  63088 Move to the third byte
  63089 Move to the fourth byte
  63090 Move to the fifth byte
  63091 B=fifth byte
  63092 DE=its address
  63093 Restore the parameter pointer
  63094 Point HL at the speed
  63095 A=3
  63097 Subtract the speed
  63098 Keep bits 0 and 1
  63100 Move them to bits 6 and 7
  63101 Second rotation: the bits are now in bits 6-7
  63102 C=new speed bits
  63103 A=fifth byte
  63104 Clear bits 6 and 7
  63106 Add the new speed
  63107 HL=address of the fifth byte
  63108 Store it
  63109 Return
b 63110 Fireball and lightning sprites
D 63110 Used by #R63128: two eight-byte sprites (a ball for a fireball, then the lightning bolt) and two variables. #HTML[<br>]#UDGARRAY2,56,4(63110-63118-8)(fireball_lightning)
B 63110,8 Fireball
B 63118,8 Lightning bolt
B 63126,1 Object entry
B 63127,1 Saved delay
c 63128 Graphics command 17: fire a fireball or lightning bolt
D 63128 Called by line 7750 (gfire), where w is 1 for lightning and 0 for a fireball. The sprite is taken from 63110 (a ball) or 63118, and moved with #R62900.
  63128 Is the command string x$ exactly 5 characters long?
  63130 Return to BASIC if x$ is not 5 characters long
  63133 A=w
  63134 Is it 0 or 1?
  63136 Return to BASIC if not
  63139 A=w
  63140 Times 8
  63141 Second doubling
  63142 Third doubling: A=w*8
  63143 Keep the parameter pointer in DE
  63144 BC=offset
  63145 B=0 so that BC=the offset
  63147 Point HL at the fireball and lightning sprites
  63150 Point HL at the sprite
  63151 Make it the current object sprite
  63154 HL=parameter pointer
  63155 Save it for #R62900
  63158 HL=a dummy object entry
  63161 Make it the current object entry
  63164 A=the step delay of #R62900
  63167 Save it
  63170 Halve it: the shot moves twice as fast
  63172 Store it
  63175 Point IX at the move command flag
  63179 Flag 0
  63183 Move the sprite from x1 to x2
  63186 A=the old delay
  63189 Restore it
  63192 Return
b 63193 Move command flag
D 63193 Set to 1 by #R62878 for a moving object and 0 by #R63128.
B 63193,1,16
c 63194 Graphics command 13: flash the colours of a character
D 63194 Called by line 7550 (gemb), which line 122 uses on the player after "Mary is not amused...". Changes the ink of three character cells to magenta, blue and red in turn, with a pause after each, and then changes it back to black.
  63194 Is the command string x$ exactly 2 characters long?
  63196 Return to BASIC if x$ is not 2 characters long
  63199 A=drawing y coordinate
  63202 B=y
  63203 Convert to a character row
  63206 C=column (the parameter)
  63207 Store the position
  63211 A=3: magenta
  63213 Set the ink and pause
  63216 A=1: blue
  63218 Set the ink and pause
  63221 A=2: red
  63223 Set the ink and pause
  63226 A=0: black, and fall through to set it
c 63227 Set the ink of three cells and pause
D 63227 Used by #R63194. Writes A into the ADD A,0 instruction at 63242, sets the ink of three cells, one above the other, and then waits.
  63227 Write the ink colour into the ADD A,0 instruction below
  63230 BC=position
  63234 H=3 cells
  63236 DE=attribute address, A=attribute
  63239 Clear the ink bits
  63241 Add the ink colour (the operand is written by the instruction at 63227)
  63243 Store the attribute
  63244 Next cell up
  63245 Count the cells
  63246 Do all three
  63248 C=250
  63250 B=0
  63252 Waste time
  63254 Inner delay loop
  63256 Count down C
  63257 Outer delay loop
  63259 Return
b 63260 Blush position
D 63260 Used by #R63194.
B 63260,2,16
c 63262 Find a character and prepare it for drawing
D 63262 Finds the character in the command string (#R61354, #R61369), turns it to face the right way (#R61465), and chooses its visible parts and objects (#R61613 and #R61644).
  63262 B=character number
  63263 Save the parameter pointer
  63264 Point HL at x
  63265 C=x
  63266 Return to BASIC if the number is 64 or more
  63269 Find the character record and sprite definition
  63272 HL=address of the character record
  63275 Point HL at the second byte
  63276 A=second byte
  63277 Bit 0: facing
  63279 Turn the sprites that way
  63282 Choose which first-list sprites are shown
  63285 Choose which limb positions are shown
  63288 Restore the parameter pointer
  63289 Point HL at x
  63290 Return
c 63291 Graphics commands 9 and 10: arm down and arm out
D 63291 Called by lines 7370 and 7420 (garmd and garmo).
  63291 Point IX at the graphics command flags
  63295 Is x$ 3 characters long?
  63297 Jump if so
  63299 Is it 2 characters long?
  63301 Return to BASIC if not
  63304 Flag 1: do not redraw the character
  63308 Join the common code
  63310 Flag 0: redraw the character
  63314 Find the character and prepare it for drawing
  63317 Set the sprite position
  63320 Select XOR mode (graphics command 14 joins here)
  63323 Point IX at the flags
  63327 Is the character to be redrawn?
  63331 Erase it (XOR) if so
  63334 HL=address of the character record
  63337 Point HL at the second byte
  63338 A=second byte
  63339 A=body type
  63341 C=body type
  63342 Point HL at the fourth byte (the limb positions)
  63343 Move to the fourth byte
  63344 DE=its address
  63345 HL=DEST: the command string
  63348 A=command number
  63349 HL=address of the fourth byte of the record
  63350 Is it 9 (arm down)?
  63352 A=body type
  63353 Jump if arm down
  63355 Arm out: is the body type 0?
  63356 Jump if so
  63358 Is it 1?
  63359 Leave the other body types alone
  63361 A=limb positions
  63362 Clear bits 0 and 1
  63364 Set bit 1: the arm out
  63366 Store the new arm position
  63367 Choose which limb positions are shown
  63370 Point IX at the flags
  63374 Is the character to be redrawn?
  63378 Draw it (XOR) if so
  63381 Return
  63382 Body type 0: A=limb positions
  63383 Clear bits 0 and 3
  63385 Set bit 3: the arm out
  63387 Store it
  63389 Arm down: is the body type 0?
  63390 Jump if so
  63392 Is it 1?
  63393 Leave the other body types alone
  63395 A=limb positions
  63396 Clear bits 0 and 1
  63398 Set bit 0: the arm down
  63400 Store it
  63402 Body type 0: A=limb positions
  63403 Clear bits 0 and 3
  63405 Set bit 0 and store it
c 63407 Graphics interpreter
D 63407 Called by LET x$=STR$ USR gi at line 15 (gx). DEST points at the contents of x$, and STRLEN holds its length. The first character of x$ is the command number (1-24), which selects a handler from the jump table at #R63453. The handler is called through the self-modifying CALL at #R63442, with HL pointing at the parameters and A holding the length of x$.
R 63407 Output:BC 0 (the value of USR gi)
  63407 Save the stack pointer so that handlers can return from any depth
  63411 HL=DEST: the contents of x$
  63414 A=command number (the first character of x$)
  63415 Is it 25 or more?
  63417 Return to BASIC if so
  63420 Command 1 is entry 0
  63421 Two bytes per entry
  63422 Keep the pointer to x$ in DE
  63423 Point HL at the jump table
  63426 C=the offset of the entry
  63427 B=0 so that BC=the offset
  63429 Point HL at the entry for this command
  63430 BC=address of the handler
  63431 Move to the high byte of the address
  63432 B=high byte of the handler address
  63433 Write it into the CALL instruction below
  63437 HL=pointer to x$
  63438 Point HL at the parameters
  63439 A=length of x$
  63442 Call the command handler (the address is written by the instruction at 63433)
  63445 Restore the stack pointer
  63449 BC=0, the value returned by USR gi
  63452 Return to BASIC
b 63453 Graphics command jump table
D 63453 Used by #R63407. Twenty-two addresses for commands 1 to 22.
W 63453,2 Command 1: #R58051
W 63455,2 Command 2: #R61977
W 63457,2 Command 3: #R62878
W 63459,2 Command 4: #R62469
W 63461,2 Command 5: #R63667
W 63463,2 Command 6: #R63735
W 63465,2 Command 7: #R62189
W 63467,2 Command 8: #R62189
W 63469,2 Command 9: #R63291
W 63471,2 Command 10: #R63291
W 63473,2 Command 11: #R63511
W 63475,2 Command 12: #R62670
W 63477,2 Command 13: #R63194
W 63479,2 Command 14: #R65086
W 63481,2 Command 15: #R56932
W 63483,2 Command 16: #R63069
W 63485,2 Command 17: #R63128
W 63487,2 Command 18: #R64207
W 63489,2 Command 19: #R64450
W 63491,2 Command 20: #R64459
W 63493,2 Command 21: #R63497
W 63495,2 Command 22: #R63502
B 63497,0,16 Leftover bytes (also read as commands 23 and 24)
c 63497 Graphics command 21: set the walking speed
D 63497 Not used by the BASIC program. Writes the parameter into the operand of the ADD A,20 instruction at 61145, which sets the delay between the steps of a walking character.
  63497 A=the parameter
  63498 Write it into the ADD A,20 instruction at 61145
  63501 Return
c 63502 Graphics command 22: return a random number
D 63502 Not used by the BASIC program. Generates a random number (#R55988), discards its own return address and returns straight to BASIC with the value in BC, so USR gi returns it.
  63502 Generate a random number
  63505 BC=the first two bytes of the generator state
  63509 Discard the return address to #R63407
  63510 Return straight to BASIC, so USR gi gives BC
c 63511 Graphics command 11: fighting pose
D 63511 Called by line 1380 with a random pose from 1 to 3. Patches the operands at 63546 and 63579 according to the length of x$.
  63511 Is x$ 4 characters long?
  63513 Jump if so
  63515 Is it 3 characters long?
  63517 Return to BASIC if not
  63520 A=0 for 3 characters, 1 for 4
  63522 Write it into the LD A,0 instruction at 63545
  63525 and into the LD A,0 instruction at 63578
  63528 Find the character and prepare it for drawing
  63531 A=pose (1-3)
  63532 Store it for #R63649
  63535 Point HL at x
  63536 A=x
  63537 Keep bits 0-4
  63539 Times 8...
  63540 Second doubling
  63541 Third doubling: A=x*8
  63542 ...gives the drawing x coordinate
  63545 A=0 or 1 (the operand is written by the instruction at 63522)
  63547 Is it 0?
  63548 Jump if so
  63550 Select XOR mode
  63553 Erase the character
  63556 HL=address of the character record
  63559 Point HL at the second byte
  63560 A=second byte
  63561 Bits 1-7: body type
  63563 Jump unless body type 0
  63565 Point HL at the third byte
  63566 A=third byte
  63567 Any of bits 1, 4 and 6 set?
  63569 Apply pattern 1 if so
  63572 A=third byte
  63573 Any of bits 3, 5 and 7 set?
  63575 Apply pattern 2 if so
  63578 A=0 or 1 (the operand is written by the instruction at 63525)
  63580 Is it 0?
  63581 Return if so
  63583 Select XOR mode
  63586 Choose which body parts are shown
  63589 Draw the character in its new pose
  63592 Return
  63593 Point HL at the third byte
  63594 A=third byte
  63595 Any of bits 0, 2 and 4 set?
  63597 Apply pattern 3 if so
  63600 A=third byte
  63601 Any of bits 1, 3 and 5 set?
  63603 Apply pattern 4 if so
  63606 Finish
b 63608 Variables for the fighting pose routines
D 63608 Used by #R63511, #R63649.
B 63608,1,16
c 63609 Fighting pose pattern 1
D 63609 Used by #R63511 when the character record matches mask 82. Picks a byte from #R63616 by the pose number and merges it into the record (#R63649).
  63609 A=mask of bits to keep (all but 1, 4 and 6)
  63611 BC=pattern 1 values
  63614 Apply it
b 63616 Fighting pose 1 values
D 63616 Used by #R63609.
B 63616,3,16
c 63619 Fighting pose pattern 2
D 63619 Used by #R63511 with mask 168 and the values at #R63626.
  63619 A=mask of bits to keep (all but 3, 5 and 7)
  63621 BC=pattern 2 values
  63624 Apply it
b 63626 Fighting pose 2 values
D 63626 Used by #R63619.
B 63626,3,16
c 63629 Fighting pose pattern 3
D 63629 Used by #R63511 with mask 21 and the values at #R63636.
  63629 A=mask of bits to keep (all but 0, 2 and 4)
  63631 BC=pattern 3 values
  63634 Apply it
b 63636 Fighting pose 3 values
D 63636 Used by #R63629.
B 63636,3,16
c 63639 Fighting pose pattern 4
D 63639 Used by #R63511 with mask 42 and the values at #R63646.
  63639 A=mask of bits to keep (all but 1, 3 and 5)
  63641 BC=pattern 4 values
  63644 Apply it
b 63646 Fighting pose 4 values
D 63646 Used by #R63639.
B 63646,3,16
c 63649 Apply a pose pattern
D 63649 The common end of #R63609, #R63619, #R63629 and #R63639. Picks the byte for the current pose from the table in BC, and merges it into the character record with the mask in A. It then discards its return address and jumps to 63578, so only the first matching pattern is applied.
  63649 D=mask
  63650 A=pose (1-3)
  63653 Back one byte
  63654 Step through the values
  63655 Count down the pose
  63656 Until the value for this pose is reached
  63658 A=value
  63659 E=value
  63660 A=third byte of the record
  63661 Clear the pattern bits
  63662 Set the bits for this pose
  63663 Store it
  63664 Discard the return address
  63665 Finish
c 63667 Graphics command 5: eating animation
D 63667 Called by lines 7150 and 7170.
  63667 Check x$, find the character and set its position
  63670 BC=address of the eating sequence
  63673 Store it for #R63848
  63677 Select the eating sequence and turn it to face the right way
  63680 Point HL at the code for food (96)
  63683 Find the sprite of the food or wine
  63686 HL=parameter pointer
  63689 A=direction (d)
  63690 Bit 0: facing left or right
  63692 Turn the object sprite that way
  63695 Move it to the hand
  63698 BC=sprite position
  63702 Select XOR mode
  63705 HL=address of the object sprite
  63708 Point IX at the eating and drinking flags
  63712 Is this the 5-character form (bit 0 reset)?
  63716 Draw the food or wine in the hand if so
  63719 Was only the object to be drawn (bit 1)?
  63723 Return if so
  63724 Play the eating or drinking sequence
  63727 Turn the arm and head the right way
  63730 Draw the head frame if needed
  63732 Return
b 63733 Food and wine
D 63733 The object codes used by the eating and drinking animations: 96 (food) and 70 (wine).
B 63733,1 Food
B 63734,1 Wine
c 63735 Graphics command 6: drinking animation
D 63735 Called by lines 7200 and 7220.
  63735 Check x$, find the character and set its position
  63738 BC=address of the drinking sequence
  63741 Store it for #R63848
  63745 Select the drinking sequence and turn it to face the right way
  63748 Point HL at the code for wine (70)
  63751 Join the eating code
b 63753 Arm animation sequence
D 63753 Used by #R63812.
B 63753,11,16
c 63764 Prepare a character for eating or drinking
D 63764 Used by #R63667 and #R63735. Checks the length of x$ (5, or 3 for the short form), finds the character (#R63262) and sets its position.
  63764 Is x$ 5 characters long?
  63766 Jump if so
  63768 Is it 3 characters long?
  63770 Return to BASIC if not
  63773 A=1: the short form (no object drawn)
  63775 Join the common code
  63777 A=0: the long form
  63778 Store the flags
  63781 Find the character and prepare it for drawing
  63784 Set the sprite position from x and y
  63787 Save the parameter pointer
  63790 HL=address of the sprite definition
  63793 A=its first byte
  63794 Bits 1-7: the body type
  63796 Body type 0: turn the arm and head the right way first
  63798 A=flags
  63801 Is this the long form?
  63802 Jump if so
  63804 Discard the return address: the command is finished
  63805 Return to the interpreter
  63806 Point HL at the flags
  63809 Set bit 1: draw the object only
  63811 Return
c 63812 Animate the arm and head
D 63812 Mirrors the arm animation if needed (#R63858) and, unless bit 2 of the record is set, draws a head frame (#R63895).
  63812 HL=address of the character record
  63815 Point HL at the second byte
  63816 Save it
  63817 DE=the arm animation sequence
  63820 Make it the current sequence
  63824 A=second byte of the record
  63825 Bit 0: facing
  63827 Turn the arm sequence that way
  63830 Restore the pointer
  63831 Point HL at the third byte
  63832 A=third byte
  63833 Bit 2 set?
  63835 Return if so
  63836 Save the pointer
  63837 Point HL at the head frame
  63840 Draw it
  63843 Restore the pointer
  63844 Return
b 63845 Eating and drinking variables
B 63845,2 Parameter pointer
B 63847,1 Flags
c 63848 Select the eating or drinking sequence
D 63848 Copies the address of the sequence (set at 62666 by the caller) to 63990.
  63848 Point HL at the direction parameter
  63849 A=direction
  63850 Bit 0: facing
  63852 HL=address of the sequence
  63855 Make it the current sequence
c 63858 Turn an animation sequence to face left or right
D 63858 Mirrors each frame of the sequence at 63990 (#R56793) if its facing differs from A.
  63858 HL=address of the current sequence
  63861 Point HL at its first frame byte
  63862 B=facing wanted
  63863 A=frame byte
  63864 Bit 7: the facing of the sprites now
  63865 Keep bit 0: the facing
  63867 Is it the same?
  63868 Return if so
  63869 Flip bit 7
  63871 Flip the facing bit of the frame byte
  63872 Store the flipped frame byte
  63873 Save the pointer
  63874 Point HL at the offset byte
  63875 A=offset
  63876 Flip its sign bit (the other side of the body)
  63878 Store it
  63879 Point HL at the sprite
  63880 B=1 (one sprite)
  63882 Mirror the sprite
  63885 DE=address of the next entry
  63886 Restore the pointer
  63887 A=frame byte
  63888 Was this the last entry (bit 4)?
  63890 Return if so
  63891 HL=address of the next entry
  63892 Mirror it too
c 63895 Draw one frame of an animation sequence
D 63895 Draws each sprite of the frame at HL at its offset (#R61708), skipping any that would be off the picture. Each entry is ten bytes: a frame byte (bits 0-3 are the frame number, and bit 4 is set on the last entry of the sequence), an offset, and an eight-byte sprite. Returns with HL pointing at the next frame.
  63895 Save the frame pointer
  63898 A=frame byte
  63899 Bits 0-3: the frame number
  63901 D=frame number
  63902 E=frame byte of this entry
  63903 A=frame byte
  63904 Bits 0-3: its frame number
  63906 Is it still the same frame?
  63907 Finish if not
  63909 Point HL at the offset
  63910 A=offset
  63911 Save the frame details
  63912 Point HL at the sprite
  63913 Work out the screen position
  63916 Skip the sprite if it is off the picture
  63918 Save the pointer
  63919 Draw the sprite
  63922 Restore the pointer
  63923 Restore the frame details
  63924 A=frame byte
  63925 Eight bytes of sprite
  63928 Point HL at the next entry
  63929 Was this the last entry of the sequence (bit 4)?
  63931 Next entry if not
  63933 DE=address of the next frame
  63934 Restore the frame pointer
  63937 Return
c 63938 Play an animation sequence
D 63938 Draws each frame in XOR mode (#R63895), waits, and draws it again to remove it. It goes forwards to the end of the sequence and then backwards (#R63993) to the start, so that the movement is played out and then reversed.
  63938 HL=address of the current sequence
  63941 Point HL at the first frame
  63942 A=1: play forwards
  63944 Store the direction
  63947 Draw the frame (XOR)
  63950 B=220
  63952 Save the outer counter
  63953 B=0
  63955 Inner delay loop
  63957 Restore the outer counter
  63958 Outer delay loop
  63960 Draw the frame again to remove it
  63963 Was this the last frame (bit 4)?
  63965 Turn round if so
  63967 A=direction
  63970 Playing forwards?
  63971 Jump if so
  63973 A=frame byte
  63974 Bits 0-3: frame number
  63976 Return at frame 0, the start of the sequence
  63977 Step back if playing backwards
  63980 HL=address of the frame to draw next
  63981 Draw it
  63983 A=0: play backwards
  63985 Store the direction
  63988 Step back to the previous frame
b 63990 Animation variables
B 63990,2 Address of the animation sequence
B 63992,1 Direction flag
c 63993 Step back to the previous frame
D 63993 Used by #R63938 when the direction flag at 63992 is 0: moves HL back ten bytes at a time to the first entry of the previous frame.
  63993 Save the pointer
  63996 A=direction
  63999 Playing forwards?
  64000 Return if so
  64001 DE=10: the size of an entry
  64004 Back one entry
  64006 A=frame byte
  64007 Bits 0-3: the frame number
  64009 C=frame number
  64010 A=frame byte
  64011 Is this entry in the same frame?
  64012 Jump if not
  64014 Clear the carry flag
  64015 Back another entry
  64017 Keep going
  64019 Forward to the first entry of the frame
  64020 DE=address of the frame
  64021 Restore the pointer
  64024 Return
b 64025 Eating and drinking animation frames
D 64025 The eating sequence starts at 64025 and the drinking sequence at 64106 (see #R63667 and #R63735).
B 64025,81,16 Eating
B 64106,101,16 Drinking
c 64207 Graphics command 18: draw a building feature or door
D 64207 Called by lines 1980, 7012, 7020, 7029, 7035 and 7037. The parameter byte holds a feature type in the high four bits and a column in the low four bits. The routine for the feature comes from the table at #R64241.
  64207 A=parameter: feature type and column
  64208 Keep the column (bits 0-3)
  64210 Times 2: the character column of the feature
  64211 Store it
  64214 Times 8...
  64215 Second doubling
  64216 Third doubling: A=column*8
  64217 ...gives the drawing x coordinate
  64220 A=parameter again
  64221 Keep the feature type (bits 4-7)
  64223 Move it to bits 1-4: two bytes per table entry
  64224 Second shift
  64225 Third shift: A=feature type*2
  64226 DE=offset in the table
  64227 D=0 so that DE=the offset
  64229 Select OR mode
  64232 Point HL at the feature table
  64235 Point HL at the entry for this feature
  64236 E=low byte of the address
  64237 Move to the high byte of the address
  64238 D=high byte
  64239 HL=address of the feature routine
  64240 Draw the feature
b 64241 Building feature drawing routine table
D 64241 Fifteen addresses used by #R64207, followed by the sprite lists of the two chest features (#R64309 and #R64317). Each list gives the sprites to draw from the sprite pool at #R60348.
W 64241,2 Feature 0: #R64582 (a tower)
W 64243,2 Feature 1: #R64608 (two towers joined by a wall)
W 64245,2 Feature 2: #R64652 (a tower on a battlemented wall)
W 64247,2 Feature 3: #R64690 (two towers and a gateway)
W 64249,2 Feature 4: #R64523 (a low building)
W 64251,2 Feature 5: #R65031 (an open cupboard)
W 64253,2 Feature 6: #R64965 (a shut cupboard)
W 64255,2 Feature 7: #R64734 (a door)
W 64257,2 Feature 8: #R64309 (an open chest)
W 64259,2 Feature 9: #R64317 (a shut chest)
W 64261,2 Feature 10: #R64859 (a small window)
W 64263,2 Feature 11: #R64798 (a tall window)
W 64265,2 Feature 12: #R64919 (a portcullis)
W 64267,2 Feature 13: #R64514 (black sky)
W 64269,2 Feature 14: #R64450 (graphics command 19, the Hell colours; no feature uses it)
B 64271,19,10 Sprite list for the open chest (feature 8)
B 64290,19,10 Sprite list for the shut chest (feature 9)
c 64309 Feature 8: an open chest
D 64309 A hall with a chest draws it shut (feature 9) when the player arrives. Opening or closing it makes line 1980 send two features, the old state and then the new one. The chest pictures are drawn in XOR mode, so the first of the two removes the old picture. Draws the sprites listed at 64271.
  64309 Select XOR mode
  64312 Point HL at the sprite list for the open chest
  64315 Draw it
c 64317 Feature 9: a shut chest
D 64317 Draws the sprites listed at 64290 in XOR mode. See #R64309.
  64317 Select XOR mode
  64320 Point HL at the sprite list for the shut chest
  64323 DE=drawing position
  64327 Save it
  64331 Draw the list
c 64333 Unreferenced position-saving code
D 64333 Skipped by the JR at 64329, and not referred to anywhere else. It saves the drawing position like the code at 64323, then calls #R56981 and stores the result.
  64333 DE=drawing position
  64337 Save it
  64341 Convert the cell in BC to pixel coordinates
  64344 Make that the drawing position
  64348 A=offset byte of the next entry
  64349 Bit 3 set (the end of the list)?
  64351 Finish if so
  64353 A=offset byte
  64354 Save the pointer
  64355 Work out the screen position
  64358 Skip the sprite if it is off the picture
  64360 Point HL at the sprite
  64361 Draw it
  64364 Restore the pointer
  64365 Each entry is 9 bytes
  64368 Point HL at the next entry
  64369 Next entry
  64372 DE=saved drawing position
  64376 Restore it
  64380 Return
b 64381 Saved drawing position
D 64381 Used by #R64317.
B 64381,2,16
c 64383 Put a flag on a tower
D 64383 Draws a flagpole and remembers its position at 57146 for graphics command 20 (#R64459), unless the random number generator says the tower has no flag.
  64383 A=building column
  64386 Add the column of the tower
  64387 C=column of the flag
  64388 A=random number
  64391 Keep bits 0 and 1
  64393 No flag if they are both 0
  64394 The flag goes in the cell above
  64395 Remember where it is for graphics command 20
  64399 A=scenery flags
  64402 Bit 6: the picture has a flag
  64404 Store the flags
  64407 B=row of the tower top
  64408 DE=display file address of the cell
  64411 HL=that address
  64412 B=8 pixel rows
  64414 A=display byte
  64415 Set the leftmost pixel: the flagpole
  64417 Store the byte
  64418 Next pixel row down
  64419 Draw the whole pole
  64421 BC=position of the flag
  64425 Convert it to pixel coordinates
  64428 Point HL at the first flag sprite
  64431 Draw the flag
b 64434 Flag sprites
D 64434 The two positions of the waving flag used by #R64459. #HTML[<br>]#UDGARRAY2,56,4(64434-64442-8)(flags)
B 64434,8 Flag 1
B 64442,8 Flag 2
c 64450 Graphics command 19: select the Hell colours
D 64450 Sent by line 7010 before the scenery for locations 1-45 (Hell) and for locations 56, 57, 65, 66 and 81. Sets bit 2 of the scenery flags, which makes the next call to #R57163 choose red and yellow or white ink on black paper.
  64450 A=scenery flags
  64453 Set bit 2: use the Hell colours
  64455 Store the flags
  64458 Return
c 64459 Graphics command 20: wave the flag
D 64459 Sent at random by line 8110 in the main loop. If the picture has a flag (bit 6 of the scenery flags), redraws it with the other of the two flag sprites at 64434, so that it appears to flutter.
  64459 A=scenery flags
  64462 Copy them to D
  64463 Does the picture have a flag (bit 6)?
  64465 Return if not
  64466 A=scenery flags
  64467 Bit 3: which flag sprite is showing (0 or 8)
  64469 DE=offset of the sprite now showing
  64470 D=0 so that DE=the offset
  64472 Select XOR mode
  64475 Point HL at the flag sprites
  64478 Save it
  64479 Point HL at the sprite now showing
  64480 Save the offset
  64481 BC=flag position
  64485 Convert it to pixel coordinates
  64488 Save them
  64489 Remove the flag (XOR)
  64492 Select OR mode
  64495 Restore the position
  64496 Restore the offset
  64497 Restore the address of the flag sprites
  64498 A=scenery flags
  64501 Flip bit 3: the other flag sprite
  64503 Store the flags
  64506 A=offset
  64507 Switch between 0 and 8
  64509 E=the offset of the other sprite
  64510 Point HL at the other flag sprite
  64511 Draw it
c 64514 Feature 13: black sky
D 64514 Fills the top eight rows of the attribute file with black (#R57131).
  64514 A=0: black
  64515 D=8 rows, E=32 columns
  64518 L=column 0
  64519 H=row 0
  64520 Colour the area and clear it
c 64523 Feature 4: a low building
D 64523 Draws a wall section of random width and height (#R57471) with random colours (#R57152), and may colour an area above it at random. Lines 7035 and 7037 can add a window (feature 10) and a door (feature 7).
  64523 Next random number
  64526 Pick random scenery colours
  64529 A=random byte
  64532 Bit 0
  64534 Plus 3: the height (3 or 4)
  64536 D=height
  64537 A=random byte
  64540 Bits 0 and 1
  64542 Jump unless they are 0
  64544 Make 0 into 1
  64545 Minus one
  64546 Plus 4: the width (4-6)
  64548 E=width
  64549 B=0: no flags
  64551 Save the size
  64552 Draw the wall
  64555 Restore the size
  64556 A=random byte
  64559 Bits 0-2
  64561 Return if they are 0
  64562 A=building column
  64565 L=column
  64566 A=12
  64568 Minus the height
  64569 H=top row
  64570 A=height
  64571 Minus 2
  64573 D=rows to colour
  64574 A=random byte
  64577 Keep bits 0 and 3: the colour
  64579 Colour part of the wall
c 64582 Feature 0: a tower
D 64582 Building features 0-3 are drawn from wall sections (#R57463) and rows of battlements (#R57670), and may get a flag (#R64383). They end by setting the column of the gate (64908) and drawing it with the portcullis code (#R64919). See the #LINK(Pictures)(pictures).
  64582 A=0: building 0
  64583 Set up the building
  64586 Draw a wall section
B 64589,3 Wall section: E=9, D=9, B=129
  64592 Draw a row of battlements
B 64595,2 Tower: C=128, B=129
  64597 B=1, C=5: the tower for the flag
  64600 Put a flag on it
  64603 A=5: the column of the gate
  64605 Draw the gate
c 64608 Feature 1: two towers joined by a wall
D 64608 See #R64582.
  64608 A=1: building 1
  64610 Set up the building
  64613 Draw a wall section
B 64616,3 Wall section: E=5, D=8, B=65
  64619 Draw a wall section
B 64622,3 Wall section: E=4, D=6, B=38
  64625 Draw a wall section
B 64628,3 Wall section: E=9, D=8, B=138
  64631 Draw a row of battlements
B 64634,2 Tower: C=64, B=130
  64636 Draw a row of battlements
B 64639,2 Tower: C=106, B=3
  64641 B=2, C=14: the tower for the flag
  64644 Put a flag on it
  64647 A=7: the column of the gate
  64649 Draw the gate
c 64652 Feature 2: a tower on a battlemented wall
D 64652 See #R64582.
  64652 A=2: building 2
  64654 Set up the building
  64657 Draw a wall section
B 64660,3 Wall section: E=5, D=8, B=68
  64663 Draw a wall section
B 64666,3 Wall section: E=13, D=5, B=128
  64669 Draw a row of battlements
B 64672,2 Tower: C=160, B=6
  64674 Draw a row of battlements
B 64677,2 Tower: C=67, B=130
  64679 B=2, C=6: the tower for the flag
  64682 Put a flag on it
  64685 A=6: the column of the gate
  64687 Draw the gate
c 64690 Feature 3: two towers and a gateway
D 64690 See #R64582.
  64690 A=3: building 3
  64692 Set up the building
  64695 Draw a wall section
B 64698,3 Wall section: E=5, D=9, B=65
  64701 Draw a wall section
B 64704,3 Wall section: E=8, D=7, B=38
  64707 Draw a wall section
B 64710,3 Wall section: E=5, D=9, B=78
  64713 Draw a row of battlements
B 64716,2 Tower: C=64, B=129
  64718 Draw a row of battlements
B 64721,2 Tower: C=77, B=129
  64723 B=1, C=3: the tower for the flag
  64726 Put a flag on it
  64729 A=9: the column of the gate
  64731 Draw the gate
c 64734 Feature 7: a door
D 64734 Sent at random by line 7037 after feature 4. Draws one of two sprites from #R64782 and one of two from 60910, chosen at random, and colours the door.
  64734 Next random number
  64737 A=random byte
  64740 Bit 4: 0 or 16
  64742 Point HL at the door sprites at 60910
  64745 DE=0 or 16
  64746 D=0 so that DE=the offset
  64748 Choose one of the two
  64749 Save it
  64750 A=random byte
  64753 Bit 3: 0 or 8
  64755 Point HL at the sprites at 64782
  64758 DE=0 or 8
  64759 Choose one of the two
  64760 A=5: the offset of the top sprite
  64762 Work out its position
  64765 Draw it
  64768 A=4: the offset of the door
  64770 Work out its position
  64773 Save it
  64774 Convert it to a cell
  64777 A=scenery colour 2
  64780 Colour and draw the door
b 64782 Feature 7 sprites
D 64782 Used by #R64734.
B 64782,16,8
c 64798 Feature 11: a tall window
D 64798 Sent by lines 7012 and 7029.
  64798 A=scenery flags
  64801 Bits 0 and 1: the style
  64803 Times 16
  64804 Second doubling
  64805 Third doubling
  64806 Fourth doubling: A=style*16
  64807 DE=offset
  64808 D=0 so that DE=the offset
  64810 Point HL at the window sprites at 60667
  64813 Choose one
  64814 Save it
  64815 A=7: the offset
  64817 Work out the position
  64820 A=y
  64821 Two cells higher
  64823 B=y
  64824 Save the position
  64825 Convert it to a cell
  64828 A=scenery colour 1
  64831 D=2 rows, E=1 column
  64834 H=row
  64835 L=column
  64836 Colour the cells and clear them
  64839 Restore the position
  64840 Restore the sprite address
  64841 Save it again
  64842 Save the position
  64843 Draw the top sprite
  64846 Restore the position
  64847 Restore the sprite address
  64848 A=y
  64849 One cell lower
  64851 B=y
  64852 Eight bytes per sprite
  64855 Point HL at the next sprite
  64856 Draw the bottom sprite
c 64859 Feature 10: a small window
D 64859 Sent by lines 7029 and 7035.
  64859 A=drawing x coordinate
  64862 Move it one cell right
  64864 Store it
  64867 A=scenery flags
  64870 Bits 0 and 1: the style
  64872 Times 8
  64873 Second doubling
  64874 Third doubling: A=style*8
  64875 DE=offset
  64876 D=0 so that DE=the offset
  64878 Point HL at the window sprites at 60635
  64881 Choose one
  64882 Save it
  64883 A=4: the offset
  64885 Work out the position
  64888 Save it
  64889 Convert it to a cell
  64892 A=scenery colour 1
  64895 D=1 row, E=1 column
  64898 H=row
  64899 L=column
  64900 Colour the cell and clear it
  64903 Restore the position
  64904 Restore the sprite address
  64905 Draw the window
  64908 L=column offset of the gate
  64909 A=building column
  64912 Add the offset
  64913 Times 8...
  64914 Second doubling
  64915 Third doubling: A=column*8
  64916 ...gives the drawing x coordinate
c 64919 Feature 12: a portcullis
D 64919 Draws one of three portcullis pictures (60942, 60979 or 61016), chosen by the scenery flags.
  64919 A=4: the offset
  64921 Work out the position
  64924 Convert it to a cell
  64927 H=row
  64928 L=column
  64929 D=2 rows, E=2 columns
  64932 A=scenery colour 2
  64935 Colour the cells and clear them
  64938 HL=64323
  64941 Return to 64323 to draw the sprite list
  64942 A=scenery flags
  64945 Bits 0 and 1: the style
  64947 Is it 2?
  64949 Jump if it is less
  64951 Jump if it is 3
  64953 Style 2: the list at 60979
  64956 Draw it
  64957 Styles 0 and 1: the list at 60942
  64960 Draw it
  64961 Style 3: the list at 61016
  64964 Draw it
c 64965 Feature 6: a shut cupboard
D 64965 A hall with a cupboard draws it shut (feature 6) when the player arrives. When the cupboard is opened or closed, line 1980 sends the old state and then the new one. The cupboard pictures clear their area before drawing, so the second picture simply replaces the first.
  64965 A=3: the offset
  64967 Work out the position
  64970 Convert it to a cell
  64973 H=row
  64974 L=column
  64975 A=scenery colour 1
  64978 D=2 rows, E=2 columns
  64981 Save the cell
  64982 Colour the cells and clear them
  64985 Select OR mode
  64988 Restore the cell
  64989 D=2 rows, E=1 column
  64992 A=scenery colour 2
  64995 Colour the door
  64998 HL=64323
  65001 Return to 64323 to draw the sprite list
  65002 A=scenery flags
  65005 Bits 0 and 1: the style
  65007 Style 0?
  65009 Style 1?
  65010 Jump if so
  65012 Style 2?
  65013 Jump if so
  65015 Style 3: the list at 60788
  65018 Draw it
  65019 Style 0: the list at 60731
  65022 Draw it
  65023 Style 1: the list at 60750
  65026 Draw it
  65027 Style 2: the list at 60769
  65030 Draw it
c 65031 Feature 5: an open cupboard
D 65031 See #R64965.
  65031 A=3: the offset
  65033 Work out the position
  65036 Convert it to a cell
  65039 H=row
  65040 L=column
  65041 D=2 rows, E=2 columns
  65044 A=scenery colour 2
  65047 Colour the cells and clear them
  65050 Select OR mode
  65053 HL=64323
  65056 Return to 64323 to draw the sprite list
  65057 A=scenery flags
  65060 Bits 0 and 1: the style
  65062 Style 0?
  65064 Style 1?
  65065 Jump if so
  65067 Style 2?
  65068 Jump if so
  65070 Style 3: the list at 60891
  65073 Draw it
  65074 Style 0: the list at 60798
  65077 Draw it
  65078 Style 1: the list at 60826
  65081 Draw it
  65082 Style 2: the list at 60863
  65085 Draw it
c 65086 Graphics command 14: build a character sprite
D 65086 Called by line 6260 after a saved game has been loaded ("Please wait for characters to be re-created...").
  65086 Point HL at the command number in x$
  65087 Change it to 9 (arm down), which the code at 63320 reads from x$
  65089 Point HL at g
  65090 B=character number
  65091 Point HL at the next character
  65092 Return to BASIC if the number is 64 or more
  65095 Find the character record and sprite definition
  65098 HL=address of the character record
  65101 Move to the second byte
  65102 Point HL at the third byte
  65103 No first-list sprites shown yet
  65105 Point IX at the graphics command flags
  65109 Flag 1: do not draw the character
  65113 Put the arm down and set up the sprites (in #R63291)
t 65116 Author credit
D 65116 The text "Jas.Learmont" just before the interrupt routine.
T 65116,12
B 65128,1
c 65129 Interrupt routine
D 65129 Interrupt mode 2 with I=9 reads the vector 65129 from ROM addresses 2559 and 2560. The byte at 65129 is 255 (the second byte of the JR instruction at 65128). So the interrupt starts with RST 56, the standard ROM interrupt routine, which scans the keyboard and returns to 65130. The rest of the routine saves the print system variables and flashes the cursor every 16 frames. Unless a command is waiting, it passes a new keypress to the line editor (#R54571). It then redraws the input line and restores the system variables.
  65129 Call the ROM interrupt routine (keyboard scan and frame counter)
  65130 Disable interrupts again (the ROM routine enabled them)
  65131 Save AF
  65132 Switch to AF'
  65133 Save AF'
  65134 Save the main BC
  65135 Save the main DE
  65136 Save the main HL
  65137 Save the index register
  65139 Switch to the alternate registers
  65140 Save BC'
  65141 Save the alternate DE
  65142 Save the alternate HL
  65143 A=ATTR-T
  65146 Keep ATTR-T
  65149 A=MASK-T
  65152 Keep MASK-T
  65155 A=P-FLAG
  65158 Keep P-FLAG
  65161 HL=CURCHL
  65164 Keep CURCHL
  65167 HL=RAMTOP
  65170 Keep RAMTOP
  65173 HL=FLAGS2 and DF-SZ
  65176 Keep FLAGS2 and DF-SZ
  65179 HL=COORDS
  65182 Keep COORDS
  65185 A=low byte of FRAMES
  65188 Is it a multiple of 16?
  65190 Jump if not
  65192 Save FLAGS
  65195 Keep FLAGS
  65196 Flip bit 6 of the line editor flags (cursor on or off)
  65199 Flip the cursor bit
  65201 Store the new cursor state in the line editor flags
  65204 Draw or remove the cursor
  65207 Restore FLAGS
  65208 Put FLAGS back
  65211 Has a new key been pressed (bit 5 of FLAGS)?
  65215 Jump if not
  65217 A=input flags (fad)
  65220 Is a command already waiting for the BASIC program?
  65222 Ignore the key if so
  65224 A=the key code (LAST-K)
  65227 Pass it to the line editor
  65230 Disable interrupts again
  65231 Does the input line need to be redrawn (bit 5 of FLAGS)?
  65235 Jump if not
  65237 C=cursor position, B=line length
  65241 Point HL at the input line
  65244 Push the address and length of the text for #R54477
  65245 Push the cursor position and line length
  65246 B=2: line 2 of the lower screen
  65248 Redraw the input line
  65251 Drop the parameters
  65252 Drop the line address
  65253 A=saved ATTR-T
  65256 Put ATTR-T back
  65259 A=saved MASK-T
  65262 Put MASK-T back
  65265 A=saved P-FLAG
  65268 Put P-FLAG back
  65271 HL=saved CURCHL
  65274 Put CURCHL back
  65277 HL=saved RAMTOP
  65280 Put RAMTOP back
  65283 HL=saved FLAGS2 and DF-SZ
  65286 Put FLAGS2 and DF-SZ back
  65289 HL=saved COORDS
  65292 Put COORDS back
  65295 Restore HL'
  65296 Restore DE'
  65297 Restore BC'
  65298 Switch back to the main registers
  65299 Restore the index register
  65301 Restore the main HL
  65302 Restore the main DE
  65303 Restore the main BC
  65304 Restore the alternate AF
  65305 Switch back to AF
  65306 Restore AF
  65307 Clear the "new key" flag
  65311 Enable interrupts
  65312 Return to the interrupted code
b 65313 Unused memory and the UDG area
D 65313 Zeros and leftover bytes up to the end of memory, including the user-defined graphics area from 65368. The game does not use UDGs.
B 65313,223,16
