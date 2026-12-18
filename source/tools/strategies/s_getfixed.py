"""GETFIXED: what happens to a chest or a cupboard when somebody tries to pick it up and cannot carry it ("X can't carry the cupboard.")? The player
or Thor (asked: "thor get cupboard") tries to take the container at a location that holds one; the floor slots of the location (object, second
byte) and the number of every container in the game are printed before and after. Lines start with GETFIXED. Environment: WHO (player or thor)."""
import os
from strategies._common import names
from strategies.s_objects import arrive, give, last, census, floor
from strategies.s_overflow3 import where
WHO = os.environ.get('WHO', 'player')

def strategy(g):
    nm = names(g); code = {v.lower(): k for k, v in nm.items() if v}
    thor = code['thor']; ctn = (68, 73)
    yield ('#linehead', 4020, 254); yield ('#linehead', 5512, 254)
    m = g.vars()['m$'][2]
    spots = [(h, t) for h in range(1, 82) for t in ctn if t in [g.mem[m + (h - 1) * 18 + 5 + 2 * i] for i in range(6)]]
    for h, t in spots:
        for tr in range(6):
            yield from arrive(g, h, keep=(thor,)) if h not in (51, 66) else arrive(g, h, keep=(thor,))
            yield ('#idle', 20)
            g.set_c(1, 20, 175); g.set_c(thor, 20, 255)
            yield ('#setvar', 'la', 0)
            fl0 = floor(g, h); c0 = census(g)[t]; w0 = where(g, t)
            cmd = ('get ' if WHO == 'player' else 'thor get ') + nm[t]
            yield cmd
            rep = last(g, 120)
            if 'refuses' not in rep: break
        print('GETFIXED', WHO, h, nm[t], '|', cmd, '| floor before', fl0, 'after', floor(g, h), '| count', c0, '->', census(g)[t], '|', rep[-70:], flush=True)
