"""CTHROW: a character other than the player throws an object (lines 1455 to 1495 run with the thrower s = Thor). The player asks
Thor ("thor throw rock at loki"); the same verb code runs when a character picks the throw itself (line 4430). Cases: the target is
two or more places away (hit), less than two places away (line 1482), and an object that is not here (line 1465). Each case prints
the reply, what Thor holds, and the number of rocks in the whole game before and after, to see whether the rock is lost."""
import os
from strategies._common import names
from strategies.s_objects import arrive, give, last, census

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    thor, loki, rock = code['thor'], code['loki'], code['rock']
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    cases = [('far (x 10 and 20)', 10, 20, 'thor throw rock at loki'), ('near (x 10 and 11)', 10, 11, 'thor throw rock at loki'),
             ('same place (x 10 and 10)', 10, 10, 'thor throw rock at loki'), ('an object that is not here (Skalir)', 10, 20, 'thor throw rock at skalir')]
    for tag, x1, x2, cmd in cases:
        for tr in range(8):
            yield from arrive(g, 52, keep=(thor, loki))
            g.set_c(thor, 20, 255); g.set_c(loki, 20, 255)
            for k in range(1, 13): g.set_c(thor, k, 0)
            g.mem[g.vars()['p$'][2] + (thor - 1) * 3 + 1] = 0
            yield ('#setvar', 'la', 0)
            give(g, thor, 4, rock)
            g.set_c(thor, 14, x1); g.set_c(loki, 14, x2)
            before = census(g)[rock]; l0 = g.c(loki, 20)
            yield cmd
            rep = last(g, 220)
            if 'refuses' not in rep: break
        print('CTHROW', tag, '|', cmd, '| try', tr + 1, '| Thor holds', [nm[t] for t in g.items(thor)], '| rocks in the game', before, '->', census(g)[rock],
              '| Loki strength', l0, '->', g.c(loki, 20), '|', rep, flush=True)
