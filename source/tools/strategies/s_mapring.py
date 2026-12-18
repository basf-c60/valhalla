"""MAPRING: every ringway (byte 3 of the m$ record), tried in the game. The player walks into each location that has one
(as in s_mapwalk), is given the ring, and types "jump"; the script prints where the player ended up. At the first location
the jump is also tried without the ring (line 1510 needs it)."""
import os
from strategies._common import names
from strategies.s_mapwalk import arrive


def strategy(g):
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    m = g.vars()['m$'][2]
    rings = [(h, g.mem[m + (h - 1) * 18 + 2]) for h in range(1, 82) if g.mem[m + (h - 1) * 18 + 2]]
    first = True
    for h, w in rings:
        yield from arrive(g, h)
        if first:
            ck = f'/tmp/mapring_{os.getpid()}.pkl'; yield ('#save', ck)
            g.set_c(1, 20, 175); yield 'jump'
            print('RINGLESS', h, 'to', g.h, '|', g.new_text.strip()[-80:], flush=True)
            yield ('#load', ck); first = False
        g.set_c(1, 4, 85); g.set_c(1, 20, 175)
        yield 'jump'
        print('RING', h, 'expected', w, 'result', g.h, '|', g.new_text.strip()[-80:], flush=True)
