"""CTHROW2: a character chooses a throw by itself (line 4430), with nobody asked. ACTOR (default Loki) holds a rock and stands in the
same location as TARGET (default Thor) and the player; all other characters are parked away. Line 5512 returns at once (nobody walks), but
line 4020 is left alone. Before every pass the actor and the target are put back (location, x, strength, a rock in each of the slots 3 to 11 of the actor),
and the player walks into the location again, after which the characters act ten times (line 8100). The actor holds a rock in each of the slots 3 to 11, so that a third of its attacks are throws. Output lines start with CT2:
one line per pass with the new text and the number of rocks in the whole game before and after."""
import os
from strategies._common import names
from strategies.s_objects import arrive, give, last, census
X1 = int(os.environ.get('X1', '10')); X2 = int(os.environ.get('X2', '20'))
PASSES = int(os.environ.get('PASSES', '60'))
ACTOR = os.environ.get('ACTOR', 'loki'); TARGET = os.environ.get('TARGET', 'thor'); OBJ = os.environ.get('OBJ', 'rock')

def setup(g, a, b, ob, nm):
    for n in (a, b): g.set_c(n, 13, 52); g.set_c(n, 20, 255)
    g.set_c(a, 14, X1); g.set_c(b, 14, X2)
    g.set_c(1, 20, 175)
    pv = g.vars()['p$'][2]
    for n in (a, b):
        for k in range(1, 13): g.set_c(n, k, 0)
        g.mem[pv + (n - 1) * 3 + 1] = 0
    for k in range(3, 12): give(g, a, k, ob)

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    a, b, ob = code[ACTOR], code[TARGET], code[OBJ]
    yield ('#linehead', 5512, 254)
    for i in range(PASSES):
        setup(g, a, b, ob, nm)
        yield ('#setvar', 'la', 0)
        before = census(g)[ob]
        yield from arrive(g, 52, keep=(a, b))
        t = g.new_text
        print('CT2', i + 1, '| objects', before, '->', census(g)[ob], '| actor holds', [nm[x] for x in g.items(a)], '| x', g.c(a, 14), g.c(b, 14),
              '| player at', g.h, '|', t, flush=True)
