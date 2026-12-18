"""SCATTER2: the retry at line 5617. Every floor slot of every location is filled with a rock, except the slots of the locations in OPEN
(by default 4 locations with 6 free slots each, 24 in all). The player (strength 60, a jewel in each of the slots 4 to 12) is killed by Thor.
Line 5616 picks a random location, and line 5617 sends the loop back to 5616 when that location has no free slot, so every jewel can only
end up in one of the open locations; the death can only finish if the retry works. Output lines start with SCATTER2."""
import os
from strategies._common import names
from strategies.s_objects import arrive, give, last
from strategies.s_scatter import snap

N = int(os.environ.get('N', '6'))
OPEN = [int(x) for x in os.environ.get('OPEN', '20,33,47,70').split(',')]
LOCS = [int(x) for x in os.environ.get('LOCS', '52,53,54').split(',')]

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    jewel, thor, rock = code['jewel'], code['thor'], code['rock']
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    m = g.vars()['m$'][2]
    for i in range(N):
        h = LOCS[i % len(LOCS)]
        for tr in range(8):
            yield from arrive(g, h, keep=(thor,))
            yield ('#idle', 50)
            g.set_c(thor, 20, 255); g.set_c(thor, 1, 64); g.set_c(1, 20, 60)
            for k in range(4, 13): give(g, 1, k, jewel)
            for loc in range(1, 82):
                if loc == h: continue
                for s_ in range(6):
                    g.mem[m + (loc - 1) * 18 + 5 + 2 * s_] = 0 if loc in OPEN else rock
                    g.mem[m + (loc - 1) * 18 + 6 + 2 * s_] = 0
            before = snap(g)
            yield 'attack thor'
            if 'kills you' in last(g, 200): break
        yield ('#idle', 800)
        after = snap(g)
        where = {}
        for loc in range(1, 82):
            for slot in range(6):
                if after[loc][slot][0] == jewel and before[loc][slot][0] != jewel:
                    where.setdefault(loc, []).append(slot)
        n_land = sum(len(v) for v in where.values())
        print('SCATTER2 run', i + 1, 'died at', h, '| came back at', g.h, '| holds', [nm[t] for t in g.items()], '| jewels landed', n_land,
              '| only in the open locations', all(l in OPEN for l in where), '| where', dict(sorted(where.items())), '|', last(g, 60), flush=True)
