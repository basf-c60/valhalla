"""SCATTER: where do the objects go when a character dies (lines 5615 to 5619)?  The player stands in one of several locations with Thor (strength 255) and a jewel in
each of the nine carrying slots (4 to 12), and has strength 60; the command "attack thor" gets the player killed. The script compares the
floor slots of all 81 locations before and after, and records where the new jewels are, the byte stored beside each object, and how many
floor slots were free at each location before. Rule to check: the destination is a random location other than the one the death took
place in, and one with a free floor slot (6 slots per location, line 5617); the object goes into that slot with a random second byte
below ww (a value that is never 255, so the object lies on the floor, never inside a container)."""
import os
from strategies._common import names
from strategies.s_objects import arrive, give, last

N = int(os.environ.get('N', '24'))
LOCS = [int(x) for x in os.environ.get('LOCS', '52,53,54,61,62,63,64,55').split(',')]

def snap(g):
    v = g.vars()['m$'][2]; out = {}
    for h in range(1, 82):
        r = g.mem[v + (h - 1) * 18: v + h * 18]
        out[h] = [(r[k], r[k + 1]) for k in range(5, 17, 2)]
    return out

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    jewel = code['jewel']; thor = code['thor']
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    for i in range(N):
        h = LOCS[i % len(LOCS)]
        for tr in range(8):
            yield from arrive(g, h, keep=(thor,))
            yield ('#idle', 50)
            g.set_c(thor, 20, 255); g.set_c(thor, 1, 64); g.set_c(1, 20, 60)
            for k in range(4, 13): give(g, 1, k, jewel)
            before = snap(g)
            yield 'attack thor'
            if 'kills you' in last(g, 200): break
        yield ('#idle', 400)
        after = snap(g)
        new = []
        for loc in range(1, 82):
            b = [s for s in before[loc]]; a = [s for s in after[loc]]
            for slot in range(6):
                if a[slot] != b[slot] and a[slot][0] == jewel:
                    new.append((loc, slot, a[slot][1], sum(1 for t, x in before[loc] if t), b[slot][0]))
        print('SCATTER run', i + 1, 'died at', h, '| came back at', g.h, '| holds', [nm[t] for t in g.items()], '| new jewels', len(new), '| landed', new, '|', last(g, 70), flush=True)
